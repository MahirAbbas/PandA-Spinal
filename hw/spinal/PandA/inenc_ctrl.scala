package PandA

import spinal.core._
import spinal.lib._
import PandADefines._
import PandADefines.InencAddr._

// Shared register-bank helpers for the *_ctrl blocks.
object CtrlHelpers {
  // Write port: a register latches write_data on an address hit; its WSTB is a registered one-cycle pulse.
  case class WriteBus(strobe: Bool, address: Bits, data: Bits) {
    def write(addr: Int, value: Bits, wstb: Bool = null): Unit = {
      val hit = strobe && address === B(addr, address.getWidth bits)
      when(hit)(value := data)
      if (wstb != null) wstb := hit
    }
    // Internal parameter register (no WSTB needed)
    def reg(addr: Int): Bits = { val r = Reg(Bits(32 bits)) init 0; write(addr, r); r }
  }

  // Registered read-data mux; unmapped addresses read as zero.
  def readMux(address: Bits, data: Bits, regs: (Int, Bits)*): Unit = switch(address) {
    regs.foreach { case (a, v) => is(B(a, address.getWidth bits))(data := v) }
    default(data := 0)
  }

  // read_ack is read_strobe delayed by RD_ADDR2ACK.
  def readAck(strobe: Bool): Bool = {
    val d = delay_line(DW = 1).setName("read_ack_delay")
    d.io.data_i  := strobe.asBits
    d.io.delay_i := RD_ADDR2ACK
    d.io.data_o(0)
  }

  // Bit bus multiplexer with delay.
  def bitSel(name: String, bus: Bits, sel: Bits, dly: Bits): Bool = {
    val m = bitmux().setName(name)
    m.io.bit_bus_i    := bus
    m.io.bitmux_sel_i := sel
    m.io.bit_dly_i    := dly
    m.io.bit_o
  }
}

import CtrlHelpers._

case class inenc_ctrl() extends PandAComponent {
  val io = new Bundle {
    val reset_i   = in Bool()
    val bit_bus_i = in Bits(BBUSW bits)
    val pos_bus_i = in(pos_bus_t())

    // Block Parameters
    val clk_from_bus      = out Bool()
    val PROTOCOL          = out(Reg(Bits(32 bits)) init 0)
    val PROTOCOL_WSTB     = out(Reg(Bool()) init False)
    val ENCODING          = out(Reg(Bits(32 bits)) init 0)
    val ENCODING_WSTB     = out(Reg(Bool()) init False)
    val CLK_SRC           = out(Reg(Bits(32 bits)) init 0)
    val CLK_SRC_WSTB      = out(Reg(Bool()) init False)
    val CLK_PERIOD        = out(Reg(Bits(32 bits)) init 0)
    val CLK_PERIOD_WSTB   = out(Reg(Bool()) init False)
    val FRAME_PERIOD      = out(Reg(Bits(32 bits)) init 0)
    val FRAME_PERIOD_WSTB = out(Reg(Bool()) init False)
    val DELAY_COMP        = out(Reg(Bits(32 bits)) init 0)
    val DELAY_COMP_WSTB   = out(Reg(Bool()) init False)
    val BITS              = out(Reg(Bits(32 bits)) init 0)
    val BITS_WSTB         = out(Reg(Bool()) init False)
    val LSB_DISCARD       = out(Reg(Bits(32 bits)) init 0)
    val LSB_DISCARD_WSTB  = out(Reg(Bool()) init False)
    val MSB_DISCARD       = out(Reg(Bits(32 bits)) init 0)
    val MSB_DISCARD_WSTB  = out(Reg(Bool()) init False)
    val SETP              = out(Reg(Bits(32 bits)) init 0)
    val SETP_WSTB         = out(Reg(Bool()) init False)
    val RST_ON_Z          = out(Reg(Bits(32 bits)) init 0)
    val RST_ON_Z_WSTB     = out(Reg(Bool()) init False)
    val HOMED             = in Bits(32 bits)
    val HEALTH            = in Bits(32 bits)
    val DCARD_TYPE        = in Bits(32 bits)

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

  // Internal bit_mux registers
  val clkReg    = wr.reg(INENC_CLK_addr)
  val clkDlyReg = wr.reg(INENC_CLK_DLY_addr)

  // Output parameter registers
  wr.write(INENC_PROTOCOL_addr,     io.PROTOCOL,     io.PROTOCOL_WSTB)
  wr.write(INENC_ENCODING_addr,     io.ENCODING,     io.ENCODING_WSTB)
  wr.write(INENC_CLK_SRC_addr,      io.CLK_SRC,      io.CLK_SRC_WSTB)
  wr.write(INENC_CLK_PERIOD_addr,   io.CLK_PERIOD,   io.CLK_PERIOD_WSTB)
  wr.write(INENC_FRAME_PERIOD_addr, io.FRAME_PERIOD, io.FRAME_PERIOD_WSTB)
  wr.write(INENC_DELAY_COMP_addr,   io.DELAY_COMP,   io.DELAY_COMP_WSTB)
  wr.write(INENC_BITS_addr,         io.BITS,         io.BITS_WSTB)
  wr.write(INENC_LSB_DISCARD_addr,  io.LSB_DISCARD,  io.LSB_DISCARD_WSTB)
  wr.write(INENC_MSB_DISCARD_addr,  io.MSB_DISCARD,  io.MSB_DISCARD_WSTB)
  wr.write(INENC_SETP_addr,         io.SETP,         io.SETP_WSTB)
  wr.write(INENC_RST_ON_Z_addr,     io.RST_ON_Z,     io.RST_ON_Z_WSTB)

  readMux(io.read_address_i, io.read_data_o,
    INENC_HOMED_addr -> io.HOMED, INENC_HEALTH_addr -> io.HEALTH, INENC_DCARD_TYPE_addr -> io.DCARD_TYPE)

  io.read_ack_o   := readAck(io.read_strobe_i)
  io.write_ack_o  := True
  io.clk_from_bus := bitSel("bitmux_CLK", io.bit_bus_i, clkReg, clkDlyReg)
}
