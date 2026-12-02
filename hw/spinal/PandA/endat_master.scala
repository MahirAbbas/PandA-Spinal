package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

object endat_master_state_t extends SpinalEnum {
  val STATE_IDLE, STATE_LATCH, STATE_MODE, STATE_TURNAROUND1,
      STATE_TURNAROUND2, STATE_TCAL, STATE_ERRBIT, STATE_POSN,
      STATE_CRC, STATE_RESULT = newElement()
}

// EnDat master, position read only.
// Each frame sends the EnDat 2.1 mode command "encoder send position value"
// (000111) and receives the start bit, the error bit F1, the position (LSB
// first) and the CRC-5 (MSB first). See endat_master.vhd for the full
// description of the timing.
case class endat_master(
    // Maximum calculation time (tcal) before the start bit, in clk_i cycles
    TCAL_TIMEOUT: Int = 125000, // 1ms
    F1_IGNORED: Boolean = false, // ignore the F1 error bit
    F1_ERROR_VALUE: Boolean = false,
    // Low time of the clock after the first falling edge of a frame (t_ST),
    // in clk_i cycles, must be at least 1
    START_DELAY: Int = 250 // 2us
) extends PandAComponent {
  import endat_master_state_t._

  val io = new Bundle {
    val reset_i        = in Bool()
    // Block Parameters
    val BITS           = in Bits(6 bits)
    val CLK_PERIOD     = in Bits(32 bits)
    val FRAME_PERIOD   = in Bits(32 bits)
    val DELAY_COMP     = in Bits(16 bits)
    val link_up_o      = out(Reg(Bool()))
    val health_o       = out(Reg(Bits(32 bits)))
    // Encoder lines
    val endat_sck_o    = out Bool()
    val endat_dat_i    = in Bool()
    val endat_dat_o    = out Bool()
    val endat_dat_oe_o = out Bool()
    // Block Outputs
    val posn_o         = out(Reg(Bits(32 bits)))
    val posn_valid_o   = out(Reg(Bool()))
  }

  // Encoder send position value
  val MODE_COMMAND = B"6'b000111"

  // Health codes, matching the INENC HEALTH enum
  val HEALTH_OK        = TO_SVECTOR(0, 32)
  // No start bit within TCAL_TIMEOUT, or data line still high from the
  // previous frame when the next frame is due
  val HEALTH_TIMEOUT   = TO_SVECTOR(2, 32)
  // Received CRC does not match the calculated one
  val HEALTH_CRC       = TO_SVECTOR(3, 32)
  // Encoder reported an error in F1
  val HEALTH_ERROR_BIT = TO_SVECTOR(4, 32)

  val state = Reg(endat_master_state_t())

  val frame_pulse   = Bool()
  val frame_pending = Reg(Bool())

  // Serial clock generation
  val run         = Reg(Bool())
  val sck         = Reg(Bool())
  val sck_rise    = Reg(Bool())
  val sck_fall    = Reg(Bool())
  val half_period = UInt(31 bits)
  // VHDL initial value ('0') without reset: power-up (BOOT) init
  val configured  = ClockDomain.current.withBootReset()(Reg(Bool()) init (False))
  val half_cnt    = Reg(UInt(31 bits))
  // Set until the first rising edge of the frame, the first low period of the
  // clock lasts START_DELAY cycles instead of half CLK_PERIOD
  val start_gap   = Reg(Bool())

  // Data sampling after the falling edge
  val sample_pend = Reg(Bool())
  val sample_cnt  = Reg(UInt(16 bits))
  val sample      = Reg(Bool())

  // BITS latched at the start of each frame
  val bits_lat = Reg(UInt(6 bits))

  val bit_cnt  = Reg(UInt(8 bits))
  val mode_sr  = Reg(Bits(6 bits))
  val dat_oe   = Reg(Bool())
  // natural range 0 to TCAL_TIMEOUT
  val tcal_cnt = Reg(UInt(log2Up(TCAL_TIMEOUT + 1) bits))
  val err_bit  = Reg(Bool())
  val posn_sr  = Reg(Bits(32 bits))
  val crc_rx   = Reg(Bits(5 bits))

  val crc_reset = Reg(Bool())
  val crc_bit   = Reg(Bool())
  val crc_strb  = Reg(Bool())
  val crc_calc  = Bits(5 bits)

  io.endat_sck_o    := sck
  io.endat_dat_o    := mode_sr(5)
  io.endat_dat_oe_o := dat_oe

  // Generate Internal EnDat Frame from system clock
  val frame_presc = prescaler()
  frame_presc.io.reset_i := io.reset_i
  frame_presc.io.PERIOD  := io.FRAME_PERIOD
  frame_pulse            := frame_presc.io.pulse_o

  //--------------------------------------------------------------------------
  // Serial clock, idles high and toggles every half CLK_PERIOD while running,
  // except for the first low period of a frame which lasts START_DELAY (t_ST)
  //--------------------------------------------------------------------------
  half_period := io.CLK_PERIOD(31 downto 1).asUInt

  sck_rise   := False
  sck_fall   := False
  configured := half_period.orR && io.BITS.orR
  when(io.reset_i || !run || !configured) {
    sck       := True
    half_cnt  := 0
    start_gap := True
  } elsewhen (start_gap && !sck) {
    when(half_cnt === U(START_DELAY - 1, 31 bits)) {
      half_cnt  := 0
      sck       := True
      sck_rise  := True
      start_gap := False
    } otherwise {
      half_cnt := half_cnt + 1
    }
  } elsewhen (half_cnt === half_period - 1) {
    half_cnt := 0
    sck      := !sck
    sck_fall := sck
    sck_rise := !sck
  } otherwise {
    half_cnt := half_cnt + 1
  }

  //--------------------------------------------------------------------------
  // Data sampling, DELAY_COMP+3 cycles after the falling edge of the clock
  //--------------------------------------------------------------------------
  sample := False
  when(io.reset_i || !run) {
    sample_pend := False
    sample_cnt  := 0
  } elsewhen (sck_fall) {
    sample_pend := True
    sample_cnt  := io.DELAY_COMP.asUInt
  } elsewhen (sample_pend) {
    when(sample_cnt === 0) {
      sample      := True
      sample_pend := False
    } otherwise {
      sample_cnt := sample_cnt - 1
    }
  }

  //--------------------------------------------------------------------------
  // Frame state machine
  //--------------------------------------------------------------------------
  when(io.reset_i) {
    state           := STATE_IDLE
    frame_pending   := False
    run             := False
    dat_oe          := False
    crc_reset       := False
    crc_strb        := False
    io.posn_valid_o := False
    io.posn_o       := 0
    io.link_up_o    := False
    io.health_o     := HEALTH_TIMEOUT
  } otherwise {
    crc_reset       := False
    crc_strb        := False
    crc_bit         := io.endat_dat_i
    io.posn_valid_o := False

    // A frame waits for the data line to go low at the end of the recovery
    // time, if it is still waiting at the next frame pulse the encoder is not
    // responding
    when(frame_pulse) {
      when(frame_pending) {
        io.link_up_o := False
        io.health_o  := HEALTH_TIMEOUT
      }
      frame_pending := True
    }

    switch(state) {
      is(STATE_IDLE) {
        run    := False
        dat_oe := False
        when(frame_pending && !io.endat_dat_i && configured) {
          frame_pending := False
          run           := True
          crc_reset     := True
          bit_cnt       := 0
          posn_sr       := 0
          bits_lat      := io.BITS.asUInt
          mode_sr       := MODE_COMMAND
          state         := STATE_LATCH
        }
      }

      // Two clock periods for the encoder to latch the position
      is(STATE_LATCH) {
        when(sck_rise) {
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 1) {
            bit_cnt := 0
            dat_oe  := True
            state   := STATE_MODE
          }
        }
      }

      // Mode command, MSB first, changed on each rising edge
      is(STATE_MODE) {
        when(sck_rise) {
          bit_cnt := bit_cnt + 1
          mode_sr := mode_sr(4 downto 0) ## False
          when(bit_cnt === 5) {
            bit_cnt  := 0
            dat_oe   := False
            tcal_cnt := 0
            state    := STATE_TURNAROUND1
          }
        }
      }

      is(STATE_TURNAROUND1) {
        when(sample) {
          state := STATE_TURNAROUND2
        }
      }

      // The master has released the data line, wait until the encoder holds
      // it low. The last mode bit may still be on the line and must not be
      // taken for the start bit.
      is(STATE_TURNAROUND2) {
        tcal_cnt := tcal_cnt + 1
        when(sample && !io.endat_dat_i) {
          state := STATE_TCAL
        } elsewhen (tcal_cnt === TCAL_TIMEOUT - 1) {
          run          := False
          io.link_up_o := False
          io.health_o  := HEALTH_TIMEOUT
          state        := STATE_IDLE
        }
      }

      // Encoder holds the data line low until the start bit
      is(STATE_TCAL) {
        tcal_cnt := tcal_cnt + 1
        when(sample && io.endat_dat_i) {
          state := STATE_ERRBIT
        } elsewhen (tcal_cnt === TCAL_TIMEOUT - 1) {
          run          := False
          io.link_up_o := False
          io.health_o  := HEALTH_TIMEOUT
          state        := STATE_IDLE
        }
      }

      // Error bit F1
      is(STATE_ERRBIT) {
        when(sample) {
          crc_strb := True
          err_bit  := io.endat_dat_i
          state    := STATE_POSN
        }
      }

      // Position, LSB first, only the 32 LSBs are kept
      is(STATE_POSN) {
        when(sample) {
          crc_strb := True
          when(bit_cnt < 32) {
            posn_sr(bit_cnt(4 downto 0)) := io.endat_dat_i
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
        when(sample) {
          crc_rx  := crc_rx(3 downto 0) ## io.endat_dat_i
          bit_cnt := bit_cnt + 1
          when(bit_cnt === 4) {
            run   := False
            state := STATE_RESULT
          }
        }
      }

      is(STATE_RESULT) {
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
  }

  val endat_crc_inst = endat_crc()
  endat_crc_inst.io.reset_i   := io.reset_i || crc_reset
  endat_crc_inst.io.bitval_i  := crc_bit
  endat_crc_inst.io.bitstrb_i := crc_strb
  crc_calc                    := endat_crc_inst.io.crc_o
}
