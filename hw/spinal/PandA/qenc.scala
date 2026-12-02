package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/qenc.vhd
// Incremental Encoder Output module. Follows the position input and 4x
// quadrature encodes when enabled.
case class qenc() extends PandAComponent {
  val io = new Bundle {
    val reset_i      = in Bool()
    // Position data
    val enable_i     = in Bool()
    val posn_i       = in Bits(32 bits)
    val QPERIOD      = in Bits(32 bits)
    val QPERIOD_WSTB = in Bool()
    val QSTATE       = out Bits(32 bits)
    // Quadrature A/B and Step/Direction outputs
    val a_o          = out Bool()
    val b_o          = out Bool()
    val step_o       = out Bool()
    val dir_o        = out Bool()
  }

  val posn_tracker  = Reg(SInt(32 bits))
  val posn_tracking = Reg(Bool())
  val qenc_dir      = Reg(Bool())
  val qenc_trans    = Reg(Bool())

  // Assign outputs
  io.step_o := qenc_trans
  io.dir_o  := qenc_dir

  // Input registers
  val enable      = RegNext(io.enable_i)
  val enable_rise = io.enable_i && !enable

  val posn = io.posn_i.asSInt

  // This is the rate that Quadrature outputs A&B will toggle
  val prescalar_inst = prescaler_pos()
  prescalar_inst.io.reset_i := io.QPERIOD_WSTB
  prescalar_inst.io.PERIOD  := io.QPERIOD
  val qenc_clk = prescalar_inst.io.pulse_o

  // Internal counter follows the output position and is compared to the
  // position input for tracking.
  when(io.reset_i) {
    posn_tracker  := 0
    posn_tracking := False
    qenc_dir      := False
    qenc_trans    := False
  } otherwise {
    when(enable_rise) {
      posn_tracker  := posn
      posn_tracking := False
      qenc_trans    := False
    } elsewhen (enable && posn_tracker =/= posn) {
      posn_tracking := True
      when(qenc_clk) {
        qenc_trans := True
        when(posn_tracker < posn) {
          posn_tracker := posn_tracker + 1
        } otherwise {
          posn_tracker := posn_tracker - 1
        }
      } otherwise {
        qenc_trans := False
      }
    } otherwise {
      posn_tracking := False
      qenc_trans    := False
    }

    // Set up tracking direction to the encoder
    when(posn_tracker < posn) {
      qenc_dir := False // positive direction
    } otherwise {
      qenc_dir := True  // negative direction
    }
  }

  // Quadrature encoder
  val qencoder_core = qencoder()
  qencoder_core.io.reset_i      := io.reset_i
  qencoder_core.io.quad_trans_i := qenc_trans
  qencoder_core.io.quad_dir_i   := qenc_dir
  io.a_o := qencoder_core.io.a_o
  io.b_o := qencoder_core.io.b_o

  // State output: 0 Disabled, 1 At position, 2 Slewing
  io.QSTATE := ((enable && posn_tracking) ## (enable && !posn_tracking)).resized
}
