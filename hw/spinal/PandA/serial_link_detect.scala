package PandA

import spinal.core._
import spinal.lib._
import PandADefines._

// Port of common/hdl/serial_link_detect.vhd
// Serial interface link detect. Assumes the master asserts its clock for at
// least 5 usec before it starts a new transaction.
case class serial_link_detect(SYNCPERIOD: Int = 125 * 5) extends PandAComponent {
  val io = new Bundle {
    val reset_i   = in Bool()
    // Configuration interface
    val clock_i   = in Bool()
    val active_i  = in Bool()
    val link_up_o = out Bool()
  }

  // VHDL: natural range 0 to SYNCPERIOD
  val sync_counter = Reg(UInt(log2Up(SYNCPERIOD + 1) bits))
  val clock_prev   = Reg(Bool())
  val link_up      = Reg(Bool())

  io.link_up_o := link_up

  // Clock enable on the rising edge of master clock.
  val clock_rise = io.clock_i && !clock_prev

  when(io.reset_i) {
    link_up      := False
    sync_counter := 0
    clock_prev   := False
  } otherwise {
    clock_prev := io.clock_i
    when(!link_up) {
      // Master asserts its clock output for a defined period of time.
      when(io.clock_i) {
        sync_counter := sync_counter + 1
      } otherwise {
        sync_counter := 0
      }
      // Link is up.
      when(sync_counter === SYNCPERIOD - 1) {
        link_up      := True
        sync_counter := 0
      }
    } elsewhen (io.active_i) {
      // In active state, master must keep sending clocks until all bits
      // are received.
      when(clock_rise) {
        sync_counter := 0
      } otherwise {
        sync_counter := sync_counter + 1
      }
      // Link is lost if no clock pulse is received within SYNCPERIOD.
      when(sync_counter === SYNCPERIOD - 1) {
        link_up      := False
        sync_counter := 0
      }
    } otherwise {
      sync_counter := 0
    }
  }
}
