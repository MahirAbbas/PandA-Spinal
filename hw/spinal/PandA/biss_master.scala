package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/biss_master.vhd
//
// MA ````````\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/`````````
// SL                 | ACK |START| '0' |     DATA 1 to 55      |    nEnW   |                   CRC             | TIMEOUT   |
// SL`````````````````\_____/`````\_____X_____X_____X_____X_____/```````````\_____X_____X_____X_____X_____X_____X___________/``

object biss_master_t_SM_DATA extends SpinalEnum {
  val STATE_SYNCH, STATE_ACK, STATE_START, STATE_ZERO, STATE_DATA, STATE_nEnW, STATE_CRC, STATE_TIMEOUT = newElement()
}

case class biss_master() extends PandAComponent {
  val io = new Bundle {
    val reset_i      = in Bool()
    val ENCODING     = in Bits(2 bits)
    val BITS         = in Bits(8 bits)
    val link_up_o    = out Bool()
    val health_o     = out Bits(32 bits)
    val CLK_PERIOD   = in Bits(32 bits)
    val FRAME_PERIOD = in Bits(32 bits)
    val biss_sck_o   = out Bool()
    val biss_dat_i   = in Bool()
    val posn_o       = out Bits(32 bits)
    val posn_valid_o = out Bool()
  }

  import biss_master_t_SM_DATA._

  // 40us maximum line delay for ack from slave (biss_dat_i='0') and 1st biss_scl_i='0'
  // (aka TLineDelay in biss interface protocol description)
  val c_LINE_DELAY = U(5000, 13 bits)
  // 40us maximum timeout of stop frame
  // (aka "BISS TIMEOUT" TBISS_Timeout in biss interface protocol description)
  val c_timeout = U(2500, 13 bits)
  // 40us maximum timeout wait for start
  // (aka "processing time" Tbusy_s in biss interface protocol description)
  val c_MAX_START_TIMEOUT = U(5000, 13 bits)

  // BiSS frame bit counts (8-bit wrap-around arithmetic, as in numeric_std)
  val uSTART_ZERO  = U(0x01, 8 bits)
  val uBITS        = io.BITS.asUInt // Data
  val uSTATUS_BITS = U(0x02, 8 bits) // nEnW
  val uCRC_BITS    = U(0x06, 8 bits) // CRC
  val DATA_BITS    = (uSTART_ZERO + uBITS - 1 + uSTATUS_BITS + uCRC_BITS).asBits // Total

  val SM_DATA              = Reg(biss_master_t_SM_DATA())
  val data_cnt             = Reg(UInt(8 bits))
  val start_line_delay_cnt = Reg(Bool())
  val line_delay_cnt       = Reg(UInt(13 bits))
  val timeout_cnt          = Reg(UInt(13 bits))
  val start_timeout        = Reg(UInt(13 bits))
  val crc_reset            = Reg(Bool()) init (False) // VHDL initial value '0'
  val biss_clk_reset       = Reg(Bool())
  val data_enable_i        = Reg(Bool())
  val nEnW_enable_i        = Reg(Bool())
  val crc_enable_i         = Reg(Bool())
  val enable_cnt_i         = Reg(Bool())
  val link_up              = Reg(Bool())
  val link_up_crc_nEbit    = Reg(Bool())
  val health_biss_master   = Reg(Bits(32 bits))
  val posn                 = Reg(Bits(32 bits))
  val posn_valid           = Reg(Bool())

  io.link_up_o    := link_up && link_up_crc_nEbit
  io.health_o     := health_biss_master
  io.posn_o       := posn
  io.posn_valid_o := posn_valid

  // Generate Internal BiSS Frame from system clock
  // BiSS FRAME = SYNCH1, SYNCH2, ACK, START, ZERO(CDS), DATA, nEnW and CRC
  val frame_presc = prescaler()
  frame_presc.io.reset_i := io.reset_i
  frame_presc.io.PERIOD  := io.FRAME_PERIOD

  // BiSS Clock Gen the same as the ssi Clock Gen except the
  // clock count isn't enabled until the START bit has been received
  // If NO START bit is received after the timeout the clock gen must be reset
  val clock_train_inst = biss_clock_gen(DEAD_PERIOD = 20000 / 8) // 20us
  clock_train_inst.io.reset_i      := io.reset_i || biss_clk_reset
  clock_train_inst.io.N            := DATA_BITS
  clock_train_inst.io.CLK_PERIOD   := io.CLK_PERIOD
  clock_train_inst.io.start_i      := frame_presc.io.pulse_o
  clock_train_inst.io.enable_cnt_i := enable_cnt_i
  // active_o, busy_o => open
  val biss_sck = clock_train_inst.io.clock_pulse_o
  io.biss_sck_o := biss_sck

  val biss_sck_rising_edge = biss_sck && !RegNext(biss_sck)

  // calculate the actual crc value
  val biss_crc_inst = biss_crc()
  biss_crc_inst.io.reset_i   := io.reset_i || crc_reset
  biss_crc_inst.io.bitval_i  := io.biss_dat_i
  biss_crc_inst.io.bitstrb_i := (data_enable_i || nEnW_enable_i) && biss_sck_rising_edge
  val crc_calc_o = biss_crc_inst.io.crc_o

  // Capture the data, nEnW and CRC values
  val shifter_data_in_inst = capture_shifter(32, io.reset_i, data_enable_i, biss_sck_rising_edge, io.biss_dat_i, io.ENCODING)
  val shifter_nEnW_in_inst = capture_shifter(2, io.reset_i, nEnW_enable_i, biss_sck_rising_edge, io.biss_dat_i)
  val shifter_CRC_in_inst  = capture_shifter(6, io.reset_i, crc_enable_i, biss_sck_rising_edge, io.biss_dat_i)
  val data_o      = shifter_data_in_inst.io.data_o
  val nEnW_o      = shifter_nEnW_in_inst.io.data_o
  val crc_o       = shifter_CRC_in_inst.io.data_o
  val crc_valid_o = shifter_CRC_in_inst.io.data_valid_o

  // Common "abort frame, go back to STATE_SYNCH" assignments
  private def abortToSynch(): Unit = {
    SM_DATA              := STATE_SYNCH
    biss_clk_reset       := True
    start_line_delay_cnt := False
    link_up              := False
  }

  // ps_stat (line_delay_cnt is cleared in every state except STATE_SYNCH)
  line_delay_cnt := 0
  when(io.reset_i) {
    crc_reset            := False
    crc_enable_i         := False
    enable_cnt_i         := False
    data_enable_i        := False
    nEnW_enable_i        := False
    start_timeout        := 0
    data_cnt             := 0
    timeout_cnt          := 0
    biss_clk_reset       := True // VHDL assigns '0' then '1'; last one wins
    link_up              := False
    start_line_delay_cnt := False
    SM_DATA              := STATE_SYNCH
  } otherwise {
    switch(SM_DATA) {
      // SYNCH STATE
      is(STATE_SYNCH) {
        crc_reset      := False
        biss_clk_reset := False
        crc_enable_i   := False
        enable_cnt_i   := False
        data_enable_i  := False
        nEnW_enable_i  := False
        start_timeout  := 0
        when(start_line_delay_cnt) { line_delay_cnt := line_delay_cnt + 1 }
        when(!biss_sck) {
          start_line_delay_cnt := True
          when(!io.biss_dat_i) {
            data_cnt             := 0
            timeout_cnt          := 0
            SM_DATA              := STATE_ACK
            start_line_delay_cnt := False
          } elsewhen (line_delay_cnt >= c_LINE_DELAY) {
            abortToSynch()
          }
        }
      }

      // ACK state
      is(STATE_ACK) {
        when(biss_sck_rising_edge) {
          when(!io.biss_dat_i) {
            SM_DATA := STATE_START
          } otherwise { // no ACK return to STATE_SYNCH
            abortToSynch()
          }
        }
      }

      // START STATE
      is(STATE_START) {
        when(start_timeout === c_MAX_START_TIMEOUT) {
          start_timeout := 0
          abortToSynch()
        } otherwise {
          start_timeout := start_timeout + 1
          when(biss_sck_rising_edge && io.biss_dat_i) {
            // Reset the crc generator
            crc_reset     := True
            SM_DATA       := STATE_ZERO
            start_timeout := 0
          }
        }
      }

      // ZERO STATE
      is(STATE_ZERO) {
        when(biss_sck_rising_edge) {
          when(!io.biss_dat_i) {
            crc_reset    := False
            enable_cnt_i := True
            // Enable data going to the data shifter
            data_enable_i := True
            SM_DATA       := STATE_DATA
          } otherwise { // no ZERO return to STATE_SYNCH
            abortToSynch()
          }
        }
      }

      // DATA STATE
      is(STATE_DATA) {
        when(biss_sck_rising_edge) {
          data_cnt := data_cnt + 1
          // Disable the data going to the data shifter
          // Enable the data going to the nEnW shifter
          when(data_cnt === uBITS - 1) {
            data_enable_i := False
            nEnW_enable_i := True
          }
          // DATA finished
          when(data_cnt === uBITS) {
            SM_DATA := STATE_nEnW
          }
        }
      }

      // nEnW STATE
      is(STATE_nEnW) {
        when(biss_sck_rising_edge) {
          data_cnt := data_cnt + 1
          // Disable the data going to the nEnW shifter
          // Enable the data going to the CRC shifter
          when(data_cnt === uBITS + uSTATUS_BITS - 1) {
            nEnW_enable_i := False
            crc_enable_i  := True
          }
          // nEnW finished
          when(data_cnt === uBITS + uSTATUS_BITS) {
            SM_DATA := STATE_CRC
          }
        }
      }

      // CRC STATE
      is(STATE_CRC) {
        when(biss_sck_rising_edge) {
          data_cnt := data_cnt + 1
          when(data_cnt === uBITS + uSTATUS_BITS + uCRC_BITS - 1) {
            crc_enable_i := False
            SM_DATA      := STATE_TIMEOUT
          }
        }
      }

      // TIMEOUT 12.5us minimum
      //         40us   maximum
      is(STATE_TIMEOUT) {
        enable_cnt_i   := False
        timeout_cnt    := timeout_cnt + 1
        when(timeout_cnt === c_timeout) {
          SM_DATA              := STATE_SYNCH
          link_up              := True
          start_line_delay_cnt := False
        }
      }
    }
  }

  // Sign bit for dynamic BITS: data_o(intBITS-1). The index is truncated to
  // 5 bits, which matches synthesis of the VHDL for 1 <= BITS <= 32.
  val sign_bit = data_o((uBITS - 1).resize(log2Up(32) bits))

  // Position / health process
  when(io.reset_i) {
    posn_valid         := False
    link_up_crc_nEbit  := False
    health_biss_master := TO_SVECTOR(2, 32) // default timeout error
  } otherwise {
    when(!link_up) { // timeout error
      posn_valid         := False
      health_biss_master := TO_SVECTOR(2, 32)
    } elsewhen (crc_valid_o) { // crc calc strobe
      when(crc_o =/= crc_calc_o) { // crc error
        health_biss_master := TO_SVECTOR(3, 32)
        posn_valid         := False
        link_up_crc_nEbit  := False
      } elsewhen (!nEnW_o(1)) { // Error received nEnW error bit
        health_biss_master := TO_SVECTOR(4, 32)
        posn_valid         := False
        link_up_crc_nEbit  := False
      } otherwise { // OK
        posn_valid := True
        for (i <- 0 until 32) {
          // Sign bit or not depending on BITS parameter.
          when(U(i, 8 bits) < uBITS) {
            posn(i) := data_o(i)
          } otherwise {
            posn(i) := sign_bit
          }
        }
        link_up_crc_nEbit  := True
        health_biss_master := B(0, 32 bits)
      }
    } otherwise { // no crc check update crc_valid_o = '0'
      posn_valid := False
    }
  }
}
