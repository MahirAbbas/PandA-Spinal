package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/qdec.vhd
// Incremental Encoder Input: up/down counter around a 4x quadrature decoder.
// The VHDL entity has no reset_i port (it is commented out); the internal
// 'reset' signal is a constant '0'.
case class qdec() extends PandAComponent {
  val io = new Bundle {
    val LINKUP_INCR = in Bits(32 bits)
    // Quadrature A,B and Z inputs
    val a_i         = in Bool()
    val b_i         = in Bool()
    val z_i         = in Bool()
    // Position data
    val RST_ON_Z    = in Bits(32 bits)
    val SETP        = in Bits(32 bits)
    val SETP_WSTB   = in Bool()
    val HOMED       = out Bits(32 bits)
    val out_o       = out Bits(32 bits)
  }

  val quad_count = Reg(Bits(32 bits)) init (0)
  val homed      = Reg(Bool())

  // Quadrature decoder
  val qdecoder_inst = qdecoder()
  qdecoder_inst.io.reset := False
  qdecoder_inst.io.a_i   := io.a_i
  qdecoder_inst.io.b_i   := io.b_i
  val quad_reset = qdecoder_inst.io.quad_reset_o
  val quad_trans = qdecoder_inst.io.quad_trans_o
  val quad_dir   = qdecoder_inst.io.quad_dir_o

  // Position counter. User can initialise the counter; index can reset it.
  // ('reset' is constant '0' in the VHDL, so its branch is omitted.)
  when(!io.LINKUP_INCR(0)) {
    homed := False
  } elsewhen (io.RST_ON_Z(0) && io.z_i) {
    quad_count := 0
    homed      := True
  } elsewhen (io.SETP_WSTB) {
    quad_count := io.SETP
    homed      := True
  } elsewhen (quad_trans) {
    when(quad_reset) {
      // Reset is aligned to quad_trans; both directions reset to zero
      // in the VHDL source.
      quad_count := 0
    } otherwise {
      when(!quad_dir) {
        quad_count := (quad_count.asUInt + 1).asBits
      } otherwise {
        quad_count := (quad_count.asUInt - 1).asBits
      }
    }
  }

  io.HOMED(31 downto 1) := 0
  io.HOMED(0)           := homed
  io.out_o              := quad_count
}
