package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/bitmux.vhd
// System bus multiplexer with delay line.
// DLY = 0 corresponds to 1 clock cycle delay providing a registered output.
case class bitmux() extends PandAComponent {
  val io = new Bundle {
    // Block input and output
    val bit_bus_i    = in Bits(BBUSW bits)
    val bit_o        = out Bool()
    // Block parameters
    val bitmux_sel_i = in Bits(32 bits)
    val bit_dly_i    = in Bits(32 bits)
  }

  // Select bit on the system bus, or the constant in bit 0
  val bit_in = Mux(io.bitmux_sel_i(BBUSBW), io.bitmux_sel_i(0),
    SBIT(io.bit_bus_i, io.bitmux_sel_i(BBUSBW - 1 downto 0))).asBits

  // Feed selected bit through the delay line
  val delay_line_inst = delay_line(DW = 1)
  delay_line_inst.io.data_i  := bit_in
  delay_line_inst.io.delay_i := io.bit_dly_i(4 downto 0)

  io.bit_o := delay_line_inst.io.data_o(0)
}
