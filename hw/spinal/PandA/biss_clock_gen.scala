package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/biss_clock_gen.vhd
//
// Same as ssi_clock_gen, but the bit counter only increments when
// enable_cnt_i is high. The FSM is shared (clock_gen_fsm in ssi_clock_gen.scala).

case class biss_clock_gen(DEAD_PERIOD: Int = 125 * 20) extends PandAComponent {
  val io = new Bundle {
    val reset_i       = in Bool()
    val N             = in Bits(8 bits)
    val CLK_PERIOD    = in Bits(32 bits)
    val start_i       = in Bool()
    val enable_cnt_i  = in Bool()
    val clock_pulse_o = out Bool()
    val active_o      = out Bool()
    val busy_o        = out Bool()
  }

  val fsm = new clock_gen_fsm(DEAD_PERIOD, io.reset_i, io.N, io.CLK_PERIOD, io.start_i, enableCnt = io.enable_cnt_i)
  io.clock_pulse_o := fsm.serial_clk
  io.active_o      := fsm.active
  io.busy_o        := fsm.busy
}
