package PandA

import spinal.core._

case class VhdlExternalArray(pkg: String, vhdlType: String) extends SpinalTag

abstract class PandAComponent(clkName: String = "clk_i") extends Component {
  noIoPrefix()
  addPrePopTask(() => {
    if (parent == null) {
      clockDomain.clock.setName(clkName)
    }
  })
}

object PandADefines {
  // From support.vhd
  def c_UNSIGNED_BINARY_ENCODING: Bits = B"2'b00"
  def c_UNSIGNED_GRAY_ENCODING: Bits   = B"2'b01"
  def c_SIGNED_BINARY_ENCODING: Bits   = B"2'b10"
  def c_SIGNED_GRAY_ENCODING: Bits     = B"2'b11"

  def TO_SVECTOR(arg: Int, size: Int): Bits = B(arg, size bits)

  def LOG2(arg: Int): Int = {
    var t = arg
    var n = 0
    while (t > 0) {
      t = t / 2
      n = n + 1
    }
    n - 1
  }

  // From top_defines.vhd / top_defines_gen.vhd
  val PAGE_NUM: Int = 5
  val PAGE_AW: Int  = 10
  val BLK_AW: Int   = 6
  val BLK_NUM: Int  = PAGE_AW - BLK_AW

  def RD_ADDR2ACK: Bits = B"5'b00010"

  val BBUSW: Int  = 128
  val BBUSBW: Int = 7
  val PBUSW: Int  = 32
  val PBUSBW: Int = 5
  val EBUSW: Int  = 12

  def DCARD_MONITOR: Bits = B"3'b011"

  // Quadrature states shared by qencoder and qdecoder
  def QUAD_STATE_0: Bits = B"2'b00"
  def QUAD_STATE_1: Bits = B"2'b01"
  def QUAD_STATE_2: Bits = B"2'b11"
  def QUAD_STATE_3: Bits = B"2'b10"

  def std32_array(n: Int): Vec[Bits] =
    Vec(Bits(32 bits), n).addTag(VhdlExternalArray("work.top_defines", s"std32_array(${n - 1} downto 0)"))

  def pos_bus_t(): Vec[Bits] =
    Vec(Bits(32 bits), PBUSW).addTag(VhdlExternalArray("work.top_defines", "pos_bus_t"))

  def SBIT(sbus: Bits, sel: Bits): Bool = sbus(sel.asUInt)

  def PFIELD(pbus: Vec[Bits], sel: Bits): Bits = pbus(sel.asUInt)

  def compute_block_strobe(addr: Bits, index: Int): Bool = {
    addr(PAGE_AW - 1 downto BLK_AW) === B(index, PAGE_AW - BLK_AW bits)
  }

  // Register address offsets for INENC (matching inenc.block.ini order)
  object InencAddr {
    val INENC_CLK_addr          = 0
    val INENC_CLK_DLY_addr      = 1
    val INENC_PROTOCOL_addr     = 2
    val INENC_ENCODING_addr     = 3
    val INENC_CLK_SRC_addr      = 4
    val INENC_CLK_PERIOD_addr   = 5
    val INENC_FRAME_PERIOD_addr = 6
    val INENC_DELAY_COMP_addr   = 7
    val INENC_BITS_addr         = 8
    val INENC_LSB_DISCARD_addr  = 9
    val INENC_MSB_DISCARD_addr  = 10
    val INENC_SETP_addr         = 11
    val INENC_RST_ON_Z_addr     = 12
    val INENC_HOMED_addr        = 13
    val INENC_HEALTH_addr       = 14
    val INENC_DCARD_TYPE_addr   = 15
  }

  // Register address offsets for OUTENC (matching outenc.block.ini order)
  object OutencAddr {
    val OUTENC_ENABLE_addr          = 0
    val OUTENC_ENABLE_DLY_addr      = 1
    val OUTENC_GENERATOR_ERROR_addr = 2
    val OUTENC_A_addr               = 3
    val OUTENC_A_DLY_addr           = 4
    val OUTENC_B_addr               = 5
    val OUTENC_B_DLY_addr           = 6
    val OUTENC_Z_addr               = 7
    val OUTENC_Z_DLY_addr           = 8
    val OUTENC_DATA_addr            = 9
    val OUTENC_DATA_DLY_addr        = 10
    val OUTENC_PROTOCOL_addr        = 11
    val OUTENC_ENCODING_addr        = 12
    val OUTENC_BITS_addr            = 13
    val OUTENC_QPERIOD_addr         = 14
    val OUTENC_VAL_addr             = 15
    val OUTENC_HEALTH_addr          = 16
    val OUTENC_DCARD_TYPE_addr      = 17
    val OUTENC_QSTATE_addr          = 18
  }
}
