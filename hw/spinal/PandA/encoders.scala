package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

case class encoders() extends PandAComponent {
  val io = new Bundle {
    // Reset
    val reset_i = in Bool()

    // Encoder inputs from Bitbus
    val a_ext_i    = in Bool()
    val b_ext_i    = in Bool()
    val z_ext_i    = in Bool()
    val data_ext_i = in Bool()
    val posn_i     = in Bits(32 bits)
    val enable_i   = in Bool()

    // Encoder I/O Pads
    val INENC_A_o    = out Bool()
    val INENC_B_o    = out Bool()
    val INENC_Z_o    = out Bool()
    val INENC_DATA_o = out Bool()

    val clk_out_ext_i = in Bool()
    val clk_int_o     = out Bool()

    val Am0_pad_io = inout(Analog(Bool()))
    val Bm0_pad_io = inout(Analog(Bool()))
    val Zm0_pad_io = inout(Analog(Bool()))
    val As0_pad_io = inout(Analog(Bool()))
    val Bs0_pad_io = inout(Analog(Bool()))
    val Zs0_pad_io = inout(Analog(Bool()))

    // Block parameters
    val GENERATOR_ERROR_i = in Bool()
    val OUTENC_PROTOCOL_i = in Bits(3 bits)
    val OUTENC_ENCODING_i = in Bits(2 bits)
    val OUTENC_BITS_i     = in Bits(8 bits)
    val QPERIOD_i         = in Bits(32 bits)
    val QPERIOD_WSTB_i    = in Bool()
    val OUTENC_HEALTH_o   = out(Reg(Bits(32 bits)) init 0)
    val QSTATE_o          = out Bits(32 bits)

    val DCARD_MODE_i     = in Bits(32 bits)
    val INENC_PROTOCOL_i = in Bits(3 bits)
    val INENC_ENCODING_i = in Bits(2 bits)
    val CLK_SRC_i        = in Bool()
    val CLK_PERIOD_i     = in Bits(32 bits)
    val FRAME_PERIOD_i   = in Bits(32 bits)
    val DELAY_COMP_i     = in Bits(16 bits)
    val INENC_BITS_i     = in Bits(8 bits)
    val LSB_DISCARD_i    = in Bits(5 bits)
    val MSB_DISCARD_i    = in Bits(5 bits)
    val SETP_i           = in Bits(32 bits)
    val SETP_WSTB_i      = in Bool()
    val RST_ON_Z_i       = in Bits(32 bits)
    val STATUS_o         = out(Reg(Bits(32 bits)) init 0)
    val INENC_HEALTH_o   = out(Reg(Bits(32 bits)) init 0)
    val HOMED_o          = out(Reg(Bits(32 bits)) init 0)

    // Block Outputs
    val posn_o = out(Reg(Bits(32 bits)) init 0)
  }

  // Protocol codes
  val c_ABZ_PASSTHROUGH  = B"3'b100"
  val c_DATA_PASSTHROUGH = B"3'b101"
  val c_BISS             = B"3'b010"
  val c_enDat            = B"3'b011"

  // Registered IOBUF; returns the pad input (ipad)
  private def iobuf(name: String, pad: Bool, opad: Bool, t: Bool): Bool = {
    val b = iobuf_registered().setName(name)
    b.io.I := opad
    b.io.T := t
    b.io.IO <> pad
    b.io.O
  }

  private def delayFilt(name: String, pulse: Bool): Bool = {
    val f = delay_filter().setName(name)
    f.io.reset_i := io.reset_i
    f.io.pulse_i := pulse
    f.io.filt_o
  }

  // Filtered pad inputs (driven by the delay filters below)
  val A_IN, B_IN, Z_IN, DATA_IN, SDAT_IN, CLK_IN = Bool()

  val posn          = Reg(Bits(32 bits)) init 0
  val bits_not_used = Reg(UInt(5 bits)) init 0
  val inenc_ctrl    = Reg(Bits(3 bits)) init B"3'b111"
  val outenc_ctrl   = Reg(Bits(3 bits)) init B"3'b000"

  // Unused Nets
  val inenc_dir  = CombInit(True)
  val outenc_dir = CombInit(False)

  val monitor_card    = io.DCARD_MODE_i(3 downto 1) === DCARD_MONITOR
  val OUTENC_PROTOCOL = Mux(monitor_card, io.INENC_PROTOCOL_i, io.OUTENC_PROTOCOL_i)

  // --------------------------- OUTENC ----------------------------------------

  // INCREMENTAL OUT
  val qenc_inst = qenc()
  qenc_inst.io.reset_i      := io.reset_i
  qenc_inst.io.QPERIOD      := io.QPERIOD_i
  qenc_inst.io.QPERIOD_WSTB := io.QPERIOD_WSTB_i
  io.QSTATE_o               := qenc_inst.io.QSTATE
  qenc_inst.io.enable_i     := io.enable_i
  qenc_inst.io.posn_i       := io.posn_i

  // SSI SLAVE
  val ssi_slave_inst = ssi_slave()
  ssi_slave_inst.io.reset_i   := io.reset_i
  ssi_slave_inst.io.ENCODING  := io.OUTENC_ENCODING_i
  ssi_slave_inst.io.BITS      := io.OUTENC_BITS_i
  ssi_slave_inst.io.posn_i    := io.posn_i
  ssi_slave_inst.io.ssi_sck_i := CLK_IN

  // BISS SLAVE
  val biss_slave_inst = biss_slave()
  biss_slave_inst.io.reset_i         := io.reset_i
  biss_slave_inst.io.ENCODING        := io.OUTENC_ENCODING_i
  biss_slave_inst.io.BITS            := io.OUTENC_BITS_i
  biss_slave_inst.io.enable_i        := io.enable_i
  biss_slave_inst.io.GENERATOR_ERROR := io.GENERATOR_ERROR_i
  biss_slave_inst.io.posn_i          := io.posn_i
  biss_slave_inst.io.biss_sck_i      := CLK_IN

  // ENDAT SLAVE
  val endat_slave_inst = endat_slave()
  endat_slave_inst.io.reset_i         := io.reset_i
  endat_slave_inst.io.BITS            := io.OUTENC_BITS_i(5 downto 0)
  endat_slave_inst.io.GENERATOR_ERROR := io.GENERATOR_ERROR_i
  endat_slave_inst.io.posn_i          := io.posn_i
  endat_slave_inst.io.endat_sck_i     := CLK_IN
  endat_slave_inst.io.endat_dat_i     := SDAT_IN

  // EnDat half-duplex data line output enable
  val endat_slave_oe = Mux(OUTENC_PROTOCOL === c_enDat && !monitor_card, endat_slave_inst.io.endat_dat_oe_o, False)

  val A_OUT = Mux(OUTENC_PROTOCOL === c_ABZ_PASSTHROUGH, io.a_ext_i, qenc_inst.io.a_o)
  val B_OUT = Mux(OUTENC_PROTOCOL === c_ABZ_PASSTHROUGH, io.b_ext_i, qenc_inst.io.b_o)
  val Z_OUT = Mux(OUTENC_PROTOCOL === c_ABZ_PASSTHROUGH, io.z_ext_i, False)
  val DATA_OUT = Mux(
    OUTENC_PROTOCOL === c_DATA_PASSTHROUGH,
    io.data_ext_i,
    Mux(
      OUTENC_PROTOCOL === c_BISS,
      biss_slave_inst.io.biss_dat_o,
      Mux(OUTENC_PROTOCOL === c_enDat, endat_slave_inst.io.endat_dat_o, ssi_slave_inst.io.ssi_dat_o)
    )
  )

  // OUTENC HEALTH readback multiplexer
  when(monitor_card) {
    io.OUTENC_HEALTH_o := TO_SVECTOR(3, 32)
  }.elsewhen(io.DCARD_MODE_i(18 downto 16) =/= OUTENC_PROTOCOL) {
    io.OUTENC_HEALTH_o := TO_SVECTOR(4, 32)
  }.otherwise {
    switch(OUTENC_PROTOCOL) {
      is(c_BISS)(io.OUTENC_HEALTH_o := biss_slave_inst.io.health_o)
      is(c_enDat)(io.OUTENC_HEALTH_o := endat_slave_inst.io.health_o)
      default(io.OUTENC_HEALTH_o := 0)
    }
  }

  // --------------------------- INENC -----------------------------------------

  // ps_select: discard unused bits, MSB/LSB discard, and sign-extend
  bits_not_used := U(31, 5 bits) - (io.INENC_BITS_i(4 downto 0).asUInt - 1)
  val topIdx  = U(31, 5 bits) - bits_not_used - io.MSB_DISCARD_i.asUInt - io.LSB_DISCARD_i.asUInt
  val signIdx = U(31, 5 bits) - (bits_not_used + io.MSB_DISCARD_i.asUInt)
  val isUnsigned =
    (io.INENC_ENCODING_i === c_UNSIGNED_BINARY_ENCODING) ||
      (io.INENC_ENCODING_i === c_UNSIGNED_GRAY_ENCODING)

  for (i <- 31 downto 0) {
    when(U(i, 5 bits) > topIdx) {
      io.posn_o(i) := Mux(isUnsigned, False, posn(signIdx))
    }.otherwise {
      io.posn_o(i) := posn(U(i, 5 bits) + io.LSB_DISCARD_i.asUInt)
    }
  }

  // Incremental Encoder
  val linkup_incr = !io.DCARD_MODE_i(0)
  val qdec_inst   = qdec()
  qdec_inst.io.LINKUP_INCR := B(0, 31 bits) ## linkup_incr
  qdec_inst.io.a_i         := A_IN
  qdec_inst.io.b_i         := B_IN
  qdec_inst.io.z_i         := Z_IN
  qdec_inst.io.SETP        := io.SETP_i
  qdec_inst.io.SETP_WSTB   := io.SETP_WSTB_i
  qdec_inst.io.RST_ON_Z    := io.RST_ON_Z_i

  // SSI Master
  val ssi_master_inst = ssi_master()
  ssi_master_inst.io.reset_i      := io.reset_i
  ssi_master_inst.io.ENCODING     := io.INENC_ENCODING_i
  ssi_master_inst.io.BITS         := io.INENC_BITS_i
  ssi_master_inst.io.CLK_PERIOD   := io.CLK_PERIOD_i
  ssi_master_inst.io.FRAME_PERIOD := io.FRAME_PERIOD_i
  ssi_master_inst.io.ssi_dat_i    := DATA_IN

  // SSI Sniffer
  val ssi_sniffer_inst = ssi_sniffer()
  ssi_sniffer_inst.io.reset_i   := io.reset_i
  ssi_sniffer_inst.io.ENCODING  := io.INENC_ENCODING_i
  ssi_sniffer_inst.io.BITS      := io.INENC_BITS_i
  ssi_sniffer_inst.io.ssi_sck_i := CLK_IN
  ssi_sniffer_inst.io.ssi_dat_i := DATA_IN

  // SSI Error Detect
  val ssi_err_det_inst = ssi_error_detect()
  ssi_err_det_inst.io.serial_dat_i := DATA_IN
  ssi_err_det_inst.io.ssi_frame_i  := Mux(monitor_card, ssi_sniffer_inst.io.ssi_frame_o, ssi_master_inst.io.ssi_frame_o)
  val linkup_ssi = ssi_err_det_inst.io.link_up_o

  // BiSS Master
  val biss_master_inst = biss_master()
  biss_master_inst.io.reset_i      := io.reset_i
  biss_master_inst.io.ENCODING     := io.INENC_ENCODING_i
  biss_master_inst.io.BITS         := io.INENC_BITS_i
  biss_master_inst.io.CLK_PERIOD   := io.CLK_PERIOD_i
  biss_master_inst.io.FRAME_PERIOD := io.FRAME_PERIOD_i
  biss_master_inst.io.biss_dat_i   := DATA_IN

  // BiSS Sniffer
  val biss_sniffer_inst = biss_sniffer()
  biss_sniffer_inst.io.reset_i   := io.reset_i
  biss_sniffer_inst.io.ENCODING  := io.INENC_ENCODING_i
  biss_sniffer_inst.io.BITS      := io.INENC_BITS_i
  biss_sniffer_inst.io.ssi_sck_i := CLK_IN
  biss_sniffer_inst.io.ssi_dat_i := DATA_IN

  // EnDat Master
  val endat_master_inst = endat_master(F1_IGNORED = true)
  endat_master_inst.io.reset_i      := io.reset_i
  endat_master_inst.io.BITS         := io.INENC_BITS_i(5 downto 0)
  endat_master_inst.io.CLK_PERIOD   := io.CLK_PERIOD_i
  endat_master_inst.io.FRAME_PERIOD := io.FRAME_PERIOD_i
  endat_master_inst.io.DELAY_COMP   := io.DELAY_COMP_i
  endat_master_inst.io.endat_dat_i  := DATA_IN

  // EnDat Sniffer
  val endat_sniffer_inst = endat_sniffer(F1_IGNORED = true)
  endat_sniffer_inst.io.reset_i     := io.reset_i
  endat_sniffer_inst.io.BITS        := io.INENC_BITS_i(5 downto 0)
  endat_sniffer_inst.io.endat_sck_i := CLK_IN
  endat_sniffer_inst.io.endat_dat_i := DATA_IN

  // EnDat half-duplex data line output enable
  val endat_master_oe = Mux(io.INENC_PROTOCOL_i === c_enDat && !monitor_card, endat_master_inst.io.endat_dat_oe_o, False)

  // Loopbacks
  val CLK_OUT = Mux(
    io.CLK_SRC_i,
    io.clk_out_ext_i,
    Mux(
      io.INENC_PROTOCOL_i === c_BISS,
      biss_master_inst.io.biss_sck_o,
      Mux(io.INENC_PROTOCOL_i === c_enDat, endat_master_inst.io.endat_sck_o, ssi_master_inst.io.ssi_sck_o)
    )
  )

  // Position Data and STATUS readback multiplexer
  when(io.DCARD_MODE_i(10 downto 8) =/= io.INENC_PROTOCOL_i) {
    io.INENC_HEALTH_o := TO_SVECTOR(6, 32)
  }.otherwise {
    switch(io.INENC_PROTOCOL_i) {
      is(B"3'b000") { // INC
        posn                           := qdec_inst.io.out_o
        io.STATUS_o(0)                 := linkup_incr
        io.INENC_HEALTH_o(0)           := !linkup_incr
        io.INENC_HEALTH_o(31 downto 1) := 0
        io.HOMED_o                     := qdec_inst.io.HOMED
      }
      is(B"3'b001") { // SSI & Loopback
        posn              := Mux(monitor_card, ssi_sniffer_inst.io.posn_o, ssi_master_inst.io.posn_o)
        io.HOMED_o        := TO_SVECTOR(1, 32)
        io.STATUS_o(0)    := linkup_ssi
        io.INENC_HEALTH_o := Mux(linkup_ssi, B(0, 32 bits), TO_SVECTOR(2, 32))
      }
      is(B"3'b010") { // BISS & Loopback
        when(monitor_card) {
          posn              := biss_sniffer_inst.io.posn_o
          io.STATUS_o(0)    := biss_sniffer_inst.io.link_up_o
          io.INENC_HEALTH_o := biss_sniffer_inst.io.health_o
        }.otherwise {
          posn              := biss_master_inst.io.posn_o
          io.STATUS_o(0)    := biss_master_inst.io.link_up_o
          io.INENC_HEALTH_o := biss_master_inst.io.health_o
        }
        io.HOMED_o := TO_SVECTOR(1, 32)
      }
      is(c_enDat) { // ENDAT & Loopback
        when(monitor_card) {
          posn              := endat_sniffer_inst.io.posn_o
          io.STATUS_o(0)    := endat_sniffer_inst.io.link_up_o
          io.INENC_HEALTH_o := endat_sniffer_inst.io.health_o
        }.otherwise {
          posn              := endat_master_inst.io.posn_o
          io.STATUS_o(0)    := endat_master_inst.io.link_up_o
          io.INENC_HEALTH_o := endat_master_inst.io.health_o
        }
        io.HOMED_o := TO_SVECTOR(1, 32)
      }
      default {
        io.INENC_HEALTH_o := TO_SVECTOR(5, 32)
        posn              := 0
        io.STATUS_o       := 0
        io.HOMED_o        := TO_SVECTOR(1, 32)
      }
    }
  }

  // --------------------------- dcard_interface -------------------------------

  when(io.reset_i) {
    inenc_ctrl := B"3'b111"
  }.otherwise {
    switch(io.INENC_PROTOCOL_i) {
      is(B"3'b001")(inenc_ctrl := B"3'b100")
      is(B"3'b010")(inenc_ctrl := inenc_dir ## B"2'b00")
      is(B"3'b011")(inenc_ctrl := (!endat_master_oe) ## B"2'b00")
      default(inenc_ctrl := B"3'b111")
    }
  }

  val Am0_ipad = iobuf("IOBUF_Am0", io.Am0_pad_io, endat_master_inst.io.endat_dat_o, inenc_ctrl(2))
  val Bm0_ipad = iobuf("IOBUF_Bm0", io.Bm0_pad_io, CLK_OUT, inenc_ctrl(1))
  val Zm0_ipad = iobuf("IOBUF_Zm0", io.Zm0_pad_io,
    Mux(io.INENC_PROTOCOL_i === c_enDat, endat_master_oe, !inenc_dir), inenc_ctrl(0))

  A_IN    := delayFilt("a_filt", Am0_ipad)
  B_IN    := delayFilt("b_filt", Bm0_ipad)
  Z_IN    := delayFilt("z_filt", Zm0_ipad)
  DATA_IN := delayFilt("datain_filt", Am0_ipad)

  // On-chip IOBUF controls for OUTENC
  when(io.reset_i) {
    outenc_ctrl := B"3'b000"
  }.otherwise {
    switch(OUTENC_PROTOCOL) {
      is(B"3'b001", B"3'b101")(outenc_ctrl := B"3'b010")
      is(B"3'b010")(outenc_ctrl := outenc_dir ## B"2'b10")
      is(B"3'b011")(outenc_ctrl := (!endat_slave_oe) ## B"2'b10")
      default(outenc_ctrl := B"3'b000")
    }
  }

  val outenc_abz = OUTENC_PROTOCOL(1 downto 0) === B"2'b00"
  val As0_ipad   = iobuf("IOBUF_As0", io.As0_pad_io, Mux(outenc_abz, A_OUT, DATA_OUT), outenc_ctrl(2))
  val Bs0_ipad   = iobuf("IOBUF_Bs0", io.Bs0_pad_io, B_OUT, outenc_ctrl(1))
  val Zs0_ipad   = iobuf("IOBUF_Zs0", io.Zs0_pad_io,
    Mux(outenc_abz, Z_OUT, Mux(OUTENC_PROTOCOL === c_enDat, endat_slave_oe, !outenc_dir)), outenc_ctrl(0))

  io.INENC_A_o    := A_IN
  io.INENC_B_o    := B_IN
  io.INENC_Z_o    := Z_IN
  io.INENC_DATA_o := DATA_IN
  io.clk_int_o    := CLK_IN

  CLK_IN  := delayFilt("clkin_filt", Bs0_ipad)
  SDAT_IN := delayFilt("sdatin_filt", As0_ipad)
}
