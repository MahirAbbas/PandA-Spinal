package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/prescaler_pos.vhd
// 32-bit prescaler with a combinational pulse output.
case class prescaler_pos() extends PandAComponent {
  val io = new Bundle {
    val reset_i = in Bool()
    val PERIOD  = in Bits(32 bits)
    val pulse_o = out Bool()
  }

  val c_zeros = U(0, 32 bits)

  val clk_cnt         = Reg(UInt(32 bits)) init (0)
  val period_rollover = UInt(32 bits)

  period_rollover := (io.PERIOD.asUInt < 1) ? c_zeros | (io.PERIOD.asUInt - 1)

  io.pulse_o := clk_cnt === period_rollover

  // Generate QENC clk defined by the prescaler
  when(io.reset_i) {
    clk_cnt := 0
  } otherwise {
    when(clk_cnt === period_rollover) {
      clk_cnt := 0
    } otherwise {
      clk_cnt := clk_cnt + 1
    }
  }
}
