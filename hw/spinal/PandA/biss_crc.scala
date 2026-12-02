package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/biss_crc.vhd
// 6-bit BiSS CRC (polynomial x^6 + x^1 + 1), output is inverted.
case class biss_crc() extends PandAComponent {
  val io = new Bundle {
    val reset_i   = in Bool()
    val bitval_i  = in Bool()
    val bitstrb_i = in Bool()
    val crc_o     = out Bits(6 bits)
  }

  val crc = Reg(Bits(6 bits))
  val inv = Bool()

  inv := io.bitval_i ^ crc(5)

  when(io.reset_i) {
    crc := B(0, 6 bits)
  } otherwise {
    when(io.bitstrb_i) {
      // CRC(5..2) <= CRC(4..1); CRC(1) <= CRC(0) xor inv; CRC(0) <= inv
      crc := crc(4 downto 1) ## (crc(0) ^ inv) ## inv
    }
  }

  io.crc_o := ~crc
}
