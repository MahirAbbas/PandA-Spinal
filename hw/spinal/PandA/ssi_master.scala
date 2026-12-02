package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Instantiate a shifter_in (serial-to-parallel capture) and connect its
// inputs. Shared by the SSI and BiSS master/sniffer blocks.
object capture_shifter {
  def apply(DW: Int, reset: Bool, enable: Bool, clock_i: Bool, bit_i: Bool, encoding: Bits = B"2'b00"): shifter_in = {
    val inst = shifter_in(DW = DW)
    inst.io.reset_i  := reset
    inst.io.ENCODING := encoding
    inst.io.enable_i := enable
    inst.io.clock_i  := clock_i
    inst.io.data_i   := bit_i
    inst
  }
}

// Port of common/hdl/encoders/ssi_master.vhd
//
// Master SSI module continuously reads from Absolute encoders acting as
// slaves. N clock cycles are generated, and on falling edge of each clock,
// data input is latched and shifted into N-bit register.

case class ssi_master() extends PandAComponent {
  val io = new Bundle {
    // Global system and reset interface
    val reset_i      = in Bool()
    // Block Parameters
    val ENCODING     = in Bits(2 bits)
    val BITS         = in Bits(8 bits)
    val CLK_PERIOD   = in Bits(32 bits)
    val FRAME_PERIOD = in Bits(32 bits)
    // Block Inputs and Outputs
    val ssi_sck_o    = out Bool()
    val ssi_dat_i    = in Bool()
    val posn_o       = out Bits(32 bits)
    val posn_valid_o = out Bool()
    val ssi_frame_o  = out Bool()
  }

  val serial_clock_prev = Reg(Bool())
  val shift_enable_prev = Reg(Bool())
  val ssi_frame         = Reg(Bool())
  io.ssi_frame_o := ssi_frame

  // Generate Internal SSI Frame from system clock
  val frame_presc = prescaler()
  frame_presc.io.reset_i := io.reset_i
  frame_presc.io.PERIOD  := io.FRAME_PERIOD

  val clock_train_inst = ssi_clock_gen(DEAD_PERIOD = 10000 / 8) // 10us
  clock_train_inst.io.reset_i    := io.reset_i
  clock_train_inst.io.N          := io.BITS
  clock_train_inst.io.CLK_PERIOD := io.CLK_PERIOD
  clock_train_inst.io.start_i    := frame_presc.io.pulse_o
  val serial_clock = clock_train_inst.io.clock_pulse_o
  val shift_enable = clock_train_inst.io.active_o
  // busy_o => open
  io.ssi_sck_o := serial_clock

  // Shift source synchronous data on the Falling edge of clock.
  val shift_clock = !serial_clock && serial_clock_prev

  // SSI Master FSM
  when(io.reset_i) {
    serial_clock_prev := False
    shift_enable_prev := False
    ssi_frame         := False
  } otherwise {
    serial_clock_prev := serial_clock
    shift_enable_prev := shift_enable
    // Check for initial falling edge of serial clock for start of frame
    when(shift_clock && !ssi_frame) {
      ssi_frame := True
    // check for falling edge of shift_enable to reset ssi_frame
    } elsewhen (!shift_enable && shift_enable_prev) {
      ssi_frame := False
    }
  }

  val shifter_in_inst = capture_shifter(32, io.reset_i, shift_enable, shift_clock, io.ssi_dat_i, io.ENCODING)
  val shift_in        = shifter_in_inst.io.data_o
  io.posn_valid_o := shifter_in_inst.io.data_valid_o

  //--------------------------------------------------------------------------
  // Dynamic bit length require sign extension logic
  //--------------------------------------------------------------------------
  val intBITS = io.BITS.asUInt

  // shift_in(intBITS-1). Only the low 5 bits address the 32-bit vector;
  // indices outside 0..31 (BITS > 32) are undefined in the VHDL source.
  val sign_bit = shift_in((intBITS - 1).resize(log2Up(32) bits))

  val posn = Reg(Bits(32 bits))
  for (i <- 0 until 32) {
    // Have to handle 0-bit configuration.
    when(intBITS === 0) {
      posn(i) := False
    } elsewhen (U(i, 8 bits) < intBITS) {
      // Sign bit or not depending on BITS parameter.
      posn(i) := shift_in(i)
    } otherwise {
      posn(i) := sign_bit
    }
  }
  io.posn_o := posn
}
