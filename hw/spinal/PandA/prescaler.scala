package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/prescaler.vhd
// A simple 32-bit prescaler.
case class prescaler() extends PandAComponent {
  val io = new Bundle {
    val reset_i = in Bool()
    val PERIOD  = in Bits(32 bits)
    val pulse_o = out Bool()
  }

  val clk_cnt = Reg(UInt(32 bits)) init (0)
  val pulse   = Reg(Bool())

  // 32-bit up counter rolling over PERIOD
  when(io.reset_i) {
    pulse   := False
    clk_cnt := 0
  } otherwise {
    when(clk_cnt === io.PERIOD.asUInt - 1) {
      pulse   := True
      clk_cnt := 0
    } otherwise {
      pulse   := False
      clk_cnt := clk_cnt + 1
    }
  }

  io.pulse_o := pulse
}
