package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/biss_sniffer.vhd
//
// BiSS-C (profile BP3) passive receiver. Manages link status and receives
// the incoming serial transaction.

object biss_sniffer_biss_fsm_t extends SpinalEnum {
  val IDLE, ACK, START, WAIT_ZERO, DATA_RANGE, TIMEOUT = newElement()
}

case class biss_sniffer() extends PandAComponent {
  val io = new Bundle {
    val reset_i = in Bool()
    // Configuration interface
    val ENCODING  = in Bits(2 bits)
    val BITS      = in Bits(8 bits)
    val link_up_o = out Bool()
    val health_o  = out Bits(32 bits)
    val error_o   = out Bool()
    // Physical SSI interface
    val ssi_sck_i = in Bool()
    val ssi_dat_i = in Bool()
    // Block outputs
    val posn_o = out Bits(32 bits)
  }

  import biss_sniffer_biss_fsm_t._

  // Ticks in terms of internal serial clock period.
  val SYNCPERIOD: Int = 125 * 5 // 5usec

  // Number of all bits per BiSS Frame (per BiSS-C Protocol BP3)
  val uBITS        = io.BITS.asUInt
  val uSTATUS_BITS = U(0x02, 8 bits) // nE(0) and nW(0)
  val uCRC_BITS    = U(0x06, 8 bits) // 6-bits for data
  // Data range = Data + nE + nW + CRC
  val DATA_BITS = uBITS + uSTATUS_BITS + uCRC_BITS

  val data_count   = Reg(UInt(8 bits))
  val biss_fsm     = Reg(biss_sniffer_biss_fsm_t())
  val biss_frame   = Reg(Bool())
  val data_valid   = Reg(Bool())
  val nError_valid = Reg(Bool())
  val crc_valid    = Reg(Bool())

  val health_biss_sniffer = Reg(Bits(32 bits))
  val link_up_reg         = Reg(Bool()) // registered link_up_o
  val posn                = Reg(Bits(32 bits))

  io.link_up_o := link_up_reg
  io.posn_o    := posn

  //--------------------------------------------------------------------------
  // Internal signal assignments
  //--------------------------------------------------------------------------
  val serial_clock = io.ssi_sck_i
  val serial_data  = io.ssi_dat_i

  // Data latch happens on rising edge of incoming clock
  val serial_clock_rise = serial_clock && !RegNext(serial_clock)
  val serial_data_rise  = serial_data && !RegNext(serial_data)

  //--------------------------------------------------------------------------
  // Detect link if clock is asserted for > 5us.
  //--------------------------------------------------------------------------
  val link_detect_inst = serial_link_detect(SYNCPERIOD = SYNCPERIOD)
  link_detect_inst.io.reset_i  := io.reset_i
  link_detect_inst.io.clock_i  := serial_clock
  link_detect_inst.io.active_i := biss_frame
  val link_up = link_detect_inst.io.link_up_o

  // Internal reset when link is down
  val reset = io.reset_i || !link_up

  //--------------------------------------------------------------------------
  // Biss-C profile BP3 receive State Machine
  //--------------------------------------------------------------------------
  when(reset) {
    biss_fsm    := IDLE
    biss_frame  := False
    link_up_reg := False
  } otherwise {
    // Unidirectional point-to-point BiSS communication
    switch(biss_fsm) {
      is(IDLE)       { when(!serial_clock && !serial_data) { biss_fsm := ACK } }
      is(ACK)        { when(serial_clock_rise && !serial_data) { biss_fsm := START } }
      is(START)      { when(serial_clock_rise && serial_data) { biss_fsm := WAIT_ZERO } }
      is(WAIT_ZERO)  { when(serial_clock_rise && !serial_data) { biss_fsm := DATA_RANGE } }
      is(DATA_RANGE) { when(data_count === DATA_BITS) { biss_fsm := TIMEOUT } }
      is(TIMEOUT)    { when(serial_data_rise) { biss_fsm := IDLE } }
    }

    // Set active biss frame flag for link disconnection
    when(biss_fsm === IDLE && !serial_clock) {
      biss_frame  := True
      link_up_reg := True
    } elsewhen (biss_fsm === TIMEOUT) {
      biss_frame := False
    }
  }

  //--------------------------------------------------------------------------
  // Generate valid flags for Data, Status and CRC parts of the
  // incoming serial data stream
  //--------------------------------------------------------------------------
  val in_range  = biss_fsm === DATA_RANGE
  val in_data   = data_count <= uBITS - 1
  val in_nError = !in_data && data_count <= uBITS + uSTATUS_BITS - 1
  when(reset) {
    data_count   := 0
    data_valid   := False
    nError_valid := False
    crc_valid    := False
  } otherwise {
    // Keep track of bits received during SCD frame.
    when(biss_fsm === DATA_RANGE) {
      when(serial_clock_rise) { data_count := data_count + 1 }
    } otherwise {
      data_count := 0
    }

    // Data range includes all serial data
    data_valid   := in_range && in_data
    nError_valid := in_range && in_nError
    crc_valid    := in_range && !in_data && !in_nError
  }

  //--------------------------------------------------------------------------
  // Shift position data, status data (nE and nW) and 6-bit CRC data in
  //--------------------------------------------------------------------------
  val data_in_inst   = capture_shifter(32, reset, data_valid, serial_clock_rise, serial_data, io.ENCODING)
  val nError_in_inst = capture_shifter(2, reset, nError_valid, serial_clock_rise, serial_data)
  val crc_in_inst    = capture_shifter(6, reset, crc_valid, serial_clock_rise, serial_data)
  val data           = data_in_inst.io.data_o
  val nError         = nError_in_inst.io.data_o
  val crc            = crc_in_inst.io.data_o
  val crc_strobe     = crc_in_inst.io.data_valid_o

  // Calculate 6-bit CRC from incoming data + status bits
  val biss_crc_inst = biss_crc()
  biss_crc_inst.io.reset_i   := biss_fsm === START
  biss_crc_inst.io.bitval_i  := serial_data
  biss_crc_inst.io.bitstrb_i := serial_clock_rise && (data_valid || nError_valid)
  val crc_calc = biss_crc_inst.io.crc_o

  //--------------------------------------------------------------------------
  // Dynamic bit length require sign extention logic
  // Latch position data when Error and CRC valid
  //--------------------------------------------------------------------------
  // Sign bit data(intBITS-1); index truncated to 5 bits (in range for
  // 1 <= BITS <= 32).
  val sign_bit = data((uBITS - 1).resize(log2Up(32) bits))

  when(io.reset_i) {
    health_biss_sniffer := TO_SVECTOR(2, 32) // default timeout error
  } otherwise {
    when(!link_up) { // timeout error
      health_biss_sniffer := TO_SVECTOR(2, 32)
    } elsewhen (crc_strobe) { // crc calc strobe
      when(crc =/= crc_calc) { // crc error
        health_biss_sniffer := TO_SVECTOR(3, 32)
      } elsewhen (!nError(1)) { // Error received nEnW error bit
        health_biss_sniffer := TO_SVECTOR(4, 32)
      } otherwise { // OK
        for (i <- 0 until 32) {
          // Sign bit or not depending on BITS parameter.
          when(U(i, 8 bits) < uBITS) {
            posn(i) := data(i)
          } otherwise {
            posn(i) := sign_bit
          }
        }
        health_biss_sniffer := B(0, 32 bits)
      }
    }
  }

  //--------------------------------------------------------------------------
  // Module status outputs
  //   link_down
  //   Encoder CRC error
  //--------------------------------------------------------------------------
  io.health_o := health_biss_sniffer
  io.error_o  := crc_strobe && (crc =/= crc_calc || !nError(1))
}
