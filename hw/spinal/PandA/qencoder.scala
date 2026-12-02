package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/qencoder.vhd
// Quadrature encoder: toggles A/B outputs at the quad_trans_i rate.
case class qencoder() extends PandAComponent {
  val io = new Bundle {
    val reset_i      = in Bool()
    // Step/Direction inputs
    val quad_trans_i = in Bool()
    val quad_dir_i   = in Bool()
    // Quadrature A,B outputs
    val a_o          = out Bool()
    val b_o          = out Bool()
  }

  val quad_st = Reg(Bits(2 bits)) init (QUAD_STATE_0)

  io.a_o := quad_st(0)
  io.b_o := quad_st(1)

  when(io.reset_i) {
    quad_st := QUAD_STATE_0
  } elsewhen (io.quad_trans_i) {
    // All four 2-bit values are covered, so no default (VHDL 'others'
    // only covers metavalues).
    switch(quad_st) {
      is(QUAD_STATE_0) { quad_st := io.quad_dir_i ? QUAD_STATE_3 | QUAD_STATE_1 }
      is(QUAD_STATE_1) { quad_st := io.quad_dir_i ? QUAD_STATE_0 | QUAD_STATE_2 }
      is(QUAD_STATE_2) { quad_st := io.quad_dir_i ? QUAD_STATE_1 | QUAD_STATE_3 }
      is(QUAD_STATE_3) { quad_st := io.quad_dir_i ? QUAD_STATE_2 | QUAD_STATE_0 }
    }
  }
}
