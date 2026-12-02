package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

object endat_sniffer_state_t extends SpinalEnum {
  val STATE_IDLE, STATE_GAP, STATE_MODE, STATE_SKIP,
      STATE_TURNAROUND1, STATE_TURNAROUND2, STATE_TCAL, STATE_ERRBIT,
      STATE_POSN, STATE_CRC, STATE_RESULT = newElement()
}

// EnDat sniffer, passively decodes the position from the clock and data lines
// between an external master and an encoder. Only the EnDat 2.1 mode command
// "encoder send position value" (000111) is decoded. See endat_sniffer.vhd
// for the full description of the timing.
case class endat_sniffer(
    // A position frame must complete within this many clk_i cycles of the
    // previous one, otherwise the link is reported down once the sniffer is
    // idle, a frame in progress is left to complete
    TIMEOUT: Int = 25000000, // 0.2s
    F1_IGNORED: Boolean = false, // ignore the F1 error bit
    F1_ERROR_VALUE: Boolean = false
) extends PandAComponent {
  import endat_sniffer_state_t._

  val io = new Bundle {
    val reset_i      = in Bool()
    // Block Parameters
    val BITS         = in Bits(6 bits)
    val link_up_o    = out(Reg(Bool()))
    val health_o     = out(Reg(Bits(32 bits)))
    // Encoder lines
    val endat_sck_i  = in Bool()
    val endat_dat_i  = in Bool()
    // Block Outputs
    val posn_o       = out(Reg(Bits(32 bits)))
    val posn_valid_o = out(Reg(Bool()))
  }

  // Encoder send position value
  val MODE_COMMAND = B"6'b000111"

  // Health codes, matching the INENC HEALTH enum
  val HEALTH_OK        = TO_SVECTOR(0, 32)
  // No position frame completed within TIMEOUT, or the clock stopped before
  // the end of a position frame
  val HEALTH_TIMEOUT   = TO_SVECTOR(2, 32)
  // Received CRC does not match the calculated one
  val HEALTH_CRC       = TO_SVECTOR(3, 32)
  // Encoder reported an error in F1
  val HEALTH_ERROR_BIT = TO_SVECTOR(4, 32)

  // VHDL signals with an initial value and no reset: power-up (BOOT) init
  val bootDomain = ClockDomain.current.withBootReset()

  val state = Reg(endat_sniffer_state_t())

  // Registered inputs and falling edge of the clock
  val sck_d1   = Reg(Bool())
  val sck_d2   = Reg(Bool())
  val dat_d1   = Reg(Bool())
  val sck_fall = Bool()

  // Clock period measurement and end of frame detection
  val fall_cnt      = Reg(UInt(32 bits))
  val period        = Reg(UInt(32 bits))
  val period_valid  = bootDomain(Reg(Bool()) init (False))
  val clock_stopped = Bool()

  // natural range 0 to TIMEOUT := 0
  val timeout_cnt = bootDomain(Reg(UInt(log2Up(TIMEOUT + 1) bits)) init (0))

  // BITS latched at the start of each frame
  val bits_lat = Reg(UInt(6 bits))

  val bit_cnt = Reg(UInt(8 bits))
  val mode_sr = Reg(Bits(6 bits))
  val err_bit = Reg(Bool())
  val posn_sr = Reg(Bits(32 bits))
  val crc_rx  = Reg(Bits(5 bits))

  val crc_reset  = Reg(Bool())
  val crc_bit    = Reg(Bool())
  val crc_strb   = Reg(Bool())
  val crc_calc   = Bits(5 bits)
  val configured = bootDomain(Reg(Bool()) init (False))

  //--------------------------------------------------------------------------
  // Register the encoder lines, data is sampled on the falling edge of the
  // clock
  //--------------------------------------------------------------------------
  sck_d1     := io.endat_sck_i
  sck_d2     := sck_d1
  dat_d1     := io.endat_dat_i
  configured := io.BITS.orR

  sck_fall := sck_d2 && !sck_d1

  //--------------------------------------------------------------------------
  // Cycles since the last falling edge of the clock, saturating. The clock
  // has stopped once this reaches twice the measured period.
  //--------------------------------------------------------------------------
  when(io.reset_i || sck_fall) {
    fall_cnt := 1
  } elsewhen (!fall_cnt.andR) {
    fall_cnt := fall_cnt + 1
  }

  clock_stopped := period_valid && (fall_cnt(31 downto 1).resize(32) >= period)

  //--------------------------------------------------------------------------
  // Frame state machine
  //--------------------------------------------------------------------------
  when(io.reset_i) {
    state           := STATE_IDLE
    period_valid    := False
    timeout_cnt     := 0
    crc_reset       := False
    crc_strb        := False
    io.posn_valid_o := False
    io.posn_o       := 0
    io.link_up_o    := False
    io.health_o     := HEALTH_TIMEOUT
  } otherwise {
    crc_reset       := False
    crc_strb        := False
    crc_bit         := dat_d1
    io.posn_valid_o := False

    switch(state) {
      // The first falling edge of the clock starts a frame and latches the
      // position
      is(STATE_IDLE) {
        period_valid := False
        when(sck_fall && configured) {
          crc_reset := True
          bit_cnt   := 0
          posn_sr   := 0
          bits_lat  := io.BITS.asUInt
          state     := STATE_GAP
        }
        when(timeout_cnt === TIMEOUT - 1) {
          io.link_up_o := False
          io.health_o  := HEALTH_TIMEOUT
        } otherwise {
          timeout_cnt := timeout_cnt + 1
        }
      }

      is(STATE_GAP) {
        when(sck_fall) {
          period_valid := True
          period       := fall_cnt
          state        := STATE_MODE
        }
      }

      // Mode command, MSB first, driven by the master
      is(STATE_MODE) {
        when(sck_fall) {
          period  := fall_cnt
          mode_sr := mode_sr(4 downto 0) ## dat_d1
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 5) {
            bit_cnt := 0
            when((mode_sr(4 downto 0) ## dat_d1) === MODE_COMMAND) {
              state := STATE_TURNAROUND1
            } otherwise {
              state := STATE_SKIP
            }
          }
        }
      }

      // Not a position request, wait for the end of the frame
      is(STATE_SKIP) {
        when(clock_stopped) {
          state := STATE_IDLE
        }
      }

      is(STATE_TURNAROUND1) {
        when(sck_fall) {
          state := STATE_TURNAROUND2
        }
      }

      // The master has released the data line, wait until the encoder holds
      // it low. The last mode bit may still be on the line and must not be
      // taken for the start bit.
      is(STATE_TURNAROUND2) {
        when(sck_fall && !dat_d1) {
          state := STATE_TCAL
        }
      }

      // Encoder holds the data line low until the start bit
      is(STATE_TCAL) {
        when(sck_fall && dat_d1) {
          state := STATE_ERRBIT
        }
      }

      // Error bit F1
      is(STATE_ERRBIT) {
        when(sck_fall) {
          crc_strb := True
          err_bit  := dat_d1
          state    := STATE_POSN
        }
      }

      // Position, LSB first, only the 32 LSBs are kept
      is(STATE_POSN) {
        when(sck_fall) {
          crc_strb := True
          when(bit_cnt < 32) {
            posn_sr(bit_cnt(4 downto 0)) := dat_d1
          }
          bit_cnt := bit_cnt + 1
          // numeric_std: (bits_lat - 1) is 6 bits wide, compared by value
          when(bit_cnt === (bits_lat - 1).resize(8)) {
            bit_cnt := 0
            state   := STATE_CRC
          }
        }
      }

      // CRC, MSB first
      is(STATE_CRC) {
        when(sck_fall) {
          crc_rx  := crc_rx(3 downto 0) ## dat_d1
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 4) {
            state := STATE_RESULT
          }
        }
      }

      is(STATE_RESULT) {
        timeout_cnt := 0
        when(crc_rx =/= crc_calc) {
          io.link_up_o := False
          io.health_o  := HEALTH_CRC
        } elsewhen (Bool(!F1_IGNORED) && err_bit === Bool(F1_ERROR_VALUE)) {
          io.link_up_o := False
          io.health_o  := HEALTH_ERROR_BIT
        } otherwise {
          io.posn_o       := posn_sr
          io.posn_valid_o := True
          io.link_up_o    := True
          io.health_o     := HEALTH_OK
        }
        state := STATE_IDLE
      }
    }

    // The clock stopped before the end of a position frame. Placed after the
    // switch so it wins, as in VHDL.
    when(clock_stopped &&
         state =/= STATE_IDLE &&
         state =/= STATE_SKIP &&
         state =/= STATE_RESULT) {
      timeout_cnt  := 0
      io.link_up_o := False
      io.health_o  := HEALTH_TIMEOUT
      state        := STATE_IDLE
    }
  }

  val endat_crc_inst = endat_crc()
  endat_crc_inst.io.reset_i   := io.reset_i || crc_reset
  endat_crc_inst.io.bitval_i  := crc_bit
  endat_crc_inst.io.bitstrb_i := crc_strb
  crc_calc                    := endat_crc_inst.io.crc_o
}
