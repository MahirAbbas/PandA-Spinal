package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/encoders/ssi_slave.vhd
//
// SSI Slave Interface Block.

object ssi_slave_state_t extends SpinalEnum {
  val IDLE, SHIFTING, DATA_VALID, MONOTIME = newElement()
}

case class ssi_slave() extends PandAComponent {
  val io = new Bundle {
    // Global system and reset interface.
    val reset_i   = in Bool()
    // Configuration interface.
    val ENCODING  = in Bits(2 bits)
    val BITS      = in Bits(8 bits)
    // Block Input and Outputs.
    val posn_i    = in Bits(32 bits)
    val ssi_sck_i = in Bool()
    val ssi_dat_o = out Bool()
  }

  import ssi_slave_state_t._

  val SYNCPERIOD = 125 * 5 // 5usec
  val MONOPERIOD = 125 * 20

  // natural range 0 to MONOPERIOD
  private val monoWidth = log2Up(MONOPERIOD + 1)

  val fsm_state         = Reg(ssi_slave_state_t())
  val serial_clock      = Reg(Bool())
  val serial_clock_prev = Reg(Bool())
  val shift_clock       = Bool()
  val mono_counter      = Reg(UInt(monoWidth bits))
  val shift_reg         = Reg(Bits(32 bits))
  val shift_counter     = Reg(UInt(6 bits))
  val link_up           = Bool()
  val ssi_active        = Bool()
  val data_prev         = Reg(Bool())
  val ssi_dat           = Reg(Bool())

  io.ssi_dat_o := ssi_dat

  serial_clock      := io.ssi_sck_i
  serial_clock_prev := serial_clock

  // Shift source synchronous data on the Rising edge of clock
  shift_clock := serial_clock && !serial_clock_prev
  ssi_active  := fsm_state === SHIFTING

  // Master asserts its clock before starting SSI transaction. This
  // is used to establish synchronisation.
  val serial_link_detect_inst = serial_link_detect(SYNCPERIOD = SYNCPERIOD)
  serial_link_detect_inst.io.reset_i  := io.reset_i
  serial_link_detect_inst.io.clock_i  := serial_clock
  serial_link_detect_inst.io.active_i := ssi_active
  link_up := serial_link_detect_inst.io.link_up_o

  // shift_reg(to_integer(unsigned(BITS))-1). Only the low 5 bits address the
  // 32-bit register; indices outside 0..31 are undefined in the VHDL source.
  val msb_bit = shift_reg((io.BITS.asUInt - 1).resize(log2Up(32) bits))

  //
  // SSI Slave State Machine
  //
  when(io.reset_i || !link_up) {
    fsm_state     := IDLE
    shift_counter := 0
    mono_counter  := 0
    ssi_dat       := True
    shift_reg     := 0
    data_prev     := False
  } otherwise {
    switch(fsm_state) {
      // First Low-transition indicates incoming clock stream
      is(IDLE) {
        shift_counter := 0
        mono_counter  := 0
        ssi_dat       := True
        when(!io.ssi_sck_i) {
          fsm_state := SHIFTING
          shift_reg := io.posn_i
          data_prev := False
        }
      }

      // Keep track of incoming SSI clocks
      is(SHIFTING) {
        when(shift_clock) {
          shift_reg     := shift_reg(30 downto 0) ## shift_reg(31)
          shift_counter := shift_counter + 1
          when((io.ENCODING === c_UNSIGNED_BINARY_ENCODING) || (io.ENCODING === c_SIGNED_BINARY_ENCODING)) {
            ssi_dat := msb_bit
          } otherwise {
            ssi_dat := data_prev ^ msb_bit
          }
          data_prev := msb_bit
        }

        // Wait for until all N bits are received.
        // VHDL: 6-bit shift_counter = (8-bit unsigned(BITS) + 1), compared
        // numerically after width extension.
        when(shift_counter.resize(8 bits) === (io.BITS.asUInt + 1)) {
          fsm_state := MONOTIME
        }
      }

      // De-assert data line and wait for MONOPERIOD before
      // accepting a request.
      is(MONOTIME) {
        ssi_dat      := False
        mono_counter := mono_counter + 1
        when(mono_counter === U(MONOPERIOD - 1, monoWidth bits)) {
          fsm_state := IDLE
        }
      }

      // DATA_VALID: "when others =>" (no action)
    }
  }
}
