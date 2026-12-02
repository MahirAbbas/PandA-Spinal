package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

object endat_slave_state_t extends SpinalEnum {
  val STATE_IDLE, STATE_LATCH, STATE_MODE, STATE_SKIP,
      STATE_TURNAROUND, STATE_TCAL, STATE_ERRBIT, STATE_POSN,
      STATE_CRC, STATE_RECOVERY = newElement()
}

// EnDat slave, answers position requests from an external master with the
// position on posn_i. Only the EnDat 2.1 mode command "encoder send position
// value" (000111) is answered. See endat_slave.vhd for the full description
// of the timing.
case class endat_slave(
    // Clock periods the data line is held low before the start bit
    TCAL_CLOCKS: Int = 2,
    // Level of the error bit F1 meaning an error, low for Heidenhain encoders
    F1_ERROR_VALUE: Boolean = false,
    // Recovery time tm the data line is held high after a frame, in clk_i
    // cycles
    RECOVERY: Int = 1250 // 10us
) extends PandAComponent {
  import endat_slave_state_t._

  val io = new Bundle {
    val reset_i         = in Bool()
    // Block Parameters
    val BITS            = in Bits(6 bits)
    val GENERATOR_ERROR = in Bool()
    val health_o        = out(Reg(Bits(32 bits)))
    // Block Inputs
    val posn_i          = in Bits(32 bits)
    // Encoder lines
    val endat_sck_i     = in Bool()
    val endat_dat_i     = in Bool()
    val endat_dat_o     = out Bool()
    val endat_dat_oe_o  = out Bool()
  }

  // Encoder send position value
  val MODE_COMMAND = B"6'b000111"

  // Health codes, matching the OUTENC HEALTH enum
  val HEALTH_OK      = TO_SVECTOR(0, 32)
  // No position frame answered yet, or the master stopped its clock before
  // the end of the answer
  val HEALTH_TIMEOUT = TO_SVECTOR(2, 32)

  val state = Reg(endat_slave_state_t())

  // Registered inputs and clock edges
  val sck_q    = Reg(Bool())
  val sck_qq   = Reg(Bool())
  val dat_q    = Reg(Bool())
  val sck_fall = Bool()
  val sck_rise = Bool()

  // Clock period measurement and end of frame detection
  val fall_cnt      = Reg(UInt(32 bits))
  val period        = Reg(UInt(32 bits))
  val period_valid  = Reg(Bool())
  val clock_stopped = Bool()

  // natural range 0 to RECOVERY
  val recovery_cnt = Reg(UInt(log2Up(RECOVERY + 1) bits))

  // BITS and position latched at the start of each frame
  val bits_lat = Reg(UInt(6 bits))
  val posn_lat = Reg(Bits(32 bits))

  val bit_cnt = Reg(UInt(8 bits))
  val mode_sr = Reg(Bits(6 bits))
  val f1      = Bool()
  val dat     = Reg(Bool())
  val dat_oe  = Reg(Bool())

  val crc_reset = Reg(Bool())
  val crc_bit   = Reg(Bool())
  val crc_strb  = Reg(Bool())
  val crc_calc  = Bits(5 bits)

  io.endat_dat_o    := dat
  io.endat_dat_oe_o := dat_oe

  // Error bit F1
  f1 := Mux(io.GENERATOR_ERROR, Bool(F1_ERROR_VALUE), Bool(!F1_ERROR_VALUE))

  //--------------------------------------------------------------------------
  // Register the encoder lines, the mode bits are sampled on the falling edge
  // of the clock and the answer is changed after the rising edge
  //--------------------------------------------------------------------------
  sck_q  := io.endat_sck_i
  sck_qq := sck_q
  dat_q  := io.endat_dat_i

  sck_fall := sck_qq && !sck_q
  sck_rise := sck_q && !sck_qq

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
  // VHDL variable next_mode_sr: the value shifted in this cycle, used in the
  // same cycle for the command comparison
  val next_mode_sr = mode_sr(4 downto 0) ## dat_q

  when(io.reset_i) {
    state        := STATE_IDLE
    period_valid := False
    crc_reset    := False
    crc_strb     := False
    dat          := False
    dat_oe       := False
    io.health_o  := HEALTH_TIMEOUT
  } otherwise {
    crc_reset := False
    crc_strb  := False

    switch(state) {
      // The line is held low while idle. The first falling edge of the clock
      // starts a frame, latches the position and releases the line for the
      // master's mode command.
      is(STATE_IDLE) {
        dat    := False
        dat_oe := io.BITS.orR
        when(sck_fall && io.BITS.orR) {
          dat_oe       := False
          period_valid := False
          crc_reset    := True
          bit_cnt      := 0
          bits_lat     := io.BITS.asUInt
          posn_lat     := io.posn_i
          state        := STATE_LATCH
        }
      }

      // Second clock period, measures the clock period
      is(STATE_LATCH) {
        when(sck_fall) {
          period       := fall_cnt
          period_valid := True
          state        := STATE_MODE
        }
      }

      // Mode command, MSB first, driven by the master
      is(STATE_MODE) {
        when(sck_fall) {
          period  := fall_cnt
          mode_sr := next_mode_sr
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 5) {
            bit_cnt := 0
            when(next_mode_sr === MODE_COMMAND) {
              state := STATE_TURNAROUND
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

      // The master releases the data line on the rising edge after its last
      // mode bit, take it over and hold it low
      is(STATE_TURNAROUND) {
        when(sck_rise) {
          dat    := False
          dat_oe := True
          state  := STATE_TCAL
        }
      }

      // Calculation time, then the start bit
      is(STATE_TCAL) {
        when(sck_rise) {
          bit_cnt := bit_cnt + 1
          when(bit_cnt === U(TCAL_CLOCKS - 1, 8 bits)) {
            bit_cnt := 0
            dat     := True
            state   := STATE_ERRBIT
          }
        }
      }

      // Error bit F1
      is(STATE_ERRBIT) {
        when(sck_rise) {
          dat      := f1
          crc_bit  := f1
          crc_strb := True
          state    := STATE_POSN
        }
      }

      // Position, LSB first, bits above 32 are sent as zero
      is(STATE_POSN) {
        when(sck_rise) {
          when(bit_cnt < 32) {
            dat     := posn_lat(bit_cnt(4 downto 0))
            crc_bit := posn_lat(bit_cnt(4 downto 0))
          } otherwise {
            dat     := False
            crc_bit := False
          }
          crc_strb := True
          bit_cnt  := bit_cnt + 1
          // numeric_std: (bits_lat - 1) is 6 bits wide, compared by value
          when(bit_cnt === (bits_lat - 1).resize(8)) {
            bit_cnt := 0
            state   := STATE_CRC
          }
        }
      }

      // CRC, MSB first, then the line goes high on the rising edge after the
      // last CRC bit
      is(STATE_CRC) {
        when(sck_rise) {
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 5) {
            dat          := True
            recovery_cnt := 0
            io.health_o  := HEALTH_OK
            state        := STATE_RECOVERY
          } otherwise {
            // VHDL: crc_calc(4 - to_integer(bit_cnt(2 downto 0))), bit_cnt
            // is 0 to 4 here
            dat := crc_calc(U(4, 3 bits) - bit_cnt(2 downto 0))
          }
        }
      }

      // Recovery time tm, then the line goes low until the next frame
      is(STATE_RECOVERY) {
        recovery_cnt := recovery_cnt + 1
        when(recovery_cnt === RECOVERY - 1) {
          dat   := False
          state := STATE_IDLE
        }
      }
    }

    // The master stopped its clock before the end of the frame, back to
    // holding the line low. Placed after the switch so it wins, as in VHDL.
    when(clock_stopped && state =/= STATE_IDLE &&
         state =/= STATE_SKIP && state =/= STATE_RECOVERY) {
      dat         := False
      dat_oe      := True
      io.health_o := HEALTH_TIMEOUT
      state       := STATE_IDLE
    }
  }

  val endat_crc_inst = endat_crc()
  endat_crc_inst.io.reset_i   := io.reset_i || crc_reset
  endat_crc_inst.io.bitval_i  := crc_bit
  endat_crc_inst.io.bitstrb_i := crc_strb
  crc_calc                    := endat_crc_inst.io.crc_o
}
