package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/ssi_error_detect.vhd
//
// Link is up when the data line is high during IDLE (at frame start) and
// low during the TIMEOUT dwell time (after frame end).
// The VHDL entity has no reset_i, so no register in this block is reset.

case class ssi_error_detect() extends PandAComponent {
  val io = new Bundle {
    val serial_dat_i = in Bool()
    val ssi_frame_i  = in Bool()
    val link_up_o    = out Bool()
  }

  val ENCODER_TIMEOUT = 125 * 10 // 10usec (Minimum timeout/2)

  // unsigned(LOG2(ENCODER_TIMEOUT-1) downto 0)
  private val ctrWidth = LOG2(ENCODER_TIMEOUT - 1) + 1

  val ssi_frame_prev = Reg(Bool())
  val timeout_cnt_en = Reg(Bool())
  val timeout_ctr    = Reg(UInt(ctrWidth bits))
  val frame_start    = Reg(Bool())
  val frame_end      = Reg(Bool())
  val link_up        = Reg(Bool())

  ssi_frame_prev := io.ssi_frame_i

  when(io.ssi_frame_i && !ssi_frame_prev) { // rising edge
    // Encoder must drive the line high when IDLE
    frame_start    := io.serial_dat_i
    timeout_cnt_en := False
  } elsewhen (!io.ssi_frame_i && ssi_frame_prev) { // falling edge
    timeout_cnt_en := True
    timeout_ctr    := 0
  } elsewhen (timeout_cnt_en) {
    when(timeout_ctr === U(ENCODER_TIMEOUT - 1, ctrWidth bits)) {
      // Encoder must drive the line low during TIMEOUT dwell time
      frame_end      := io.serial_dat_i
      timeout_ctr    := 0
      timeout_cnt_en := False
    } otherwise {
      timeout_ctr := timeout_ctr + 1
    }
  }

  // Link is up when line is high during IDLE and low during TIMEOUT
  link_up      := frame_start && !frame_end
  io.link_up_o := link_up
}
