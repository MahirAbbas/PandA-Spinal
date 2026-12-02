package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/biss_slave.vhd
//
// MA ````````\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/``\__/`````````
// SL                 | ACK |START| '0' |     DATA 1 to 55      |    nEnW   |                   CRC             | TIMEOUT   |
// SL`````````````````\_____/`````\_____X_____X_____X_____X_____/```````````\_____X_____X_____X_____X_____X_____X___________/``

object biss_slave_t_SM_DATA extends SpinalEnum {
  val STATE_SYNCH, STATE_ACK, STATE_START, STATE_ZERO, STATE_DATA, STATE_nEnW, STATE_CRC, STATE_STOP, STATE_TIMEOUT =
    newElement()
}

case class biss_slave() extends PandAComponent {
  val io = new Bundle {
    // Global system and reset interface.
    val reset_i = in Bool()
    // Configuration interface.
    val ENCODING        = in Bits(2 bits)
    val BITS            = in Bits(8 bits)
    val enable_i        = in Bool()
    val GENERATOR_ERROR = in Bool()
    val health_o        = out Bits(32 bits)
    // Block Input and Outputs.
    val posn_i     = in Bits(32 bits)
    val biss_sck_i = in Bool()
    val biss_dat_o = out Bool()
  }

  import biss_slave_t_SM_DATA._

  val c_nEnW_size = U(2, 8 bits)
  val c_CRC_size  = U(6, 8 bits)
  val c_timeout   = U(2500, 12 bits)
  // 40us maximum timeout wait
  // (aka "processing time" Tbusy_s in biss interface protocol description)
  val c_MAX_TIMEOUT = U(5000, 13 bits)
  val c_nEnW        = B"2'b11"

  val SM_DATA           = Reg(biss_slave_t_SM_DATA())
  val data_enable       = Reg(Bool())
  val nEnW_enable       = Reg(Bool())
  val nEnW_i            = Reg(Bits(2 bits))
  val crc_reset         = Reg(Bool()) init (True) // VHDL initial value '1'
  val biss_dat          = Reg(Bool()) init (True) // VHDL initial value '1'
  val posn_latched      = Reg(Bits(32 bits))
  val data_cnt          = Reg(UInt(8 bits))
  val timeout_cnt       = Reg(UInt(12 bits))
  val sck_timeout_cnt   = Reg(UInt(13 bits))
  val health_biss_slave = Reg(Bits(32 bits))

  io.biss_dat_o := biss_dat
  io.health_o   := health_biss_slave

  // BITS + c_nEnW(2) + c_CRC(6)
  val frame_bits = io.BITS.asUInt + c_nEnW_size + c_CRC_size

  // ps_nEnW
  nEnW_i := !io.GENERATOR_ERROR ## c_nEnW(0)

  val biss_sck_rising_edge = io.biss_sck_i && !RegNext(io.biss_sck_i)

  // ps_timeout
  when(SM_DATA === STATE_SYNCH) {
    // Reset timeout count
    timeout_cnt := 0
  } elsewhen (SM_DATA === STATE_TIMEOUT) {
    // Stop timeout count once terminal count reached
    when(timeout_cnt =/= c_timeout) { timeout_cnt := timeout_cnt + 1 }
  }

  // Common "sck timeout, go back to STATE_SYNCH" assignments
  private def sckTimeoutToSynch(): Unit = {
    biss_dat        := True
    crc_reset       := True
    data_enable     := False
    nEnW_enable     := False
    data_cnt        := frame_bits
    SM_DATA         := STATE_SYNCH
    sck_timeout_cnt := c_MAX_TIMEOUT
  }

  // On biss_sck_rising_edge run body, reload the sck timeout and report OK.
  // Otherwise count the sck timeout down; at zero go back to STATE_SYNCH
  // with a biss_sck_rising_edge receive timeout error.
  private def onSckRise(body: => Unit): Unit = {
    when(biss_sck_rising_edge) {
      body
      sck_timeout_cnt   := c_MAX_TIMEOUT
      health_biss_slave := B(0, 32 bits) // OK
    } elsewhen (sck_timeout_cnt === 0) {
      sckTimeoutToSynch()
      health_biss_slave := TO_SVECTOR(1, 32)
    } otherwise {
      sck_timeout_cnt := sck_timeout_cnt - 1
    }
  }

  // ps_crc_en: Delay the crc calculation one clock
  val calc_enable_i = RegNext((data_enable || nEnW_enable) && biss_sck_rising_edge)

  // calculate the actual crc value
  val biss_crc_inst = biss_crc()
  biss_crc_inst.io.reset_i   := io.reset_i || crc_reset
  biss_crc_inst.io.bitval_i  := biss_dat
  biss_crc_inst.io.bitstrb_i := calc_enable_i
  val crc_o = biss_crc_inst.io.crc_o

  // ps_case
  when(io.reset_i) {
    biss_dat          := True
    data_enable       := False
    nEnW_enable       := False
    crc_reset         := True
    posn_latched      := io.posn_i
    data_cnt          := frame_bits
    SM_DATA           := STATE_SYNCH
    sck_timeout_cnt   := c_MAX_TIMEOUT
    health_biss_slave := TO_SVECTOR(1, 32) // default error
  } otherwise {
    switch(SM_DATA) {

      // SYNCH STATE
      is(STATE_SYNCH) {
        when(io.enable_i) {
          when(biss_sck_rising_edge) {
            crc_reset         := True
            data_cnt          := frame_bits
            biss_dat          := True
            SM_DATA           := STATE_ACK
            sck_timeout_cnt   := c_MAX_TIMEOUT
            health_biss_slave := B(0, 32 bits) // OK
          } elsewhen (sck_timeout_cnt === 0) {
            sckTimeoutToSynch()
            // Dont report error until synched
          } otherwise {
            biss_dat        := True
            data_enable     := False
            nEnW_enable     := False
            sck_timeout_cnt := sck_timeout_cnt - 1
          }
        } otherwise { // enable_i = '0'
          sckTimeoutToSynch()
        }
      }

      // ACK STATE: ACK = 0
      is(STATE_ACK) {
        onSckRise {
          crc_reset := False
          biss_dat  := False
          SM_DATA   := STATE_START
        }
      }

      // START STATE: START = 1
      is(STATE_START) {
        onSckRise {
          biss_dat := True
          SM_DATA  := STATE_ZERO
        }
      }

      // ZERO STATE: ZERO = 0
      is(STATE_ZERO) {
        onSckRise {
          biss_dat     := False
          data_enable  := True
          SM_DATA      := STATE_DATA
          posn_latched := io.posn_i
        }
      }

      // DATA STATE: Transmit data
      is(STATE_DATA) {
        onSckRise {
          data_cnt := data_cnt - 1
          // posn_latched(to_integer(data_cnt-9)) / (data_cnt-8); index truncated
          // to 5 bits (in range for 1 <= BITS <= 32).
          val bit_hi = posn_latched((data_cnt - 9).resize(log2Up(32) bits))
          val bit_lo = posn_latched((data_cnt - 8).resize(log2Up(32) bits))
          when(io.ENCODING === c_UNSIGNED_BINARY_ENCODING || io.ENCODING === c_SIGNED_BINARY_ENCODING) {
            biss_dat := bit_hi
          } otherwise {
            // gray encoding
            when(data_cnt === frame_bits) {
              biss_dat := bit_hi
            } otherwise {
              biss_dat := bit_hi ^ bit_lo
            }
          }
          when(data_cnt === 9) {
            data_enable := False
            nEnW_enable := True
            SM_DATA     := STATE_nEnW
          }
        }
      }

      // nE(error flag) nW(warning flag) STATE: Transmit the error and warning bits
      is(STATE_nEnW) {
        onSckRise {
          data_cnt := data_cnt - 1
          biss_dat := nEnW_i((data_cnt - 7).resize(1 bits))
          when(data_cnt === 7) {
            nEnW_enable := False
            SM_DATA     := STATE_CRC
          }
        }
      }

      // CRC STATE: Transmit the calculated CRC value
      is(STATE_CRC) {
        onSckRise {
          data_cnt := data_cnt - 1
          biss_dat := crc_o((data_cnt - 1).resize(log2Up(6) bits))
          when(data_cnt === 1) { SM_DATA := STATE_STOP }
        }
      }

      // STOP STATE: STOP = 0 during timeout
      is(STATE_STOP) {
        onSckRise {
          biss_dat := False
          SM_DATA  := STATE_TIMEOUT
        }
      }

      // TIMEOUT STATE
      is(STATE_TIMEOUT) {
        // STOP = 0 during timeout
        biss_dat          := False
        sck_timeout_cnt   := c_MAX_TIMEOUT
        health_biss_slave := B(0, 32 bits) // OK
        // Timeout counter
        // After timeout output gets set to a one
        when(timeout_cnt === c_timeout) {
          biss_dat := True
          SM_DATA  := STATE_SYNCH
        }
      }
    }
  }
}
