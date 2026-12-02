package PandA

import spinal.core._
import spinal.lib._
import PandADefines._
import PandADefines.OutencAddr._
import CtrlHelpers._

case class outenc_ctrl() extends PandAComponent {
  val io = new Bundle {
    val reset_i   = in Bool()
    val bit_bus_i = in Bits(BBUSW bits)
    val pos_bus_i = in(pos_bus_t())

    // Bus mux outputs
    val enable_from_bus = out Bool()
    val a_from_bus      = out Bool()
    val b_from_bus      = out Bool()
    val z_from_bus      = out Bool()
    val data_from_bus   = out Bool()
    val val_from_bus    = out Bits(32 bits)

    // Block Parameters
    val GENERATOR_ERROR      = out(Reg(Bits(32 bits)) init 0)
    val GENERATOR_ERROR_WSTB = out(Reg(Bool()) init False)
    val PROTOCOL             = out(Reg(Bits(32 bits)) init 0)
    val PROTOCOL_WSTB        = out(Reg(Bool()) init False)
    val ENCODING             = out(Reg(Bits(32 bits)) init 0)
    val ENCODING_WSTB        = out(Reg(Bool()) init False)
    val BITS                 = out(Reg(Bits(32 bits)) init 0)
    val BITS_WSTB            = out(Reg(Bool()) init False)
    val QPERIOD              = out(Reg(Bits(32 bits)) init 0)
    val QPERIOD_WSTB         = out(Reg(Bool()) init False)
    val HEALTH               = in Bits(32 bits)
    val DCARD_TYPE           = in Bits(32 bits)
    val QSTATE               = in Bits(32 bits)

    // Memory Bus Interface
    val read_strobe_i  = in Bool()
    val read_address_i = in Bits(BLK_AW bits)
    val read_data_o    = out(Reg(Bits(32 bits)) init 0)
    val read_ack_o     = out Bool()

    val write_strobe_i  = in Bool()
    val write_address_i = in Bits(BLK_AW bits)
    val write_data_i    = in Bits(32 bits)
    val write_ack_o     = out Bool()
  }

  val wr = WriteBus(io.write_strobe_i, io.write_address_i, io.write_data_i)

  // Internal mux registers
  val enableReg    = wr.reg(OUTENC_ENABLE_addr)
  val enableDlyReg = wr.reg(OUTENC_ENABLE_DLY_addr)
  val aReg         = wr.reg(OUTENC_A_addr)
  val aDlyReg      = wr.reg(OUTENC_A_DLY_addr)
  val bReg         = wr.reg(OUTENC_B_addr)
  val bDlyReg      = wr.reg(OUTENC_B_DLY_addr)
  val zReg         = wr.reg(OUTENC_Z_addr)
  val zDlyReg      = wr.reg(OUTENC_Z_DLY_addr)
  val dataReg      = wr.reg(OUTENC_DATA_addr)
  val dataDlyReg   = wr.reg(OUTENC_DATA_DLY_addr)
  val valReg       = wr.reg(OUTENC_VAL_addr)

  // Output parameter registers
  wr.write(OUTENC_GENERATOR_ERROR_addr, io.GENERATOR_ERROR, io.GENERATOR_ERROR_WSTB)
  wr.write(OUTENC_PROTOCOL_addr,        io.PROTOCOL,        io.PROTOCOL_WSTB)
  wr.write(OUTENC_ENCODING_addr,        io.ENCODING,        io.ENCODING_WSTB)
  wr.write(OUTENC_BITS_addr,            io.BITS,            io.BITS_WSTB)
  wr.write(OUTENC_QPERIOD_addr,         io.QPERIOD,         io.QPERIOD_WSTB)

  readMux(io.read_address_i, io.read_data_o,
    OUTENC_HEALTH_addr -> io.HEALTH, OUTENC_DCARD_TYPE_addr -> io.DCARD_TYPE, OUTENC_QSTATE_addr -> io.QSTATE)

  io.read_ack_o  := readAck(io.read_strobe_i)
  io.write_ack_o := True

  io.enable_from_bus := bitSel("bitmux_ENABLE", io.bit_bus_i, enableReg, enableDlyReg)
  io.a_from_bus      := bitSel("bitmux_A", io.bit_bus_i, aReg, aDlyReg)
  io.b_from_bus      := bitSel("bitmux_B", io.bit_bus_i, bReg, bDlyReg)
  io.z_from_bus      := bitSel("bitmux_Z", io.bit_bus_i, zReg, zDlyReg)
  io.data_from_bus   := bitSel("bitmux_DATA", io.bit_bus_i, dataReg, dataDlyReg)

  val posmux_VAL = posmux()
  posmux_VAL.io.pos_bus_i    := io.pos_bus_i
  posmux_VAL.io.posmux_sel_i := valReg
  io.val_from_bus            := posmux_VAL.io.posn_o
}
