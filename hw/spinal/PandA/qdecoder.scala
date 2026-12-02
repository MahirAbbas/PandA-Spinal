package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/qdecoder.vhd
// Quadrature 4x decoder producing Step/Direction pulses.
// Note: the VHDL entity uses 'clk'/'reset' (not 'clk_i'/'reset_i'). The clock
// is the implicit ClockDomain; 'reset' is kept as a synchronous input.
case class qdecoder() extends PandAComponent("clk") {
  val io = new Bundle {
    val reset        = in Bool()
    // Quadrature A,B inputs
    val a_i          = in Bool()
    val b_i          = in Bool()
    // Step/Direction outputs
    val quad_reset_o = out Bool()
    val quad_trans_o = out Bool()
    val quad_dir_o   = out Bool()
  }

  val quad_st_new = Reg(Bits(2 bits))
  val quad_st_old = Reg(Bits(2 bits))
  val quad_trans  = Reg(Bool())
  val quad_dir    = Reg(Bool())

  io.quad_reset_o := False

  val ba = io.b_i ## io.a_i

  // Decode one new state against the previous state.
  // stay: same state, pos: previous state for positive direction,
  // neg: previous state for negative direction.
  def decode(stay: Bits, pos: Bits, neg: Bits): Unit = {
    switch(quad_st_old) {
      is(stay) {
        quad_trans := False
      }
      is(pos) {
        quad_trans := True
        quad_dir   := False
      }
      is(neg) {
        quad_trans := True
        quad_dir   := True
      }
      default { quad_trans := False }
    }
  }

  when(io.reset) {
    quad_st_old := ba
    quad_st_new := ba
    quad_trans  := False
    quad_dir    := False
  } otherwise {
    quad_st_new := ba
    quad_st_old := quad_st_new

    // All four 2-bit values are covered, so no default (VHDL 'others'
    // only covers metavalues).
    switch(quad_st_new) {
      is(QUAD_STATE_0) { decode(QUAD_STATE_0, QUAD_STATE_3, QUAD_STATE_1) }
      is(QUAD_STATE_1) { decode(QUAD_STATE_1, QUAD_STATE_0, QUAD_STATE_2) }
      is(QUAD_STATE_2) { decode(QUAD_STATE_2, QUAD_STATE_1, QUAD_STATE_3) }
      is(QUAD_STATE_3) { decode(QUAD_STATE_3, QUAD_STATE_2, QUAD_STATE_0) }
    }

    // Single-cycle pulses: these later assignments override the case above
    // (same last-assignment-wins semantics as the VHDL process).
    when(quad_trans) { quad_trans := False }
    when(quad_dir) { quad_dir := False }
  }

  io.quad_trans_o := quad_trans
  io.quad_dir_o   := quad_dir
}
