package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Xilinx UNISIM IOBUF primitive.
case class IOBUF() extends BlackBox {
  val io = new Bundle {
    val I  = in Bool()
    val O  = out Bool()
    val T  = in Bool()
    val IO = inout(Analog(Bool()))
  }
  noIoPrefix()
}

// Port of common/hdl/iobuf_registered.vhd
// IOBUF macro with registered I and O for IOB packing.
// The VHDL 'clock' port is the implicit ClockDomain clock.
case class iobuf_registered() extends PandAComponent("clock") {
  val io = new Bundle {
    val I  = in Bool()
    val O  = out Bool()
    val T  = in Bool()
    val IO = inout(Analog(Bool()))
  }

  val opad = Bool()

  // Register and pack into IOBs
  val O    = RegNext(opad)
  val ipad = RegNext(io.I)
  io.O := O

  // Physical IOBUF instantiation
  val IOBUF_inst = IOBUF()
  IOBUF_inst.io.I := ipad
  opad := IOBUF_inst.io.O
  IOBUF_inst.io.T := io.T
  IOBUF_inst.io.IO <> io.IO
}
