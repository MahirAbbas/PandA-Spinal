package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/ssi_clock_gen.vhd
//
// Generate N clock pulses with CLK_PERIOD and DEAD_PERIOD at the end of the
// clock train. Active flag starts with the first rising-edge of the clock.
// Busy flag is high in every state except WAIT_START.

object ssi_clock_gen_fsm_state_t extends SpinalEnum {
  val WAIT_START, SYNC_TO_CLK, GEN_MCLK, DEADTIME = newElement()
}

// Clock generation FSM shared by ssi_clock_gen and biss_clock_gen. The bit
// counter only increments when enableCnt is high (True for ssi_clock_gen).
class clock_gen_fsm(DEAD_PERIOD: Int, reset_i: Bool, N: Bits, CLK_PERIOD: Bits, start_i: Bool, enableCnt: Bool)
    extends Area {
  import ssi_clock_gen_fsm_state_t._

  // natural range 0 to DEAD_PERIOD
  private val deadWidth = log2Up(DEAD_PERIOD + 1)

  val fsm_state     = Reg(ssi_clock_gen_fsm_state_t())
  val serial_clk    = Reg(Bool())
  val clock_counter = Reg(UInt(8 bits)) // natural range 0 to 2**N'length-1
  val dead_counter  = Reg(UInt(deadWidth bits))
  val active        = Reg(Bool())

  // Generate Internal SSI Clock (@2x freq) from system clock
  val serial_clk_presc = prescaler()
  serial_clk_presc.io.reset_i := reset_i
  serial_clk_presc.io.PERIOD  := B"1'b0" ## CLK_PERIOD(31 downto 1)
  val serial_clk_2x = serial_clk_presc.io.pulse_o

  // SSI Clock Generator FSM
  when(reset_i) {
    serial_clk    := True
    clock_counter := 0
    dead_counter  := 0
    active        := False
    fsm_state     := WAIT_START
  } otherwise {
    switch(fsm_state) {
      // Wait for SSI frame trigger
      is(WAIT_START) {
        serial_clk    := True
        clock_counter := 0
        dead_counter  := 0
        when(start_i) { fsm_state := SYNC_TO_CLK }
      }
      // Sync to next internal SSI clock
      is(SYNC_TO_CLK) {
        when(serial_clk_2x) {
          fsm_state  := GEN_MCLK
          serial_clk := False
        }
      }
      // Generate N clock pulses.
      // Active flag is asserted with the first-rising edge of the serial clock.
      is(GEN_MCLK) {
        when(serial_clk_2x) {
          active     := True
          serial_clk := !serial_clk
        }
        // Keep track of number of BITS received
        when(serial_clk_2x && !serial_clk) {
          when(enableCnt) { clock_counter := clock_counter + 1 }
          when(clock_counter === N.asUInt) {
            fsm_state := DEADTIME
            active    := False
          }
        }
      }
      // Wait for DEADTIME
      is(DEADTIME) {
        dead_counter := dead_counter + 1
        when(dead_counter === U(DEAD_PERIOD - 1, deadWidth bits)) { fsm_state := WAIT_START }
      }
    }
  }

  // Serial interface busy
  val busy = !(fsm_state === WAIT_START)
}

case class ssi_clock_gen(DEAD_PERIOD: Int = 125 * 20) extends PandAComponent {
  val io = new Bundle {
    val reset_i       = in Bool()
    val N             = in Bits(8 bits)
    val CLK_PERIOD    = in Bits(32 bits)
    val start_i       = in Bool()
    val clock_pulse_o = out Bool()
    val active_o      = out Bool()
    val busy_o        = out Bool()
  }

  val fsm = new clock_gen_fsm(DEAD_PERIOD, io.reset_i, io.N, io.CLK_PERIOD, io.start_i, enableCnt = True)
  io.clock_pulse_o := fsm.serial_clk
  io.active_o      := fsm.active
  io.busy_o        := fsm.busy
}
