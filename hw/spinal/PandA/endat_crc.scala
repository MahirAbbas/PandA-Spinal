package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Serial EnDat CRC-5 generator.
// Polynomial x^5 + x^3 + x + 1, preset to all ones, the remainder is
// complemented. Covers the error bits and the position value, not the start
// bit. The received CRC is transmitted MSB first.
case class endat_crc() extends PandAComponent {
  val io = new Bundle {
    val reset_i   = in Bool()

    val bitval_i  = in Bool()
    val bitstrb_i = in Bool()
    val crc_o     = out Bits(5 bits)
  }

  // x^5 + x^3 + x + 1, the x^5 term is the feedback
  val c_POLY = B"5'b01011"

  val crc = Reg(Bits(5 bits))
  val inv = io.bitval_i ^ crc(4)

  when(io.reset_i) {
    crc.setAll()
  } elsewhen (io.bitstrb_i) {
    // VHDL: (crc(3 downto 0) & '0') xor (c_POLY and inv)
    crc := (crc(3 downto 0) ## False) ^ (c_POLY & (inv #* 5))
  }

  io.crc_o := ~crc
}
