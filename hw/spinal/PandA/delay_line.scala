package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/delay_line.vhd
// Delay line with NO reset so that it can be mapped onto a Slice LUT (SRL).
case class delay_line(DW: Int = 32, TAPS: Int = 32) extends PandAComponent {
  val io = new Bundle {
    // Block input and output
    val data_i  = in Bits(DW bits)
    val data_o  = out Bits(DW bits)
    // Block registers
    val delay_i = in Bits(LOG2(TAPS) bits)
  }

  // The VHDL taps_line has a power-on value of zero and no reset. Use a
  // BOOT clock domain so 'init' becomes an initial value, not a reset.
  val noReset = new ClockingArea(ClockDomain.current.withBootReset()) {
    // taps_line(0) is the newest sample.
    val taps_line = Vec.fill(TAPS)(Reg(Bits(DW bits)) init (0))
    taps_line(0) := io.data_i
    for (i <- 1 until TAPS) {
      taps_line(i) := taps_line(i - 1)
    }

    // Output register
    val data = RegNext(taps_line(io.delay_i.asUInt))
  }

  io.data_o := noReset.data
}
