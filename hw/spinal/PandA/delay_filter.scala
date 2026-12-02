package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/delay_filter.vhd
// Three-clock-cycle delay filter with a JK flip-flop to reject noise.
case class delay_filter() extends PandAComponent {
  val io = new Bundle {
    val reset_i = in Bool()
    // Input and output
    val pulse_i = in Bool()
    val filt_o  = out Bool()
  }

  // Input shift register (not reset in VHDL; initial value "000").
  val pulse_buf = Reg(Bits(3 bits)) init (0)
  pulse_buf.addAttribute("async_reg", "TRUE")
  val filt = Reg(Bool()) init (False)

  pulse_buf := pulse_buf(1 downto 0) ## io.pulse_i

  // JK flip-flop inputs from 3-stage delay line
  val jk = Bits(2 bits)
  jk(1) := pulse_buf(2) && pulse_buf(1) && pulse_buf(0)    // J
  jk(0) := !(pulse_buf(2) || pulse_buf(1) || pulse_buf(0)) // K

  // JK flip-flop
  when(io.reset_i) {
    filt := False
  } otherwise {
    switch(jk) {
      is(B"2'b00") { filt := filt }
      is(B"2'b01") { filt := False }
      is(B"2'b10") { filt := True }
      is(B"2'b11") { filt := !filt }
    }
  }

  io.filt_o := filt
}
