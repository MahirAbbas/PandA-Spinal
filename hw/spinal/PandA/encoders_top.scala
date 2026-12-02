package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

case class encoders_top(ENC_NUM: Int = 4) extends PandAComponent {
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

    val read_address_i  = in Bits(PAGE_AW bits)
    val write_address_i = in Bits(PAGE_AW bits)
    val write_data_i    = in Bits(32 bits)

    // Encoder I/O Pads
    val OUTENC_CONN_OUT_o = out Bits(ENC_NUM bits)
    val INENC_CONN_OUT_o  = out Bits(ENC_NUM bits)

    val Am0_pad_io = inout(Analog(Bits(ENC_NUM bits)))
    val Bm0_pad_io = inout(Analog(Bits(ENC_NUM bits)))
    val Zm0_pad_io = inout(Analog(Bits(ENC_NUM bits)))
    val As0_pad_io = inout(Analog(Bits(ENC_NUM bits)))
    val Bs0_pad_io = inout(Analog(Bits(ENC_NUM bits)))
    val Zs0_pad_io = inout(Analog(Bits(ENC_NUM bits)))

    // Signals passed to internal bus
    val clk_int_o    = out Bits(ENC_NUM bits)
    val inenc_a_o    = out Bits(ENC_NUM bits)
    val inenc_b_o    = out Bits(ENC_NUM bits)
    val inenc_z_o    = out Bits(ENC_NUM bits)
    val inenc_data_o = out Bits(ENC_NUM bits)

    // Block Input and Outputs
    val bit_bus_i    = in Bits(BBUSW bits)
    val pos_bus_i    = in(pos_bus_t())
    val DCARD_MODE_i = in(std32_array(ENC_NUM))
    val posn_o       = out(std32_array(ENC_NUM))

    val OUTENC_PROTOCOL_o      = out(std32_array(ENC_NUM))
    val OUTENC_PROTOCOL_WSTB_o = out Bits(ENC_NUM bits)
    val INENC_PROTOCOL_o       = out(std32_array(ENC_NUM))
    val INENC_PROTOCOL_WSTB_o  = out Bits(ENC_NUM bits)
  }

  // Per-instance collectors for the AXI Lite acknowledgements and read data
  val OUTENC_read_ack, OUTENC_write_ack, INENC_read_ack, INENC_write_ack = Bits(ENC_NUM bits)
  val OUTENC_read_data, INENC_read_data = Vec(Bits(32 bits), ENC_NUM)

  // Acknowledgement to AXI Lite interface
  io.OUTENC_write_ack_o := OUTENC_write_ack.orR
  io.OUTENC_read_ack_o  := OUTENC_read_ack.orR
  io.INENC_write_ack_o  := INENC_write_ack.orR
  io.INENC_read_ack_o   := INENC_read_ack.orR

  // Multiplex read data out from multiple instantiations
  val readIdx = io.read_address_i(PAGE_AW - 1 downto BLK_AW).asUInt.resized
  io.OUTENC_read_data_o := OUTENC_read_data(readIdx)
  io.INENC_read_data_o  := INENC_read_data(readIdx)

  for (i <- 0 until ENC_NUM) {
    val rdHit = compute_block_strobe(io.read_address_i, i)
    val wrHit = compute_block_strobe(io.write_address_i, i)

    val encoders_block_inst = encoders_block()
    encoders_block_inst.io.reset_i               := io.reset_i
    encoders_block_inst.io.OUTENC_read_strobe_i  := rdHit && io.OUTENC_read_strobe_i
    OUTENC_read_data(i)                          := encoders_block_inst.io.OUTENC_read_data_o
    OUTENC_read_ack(i)                           := encoders_block_inst.io.OUTENC_read_ack_o
    encoders_block_inst.io.OUTENC_write_strobe_i := wrHit && io.OUTENC_write_strobe_i
    OUTENC_write_ack(i)                          := encoders_block_inst.io.OUTENC_write_ack_o
    encoders_block_inst.io.INENC_read_strobe_i   := rdHit && io.INENC_read_strobe_i
    INENC_read_data(i)                           := encoders_block_inst.io.INENC_read_data_o
    INENC_read_ack(i)                            := encoders_block_inst.io.INENC_read_ack_o
    encoders_block_inst.io.INENC_write_strobe_i  := wrHit && io.INENC_write_strobe_i
    INENC_write_ack(i)                           := encoders_block_inst.io.INENC_write_ack_o
    encoders_block_inst.io.read_address_i        := io.read_address_i(BLK_AW - 1 downto 0)
    encoders_block_inst.io.write_address_i       := io.write_address_i(BLK_AW - 1 downto 0)
    encoders_block_inst.io.write_data_i          := io.write_data_i
    io.OUTENC_CONN_OUT_o(i)                      := encoders_block_inst.io.OUTENC_CONN_OUT_o
    io.INENC_CONN_OUT_o(i)                       := encoders_block_inst.io.INENC_CONN_OUT_o
    io.clk_int_o(i)                              := encoders_block_inst.io.clk_int_o
    io.inenc_a_o(i)                              := encoders_block_inst.io.INENC_A_o
    io.inenc_b_o(i)                              := encoders_block_inst.io.INENC_B_o
    io.inenc_z_o(i)                              := encoders_block_inst.io.INENC_Z_o
    io.inenc_data_o(i)                           := encoders_block_inst.io.INENC_DATA_o
    io.OUTENC_PROTOCOL_o(i)                      := encoders_block_inst.io.OUTENC_PROTOCOL_o
    io.OUTENC_PROTOCOL_WSTB_o(i)                 := encoders_block_inst.io.OUTENC_PROTOCOL_WSTB_o
    io.INENC_PROTOCOL_o(i)                       := encoders_block_inst.io.INENC_PROTOCOL_o
    io.INENC_PROTOCOL_WSTB_o(i)                  := encoders_block_inst.io.INENC_PROTOCOL_WSTB_o
    encoders_block_inst.io.Am0_pad_io            <> io.Am0_pad_io(i)
    encoders_block_inst.io.Bm0_pad_io            <> io.Bm0_pad_io(i)
    encoders_block_inst.io.Zm0_pad_io            <> io.Zm0_pad_io(i)
    encoders_block_inst.io.As0_pad_io            <> io.As0_pad_io(i)
    encoders_block_inst.io.Bs0_pad_io            <> io.Bs0_pad_io(i)
    encoders_block_inst.io.Zs0_pad_io            <> io.Zs0_pad_io(i)
    encoders_block_inst.io.DCARD_MODE_i          := io.DCARD_MODE_i(i)
    encoders_block_inst.io.bit_bus_i             := io.bit_bus_i
    encoders_block_inst.io.pos_bus_i             := io.pos_bus_i
    io.posn_o(i)                                 := encoders_block_inst.io.posn_o
  }
}

object EncodersVerilog extends App {
  Config.spinal.generateVerilog(encoders())
}

object EncodersVhdl extends App {
  Config.spinal.generateVhdl(encoders())
}

object EncodersTopVerilog extends App {
  Config.spinal.generateVerilog(encoders_top(ENC_NUM = 4))
}

object EncodersTopVhdl extends App {
  VhdlDropIn.generateVhdl(encoders_top(ENC_NUM = 4))
}
