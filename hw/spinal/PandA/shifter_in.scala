package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/shifter_in.vhd
// Serial-to-parallel shifter with valid.
case class shifter_in(DW: Int = 48) extends PandAComponent {
  val io = new Bundle {
    val reset_i      = in Bool()
    val ENCODING     = in Bits(2 bits)
    // Physical SSI interface
    val enable_i     = in Bool()
    val clock_i      = in Bool()
    val data_i       = in Bool()
    // Block outputs
    val data_o       = out Bits(DW bits)
    val data_valid_o = out Bool()
  }

  val smpl_hold  = Reg(Bits(DW bits))
  val valid_prev = Reg(Bool())
  val data       = Reg(Bits(DW bits))
  val data_valid = Reg(Bool())

  val valid_fall = !io.enable_i && valid_prev

  // Shift data into the register when valid, and latch output once it is
  // completed with the falling edge of valid input.
  when(io.reset_i) {
    smpl_hold  := 0
    data       := 0
    data_valid := False
    // valid_prev is not reset in the VHDL source (it holds its value).
  } otherwise {
    valid_prev := io.enable_i
    data_valid := False

    when(valid_fall) {
      // Latch data output and clear shift register.
      data       := smpl_hold
      data_valid := True
      smpl_hold  := 0
    } elsewhen (io.enable_i) {
      // Shift data when enabled.
      when(io.clock_i) {
        when(io.ENCODING === c_UNSIGNED_BINARY_ENCODING || io.ENCODING === c_SIGNED_BINARY_ENCODING) {
          smpl_hold := smpl_hold(DW - 2 downto 0) ## io.data_i
        } otherwise {
          smpl_hold := smpl_hold(DW - 2 downto 0) ## (io.data_i ^ smpl_hold(0))
        }
      }
    }
  }

  io.data_o       := data
  io.data_valid_o := data_valid
}
