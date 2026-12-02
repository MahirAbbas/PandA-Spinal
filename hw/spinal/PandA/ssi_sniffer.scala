package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/ssi_sniffer.vhd
//
// Serial Interface Synchronous Receiver core.
// Manages link status, and receives incoming SSI transaction.

case class ssi_sniffer() extends PandAComponent {
  val io = new Bundle {
    val reset_i     = in Bool()
    // Configuration interface
    val ENCODING    = in Bits(2 bits)
    val BITS        = in Bits(8 bits)
    val error_o     = out Bool()
    // Physical SSI interface
    val ssi_sck_i   = in Bool()
    val ssi_dat_i   = in Bool()
    // Block outputs
    val posn_o      = out Bits(32 bits)
    val ssi_frame_o = out Bool()
  }

  // Ticks in terms of internal serial clock period.
  val SYNCPERIOD = 125 * 5 // 5usec

  // error_o is declared with default '0' and never driven in the VHDL.
  io.error_o := False

  // Number of all bits per SSI frame
  val uBITS = io.BITS.asUInt

  val ssi_frame     = Reg(Bool())
  val shift_counter = Reg(UInt(8 bits))
  val shift_enabled = Reg(Bool())
  io.ssi_frame_o := ssi_frame

  val serial_clock = io.ssi_sck_i
  val serial_data  = io.ssi_dat_i

  // Shift source synchronous data on the Falling edge of clock
  val serial_clock_prev = RegNext(serial_clock)
  val serial_clock_fall = !serial_clock && serial_clock_prev
  val serial_clock_rise = serial_clock && !serial_clock_prev

  //--------------------------------------------------------------------------
  // Detect link if clock is asserted for > 5us.
  //--------------------------------------------------------------------------
  val link_detect_inst = serial_link_detect(SYNCPERIOD = SYNCPERIOD)
  link_detect_inst.io.reset_i  := io.reset_i
  link_detect_inst.io.clock_i  := serial_clock
  link_detect_inst.io.active_i := ssi_frame

  // Internal reset when link is down
  val reset = io.reset_i || !link_detect_inst.io.link_up_o

  //--------------------------------------------------------------------------
  // Serial Receive State Machine
  //--------------------------------------------------------------------------
  when(reset) {
    shift_counter := 0
    ssi_frame     := False
    shift_enabled := False
  } otherwise {
    // Catch SSI data transmission by monitoring Master clock's
    // falling edge.
    when(serial_clock_fall && !ssi_frame) {
      ssi_frame := True
    } elsewhen (serial_clock_rise && shift_counter === uBITS) {
      ssi_frame := False
    }

    // Keep track of bits received within the frame.
    when(ssi_frame) {
      when(serial_clock_rise) { shift_counter := shift_counter + 1 }
    } otherwise {
      shift_counter := 0
    }

    // Once enabled, shift data into the register until frame is
    // finished.
    when(serial_clock_rise && shift_counter === 0) {
      shift_enabled := True
    } elsewhen (serial_clock_rise && shift_counter === uBITS) {
      shift_enabled := False
    }
  }

  //--------------------------------------------------------------------------
  // Shift position data in
  //--------------------------------------------------------------------------
  val shifter_in_inst = capture_shifter(32, reset, shift_enabled, serial_clock_fall, serial_data, io.ENCODING)
  val data            = shifter_in_inst.io.data_o

  //--------------------------------------------------------------------------
  // Dynamic bit length require sign extension logic
  //--------------------------------------------------------------------------
  // data(intBITS-1). Only the low 5 bits address the 32-bit vector;
  // indices outside 0..31 (BITS = 0 or BITS > 32) are undefined in the VHDL.
  val sign_bit = data((uBITS - 1).resize(log2Up(32) bits))

  val posn = Reg(Bits(32 bits))
  when(shifter_in_inst.io.data_valid_o) {
    for (i <- 0 until 32) {
      // Sign bit or not depending on BITS parameter.
      when(U(i, 8 bits) < uBITS) {
        posn(i) := data(i)
      } otherwise {
        posn(i) := sign_bit
      }
    }
  }
  io.posn_o := posn
}
