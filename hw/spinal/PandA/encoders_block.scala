package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

case class encoders_block() extends PandAComponent {
  val io = new Bundle {
    // Reset
    val reset_i = in Bool()

    // Memory Bus Interface
    val OUTENC_read_strobe_i  = in Bool()
    val OUTENC_read_data_o    = out Bits(32 bits)
    val OUTENC_read_ack_o     = out Bool()

    val OUTENC_write_strobe_i = in Bool()
    val OUTENC_write_ack_o    = out Bool()

    val INENC_read_strobe_i  = in Bool()
    val INENC_read_data_o    = out Bits(32 bits)
    val INENC_read_ack_o     = out Bool()

    val INENC_write_strobe_i = in Bool()
    val INENC_write_ack_o    = out Bool()

    val read_address_i  = in Bits(BLK_AW bits)
    val write_address_i = in Bits(BLK_AW bits)
    val write_data_i    = in Bits(32 bits)

    // Encoder I/O Pads
    val INENC_A_o    = out Bool()
    val INENC_B_o    = out Bool()
    val INENC_Z_o    = out Bool()
    val INENC_DATA_o = out Bool()

    val OUTENC_PROTOCOL_o      = out Bits(32 bits)
    val OUTENC_PROTOCOL_WSTB_o = out Bool()
    val INENC_PROTOCOL_o       = out Bits(32 bits)
    val INENC_PROTOCOL_WSTB_o  = out Bool()

    val OUTENC_CONN_OUT_o = out Bool()
    val INENC_CONN_OUT_o  = out Bool()

    val clk_int_o = out Bool()

    val Am0_pad_io = inout(Analog(Bool()))
    val Bm0_pad_io = inout(Analog(Bool()))
    val Zm0_pad_io = inout(Analog(Bool()))
    val As0_pad_io = inout(Analog(Bool()))
    val Bs0_pad_io = inout(Analog(Bool()))
    val Zs0_pad_io = inout(Analog(Bool()))

    // Position Field interface
    val DCARD_MODE_i = in Bits(32 bits)
    val bit_bus_i    = in Bits(BBUSW bits)
    val pos_bus_i    = in(pos_bus_t())
    val posn_o       = out Bits(32 bits)
  }

  val outenc_ctrl_inst = outenc_ctrl()
  val inenc_ctrl_inst  = inenc_ctrl()
  val encoders_inst    = encoders()

  // Short aliases for the child io bundles (defs, so no new signals are created)
  private def oc  = outenc_ctrl_inst.io
  private def ic  = inenc_ctrl_inst.io
  private def enc = encoders_inst.io

  val DCARD_TYPE = B(0, 29 bits) ## io.DCARD_MODE_i(3 downto 1)

  io.INENC_PROTOCOL_o       := ic.PROTOCOL
  io.INENC_PROTOCOL_WSTB_o  := ic.PROTOCOL_WSTB
  io.OUTENC_PROTOCOL_o      := oc.PROTOCOL
  io.OUTENC_PROTOCOL_WSTB_o := oc.PROTOCOL_WSTB

  io.OUTENC_CONN_OUT_o := oc.enable_from_bus
  io.INENC_CONN_OUT_o  := enc.STATUS_o(0)

  val reset = io.reset_i || oc.PROTOCOL_WSTB || oc.BITS_WSTB || ic.PROTOCOL_WSTB ||
    oc.ENCODING_WSTB || ic.ENCODING_WSTB ||
    ic.CLK_PERIOD_WSTB || ic.FRAME_PERIOD_WSTB || ic.BITS_WSTB

  // Control System Interface
  oc.reset_i            := io.reset_i
  oc.bit_bus_i          := io.bit_bus_i
  oc.pos_bus_i          := io.pos_bus_i
  oc.read_strobe_i      := io.OUTENC_read_strobe_i
  oc.read_address_i     := io.read_address_i
  io.OUTENC_read_data_o := oc.read_data_o
  io.OUTENC_read_ack_o  := oc.read_ack_o
  oc.write_strobe_i     := io.OUTENC_write_strobe_i
  oc.write_address_i    := io.write_address_i
  oc.write_data_i       := io.write_data_i
  io.OUTENC_write_ack_o := oc.write_ack_o
  oc.DCARD_TYPE         := DCARD_TYPE
  oc.HEALTH             := enc.OUTENC_HEALTH_o
  oc.QSTATE             := enc.QSTATE_o

  ic.reset_i           := io.reset_i
  ic.bit_bus_i         := io.bit_bus_i
  ic.pos_bus_i         := io.pos_bus_i
  ic.read_strobe_i     := io.INENC_read_strobe_i
  ic.read_address_i    := io.read_address_i
  io.INENC_read_data_o := ic.read_data_o
  io.INENC_read_ack_o  := ic.read_ack_o
  ic.write_strobe_i    := io.INENC_write_strobe_i
  ic.write_address_i   := io.write_address_i
  ic.write_data_i      := io.write_data_i
  io.INENC_write_ack_o := ic.write_ack_o
  ic.HEALTH            := enc.INENC_HEALTH_o
  ic.HOMED             := enc.HOMED_o
  ic.DCARD_TYPE        := DCARD_TYPE

  // Core instantiation
  enc.reset_i           := reset
  enc.a_ext_i           := oc.a_from_bus
  enc.b_ext_i           := oc.b_from_bus
  enc.z_ext_i           := oc.z_from_bus
  enc.data_ext_i        := oc.data_from_bus
  enc.posn_i            := oc.val_from_bus
  enc.enable_i          := oc.enable_from_bus
  io.INENC_A_o          := enc.INENC_A_o
  io.INENC_B_o          := enc.INENC_B_o
  io.INENC_Z_o          := enc.INENC_Z_o
  io.INENC_DATA_o       := enc.INENC_DATA_o
  enc.clk_out_ext_i     := ic.clk_from_bus
  io.clk_int_o          := enc.clk_int_o
  enc.Am0_pad_io        <> io.Am0_pad_io
  enc.Bm0_pad_io        <> io.Bm0_pad_io
  enc.Zm0_pad_io        <> io.Zm0_pad_io
  enc.As0_pad_io        <> io.As0_pad_io
  enc.Bs0_pad_io        <> io.Bs0_pad_io
  enc.Zs0_pad_io        <> io.Zs0_pad_io
  enc.GENERATOR_ERROR_i := oc.GENERATOR_ERROR(0)
  enc.OUTENC_PROTOCOL_i := oc.PROTOCOL(2 downto 0)
  enc.OUTENC_ENCODING_i := oc.ENCODING(1 downto 0)
  enc.OUTENC_BITS_i     := oc.BITS(7 downto 0)
  enc.QPERIOD_i         := oc.QPERIOD
  enc.QPERIOD_WSTB_i    := oc.QPERIOD_WSTB
  enc.DCARD_MODE_i      := io.DCARD_MODE_i
  enc.INENC_PROTOCOL_i  := ic.PROTOCOL(2 downto 0)
  enc.INENC_ENCODING_i  := ic.ENCODING(1 downto 0)
  enc.CLK_SRC_i         := ic.CLK_SRC(0)
  enc.CLK_PERIOD_i      := ic.CLK_PERIOD
  enc.FRAME_PERIOD_i    := ic.FRAME_PERIOD
  enc.DELAY_COMP_i      := ic.DELAY_COMP(15 downto 0)
  enc.INENC_BITS_i      := ic.BITS(7 downto 0)
  enc.LSB_DISCARD_i     := ic.LSB_DISCARD(4 downto 0)
  enc.MSB_DISCARD_i     := ic.MSB_DISCARD(4 downto 0)
  enc.SETP_i            := ic.SETP
  enc.SETP_WSTB_i       := ic.SETP_WSTB
  enc.RST_ON_Z_i        := ic.RST_ON_Z
  io.posn_o             := enc.posn_o
}
