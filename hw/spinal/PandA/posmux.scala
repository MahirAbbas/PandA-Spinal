package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/posmux.vhd
// Position bus multiplexer (registered).
case class posmux() extends PandAComponent {
  val io = new Bundle {
    // Block input and output
    val pos_bus_i    = in(pos_bus_t())
    val posn_o       = out Bits(32 bits)
    // Block parameters
    val posmux_sel_i = in Bits(32 bits)
  }

  // VHDL port default ':= (others => '0')' becomes the register init value.
  val posn = Reg(Bits(32 bits)) init (0)

  // Select position field from the position array, or zero
  posn := Mux(io.posmux_sel_i(PBUSBW), B(0, 32 bits),
    PFIELD(io.pos_bus_i, io.posmux_sel_i(PBUSBW - 1 downto 0)))

  io.posn_o := posn
}
