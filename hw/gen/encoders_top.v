// Generator : SpinalHDL v1.12.3    git head : 591e64062329e5e2e2b81f4d52422948053edb97
// Component : encoders_top

`timescale 1ns/1ps

module encoders_top (
  input  wire          reset_i,
  input  wire          OUTENC_read_strobe_i,
  output wire [31:0]   OUTENC_read_data_o,
  output wire          OUTENC_read_ack_o,
  input  wire          OUTENC_write_strobe_i,
  output wire          OUTENC_write_ack_o,
  input  wire          INENC_read_strobe_i,
  output wire [31:0]   INENC_read_data_o,
  output wire          INENC_read_ack_o,
  input  wire          INENC_write_strobe_i,
  output wire          INENC_write_ack_o,
  input  wire [9:0]    read_address_i,
  input  wire [9:0]    write_address_i,
  input  wire [31:0]   write_data_i,
  output reg  [3:0]    OUTENC_CONN_OUT_o,
  output reg  [3:0]    INENC_CONN_OUT_o,
  inout  wire [3:0]    Am0_pad_io,
  inout  wire [3:0]    Bm0_pad_io,
  inout  wire [3:0]    Zm0_pad_io,
  inout  wire [3:0]    As0_pad_io,
  inout  wire [3:0]    Bs0_pad_io,
  inout  wire [3:0]    Zs0_pad_io,
  output reg  [3:0]    clk_int_o,
  output reg  [3:0]    inenc_a_o,
  output reg  [3:0]    inenc_b_o,
  output reg  [3:0]    inenc_z_o,
  output reg  [3:0]    inenc_data_o,
  input  wire [127:0]  bit_bus_i,
  input  wire [31:0]   pos_bus_i_0,
  input  wire [31:0]   pos_bus_i_1,
  input  wire [31:0]   pos_bus_i_2,
  input  wire [31:0]   pos_bus_i_3,
  input  wire [31:0]   pos_bus_i_4,
  input  wire [31:0]   pos_bus_i_5,
  input  wire [31:0]   pos_bus_i_6,
  input  wire [31:0]   pos_bus_i_7,
  input  wire [31:0]   pos_bus_i_8,
  input  wire [31:0]   pos_bus_i_9,
  input  wire [31:0]   pos_bus_i_10,
  input  wire [31:0]   pos_bus_i_11,
  input  wire [31:0]   pos_bus_i_12,
  input  wire [31:0]   pos_bus_i_13,
  input  wire [31:0]   pos_bus_i_14,
  input  wire [31:0]   pos_bus_i_15,
  input  wire [31:0]   pos_bus_i_16,
  input  wire [31:0]   pos_bus_i_17,
  input  wire [31:0]   pos_bus_i_18,
  input  wire [31:0]   pos_bus_i_19,
  input  wire [31:0]   pos_bus_i_20,
  input  wire [31:0]   pos_bus_i_21,
  input  wire [31:0]   pos_bus_i_22,
  input  wire [31:0]   pos_bus_i_23,
  input  wire [31:0]   pos_bus_i_24,
  input  wire [31:0]   pos_bus_i_25,
  input  wire [31:0]   pos_bus_i_26,
  input  wire [31:0]   pos_bus_i_27,
  input  wire [31:0]   pos_bus_i_28,
  input  wire [31:0]   pos_bus_i_29,
  input  wire [31:0]   pos_bus_i_30,
  input  wire [31:0]   pos_bus_i_31,
  input  wire [31:0]   DCARD_MODE_i_0,
  input  wire [31:0]   DCARD_MODE_i_1,
  input  wire [31:0]   DCARD_MODE_i_2,
  input  wire [31:0]   DCARD_MODE_i_3,
  output wire [31:0]   posn_o_0,
  output wire [31:0]   posn_o_1,
  output wire [31:0]   posn_o_2,
  output wire [31:0]   posn_o_3,
  output wire [31:0]   OUTENC_PROTOCOL_o_0,
  output wire [31:0]   OUTENC_PROTOCOL_o_1,
  output wire [31:0]   OUTENC_PROTOCOL_o_2,
  output wire [31:0]   OUTENC_PROTOCOL_o_3,
  output reg  [3:0]    OUTENC_PROTOCOL_WSTB_o,
  output wire [31:0]   INENC_PROTOCOL_o_0,
  output wire [31:0]   INENC_PROTOCOL_o_1,
  output wire [31:0]   INENC_PROTOCOL_o_2,
  output wire [31:0]   INENC_PROTOCOL_o_3,
  output reg  [3:0]    INENC_PROTOCOL_WSTB_o,
  input  wire          clk_i
);

  wire                encoders_block_4_OUTENC_read_strobe_i;
  wire                encoders_block_4_OUTENC_write_strobe_i;
  wire                encoders_block_4_INENC_read_strobe_i;
  wire                encoders_block_4_INENC_write_strobe_i;
  wire       [5:0]    encoders_block_4_read_address_i;
  wire       [5:0]    encoders_block_4_write_address_i;
  wire                encoders_block_5_OUTENC_read_strobe_i;
  wire                encoders_block_5_OUTENC_write_strobe_i;
  wire                encoders_block_5_INENC_read_strobe_i;
  wire                encoders_block_5_INENC_write_strobe_i;
  wire       [5:0]    encoders_block_5_read_address_i;
  wire       [5:0]    encoders_block_5_write_address_i;
  wire                encoders_block_6_OUTENC_read_strobe_i;
  wire                encoders_block_6_OUTENC_write_strobe_i;
  wire                encoders_block_6_INENC_read_strobe_i;
  wire                encoders_block_6_INENC_write_strobe_i;
  wire       [5:0]    encoders_block_6_read_address_i;
  wire       [5:0]    encoders_block_6_write_address_i;
  wire                encoders_block_7_OUTENC_read_strobe_i;
  wire                encoders_block_7_OUTENC_write_strobe_i;
  wire                encoders_block_7_INENC_read_strobe_i;
  wire                encoders_block_7_INENC_write_strobe_i;
  wire       [5:0]    encoders_block_7_read_address_i;
  wire       [5:0]    encoders_block_7_write_address_i;
  wire       [31:0]   encoders_block_4_OUTENC_read_data_o;
  wire                encoders_block_4_OUTENC_read_ack_o;
  wire                encoders_block_4_OUTENC_write_ack_o;
  wire       [31:0]   encoders_block_4_INENC_read_data_o;
  wire                encoders_block_4_INENC_read_ack_o;
  wire                encoders_block_4_INENC_write_ack_o;
  wire                encoders_block_4_INENC_A_o;
  wire                encoders_block_4_INENC_B_o;
  wire                encoders_block_4_INENC_Z_o;
  wire                encoders_block_4_INENC_DATA_o;
  wire       [31:0]   encoders_block_4_OUTENC_PROTOCOL_o;
  wire                encoders_block_4_OUTENC_PROTOCOL_WSTB_o;
  wire       [31:0]   encoders_block_4_INENC_PROTOCOL_o;
  wire                encoders_block_4_INENC_PROTOCOL_WSTB_o;
  wire                encoders_block_4_OUTENC_CONN_OUT_o;
  wire                encoders_block_4_INENC_CONN_OUT_o;
  wire                encoders_block_4_clk_int_o;
  wire       [31:0]   encoders_block_4_posn_o;
  wire       [31:0]   encoders_block_5_OUTENC_read_data_o;
  wire                encoders_block_5_OUTENC_read_ack_o;
  wire                encoders_block_5_OUTENC_write_ack_o;
  wire       [31:0]   encoders_block_5_INENC_read_data_o;
  wire                encoders_block_5_INENC_read_ack_o;
  wire                encoders_block_5_INENC_write_ack_o;
  wire                encoders_block_5_INENC_A_o;
  wire                encoders_block_5_INENC_B_o;
  wire                encoders_block_5_INENC_Z_o;
  wire                encoders_block_5_INENC_DATA_o;
  wire       [31:0]   encoders_block_5_OUTENC_PROTOCOL_o;
  wire                encoders_block_5_OUTENC_PROTOCOL_WSTB_o;
  wire       [31:0]   encoders_block_5_INENC_PROTOCOL_o;
  wire                encoders_block_5_INENC_PROTOCOL_WSTB_o;
  wire                encoders_block_5_OUTENC_CONN_OUT_o;
  wire                encoders_block_5_INENC_CONN_OUT_o;
  wire                encoders_block_5_clk_int_o;
  wire       [31:0]   encoders_block_5_posn_o;
  wire       [31:0]   encoders_block_6_OUTENC_read_data_o;
  wire                encoders_block_6_OUTENC_read_ack_o;
  wire                encoders_block_6_OUTENC_write_ack_o;
  wire       [31:0]   encoders_block_6_INENC_read_data_o;
  wire                encoders_block_6_INENC_read_ack_o;
  wire                encoders_block_6_INENC_write_ack_o;
  wire                encoders_block_6_INENC_A_o;
  wire                encoders_block_6_INENC_B_o;
  wire                encoders_block_6_INENC_Z_o;
  wire                encoders_block_6_INENC_DATA_o;
  wire       [31:0]   encoders_block_6_OUTENC_PROTOCOL_o;
  wire                encoders_block_6_OUTENC_PROTOCOL_WSTB_o;
  wire       [31:0]   encoders_block_6_INENC_PROTOCOL_o;
  wire                encoders_block_6_INENC_PROTOCOL_WSTB_o;
  wire                encoders_block_6_OUTENC_CONN_OUT_o;
  wire                encoders_block_6_INENC_CONN_OUT_o;
  wire                encoders_block_6_clk_int_o;
  wire       [31:0]   encoders_block_6_posn_o;
  wire       [31:0]   encoders_block_7_OUTENC_read_data_o;
  wire                encoders_block_7_OUTENC_read_ack_o;
  wire                encoders_block_7_OUTENC_write_ack_o;
  wire       [31:0]   encoders_block_7_INENC_read_data_o;
  wire                encoders_block_7_INENC_read_ack_o;
  wire                encoders_block_7_INENC_write_ack_o;
  wire                encoders_block_7_INENC_A_o;
  wire                encoders_block_7_INENC_B_o;
  wire                encoders_block_7_INENC_Z_o;
  wire                encoders_block_7_INENC_DATA_o;
  wire       [31:0]   encoders_block_7_OUTENC_PROTOCOL_o;
  wire                encoders_block_7_OUTENC_PROTOCOL_WSTB_o;
  wire       [31:0]   encoders_block_7_INENC_PROTOCOL_o;
  wire                encoders_block_7_INENC_PROTOCOL_WSTB_o;
  wire                encoders_block_7_OUTENC_CONN_OUT_o;
  wire                encoders_block_7_INENC_CONN_OUT_o;
  wire                encoders_block_7_clk_int_o;
  wire       [31:0]   encoders_block_7_posn_o;
  reg        [31:0]   _zz_OUTENC_read_data_o;
  wire       [1:0]    _zz_OUTENC_read_data_o_1;
  reg        [31:0]   _zz_INENC_read_data_o;
  wire       [1:0]    _zz_INENC_read_data_o_1;
  reg        [3:0]    OUTENC_read_ack;
  reg        [3:0]    OUTENC_write_ack;
  reg        [3:0]    INENC_read_ack;
  reg        [3:0]    INENC_write_ack;
  wire       [31:0]   OUTENC_read_data_0;
  wire       [31:0]   OUTENC_read_data_1;
  wire       [31:0]   OUTENC_read_data_2;
  wire       [31:0]   OUTENC_read_data_3;
  wire       [31:0]   INENC_read_data_0;
  wire       [31:0]   INENC_read_data_1;
  wire       [31:0]   INENC_read_data_2;
  wire       [31:0]   INENC_read_data_3;
  wire       [3:0]    readIdx;
  wire                _zz_OUTENC_read_strobe_i;
  wire                _zz_OUTENC_write_strobe_i;
  wire                _zz_OUTENC_read_strobe_i_1;
  wire                _zz_OUTENC_write_strobe_i_1;
  wire                _zz_OUTENC_read_strobe_i_2;
  wire                _zz_OUTENC_write_strobe_i_2;
  wire                _zz_OUTENC_read_strobe_i_3;
  wire                _zz_OUTENC_write_strobe_i_3;

  assign _zz_OUTENC_read_data_o_1 = readIdx[1:0];
  assign _zz_INENC_read_data_o_1 = readIdx[1:0];
  encoders_block encoders_block_4 (
    .reset_i                (reset_i                                  ), //i
    .OUTENC_read_strobe_i   (encoders_block_4_OUTENC_read_strobe_i    ), //i
    .OUTENC_read_data_o     (encoders_block_4_OUTENC_read_data_o[31:0]), //o
    .OUTENC_read_ack_o      (encoders_block_4_OUTENC_read_ack_o       ), //o
    .OUTENC_write_strobe_i  (encoders_block_4_OUTENC_write_strobe_i   ), //i
    .OUTENC_write_ack_o     (encoders_block_4_OUTENC_write_ack_o      ), //o
    .INENC_read_strobe_i    (encoders_block_4_INENC_read_strobe_i     ), //i
    .INENC_read_data_o      (encoders_block_4_INENC_read_data_o[31:0] ), //o
    .INENC_read_ack_o       (encoders_block_4_INENC_read_ack_o        ), //o
    .INENC_write_strobe_i   (encoders_block_4_INENC_write_strobe_i    ), //i
    .INENC_write_ack_o      (encoders_block_4_INENC_write_ack_o       ), //o
    .read_address_i         (encoders_block_4_read_address_i[5:0]     ), //i
    .write_address_i        (encoders_block_4_write_address_i[5:0]    ), //i
    .write_data_i           (write_data_i[31:0]                       ), //i
    .INENC_A_o              (encoders_block_4_INENC_A_o               ), //o
    .INENC_B_o              (encoders_block_4_INENC_B_o               ), //o
    .INENC_Z_o              (encoders_block_4_INENC_Z_o               ), //o
    .INENC_DATA_o           (encoders_block_4_INENC_DATA_o            ), //o
    .OUTENC_PROTOCOL_o      (encoders_block_4_OUTENC_PROTOCOL_o[31:0] ), //o
    .OUTENC_PROTOCOL_WSTB_o (encoders_block_4_OUTENC_PROTOCOL_WSTB_o  ), //o
    .INENC_PROTOCOL_o       (encoders_block_4_INENC_PROTOCOL_o[31:0]  ), //o
    .INENC_PROTOCOL_WSTB_o  (encoders_block_4_INENC_PROTOCOL_WSTB_o   ), //o
    .OUTENC_CONN_OUT_o      (encoders_block_4_OUTENC_CONN_OUT_o       ), //o
    .INENC_CONN_OUT_o       (encoders_block_4_INENC_CONN_OUT_o        ), //o
    .clk_int_o              (encoders_block_4_clk_int_o               ), //o
    .Am0_pad_io             (Am0_pad_io[0]                            ), //~
    .Bm0_pad_io             (Bm0_pad_io[0]                            ), //~
    .Zm0_pad_io             (Zm0_pad_io[0]                            ), //~
    .As0_pad_io             (As0_pad_io[0]                            ), //~
    .Bs0_pad_io             (Bs0_pad_io[0]                            ), //~
    .Zs0_pad_io             (Zs0_pad_io[0]                            ), //~
    .DCARD_MODE_i           (DCARD_MODE_i_0[31:0]                     ), //i
    .bit_bus_i              (bit_bus_i[127:0]                         ), //i
    .pos_bus_i_0            (pos_bus_i_0[31:0]                        ), //i
    .pos_bus_i_1            (pos_bus_i_1[31:0]                        ), //i
    .pos_bus_i_2            (pos_bus_i_2[31:0]                        ), //i
    .pos_bus_i_3            (pos_bus_i_3[31:0]                        ), //i
    .pos_bus_i_4            (pos_bus_i_4[31:0]                        ), //i
    .pos_bus_i_5            (pos_bus_i_5[31:0]                        ), //i
    .pos_bus_i_6            (pos_bus_i_6[31:0]                        ), //i
    .pos_bus_i_7            (pos_bus_i_7[31:0]                        ), //i
    .pos_bus_i_8            (pos_bus_i_8[31:0]                        ), //i
    .pos_bus_i_9            (pos_bus_i_9[31:0]                        ), //i
    .pos_bus_i_10           (pos_bus_i_10[31:0]                       ), //i
    .pos_bus_i_11           (pos_bus_i_11[31:0]                       ), //i
    .pos_bus_i_12           (pos_bus_i_12[31:0]                       ), //i
    .pos_bus_i_13           (pos_bus_i_13[31:0]                       ), //i
    .pos_bus_i_14           (pos_bus_i_14[31:0]                       ), //i
    .pos_bus_i_15           (pos_bus_i_15[31:0]                       ), //i
    .pos_bus_i_16           (pos_bus_i_16[31:0]                       ), //i
    .pos_bus_i_17           (pos_bus_i_17[31:0]                       ), //i
    .pos_bus_i_18           (pos_bus_i_18[31:0]                       ), //i
    .pos_bus_i_19           (pos_bus_i_19[31:0]                       ), //i
    .pos_bus_i_20           (pos_bus_i_20[31:0]                       ), //i
    .pos_bus_i_21           (pos_bus_i_21[31:0]                       ), //i
    .pos_bus_i_22           (pos_bus_i_22[31:0]                       ), //i
    .pos_bus_i_23           (pos_bus_i_23[31:0]                       ), //i
    .pos_bus_i_24           (pos_bus_i_24[31:0]                       ), //i
    .pos_bus_i_25           (pos_bus_i_25[31:0]                       ), //i
    .pos_bus_i_26           (pos_bus_i_26[31:0]                       ), //i
    .pos_bus_i_27           (pos_bus_i_27[31:0]                       ), //i
    .pos_bus_i_28           (pos_bus_i_28[31:0]                       ), //i
    .pos_bus_i_29           (pos_bus_i_29[31:0]                       ), //i
    .pos_bus_i_30           (pos_bus_i_30[31:0]                       ), //i
    .pos_bus_i_31           (pos_bus_i_31[31:0]                       ), //i
    .posn_o                 (encoders_block_4_posn_o[31:0]            ), //o
    .clk_i                  (clk_i                                    )  //i
  );
  encoders_block encoders_block_5 (
    .reset_i                (reset_i                                  ), //i
    .OUTENC_read_strobe_i   (encoders_block_5_OUTENC_read_strobe_i    ), //i
    .OUTENC_read_data_o     (encoders_block_5_OUTENC_read_data_o[31:0]), //o
    .OUTENC_read_ack_o      (encoders_block_5_OUTENC_read_ack_o       ), //o
    .OUTENC_write_strobe_i  (encoders_block_5_OUTENC_write_strobe_i   ), //i
    .OUTENC_write_ack_o     (encoders_block_5_OUTENC_write_ack_o      ), //o
    .INENC_read_strobe_i    (encoders_block_5_INENC_read_strobe_i     ), //i
    .INENC_read_data_o      (encoders_block_5_INENC_read_data_o[31:0] ), //o
    .INENC_read_ack_o       (encoders_block_5_INENC_read_ack_o        ), //o
    .INENC_write_strobe_i   (encoders_block_5_INENC_write_strobe_i    ), //i
    .INENC_write_ack_o      (encoders_block_5_INENC_write_ack_o       ), //o
    .read_address_i         (encoders_block_5_read_address_i[5:0]     ), //i
    .write_address_i        (encoders_block_5_write_address_i[5:0]    ), //i
    .write_data_i           (write_data_i[31:0]                       ), //i
    .INENC_A_o              (encoders_block_5_INENC_A_o               ), //o
    .INENC_B_o              (encoders_block_5_INENC_B_o               ), //o
    .INENC_Z_o              (encoders_block_5_INENC_Z_o               ), //o
    .INENC_DATA_o           (encoders_block_5_INENC_DATA_o            ), //o
    .OUTENC_PROTOCOL_o      (encoders_block_5_OUTENC_PROTOCOL_o[31:0] ), //o
    .OUTENC_PROTOCOL_WSTB_o (encoders_block_5_OUTENC_PROTOCOL_WSTB_o  ), //o
    .INENC_PROTOCOL_o       (encoders_block_5_INENC_PROTOCOL_o[31:0]  ), //o
    .INENC_PROTOCOL_WSTB_o  (encoders_block_5_INENC_PROTOCOL_WSTB_o   ), //o
    .OUTENC_CONN_OUT_o      (encoders_block_5_OUTENC_CONN_OUT_o       ), //o
    .INENC_CONN_OUT_o       (encoders_block_5_INENC_CONN_OUT_o        ), //o
    .clk_int_o              (encoders_block_5_clk_int_o               ), //o
    .Am0_pad_io             (Am0_pad_io[1]                            ), //~
    .Bm0_pad_io             (Bm0_pad_io[1]                            ), //~
    .Zm0_pad_io             (Zm0_pad_io[1]                            ), //~
    .As0_pad_io             (As0_pad_io[1]                            ), //~
    .Bs0_pad_io             (Bs0_pad_io[1]                            ), //~
    .Zs0_pad_io             (Zs0_pad_io[1]                            ), //~
    .DCARD_MODE_i           (DCARD_MODE_i_1[31:0]                     ), //i
    .bit_bus_i              (bit_bus_i[127:0]                         ), //i
    .pos_bus_i_0            (pos_bus_i_0[31:0]                        ), //i
    .pos_bus_i_1            (pos_bus_i_1[31:0]                        ), //i
    .pos_bus_i_2            (pos_bus_i_2[31:0]                        ), //i
    .pos_bus_i_3            (pos_bus_i_3[31:0]                        ), //i
    .pos_bus_i_4            (pos_bus_i_4[31:0]                        ), //i
    .pos_bus_i_5            (pos_bus_i_5[31:0]                        ), //i
    .pos_bus_i_6            (pos_bus_i_6[31:0]                        ), //i
    .pos_bus_i_7            (pos_bus_i_7[31:0]                        ), //i
    .pos_bus_i_8            (pos_bus_i_8[31:0]                        ), //i
    .pos_bus_i_9            (pos_bus_i_9[31:0]                        ), //i
    .pos_bus_i_10           (pos_bus_i_10[31:0]                       ), //i
    .pos_bus_i_11           (pos_bus_i_11[31:0]                       ), //i
    .pos_bus_i_12           (pos_bus_i_12[31:0]                       ), //i
    .pos_bus_i_13           (pos_bus_i_13[31:0]                       ), //i
    .pos_bus_i_14           (pos_bus_i_14[31:0]                       ), //i
    .pos_bus_i_15           (pos_bus_i_15[31:0]                       ), //i
    .pos_bus_i_16           (pos_bus_i_16[31:0]                       ), //i
    .pos_bus_i_17           (pos_bus_i_17[31:0]                       ), //i
    .pos_bus_i_18           (pos_bus_i_18[31:0]                       ), //i
    .pos_bus_i_19           (pos_bus_i_19[31:0]                       ), //i
    .pos_bus_i_20           (pos_bus_i_20[31:0]                       ), //i
    .pos_bus_i_21           (pos_bus_i_21[31:0]                       ), //i
    .pos_bus_i_22           (pos_bus_i_22[31:0]                       ), //i
    .pos_bus_i_23           (pos_bus_i_23[31:0]                       ), //i
    .pos_bus_i_24           (pos_bus_i_24[31:0]                       ), //i
    .pos_bus_i_25           (pos_bus_i_25[31:0]                       ), //i
    .pos_bus_i_26           (pos_bus_i_26[31:0]                       ), //i
    .pos_bus_i_27           (pos_bus_i_27[31:0]                       ), //i
    .pos_bus_i_28           (pos_bus_i_28[31:0]                       ), //i
    .pos_bus_i_29           (pos_bus_i_29[31:0]                       ), //i
    .pos_bus_i_30           (pos_bus_i_30[31:0]                       ), //i
    .pos_bus_i_31           (pos_bus_i_31[31:0]                       ), //i
    .posn_o                 (encoders_block_5_posn_o[31:0]            ), //o
    .clk_i                  (clk_i                                    )  //i
  );
  encoders_block encoders_block_6 (
    .reset_i                (reset_i                                  ), //i
    .OUTENC_read_strobe_i   (encoders_block_6_OUTENC_read_strobe_i    ), //i
    .OUTENC_read_data_o     (encoders_block_6_OUTENC_read_data_o[31:0]), //o
    .OUTENC_read_ack_o      (encoders_block_6_OUTENC_read_ack_o       ), //o
    .OUTENC_write_strobe_i  (encoders_block_6_OUTENC_write_strobe_i   ), //i
    .OUTENC_write_ack_o     (encoders_block_6_OUTENC_write_ack_o      ), //o
    .INENC_read_strobe_i    (encoders_block_6_INENC_read_strobe_i     ), //i
    .INENC_read_data_o      (encoders_block_6_INENC_read_data_o[31:0] ), //o
    .INENC_read_ack_o       (encoders_block_6_INENC_read_ack_o        ), //o
    .INENC_write_strobe_i   (encoders_block_6_INENC_write_strobe_i    ), //i
    .INENC_write_ack_o      (encoders_block_6_INENC_write_ack_o       ), //o
    .read_address_i         (encoders_block_6_read_address_i[5:0]     ), //i
    .write_address_i        (encoders_block_6_write_address_i[5:0]    ), //i
    .write_data_i           (write_data_i[31:0]                       ), //i
    .INENC_A_o              (encoders_block_6_INENC_A_o               ), //o
    .INENC_B_o              (encoders_block_6_INENC_B_o               ), //o
    .INENC_Z_o              (encoders_block_6_INENC_Z_o               ), //o
    .INENC_DATA_o           (encoders_block_6_INENC_DATA_o            ), //o
    .OUTENC_PROTOCOL_o      (encoders_block_6_OUTENC_PROTOCOL_o[31:0] ), //o
    .OUTENC_PROTOCOL_WSTB_o (encoders_block_6_OUTENC_PROTOCOL_WSTB_o  ), //o
    .INENC_PROTOCOL_o       (encoders_block_6_INENC_PROTOCOL_o[31:0]  ), //o
    .INENC_PROTOCOL_WSTB_o  (encoders_block_6_INENC_PROTOCOL_WSTB_o   ), //o
    .OUTENC_CONN_OUT_o      (encoders_block_6_OUTENC_CONN_OUT_o       ), //o
    .INENC_CONN_OUT_o       (encoders_block_6_INENC_CONN_OUT_o        ), //o
    .clk_int_o              (encoders_block_6_clk_int_o               ), //o
    .Am0_pad_io             (Am0_pad_io[2]                            ), //~
    .Bm0_pad_io             (Bm0_pad_io[2]                            ), //~
    .Zm0_pad_io             (Zm0_pad_io[2]                            ), //~
    .As0_pad_io             (As0_pad_io[2]                            ), //~
    .Bs0_pad_io             (Bs0_pad_io[2]                            ), //~
    .Zs0_pad_io             (Zs0_pad_io[2]                            ), //~
    .DCARD_MODE_i           (DCARD_MODE_i_2[31:0]                     ), //i
    .bit_bus_i              (bit_bus_i[127:0]                         ), //i
    .pos_bus_i_0            (pos_bus_i_0[31:0]                        ), //i
    .pos_bus_i_1            (pos_bus_i_1[31:0]                        ), //i
    .pos_bus_i_2            (pos_bus_i_2[31:0]                        ), //i
    .pos_bus_i_3            (pos_bus_i_3[31:0]                        ), //i
    .pos_bus_i_4            (pos_bus_i_4[31:0]                        ), //i
    .pos_bus_i_5            (pos_bus_i_5[31:0]                        ), //i
    .pos_bus_i_6            (pos_bus_i_6[31:0]                        ), //i
    .pos_bus_i_7            (pos_bus_i_7[31:0]                        ), //i
    .pos_bus_i_8            (pos_bus_i_8[31:0]                        ), //i
    .pos_bus_i_9            (pos_bus_i_9[31:0]                        ), //i
    .pos_bus_i_10           (pos_bus_i_10[31:0]                       ), //i
    .pos_bus_i_11           (pos_bus_i_11[31:0]                       ), //i
    .pos_bus_i_12           (pos_bus_i_12[31:0]                       ), //i
    .pos_bus_i_13           (pos_bus_i_13[31:0]                       ), //i
    .pos_bus_i_14           (pos_bus_i_14[31:0]                       ), //i
    .pos_bus_i_15           (pos_bus_i_15[31:0]                       ), //i
    .pos_bus_i_16           (pos_bus_i_16[31:0]                       ), //i
    .pos_bus_i_17           (pos_bus_i_17[31:0]                       ), //i
    .pos_bus_i_18           (pos_bus_i_18[31:0]                       ), //i
    .pos_bus_i_19           (pos_bus_i_19[31:0]                       ), //i
    .pos_bus_i_20           (pos_bus_i_20[31:0]                       ), //i
    .pos_bus_i_21           (pos_bus_i_21[31:0]                       ), //i
    .pos_bus_i_22           (pos_bus_i_22[31:0]                       ), //i
    .pos_bus_i_23           (pos_bus_i_23[31:0]                       ), //i
    .pos_bus_i_24           (pos_bus_i_24[31:0]                       ), //i
    .pos_bus_i_25           (pos_bus_i_25[31:0]                       ), //i
    .pos_bus_i_26           (pos_bus_i_26[31:0]                       ), //i
    .pos_bus_i_27           (pos_bus_i_27[31:0]                       ), //i
    .pos_bus_i_28           (pos_bus_i_28[31:0]                       ), //i
    .pos_bus_i_29           (pos_bus_i_29[31:0]                       ), //i
    .pos_bus_i_30           (pos_bus_i_30[31:0]                       ), //i
    .pos_bus_i_31           (pos_bus_i_31[31:0]                       ), //i
    .posn_o                 (encoders_block_6_posn_o[31:0]            ), //o
    .clk_i                  (clk_i                                    )  //i
  );
  encoders_block encoders_block_7 (
    .reset_i                (reset_i                                  ), //i
    .OUTENC_read_strobe_i   (encoders_block_7_OUTENC_read_strobe_i    ), //i
    .OUTENC_read_data_o     (encoders_block_7_OUTENC_read_data_o[31:0]), //o
    .OUTENC_read_ack_o      (encoders_block_7_OUTENC_read_ack_o       ), //o
    .OUTENC_write_strobe_i  (encoders_block_7_OUTENC_write_strobe_i   ), //i
    .OUTENC_write_ack_o     (encoders_block_7_OUTENC_write_ack_o      ), //o
    .INENC_read_strobe_i    (encoders_block_7_INENC_read_strobe_i     ), //i
    .INENC_read_data_o      (encoders_block_7_INENC_read_data_o[31:0] ), //o
    .INENC_read_ack_o       (encoders_block_7_INENC_read_ack_o        ), //o
    .INENC_write_strobe_i   (encoders_block_7_INENC_write_strobe_i    ), //i
    .INENC_write_ack_o      (encoders_block_7_INENC_write_ack_o       ), //o
    .read_address_i         (encoders_block_7_read_address_i[5:0]     ), //i
    .write_address_i        (encoders_block_7_write_address_i[5:0]    ), //i
    .write_data_i           (write_data_i[31:0]                       ), //i
    .INENC_A_o              (encoders_block_7_INENC_A_o               ), //o
    .INENC_B_o              (encoders_block_7_INENC_B_o               ), //o
    .INENC_Z_o              (encoders_block_7_INENC_Z_o               ), //o
    .INENC_DATA_o           (encoders_block_7_INENC_DATA_o            ), //o
    .OUTENC_PROTOCOL_o      (encoders_block_7_OUTENC_PROTOCOL_o[31:0] ), //o
    .OUTENC_PROTOCOL_WSTB_o (encoders_block_7_OUTENC_PROTOCOL_WSTB_o  ), //o
    .INENC_PROTOCOL_o       (encoders_block_7_INENC_PROTOCOL_o[31:0]  ), //o
    .INENC_PROTOCOL_WSTB_o  (encoders_block_7_INENC_PROTOCOL_WSTB_o   ), //o
    .OUTENC_CONN_OUT_o      (encoders_block_7_OUTENC_CONN_OUT_o       ), //o
    .INENC_CONN_OUT_o       (encoders_block_7_INENC_CONN_OUT_o        ), //o
    .clk_int_o              (encoders_block_7_clk_int_o               ), //o
    .Am0_pad_io             (Am0_pad_io[3]                            ), //~
    .Bm0_pad_io             (Bm0_pad_io[3]                            ), //~
    .Zm0_pad_io             (Zm0_pad_io[3]                            ), //~
    .As0_pad_io             (As0_pad_io[3]                            ), //~
    .Bs0_pad_io             (Bs0_pad_io[3]                            ), //~
    .Zs0_pad_io             (Zs0_pad_io[3]                            ), //~
    .DCARD_MODE_i           (DCARD_MODE_i_3[31:0]                     ), //i
    .bit_bus_i              (bit_bus_i[127:0]                         ), //i
    .pos_bus_i_0            (pos_bus_i_0[31:0]                        ), //i
    .pos_bus_i_1            (pos_bus_i_1[31:0]                        ), //i
    .pos_bus_i_2            (pos_bus_i_2[31:0]                        ), //i
    .pos_bus_i_3            (pos_bus_i_3[31:0]                        ), //i
    .pos_bus_i_4            (pos_bus_i_4[31:0]                        ), //i
    .pos_bus_i_5            (pos_bus_i_5[31:0]                        ), //i
    .pos_bus_i_6            (pos_bus_i_6[31:0]                        ), //i
    .pos_bus_i_7            (pos_bus_i_7[31:0]                        ), //i
    .pos_bus_i_8            (pos_bus_i_8[31:0]                        ), //i
    .pos_bus_i_9            (pos_bus_i_9[31:0]                        ), //i
    .pos_bus_i_10           (pos_bus_i_10[31:0]                       ), //i
    .pos_bus_i_11           (pos_bus_i_11[31:0]                       ), //i
    .pos_bus_i_12           (pos_bus_i_12[31:0]                       ), //i
    .pos_bus_i_13           (pos_bus_i_13[31:0]                       ), //i
    .pos_bus_i_14           (pos_bus_i_14[31:0]                       ), //i
    .pos_bus_i_15           (pos_bus_i_15[31:0]                       ), //i
    .pos_bus_i_16           (pos_bus_i_16[31:0]                       ), //i
    .pos_bus_i_17           (pos_bus_i_17[31:0]                       ), //i
    .pos_bus_i_18           (pos_bus_i_18[31:0]                       ), //i
    .pos_bus_i_19           (pos_bus_i_19[31:0]                       ), //i
    .pos_bus_i_20           (pos_bus_i_20[31:0]                       ), //i
    .pos_bus_i_21           (pos_bus_i_21[31:0]                       ), //i
    .pos_bus_i_22           (pos_bus_i_22[31:0]                       ), //i
    .pos_bus_i_23           (pos_bus_i_23[31:0]                       ), //i
    .pos_bus_i_24           (pos_bus_i_24[31:0]                       ), //i
    .pos_bus_i_25           (pos_bus_i_25[31:0]                       ), //i
    .pos_bus_i_26           (pos_bus_i_26[31:0]                       ), //i
    .pos_bus_i_27           (pos_bus_i_27[31:0]                       ), //i
    .pos_bus_i_28           (pos_bus_i_28[31:0]                       ), //i
    .pos_bus_i_29           (pos_bus_i_29[31:0]                       ), //i
    .pos_bus_i_30           (pos_bus_i_30[31:0]                       ), //i
    .pos_bus_i_31           (pos_bus_i_31[31:0]                       ), //i
    .posn_o                 (encoders_block_7_posn_o[31:0]            ), //o
    .clk_i                  (clk_i                                    )  //i
  );
  always @(*) begin
    case(_zz_OUTENC_read_data_o_1)
      2'b00 : _zz_OUTENC_read_data_o = OUTENC_read_data_0;
      2'b01 : _zz_OUTENC_read_data_o = OUTENC_read_data_1;
      2'b10 : _zz_OUTENC_read_data_o = OUTENC_read_data_2;
      default : _zz_OUTENC_read_data_o = OUTENC_read_data_3;
    endcase
  end

  always @(*) begin
    case(_zz_INENC_read_data_o_1)
      2'b00 : _zz_INENC_read_data_o = INENC_read_data_0;
      2'b01 : _zz_INENC_read_data_o = INENC_read_data_1;
      2'b10 : _zz_INENC_read_data_o = INENC_read_data_2;
      default : _zz_INENC_read_data_o = INENC_read_data_3;
    endcase
  end

  assign OUTENC_write_ack_o = (|OUTENC_write_ack);
  assign OUTENC_read_ack_o = (|OUTENC_read_ack);
  assign INENC_write_ack_o = (|INENC_write_ack);
  assign INENC_read_ack_o = (|INENC_read_ack);
  assign readIdx = read_address_i[9 : 6];
  assign OUTENC_read_data_o = _zz_OUTENC_read_data_o;
  assign INENC_read_data_o = _zz_INENC_read_data_o;
  assign _zz_OUTENC_read_strobe_i = (read_address_i[9 : 6] == 4'b0000);
  assign _zz_OUTENC_write_strobe_i = (write_address_i[9 : 6] == 4'b0000);
  assign encoders_block_4_OUTENC_read_strobe_i = (_zz_OUTENC_read_strobe_i && OUTENC_read_strobe_i);
  assign OUTENC_read_data_0 = encoders_block_4_OUTENC_read_data_o;
  always @(*) begin
    OUTENC_read_ack[0] = encoders_block_4_OUTENC_read_ack_o;
    OUTENC_read_ack[1] = encoders_block_5_OUTENC_read_ack_o;
    OUTENC_read_ack[2] = encoders_block_6_OUTENC_read_ack_o;
    OUTENC_read_ack[3] = encoders_block_7_OUTENC_read_ack_o;
  end

  assign encoders_block_4_OUTENC_write_strobe_i = (_zz_OUTENC_write_strobe_i && OUTENC_write_strobe_i);
  always @(*) begin
    OUTENC_write_ack[0] = encoders_block_4_OUTENC_write_ack_o;
    OUTENC_write_ack[1] = encoders_block_5_OUTENC_write_ack_o;
    OUTENC_write_ack[2] = encoders_block_6_OUTENC_write_ack_o;
    OUTENC_write_ack[3] = encoders_block_7_OUTENC_write_ack_o;
  end

  assign encoders_block_4_INENC_read_strobe_i = (_zz_OUTENC_read_strobe_i && INENC_read_strobe_i);
  assign INENC_read_data_0 = encoders_block_4_INENC_read_data_o;
  always @(*) begin
    INENC_read_ack[0] = encoders_block_4_INENC_read_ack_o;
    INENC_read_ack[1] = encoders_block_5_INENC_read_ack_o;
    INENC_read_ack[2] = encoders_block_6_INENC_read_ack_o;
    INENC_read_ack[3] = encoders_block_7_INENC_read_ack_o;
  end

  assign encoders_block_4_INENC_write_strobe_i = (_zz_OUTENC_write_strobe_i && INENC_write_strobe_i);
  always @(*) begin
    INENC_write_ack[0] = encoders_block_4_INENC_write_ack_o;
    INENC_write_ack[1] = encoders_block_5_INENC_write_ack_o;
    INENC_write_ack[2] = encoders_block_6_INENC_write_ack_o;
    INENC_write_ack[3] = encoders_block_7_INENC_write_ack_o;
  end

  assign encoders_block_4_read_address_i = read_address_i[5 : 0];
  assign encoders_block_4_write_address_i = write_address_i[5 : 0];
  always @(*) begin
    OUTENC_CONN_OUT_o[0] = encoders_block_4_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o[1] = encoders_block_5_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o[2] = encoders_block_6_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o[3] = encoders_block_7_OUTENC_CONN_OUT_o;
  end

  always @(*) begin
    INENC_CONN_OUT_o[0] = encoders_block_4_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o[1] = encoders_block_5_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o[2] = encoders_block_6_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o[3] = encoders_block_7_INENC_CONN_OUT_o;
  end

  always @(*) begin
    clk_int_o[0] = encoders_block_4_clk_int_o;
    clk_int_o[1] = encoders_block_5_clk_int_o;
    clk_int_o[2] = encoders_block_6_clk_int_o;
    clk_int_o[3] = encoders_block_7_clk_int_o;
  end

  always @(*) begin
    inenc_a_o[0] = encoders_block_4_INENC_A_o;
    inenc_a_o[1] = encoders_block_5_INENC_A_o;
    inenc_a_o[2] = encoders_block_6_INENC_A_o;
    inenc_a_o[3] = encoders_block_7_INENC_A_o;
  end

  always @(*) begin
    inenc_b_o[0] = encoders_block_4_INENC_B_o;
    inenc_b_o[1] = encoders_block_5_INENC_B_o;
    inenc_b_o[2] = encoders_block_6_INENC_B_o;
    inenc_b_o[3] = encoders_block_7_INENC_B_o;
  end

  always @(*) begin
    inenc_z_o[0] = encoders_block_4_INENC_Z_o;
    inenc_z_o[1] = encoders_block_5_INENC_Z_o;
    inenc_z_o[2] = encoders_block_6_INENC_Z_o;
    inenc_z_o[3] = encoders_block_7_INENC_Z_o;
  end

  always @(*) begin
    inenc_data_o[0] = encoders_block_4_INENC_DATA_o;
    inenc_data_o[1] = encoders_block_5_INENC_DATA_o;
    inenc_data_o[2] = encoders_block_6_INENC_DATA_o;
    inenc_data_o[3] = encoders_block_7_INENC_DATA_o;
  end

  assign OUTENC_PROTOCOL_o_0 = encoders_block_4_OUTENC_PROTOCOL_o;
  always @(*) begin
    OUTENC_PROTOCOL_WSTB_o[0] = encoders_block_4_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o[1] = encoders_block_5_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o[2] = encoders_block_6_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o[3] = encoders_block_7_OUTENC_PROTOCOL_WSTB_o;
  end

  assign INENC_PROTOCOL_o_0 = encoders_block_4_INENC_PROTOCOL_o;
  always @(*) begin
    INENC_PROTOCOL_WSTB_o[0] = encoders_block_4_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o[1] = encoders_block_5_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o[2] = encoders_block_6_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o[3] = encoders_block_7_INENC_PROTOCOL_WSTB_o;
  end

  assign posn_o_0 = encoders_block_4_posn_o;
  assign _zz_OUTENC_read_strobe_i_1 = (read_address_i[9 : 6] == 4'b0001);
  assign _zz_OUTENC_write_strobe_i_1 = (write_address_i[9 : 6] == 4'b0001);
  assign encoders_block_5_OUTENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_1 && OUTENC_read_strobe_i);
  assign OUTENC_read_data_1 = encoders_block_5_OUTENC_read_data_o;
  assign encoders_block_5_OUTENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_1 && OUTENC_write_strobe_i);
  assign encoders_block_5_INENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_1 && INENC_read_strobe_i);
  assign INENC_read_data_1 = encoders_block_5_INENC_read_data_o;
  assign encoders_block_5_INENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_1 && INENC_write_strobe_i);
  assign encoders_block_5_read_address_i = read_address_i[5 : 0];
  assign encoders_block_5_write_address_i = write_address_i[5 : 0];
  assign OUTENC_PROTOCOL_o_1 = encoders_block_5_OUTENC_PROTOCOL_o;
  assign INENC_PROTOCOL_o_1 = encoders_block_5_INENC_PROTOCOL_o;
  assign posn_o_1 = encoders_block_5_posn_o;
  assign _zz_OUTENC_read_strobe_i_2 = (read_address_i[9 : 6] == 4'b0010);
  assign _zz_OUTENC_write_strobe_i_2 = (write_address_i[9 : 6] == 4'b0010);
  assign encoders_block_6_OUTENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_2 && OUTENC_read_strobe_i);
  assign OUTENC_read_data_2 = encoders_block_6_OUTENC_read_data_o;
  assign encoders_block_6_OUTENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_2 && OUTENC_write_strobe_i);
  assign encoders_block_6_INENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_2 && INENC_read_strobe_i);
  assign INENC_read_data_2 = encoders_block_6_INENC_read_data_o;
  assign encoders_block_6_INENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_2 && INENC_write_strobe_i);
  assign encoders_block_6_read_address_i = read_address_i[5 : 0];
  assign encoders_block_6_write_address_i = write_address_i[5 : 0];
  assign OUTENC_PROTOCOL_o_2 = encoders_block_6_OUTENC_PROTOCOL_o;
  assign INENC_PROTOCOL_o_2 = encoders_block_6_INENC_PROTOCOL_o;
  assign posn_o_2 = encoders_block_6_posn_o;
  assign _zz_OUTENC_read_strobe_i_3 = (read_address_i[9 : 6] == 4'b0011);
  assign _zz_OUTENC_write_strobe_i_3 = (write_address_i[9 : 6] == 4'b0011);
  assign encoders_block_7_OUTENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_3 && OUTENC_read_strobe_i);
  assign OUTENC_read_data_3 = encoders_block_7_OUTENC_read_data_o;
  assign encoders_block_7_OUTENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_3 && OUTENC_write_strobe_i);
  assign encoders_block_7_INENC_read_strobe_i = (_zz_OUTENC_read_strobe_i_3 && INENC_read_strobe_i);
  assign INENC_read_data_3 = encoders_block_7_INENC_read_data_o;
  assign encoders_block_7_INENC_write_strobe_i = (_zz_OUTENC_write_strobe_i_3 && INENC_write_strobe_i);
  assign encoders_block_7_read_address_i = read_address_i[5 : 0];
  assign encoders_block_7_write_address_i = write_address_i[5 : 0];
  assign OUTENC_PROTOCOL_o_3 = encoders_block_7_OUTENC_PROTOCOL_o;
  assign INENC_PROTOCOL_o_3 = encoders_block_7_INENC_PROTOCOL_o;
  assign posn_o_3 = encoders_block_7_posn_o;

endmodule

//encoders_block_3 replaced by encoders_block

//encoders_block_2 replaced by encoders_block

//encoders_block_1 replaced by encoders_block

module encoders_block (
  input  wire          reset_i,
  input  wire          OUTENC_read_strobe_i,
  output wire [31:0]   OUTENC_read_data_o,
  output wire          OUTENC_read_ack_o,
  input  wire          OUTENC_write_strobe_i,
  output wire          OUTENC_write_ack_o,
  input  wire          INENC_read_strobe_i,
  output wire [31:0]   INENC_read_data_o,
  output wire          INENC_read_ack_o,
  input  wire          INENC_write_strobe_i,
  output wire          INENC_write_ack_o,
  input  wire [5:0]    read_address_i,
  input  wire [5:0]    write_address_i,
  input  wire [31:0]   write_data_i,
  output wire          INENC_A_o,
  output wire          INENC_B_o,
  output wire          INENC_Z_o,
  output wire          INENC_DATA_o,
  output wire [31:0]   OUTENC_PROTOCOL_o,
  output wire          OUTENC_PROTOCOL_WSTB_o,
  output wire [31:0]   INENC_PROTOCOL_o,
  output wire          INENC_PROTOCOL_WSTB_o,
  output wire          OUTENC_CONN_OUT_o,
  output wire          INENC_CONN_OUT_o,
  output wire          clk_int_o,
  inout  wire          Am0_pad_io,
  inout  wire          Bm0_pad_io,
  inout  wire          Zm0_pad_io,
  inout  wire          As0_pad_io,
  inout  wire          Bs0_pad_io,
  inout  wire          Zs0_pad_io,
  input  wire [31:0]   DCARD_MODE_i,
  input  wire [127:0]  bit_bus_i,
  input  wire [31:0]   pos_bus_i_0,
  input  wire [31:0]   pos_bus_i_1,
  input  wire [31:0]   pos_bus_i_2,
  input  wire [31:0]   pos_bus_i_3,
  input  wire [31:0]   pos_bus_i_4,
  input  wire [31:0]   pos_bus_i_5,
  input  wire [31:0]   pos_bus_i_6,
  input  wire [31:0]   pos_bus_i_7,
  input  wire [31:0]   pos_bus_i_8,
  input  wire [31:0]   pos_bus_i_9,
  input  wire [31:0]   pos_bus_i_10,
  input  wire [31:0]   pos_bus_i_11,
  input  wire [31:0]   pos_bus_i_12,
  input  wire [31:0]   pos_bus_i_13,
  input  wire [31:0]   pos_bus_i_14,
  input  wire [31:0]   pos_bus_i_15,
  input  wire [31:0]   pos_bus_i_16,
  input  wire [31:0]   pos_bus_i_17,
  input  wire [31:0]   pos_bus_i_18,
  input  wire [31:0]   pos_bus_i_19,
  input  wire [31:0]   pos_bus_i_20,
  input  wire [31:0]   pos_bus_i_21,
  input  wire [31:0]   pos_bus_i_22,
  input  wire [31:0]   pos_bus_i_23,
  input  wire [31:0]   pos_bus_i_24,
  input  wire [31:0]   pos_bus_i_25,
  input  wire [31:0]   pos_bus_i_26,
  input  wire [31:0]   pos_bus_i_27,
  input  wire [31:0]   pos_bus_i_28,
  input  wire [31:0]   pos_bus_i_29,
  input  wire [31:0]   pos_bus_i_30,
  input  wire [31:0]   pos_bus_i_31,
  output wire [31:0]   posn_o,
  input  wire          clk_i
);

  wire                encoders_inst_GENERATOR_ERROR_i;
  wire       [2:0]    encoders_inst_OUTENC_PROTOCOL_i;
  wire       [1:0]    encoders_inst_OUTENC_ENCODING_i;
  wire       [7:0]    encoders_inst_OUTENC_BITS_i;
  wire       [2:0]    encoders_inst_INENC_PROTOCOL_i;
  wire       [1:0]    encoders_inst_INENC_ENCODING_i;
  wire                encoders_inst_CLK_SRC_i;
  wire       [15:0]   encoders_inst_DELAY_COMP_i;
  wire       [7:0]    encoders_inst_INENC_BITS_i;
  wire       [4:0]    encoders_inst_LSB_DISCARD_i;
  wire       [4:0]    encoders_inst_MSB_DISCARD_i;
  wire                outenc_ctrl_inst_enable_from_bus;
  wire                outenc_ctrl_inst_a_from_bus;
  wire                outenc_ctrl_inst_b_from_bus;
  wire                outenc_ctrl_inst_z_from_bus;
  wire                outenc_ctrl_inst_data_from_bus;
  wire       [31:0]   outenc_ctrl_inst_val_from_bus;
  wire       [31:0]   outenc_ctrl_inst_GENERATOR_ERROR;
  wire                outenc_ctrl_inst_GENERATOR_ERROR_WSTB;
  wire       [31:0]   outenc_ctrl_inst_PROTOCOL;
  wire                outenc_ctrl_inst_PROTOCOL_WSTB;
  wire       [31:0]   outenc_ctrl_inst_ENCODING;
  wire                outenc_ctrl_inst_ENCODING_WSTB;
  wire       [31:0]   outenc_ctrl_inst_BITS;
  wire                outenc_ctrl_inst_BITS_WSTB;
  wire       [31:0]   outenc_ctrl_inst_QPERIOD;
  wire                outenc_ctrl_inst_QPERIOD_WSTB;
  wire       [31:0]   outenc_ctrl_inst_read_data_o;
  wire                outenc_ctrl_inst_read_ack_o;
  wire                outenc_ctrl_inst_write_ack_o;
  wire                inenc_ctrl_inst_clk_from_bus;
  wire       [31:0]   inenc_ctrl_inst_PROTOCOL;
  wire                inenc_ctrl_inst_PROTOCOL_WSTB;
  wire       [31:0]   inenc_ctrl_inst_ENCODING;
  wire                inenc_ctrl_inst_ENCODING_WSTB;
  wire       [31:0]   inenc_ctrl_inst_CLK_SRC;
  wire                inenc_ctrl_inst_CLK_SRC_WSTB;
  wire       [31:0]   inenc_ctrl_inst_CLK_PERIOD;
  wire                inenc_ctrl_inst_CLK_PERIOD_WSTB;
  wire       [31:0]   inenc_ctrl_inst_FRAME_PERIOD;
  wire                inenc_ctrl_inst_FRAME_PERIOD_WSTB;
  wire       [31:0]   inenc_ctrl_inst_DELAY_COMP;
  wire                inenc_ctrl_inst_DELAY_COMP_WSTB;
  wire       [31:0]   inenc_ctrl_inst_BITS;
  wire                inenc_ctrl_inst_BITS_WSTB;
  wire       [31:0]   inenc_ctrl_inst_LSB_DISCARD;
  wire                inenc_ctrl_inst_LSB_DISCARD_WSTB;
  wire       [31:0]   inenc_ctrl_inst_MSB_DISCARD;
  wire                inenc_ctrl_inst_MSB_DISCARD_WSTB;
  wire       [31:0]   inenc_ctrl_inst_SETP;
  wire                inenc_ctrl_inst_SETP_WSTB;
  wire       [31:0]   inenc_ctrl_inst_RST_ON_Z;
  wire                inenc_ctrl_inst_RST_ON_Z_WSTB;
  wire       [31:0]   inenc_ctrl_inst_read_data_o;
  wire                inenc_ctrl_inst_read_ack_o;
  wire                inenc_ctrl_inst_write_ack_o;
  wire                encoders_inst_INENC_A_o;
  wire                encoders_inst_INENC_B_o;
  wire                encoders_inst_INENC_Z_o;
  wire                encoders_inst_INENC_DATA_o;
  wire                encoders_inst_clk_int_o;
  wire       [31:0]   encoders_inst_OUTENC_HEALTH_o;
  wire       [31:0]   encoders_inst_QSTATE_o;
  wire       [31:0]   encoders_inst_STATUS_o;
  wire       [31:0]   encoders_inst_INENC_HEALTH_o;
  wire       [31:0]   encoders_inst_HOMED_o;
  wire       [31:0]   encoders_inst_posn_o;
  wire       [31:0]   DCARD_TYPE;
  wire                reset;

  outenc_ctrl outenc_ctrl_inst (
    .reset_i              (reset_i                               ), //i
    .bit_bus_i            (bit_bus_i[127:0]                      ), //i
    .pos_bus_i_0          (pos_bus_i_0[31:0]                     ), //i
    .pos_bus_i_1          (pos_bus_i_1[31:0]                     ), //i
    .pos_bus_i_2          (pos_bus_i_2[31:0]                     ), //i
    .pos_bus_i_3          (pos_bus_i_3[31:0]                     ), //i
    .pos_bus_i_4          (pos_bus_i_4[31:0]                     ), //i
    .pos_bus_i_5          (pos_bus_i_5[31:0]                     ), //i
    .pos_bus_i_6          (pos_bus_i_6[31:0]                     ), //i
    .pos_bus_i_7          (pos_bus_i_7[31:0]                     ), //i
    .pos_bus_i_8          (pos_bus_i_8[31:0]                     ), //i
    .pos_bus_i_9          (pos_bus_i_9[31:0]                     ), //i
    .pos_bus_i_10         (pos_bus_i_10[31:0]                    ), //i
    .pos_bus_i_11         (pos_bus_i_11[31:0]                    ), //i
    .pos_bus_i_12         (pos_bus_i_12[31:0]                    ), //i
    .pos_bus_i_13         (pos_bus_i_13[31:0]                    ), //i
    .pos_bus_i_14         (pos_bus_i_14[31:0]                    ), //i
    .pos_bus_i_15         (pos_bus_i_15[31:0]                    ), //i
    .pos_bus_i_16         (pos_bus_i_16[31:0]                    ), //i
    .pos_bus_i_17         (pos_bus_i_17[31:0]                    ), //i
    .pos_bus_i_18         (pos_bus_i_18[31:0]                    ), //i
    .pos_bus_i_19         (pos_bus_i_19[31:0]                    ), //i
    .pos_bus_i_20         (pos_bus_i_20[31:0]                    ), //i
    .pos_bus_i_21         (pos_bus_i_21[31:0]                    ), //i
    .pos_bus_i_22         (pos_bus_i_22[31:0]                    ), //i
    .pos_bus_i_23         (pos_bus_i_23[31:0]                    ), //i
    .pos_bus_i_24         (pos_bus_i_24[31:0]                    ), //i
    .pos_bus_i_25         (pos_bus_i_25[31:0]                    ), //i
    .pos_bus_i_26         (pos_bus_i_26[31:0]                    ), //i
    .pos_bus_i_27         (pos_bus_i_27[31:0]                    ), //i
    .pos_bus_i_28         (pos_bus_i_28[31:0]                    ), //i
    .pos_bus_i_29         (pos_bus_i_29[31:0]                    ), //i
    .pos_bus_i_30         (pos_bus_i_30[31:0]                    ), //i
    .pos_bus_i_31         (pos_bus_i_31[31:0]                    ), //i
    .enable_from_bus      (outenc_ctrl_inst_enable_from_bus      ), //o
    .a_from_bus           (outenc_ctrl_inst_a_from_bus           ), //o
    .b_from_bus           (outenc_ctrl_inst_b_from_bus           ), //o
    .z_from_bus           (outenc_ctrl_inst_z_from_bus           ), //o
    .data_from_bus        (outenc_ctrl_inst_data_from_bus        ), //o
    .val_from_bus         (outenc_ctrl_inst_val_from_bus[31:0]   ), //o
    .GENERATOR_ERROR      (outenc_ctrl_inst_GENERATOR_ERROR[31:0]), //o
    .GENERATOR_ERROR_WSTB (outenc_ctrl_inst_GENERATOR_ERROR_WSTB ), //o
    .PROTOCOL             (outenc_ctrl_inst_PROTOCOL[31:0]       ), //o
    .PROTOCOL_WSTB        (outenc_ctrl_inst_PROTOCOL_WSTB        ), //o
    .ENCODING             (outenc_ctrl_inst_ENCODING[31:0]       ), //o
    .ENCODING_WSTB        (outenc_ctrl_inst_ENCODING_WSTB        ), //o
    .BITS                 (outenc_ctrl_inst_BITS[31:0]           ), //o
    .BITS_WSTB            (outenc_ctrl_inst_BITS_WSTB            ), //o
    .QPERIOD              (outenc_ctrl_inst_QPERIOD[31:0]        ), //o
    .QPERIOD_WSTB         (outenc_ctrl_inst_QPERIOD_WSTB         ), //o
    .HEALTH               (encoders_inst_OUTENC_HEALTH_o[31:0]   ), //i
    .DCARD_TYPE           (DCARD_TYPE[31:0]                      ), //i
    .QSTATE               (encoders_inst_QSTATE_o[31:0]          ), //i
    .read_strobe_i        (OUTENC_read_strobe_i                  ), //i
    .read_address_i       (read_address_i[5:0]                   ), //i
    .read_data_o          (outenc_ctrl_inst_read_data_o[31:0]    ), //o
    .read_ack_o           (outenc_ctrl_inst_read_ack_o           ), //o
    .write_strobe_i       (OUTENC_write_strobe_i                 ), //i
    .write_address_i      (write_address_i[5:0]                  ), //i
    .write_data_i         (write_data_i[31:0]                    ), //i
    .write_ack_o          (outenc_ctrl_inst_write_ack_o          ), //o
    .clk_i                (clk_i                                 )  //i
  );
  inenc_ctrl inenc_ctrl_inst (
    .reset_i           (reset_i                           ), //i
    .bit_bus_i         (bit_bus_i[127:0]                  ), //i
    .pos_bus_i_0       (pos_bus_i_0[31:0]                 ), //i
    .pos_bus_i_1       (pos_bus_i_1[31:0]                 ), //i
    .pos_bus_i_2       (pos_bus_i_2[31:0]                 ), //i
    .pos_bus_i_3       (pos_bus_i_3[31:0]                 ), //i
    .pos_bus_i_4       (pos_bus_i_4[31:0]                 ), //i
    .pos_bus_i_5       (pos_bus_i_5[31:0]                 ), //i
    .pos_bus_i_6       (pos_bus_i_6[31:0]                 ), //i
    .pos_bus_i_7       (pos_bus_i_7[31:0]                 ), //i
    .pos_bus_i_8       (pos_bus_i_8[31:0]                 ), //i
    .pos_bus_i_9       (pos_bus_i_9[31:0]                 ), //i
    .pos_bus_i_10      (pos_bus_i_10[31:0]                ), //i
    .pos_bus_i_11      (pos_bus_i_11[31:0]                ), //i
    .pos_bus_i_12      (pos_bus_i_12[31:0]                ), //i
    .pos_bus_i_13      (pos_bus_i_13[31:0]                ), //i
    .pos_bus_i_14      (pos_bus_i_14[31:0]                ), //i
    .pos_bus_i_15      (pos_bus_i_15[31:0]                ), //i
    .pos_bus_i_16      (pos_bus_i_16[31:0]                ), //i
    .pos_bus_i_17      (pos_bus_i_17[31:0]                ), //i
    .pos_bus_i_18      (pos_bus_i_18[31:0]                ), //i
    .pos_bus_i_19      (pos_bus_i_19[31:0]                ), //i
    .pos_bus_i_20      (pos_bus_i_20[31:0]                ), //i
    .pos_bus_i_21      (pos_bus_i_21[31:0]                ), //i
    .pos_bus_i_22      (pos_bus_i_22[31:0]                ), //i
    .pos_bus_i_23      (pos_bus_i_23[31:0]                ), //i
    .pos_bus_i_24      (pos_bus_i_24[31:0]                ), //i
    .pos_bus_i_25      (pos_bus_i_25[31:0]                ), //i
    .pos_bus_i_26      (pos_bus_i_26[31:0]                ), //i
    .pos_bus_i_27      (pos_bus_i_27[31:0]                ), //i
    .pos_bus_i_28      (pos_bus_i_28[31:0]                ), //i
    .pos_bus_i_29      (pos_bus_i_29[31:0]                ), //i
    .pos_bus_i_30      (pos_bus_i_30[31:0]                ), //i
    .pos_bus_i_31      (pos_bus_i_31[31:0]                ), //i
    .clk_from_bus      (inenc_ctrl_inst_clk_from_bus      ), //o
    .PROTOCOL          (inenc_ctrl_inst_PROTOCOL[31:0]    ), //o
    .PROTOCOL_WSTB     (inenc_ctrl_inst_PROTOCOL_WSTB     ), //o
    .ENCODING          (inenc_ctrl_inst_ENCODING[31:0]    ), //o
    .ENCODING_WSTB     (inenc_ctrl_inst_ENCODING_WSTB     ), //o
    .CLK_SRC           (inenc_ctrl_inst_CLK_SRC[31:0]     ), //o
    .CLK_SRC_WSTB      (inenc_ctrl_inst_CLK_SRC_WSTB      ), //o
    .CLK_PERIOD        (inenc_ctrl_inst_CLK_PERIOD[31:0]  ), //o
    .CLK_PERIOD_WSTB   (inenc_ctrl_inst_CLK_PERIOD_WSTB   ), //o
    .FRAME_PERIOD      (inenc_ctrl_inst_FRAME_PERIOD[31:0]), //o
    .FRAME_PERIOD_WSTB (inenc_ctrl_inst_FRAME_PERIOD_WSTB ), //o
    .DELAY_COMP        (inenc_ctrl_inst_DELAY_COMP[31:0]  ), //o
    .DELAY_COMP_WSTB   (inenc_ctrl_inst_DELAY_COMP_WSTB   ), //o
    .BITS              (inenc_ctrl_inst_BITS[31:0]        ), //o
    .BITS_WSTB         (inenc_ctrl_inst_BITS_WSTB         ), //o
    .LSB_DISCARD       (inenc_ctrl_inst_LSB_DISCARD[31:0] ), //o
    .LSB_DISCARD_WSTB  (inenc_ctrl_inst_LSB_DISCARD_WSTB  ), //o
    .MSB_DISCARD       (inenc_ctrl_inst_MSB_DISCARD[31:0] ), //o
    .MSB_DISCARD_WSTB  (inenc_ctrl_inst_MSB_DISCARD_WSTB  ), //o
    .SETP              (inenc_ctrl_inst_SETP[31:0]        ), //o
    .SETP_WSTB         (inenc_ctrl_inst_SETP_WSTB         ), //o
    .RST_ON_Z          (inenc_ctrl_inst_RST_ON_Z[31:0]    ), //o
    .RST_ON_Z_WSTB     (inenc_ctrl_inst_RST_ON_Z_WSTB     ), //o
    .HOMED             (encoders_inst_HOMED_o[31:0]       ), //i
    .HEALTH            (encoders_inst_INENC_HEALTH_o[31:0]), //i
    .DCARD_TYPE        (DCARD_TYPE[31:0]                  ), //i
    .read_strobe_i     (INENC_read_strobe_i               ), //i
    .read_address_i    (read_address_i[5:0]               ), //i
    .read_data_o       (inenc_ctrl_inst_read_data_o[31:0] ), //o
    .read_ack_o        (inenc_ctrl_inst_read_ack_o        ), //o
    .write_strobe_i    (INENC_write_strobe_i              ), //i
    .write_address_i   (write_address_i[5:0]              ), //i
    .write_data_i      (write_data_i[31:0]                ), //i
    .write_ack_o       (inenc_ctrl_inst_write_ack_o       ), //o
    .clk_i             (clk_i                             )  //i
  );
  encoders encoders_inst (
    .reset_i           (reset                               ), //i
    .a_ext_i           (outenc_ctrl_inst_a_from_bus         ), //i
    .b_ext_i           (outenc_ctrl_inst_b_from_bus         ), //i
    .z_ext_i           (outenc_ctrl_inst_z_from_bus         ), //i
    .data_ext_i        (outenc_ctrl_inst_data_from_bus      ), //i
    .posn_i            (outenc_ctrl_inst_val_from_bus[31:0] ), //i
    .enable_i          (outenc_ctrl_inst_enable_from_bus    ), //i
    .INENC_A_o         (encoders_inst_INENC_A_o             ), //o
    .INENC_B_o         (encoders_inst_INENC_B_o             ), //o
    .INENC_Z_o         (encoders_inst_INENC_Z_o             ), //o
    .INENC_DATA_o      (encoders_inst_INENC_DATA_o          ), //o
    .clk_out_ext_i     (inenc_ctrl_inst_clk_from_bus        ), //i
    .clk_int_o         (encoders_inst_clk_int_o             ), //o
    .Am0_pad_io        (Am0_pad_io                          ), //~
    .Bm0_pad_io        (Bm0_pad_io                          ), //~
    .Zm0_pad_io        (Zm0_pad_io                          ), //~
    .As0_pad_io        (As0_pad_io                          ), //~
    .Bs0_pad_io        (Bs0_pad_io                          ), //~
    .Zs0_pad_io        (Zs0_pad_io                          ), //~
    .GENERATOR_ERROR_i (encoders_inst_GENERATOR_ERROR_i     ), //i
    .OUTENC_PROTOCOL_i (encoders_inst_OUTENC_PROTOCOL_i[2:0]), //i
    .OUTENC_ENCODING_i (encoders_inst_OUTENC_ENCODING_i[1:0]), //i
    .OUTENC_BITS_i     (encoders_inst_OUTENC_BITS_i[7:0]    ), //i
    .QPERIOD_i         (outenc_ctrl_inst_QPERIOD[31:0]      ), //i
    .QPERIOD_WSTB_i    (outenc_ctrl_inst_QPERIOD_WSTB       ), //i
    .OUTENC_HEALTH_o   (encoders_inst_OUTENC_HEALTH_o[31:0] ), //o
    .QSTATE_o          (encoders_inst_QSTATE_o[31:0]        ), //o
    .DCARD_MODE_i      (DCARD_MODE_i[31:0]                  ), //i
    .INENC_PROTOCOL_i  (encoders_inst_INENC_PROTOCOL_i[2:0] ), //i
    .INENC_ENCODING_i  (encoders_inst_INENC_ENCODING_i[1:0] ), //i
    .CLK_SRC_i         (encoders_inst_CLK_SRC_i             ), //i
    .CLK_PERIOD_i      (inenc_ctrl_inst_CLK_PERIOD[31:0]    ), //i
    .FRAME_PERIOD_i    (inenc_ctrl_inst_FRAME_PERIOD[31:0]  ), //i
    .DELAY_COMP_i      (encoders_inst_DELAY_COMP_i[15:0]    ), //i
    .INENC_BITS_i      (encoders_inst_INENC_BITS_i[7:0]     ), //i
    .LSB_DISCARD_i     (encoders_inst_LSB_DISCARD_i[4:0]    ), //i
    .MSB_DISCARD_i     (encoders_inst_MSB_DISCARD_i[4:0]    ), //i
    .SETP_i            (inenc_ctrl_inst_SETP[31:0]          ), //i
    .SETP_WSTB_i       (inenc_ctrl_inst_SETP_WSTB           ), //i
    .RST_ON_Z_i        (inenc_ctrl_inst_RST_ON_Z[31:0]      ), //i
    .STATUS_o          (encoders_inst_STATUS_o[31:0]        ), //o
    .INENC_HEALTH_o    (encoders_inst_INENC_HEALTH_o[31:0]  ), //o
    .HOMED_o           (encoders_inst_HOMED_o[31:0]         ), //o
    .posn_o            (encoders_inst_posn_o[31:0]          ), //o
    .clk_i             (clk_i                               )  //i
  );
  assign DCARD_TYPE = {29'h0,DCARD_MODE_i[3 : 1]};
  assign INENC_PROTOCOL_o = inenc_ctrl_inst_PROTOCOL;
  assign INENC_PROTOCOL_WSTB_o = inenc_ctrl_inst_PROTOCOL_WSTB;
  assign OUTENC_PROTOCOL_o = outenc_ctrl_inst_PROTOCOL;
  assign OUTENC_PROTOCOL_WSTB_o = outenc_ctrl_inst_PROTOCOL_WSTB;
  assign OUTENC_CONN_OUT_o = outenc_ctrl_inst_enable_from_bus;
  assign INENC_CONN_OUT_o = encoders_inst_STATUS_o[0];
  assign reset = ((((((((reset_i || outenc_ctrl_inst_PROTOCOL_WSTB) || outenc_ctrl_inst_BITS_WSTB) || inenc_ctrl_inst_PROTOCOL_WSTB) || outenc_ctrl_inst_ENCODING_WSTB) || inenc_ctrl_inst_ENCODING_WSTB) || inenc_ctrl_inst_CLK_PERIOD_WSTB) || inenc_ctrl_inst_FRAME_PERIOD_WSTB) || inenc_ctrl_inst_BITS_WSTB);
  assign OUTENC_read_data_o = outenc_ctrl_inst_read_data_o;
  assign OUTENC_read_ack_o = outenc_ctrl_inst_read_ack_o;
  assign OUTENC_write_ack_o = outenc_ctrl_inst_write_ack_o;
  assign INENC_read_data_o = inenc_ctrl_inst_read_data_o;
  assign INENC_read_ack_o = inenc_ctrl_inst_read_ack_o;
  assign INENC_write_ack_o = inenc_ctrl_inst_write_ack_o;
  assign INENC_A_o = encoders_inst_INENC_A_o;
  assign INENC_B_o = encoders_inst_INENC_B_o;
  assign INENC_Z_o = encoders_inst_INENC_Z_o;
  assign INENC_DATA_o = encoders_inst_INENC_DATA_o;
  assign clk_int_o = encoders_inst_clk_int_o;
  assign encoders_inst_GENERATOR_ERROR_i = outenc_ctrl_inst_GENERATOR_ERROR[0];
  assign encoders_inst_OUTENC_PROTOCOL_i = outenc_ctrl_inst_PROTOCOL[2 : 0];
  assign encoders_inst_OUTENC_ENCODING_i = outenc_ctrl_inst_ENCODING[1 : 0];
  assign encoders_inst_OUTENC_BITS_i = outenc_ctrl_inst_BITS[7 : 0];
  assign encoders_inst_INENC_PROTOCOL_i = inenc_ctrl_inst_PROTOCOL[2 : 0];
  assign encoders_inst_INENC_ENCODING_i = inenc_ctrl_inst_ENCODING[1 : 0];
  assign encoders_inst_CLK_SRC_i = inenc_ctrl_inst_CLK_SRC[0];
  assign encoders_inst_DELAY_COMP_i = inenc_ctrl_inst_DELAY_COMP[15 : 0];
  assign encoders_inst_INENC_BITS_i = inenc_ctrl_inst_BITS[7 : 0];
  assign encoders_inst_LSB_DISCARD_i = inenc_ctrl_inst_LSB_DISCARD[4 : 0];
  assign encoders_inst_MSB_DISCARD_i = inenc_ctrl_inst_MSB_DISCARD[4 : 0];
  assign posn_o = encoders_inst_posn_o;

endmodule

//encoders_3 replaced by encoders

//inenc_ctrl_3 replaced by inenc_ctrl

//outenc_ctrl_3 replaced by outenc_ctrl

//encoders_2 replaced by encoders

//inenc_ctrl_2 replaced by inenc_ctrl

//outenc_ctrl_2 replaced by outenc_ctrl

//encoders_1 replaced by encoders

//inenc_ctrl_1 replaced by inenc_ctrl

//outenc_ctrl_1 replaced by outenc_ctrl

module encoders (
  input  wire          reset_i,
  input  wire          a_ext_i,
  input  wire          b_ext_i,
  input  wire          z_ext_i,
  input  wire          data_ext_i,
  input  wire [31:0]   posn_i,
  input  wire          enable_i,
  output wire          INENC_A_o,
  output wire          INENC_B_o,
  output wire          INENC_Z_o,
  output wire          INENC_DATA_o,
  input  wire          clk_out_ext_i,
  output wire          clk_int_o,
  inout  wire          Am0_pad_io,
  inout  wire          Bm0_pad_io,
  inout  wire          Zm0_pad_io,
  inout  wire          As0_pad_io,
  inout  wire          Bs0_pad_io,
  inout  wire          Zs0_pad_io,
  input  wire          GENERATOR_ERROR_i,
  input  wire [2:0]    OUTENC_PROTOCOL_i,
  input  wire [1:0]    OUTENC_ENCODING_i,
  input  wire [7:0]    OUTENC_BITS_i,
  input  wire [31:0]   QPERIOD_i,
  input  wire          QPERIOD_WSTB_i,
  output reg  [31:0]   OUTENC_HEALTH_o,
  output wire [31:0]   QSTATE_o,
  input  wire [31:0]   DCARD_MODE_i,
  input  wire [2:0]    INENC_PROTOCOL_i,
  input  wire [1:0]    INENC_ENCODING_i,
  input  wire          CLK_SRC_i,
  input  wire [31:0]   CLK_PERIOD_i,
  input  wire [31:0]   FRAME_PERIOD_i,
  input  wire [15:0]   DELAY_COMP_i,
  input  wire [7:0]    INENC_BITS_i,
  input  wire [4:0]    LSB_DISCARD_i,
  input  wire [4:0]    MSB_DISCARD_i,
  input  wire [31:0]   SETP_i,
  input  wire          SETP_WSTB_i,
  input  wire [31:0]   RST_ON_Z_i,
  output reg  [31:0]   STATUS_o,
  output reg  [31:0]   INENC_HEALTH_o,
  output reg  [31:0]   HOMED_o,
  output reg  [31:0]   posn_o,
  input  wire          clk_i
);

  wire       [5:0]    endat_slave_inst_BITS;
  wire       [31:0]   qdec_inst_LINKUP_INCR;
  wire                ssi_err_det_inst_ssi_frame_i;
  wire       [5:0]    endat_master_inst_BITS;
  wire       [5:0]    endat_sniffer_inst_BITS;
  wire                IOBUF_Am0_T;
  wire                IOBUF_Bm0_T;
  wire                IOBUF_Zm0_I;
  wire                IOBUF_Zm0_T;
  wire                IOBUF_As0_I;
  wire                IOBUF_As0_T;
  wire                IOBUF_Bs0_T;
  wire                IOBUF_Zs0_I;
  wire                IOBUF_Zs0_T;
  wire       [31:0]   qenc_inst_QSTATE;
  wire                qenc_inst_a_o;
  wire                qenc_inst_b_o;
  wire                qenc_inst_step_o;
  wire                qenc_inst_dir_o;
  wire                ssi_slave_inst_ssi_dat_o;
  wire       [31:0]   biss_slave_inst_health_o;
  wire                biss_slave_inst_biss_dat_o;
  wire       [31:0]   endat_slave_inst_health_o;
  wire                endat_slave_inst_endat_dat_o;
  wire                endat_slave_inst_endat_dat_oe_o;
  wire       [31:0]   qdec_inst_HOMED;
  wire       [31:0]   qdec_inst_out_o;
  wire                ssi_master_inst_ssi_sck_o;
  wire       [31:0]   ssi_master_inst_posn_o;
  wire                ssi_master_inst_posn_valid_o;
  wire                ssi_master_inst_ssi_frame_o;
  wire                ssi_sniffer_inst_error_o;
  wire       [31:0]   ssi_sniffer_inst_posn_o;
  wire                ssi_sniffer_inst_ssi_frame_o;
  wire                ssi_err_det_inst_link_up_o;
  wire                biss_master_inst_link_up_o;
  wire       [31:0]   biss_master_inst_health_o;
  wire                biss_master_inst_biss_sck_o;
  wire       [31:0]   biss_master_inst_posn_o;
  wire                biss_master_inst_posn_valid_o;
  wire                biss_sniffer_inst_link_up_o;
  wire       [31:0]   biss_sniffer_inst_health_o;
  wire                biss_sniffer_inst_error_o;
  wire       [31:0]   biss_sniffer_inst_posn_o;
  wire                endat_master_inst_link_up_o;
  wire       [31:0]   endat_master_inst_health_o;
  wire                endat_master_inst_endat_sck_o;
  wire                endat_master_inst_endat_dat_o;
  wire                endat_master_inst_endat_dat_oe_o;
  wire       [31:0]   endat_master_inst_posn_o;
  wire                endat_master_inst_posn_valid_o;
  wire                endat_sniffer_inst_link_up_o;
  wire       [31:0]   endat_sniffer_inst_health_o;
  wire       [31:0]   endat_sniffer_inst_posn_o;
  wire                endat_sniffer_inst_posn_valid_o;
  wire                IOBUF_Am0_O;
  wire                IOBUF_Bm0_O;
  wire                IOBUF_Zm0_O;
  wire                a_filt_filt_o;
  wire                b_filt_filt_o;
  wire                z_filt_filt_o;
  wire                datain_filt_filt_o;
  wire                IOBUF_As0_O;
  wire                IOBUF_Bs0_O;
  wire                IOBUF_Zs0_O;
  wire                clkin_filt_filt_o;
  wire                sdatin_filt_filt_o;
  wire       [4:0]    _zz_bits_not_used;
  wire       [4:0]    _zz_topIdx;
  wire       [4:0]    _zz_topIdx_1;
  wire       [4:0]    _zz_signIdx;
  wire       [4:0]    _zz_posn_o;
  wire       [4:0]    _zz_posn_o_1;
  wire       [4:0]    _zz_posn_o_2;
  wire       [4:0]    _zz_posn_o_3;
  wire       [4:0]    _zz_posn_o_4;
  wire       [4:0]    _zz_posn_o_5;
  wire       [4:0]    _zz_posn_o_6;
  wire       [4:0]    _zz_posn_o_7;
  wire       [4:0]    _zz_posn_o_8;
  wire       [4:0]    _zz_posn_o_9;
  wire       [4:0]    _zz_posn_o_10;
  wire       [4:0]    _zz_posn_o_11;
  wire       [4:0]    _zz_posn_o_12;
  wire       [4:0]    _zz_posn_o_13;
  wire       [4:0]    _zz_posn_o_14;
  wire       [4:0]    _zz_posn_o_15;
  wire       [4:0]    _zz_posn_o_16;
  wire       [4:0]    _zz_posn_o_17;
  wire       [4:0]    _zz_posn_o_18;
  wire       [4:0]    _zz_posn_o_19;
  wire       [4:0]    _zz_posn_o_20;
  wire       [4:0]    _zz_posn_o_21;
  wire       [4:0]    _zz_posn_o_22;
  wire       [4:0]    _zz_posn_o_23;
  wire       [4:0]    _zz_posn_o_24;
  wire       [4:0]    _zz_posn_o_25;
  wire       [4:0]    _zz_posn_o_26;
  wire       [4:0]    _zz_posn_o_27;
  wire       [4:0]    _zz_posn_o_28;
  wire       [4:0]    _zz_posn_o_29;
  wire       [4:0]    _zz_posn_o_30;
  wire       [4:0]    _zz_posn_o_31;
  wire       [2:0]    c_ABZ_PASSTHROUGH;
  wire       [2:0]    c_DATA_PASSTHROUGH;
  wire       [2:0]    c_BISS;
  wire       [2:0]    c_enDat;
  wire                A_IN;
  wire                B_IN;
  wire                Z_IN;
  wire                DATA_IN;
  wire                SDAT_IN;
  wire                CLK_IN;
  reg        [31:0]   posn;
  reg        [4:0]    bits_not_used;
  reg        [2:0]    inenc_ctrl_4;
  reg        [2:0]    outenc_ctrl_4;
  wire                inenc_dir;
  wire                outenc_dir;
  wire                monitor_card;
  wire       [2:0]    OUTENC_PROTOCOL;
  wire                endat_slave_oe;
  wire                A_OUT;
  wire                B_OUT;
  wire                Z_OUT;
  wire                DATA_OUT;
  wire                when_encoders_l161;
  wire       [4:0]    topIdx;
  wire       [4:0]    signIdx;
  wire                isUnsigned;
  wire                when_encoders_l182;
  wire                when_encoders_l182_1;
  wire                when_encoders_l182_2;
  wire                when_encoders_l182_3;
  wire                when_encoders_l182_4;
  wire                when_encoders_l182_5;
  wire                when_encoders_l182_6;
  wire                when_encoders_l182_7;
  wire                when_encoders_l182_8;
  wire                when_encoders_l182_9;
  wire                when_encoders_l182_10;
  wire                when_encoders_l182_11;
  wire                when_encoders_l182_12;
  wire                when_encoders_l182_13;
  wire                when_encoders_l182_14;
  wire                when_encoders_l182_15;
  wire                when_encoders_l182_16;
  wire                when_encoders_l182_17;
  wire                when_encoders_l182_18;
  wire                when_encoders_l182_19;
  wire                when_encoders_l182_20;
  wire                when_encoders_l182_21;
  wire                when_encoders_l182_22;
  wire                when_encoders_l182_23;
  wire                when_encoders_l182_24;
  wire                when_encoders_l182_25;
  wire                when_encoders_l182_26;
  wire                when_encoders_l182_27;
  wire                when_encoders_l182_28;
  wire                when_encoders_l182_29;
  wire                when_encoders_l182_30;
  wire                when_encoders_l182_31;
  wire                linkup_incr;
  wire                endat_master_oe;
  wire                CLK_OUT;
  wire                when_encoders_l271;
  wire                outenc_abz;

  assign _zz_bits_not_used = (INENC_BITS_i[4 : 0] - 5'h01);
  assign _zz_topIdx = (_zz_topIdx_1 - MSB_DISCARD_i);
  assign _zz_topIdx_1 = (5'h1f - bits_not_used);
  assign _zz_signIdx = (bits_not_used + MSB_DISCARD_i);
  assign _zz_posn_o = (5'h1f + LSB_DISCARD_i);
  assign _zz_posn_o_1 = (5'h1e + LSB_DISCARD_i);
  assign _zz_posn_o_2 = (5'h1d + LSB_DISCARD_i);
  assign _zz_posn_o_3 = (5'h1c + LSB_DISCARD_i);
  assign _zz_posn_o_4 = (5'h1b + LSB_DISCARD_i);
  assign _zz_posn_o_5 = (5'h1a + LSB_DISCARD_i);
  assign _zz_posn_o_6 = (5'h19 + LSB_DISCARD_i);
  assign _zz_posn_o_7 = (5'h18 + LSB_DISCARD_i);
  assign _zz_posn_o_8 = (5'h17 + LSB_DISCARD_i);
  assign _zz_posn_o_9 = (5'h16 + LSB_DISCARD_i);
  assign _zz_posn_o_10 = (5'h15 + LSB_DISCARD_i);
  assign _zz_posn_o_11 = (5'h14 + LSB_DISCARD_i);
  assign _zz_posn_o_12 = (5'h13 + LSB_DISCARD_i);
  assign _zz_posn_o_13 = (5'h12 + LSB_DISCARD_i);
  assign _zz_posn_o_14 = (5'h11 + LSB_DISCARD_i);
  assign _zz_posn_o_15 = (5'h10 + LSB_DISCARD_i);
  assign _zz_posn_o_16 = (5'h0f + LSB_DISCARD_i);
  assign _zz_posn_o_17 = (5'h0e + LSB_DISCARD_i);
  assign _zz_posn_o_18 = (5'h0d + LSB_DISCARD_i);
  assign _zz_posn_o_19 = (5'h0c + LSB_DISCARD_i);
  assign _zz_posn_o_20 = (5'h0b + LSB_DISCARD_i);
  assign _zz_posn_o_21 = (5'h0a + LSB_DISCARD_i);
  assign _zz_posn_o_22 = (5'h09 + LSB_DISCARD_i);
  assign _zz_posn_o_23 = (5'h08 + LSB_DISCARD_i);
  assign _zz_posn_o_24 = (5'h07 + LSB_DISCARD_i);
  assign _zz_posn_o_25 = (5'h06 + LSB_DISCARD_i);
  assign _zz_posn_o_26 = (5'h05 + LSB_DISCARD_i);
  assign _zz_posn_o_27 = (5'h04 + LSB_DISCARD_i);
  assign _zz_posn_o_28 = (5'h03 + LSB_DISCARD_i);
  assign _zz_posn_o_29 = (5'h02 + LSB_DISCARD_i);
  assign _zz_posn_o_30 = (5'h01 + LSB_DISCARD_i);
  assign _zz_posn_o_31 = (5'h0 + LSB_DISCARD_i);
  qenc qenc_inst (
    .reset_i      (reset_i               ), //i
    .enable_i     (enable_i              ), //i
    .posn_i       (posn_i[31:0]          ), //i
    .QPERIOD      (QPERIOD_i[31:0]       ), //i
    .QPERIOD_WSTB (QPERIOD_WSTB_i        ), //i
    .QSTATE       (qenc_inst_QSTATE[31:0]), //o
    .a_o          (qenc_inst_a_o         ), //o
    .b_o          (qenc_inst_b_o         ), //o
    .step_o       (qenc_inst_step_o      ), //o
    .dir_o        (qenc_inst_dir_o       ), //o
    .clk_i        (clk_i                 )  //i
  );
  ssi_slave ssi_slave_inst (
    .reset_i   (reset_i                 ), //i
    .ENCODING  (OUTENC_ENCODING_i[1:0]  ), //i
    .BITS      (OUTENC_BITS_i[7:0]      ), //i
    .posn_i    (posn_i[31:0]            ), //i
    .ssi_sck_i (CLK_IN                  ), //i
    .ssi_dat_o (ssi_slave_inst_ssi_dat_o), //o
    .clk_i     (clk_i                   )  //i
  );
  biss_slave biss_slave_inst (
    .reset_i         (reset_i                       ), //i
    .ENCODING        (OUTENC_ENCODING_i[1:0]        ), //i
    .BITS            (OUTENC_BITS_i[7:0]            ), //i
    .enable_i        (enable_i                      ), //i
    .GENERATOR_ERROR (GENERATOR_ERROR_i             ), //i
    .health_o        (biss_slave_inst_health_o[31:0]), //o
    .posn_i          (posn_i[31:0]                  ), //i
    .biss_sck_i      (CLK_IN                        ), //i
    .biss_dat_o      (biss_slave_inst_biss_dat_o    ), //o
    .clk_i           (clk_i                         )  //i
  );
  endat_slave endat_slave_inst (
    .reset_i         (reset_i                        ), //i
    .BITS            (endat_slave_inst_BITS[5:0]     ), //i
    .GENERATOR_ERROR (GENERATOR_ERROR_i              ), //i
    .health_o        (endat_slave_inst_health_o[31:0]), //o
    .posn_i          (posn_i[31:0]                   ), //i
    .endat_sck_i     (CLK_IN                         ), //i
    .endat_dat_i     (SDAT_IN                        ), //i
    .endat_dat_o     (endat_slave_inst_endat_dat_o   ), //o
    .endat_dat_oe_o  (endat_slave_inst_endat_dat_oe_o), //o
    .clk_i           (clk_i                          )  //i
  );
  qdec qdec_inst (
    .LINKUP_INCR (qdec_inst_LINKUP_INCR[31:0]), //i
    .a_i         (A_IN                       ), //i
    .b_i         (B_IN                       ), //i
    .z_i         (Z_IN                       ), //i
    .RST_ON_Z    (RST_ON_Z_i[31:0]           ), //i
    .SETP        (SETP_i[31:0]               ), //i
    .SETP_WSTB   (SETP_WSTB_i                ), //i
    .HOMED       (qdec_inst_HOMED[31:0]      ), //o
    .out_o       (qdec_inst_out_o[31:0]      ), //o
    .clk_i       (clk_i                      )  //i
  );
  ssi_master ssi_master_inst (
    .reset_i      (reset_i                     ), //i
    .ENCODING     (INENC_ENCODING_i[1:0]       ), //i
    .BITS         (INENC_BITS_i[7:0]           ), //i
    .CLK_PERIOD   (CLK_PERIOD_i[31:0]          ), //i
    .FRAME_PERIOD (FRAME_PERIOD_i[31:0]        ), //i
    .ssi_sck_o    (ssi_master_inst_ssi_sck_o   ), //o
    .ssi_dat_i    (DATA_IN                     ), //i
    .posn_o       (ssi_master_inst_posn_o[31:0]), //o
    .posn_valid_o (ssi_master_inst_posn_valid_o), //o
    .ssi_frame_o  (ssi_master_inst_ssi_frame_o ), //o
    .clk_i        (clk_i                       )  //i
  );
  ssi_sniffer ssi_sniffer_inst (
    .reset_i     (reset_i                      ), //i
    .ENCODING    (INENC_ENCODING_i[1:0]        ), //i
    .BITS        (INENC_BITS_i[7:0]            ), //i
    .error_o     (ssi_sniffer_inst_error_o     ), //o
    .ssi_sck_i   (CLK_IN                       ), //i
    .ssi_dat_i   (DATA_IN                      ), //i
    .posn_o      (ssi_sniffer_inst_posn_o[31:0]), //o
    .ssi_frame_o (ssi_sniffer_inst_ssi_frame_o ), //o
    .clk_i       (clk_i                        )  //i
  );
  ssi_error_detect ssi_err_det_inst (
    .serial_dat_i (DATA_IN                     ), //i
    .ssi_frame_i  (ssi_err_det_inst_ssi_frame_i), //i
    .link_up_o    (ssi_err_det_inst_link_up_o  ), //o
    .clk_i        (clk_i                       )  //i
  );
  biss_master biss_master_inst (
    .reset_i      (reset_i                        ), //i
    .ENCODING     (INENC_ENCODING_i[1:0]          ), //i
    .BITS         (INENC_BITS_i[7:0]              ), //i
    .link_up_o    (biss_master_inst_link_up_o     ), //o
    .health_o     (biss_master_inst_health_o[31:0]), //o
    .CLK_PERIOD   (CLK_PERIOD_i[31:0]             ), //i
    .FRAME_PERIOD (FRAME_PERIOD_i[31:0]           ), //i
    .biss_sck_o   (biss_master_inst_biss_sck_o    ), //o
    .biss_dat_i   (DATA_IN                        ), //i
    .posn_o       (biss_master_inst_posn_o[31:0]  ), //o
    .posn_valid_o (biss_master_inst_posn_valid_o  ), //o
    .clk_i        (clk_i                          )  //i
  );
  biss_sniffer biss_sniffer_inst (
    .reset_i   (reset_i                         ), //i
    .ENCODING  (INENC_ENCODING_i[1:0]           ), //i
    .BITS      (INENC_BITS_i[7:0]               ), //i
    .link_up_o (biss_sniffer_inst_link_up_o     ), //o
    .health_o  (biss_sniffer_inst_health_o[31:0]), //o
    .error_o   (biss_sniffer_inst_error_o       ), //o
    .ssi_sck_i (CLK_IN                          ), //i
    .ssi_dat_i (DATA_IN                         ), //i
    .posn_o    (biss_sniffer_inst_posn_o[31:0]  ), //o
    .clk_i     (clk_i                           )  //i
  );
  endat_master endat_master_inst (
    .reset_i        (reset_i                         ), //i
    .BITS           (endat_master_inst_BITS[5:0]     ), //i
    .CLK_PERIOD     (CLK_PERIOD_i[31:0]              ), //i
    .FRAME_PERIOD   (FRAME_PERIOD_i[31:0]            ), //i
    .DELAY_COMP     (DELAY_COMP_i[15:0]              ), //i
    .link_up_o      (endat_master_inst_link_up_o     ), //o
    .health_o       (endat_master_inst_health_o[31:0]), //o
    .endat_sck_o    (endat_master_inst_endat_sck_o   ), //o
    .endat_dat_i    (DATA_IN                         ), //i
    .endat_dat_o    (endat_master_inst_endat_dat_o   ), //o
    .endat_dat_oe_o (endat_master_inst_endat_dat_oe_o), //o
    .posn_o         (endat_master_inst_posn_o[31:0]  ), //o
    .posn_valid_o   (endat_master_inst_posn_valid_o  ), //o
    .clk_i          (clk_i                           )  //i
  );
  endat_sniffer endat_sniffer_inst (
    .reset_i      (reset_i                          ), //i
    .BITS         (endat_sniffer_inst_BITS[5:0]     ), //i
    .link_up_o    (endat_sniffer_inst_link_up_o     ), //o
    .health_o     (endat_sniffer_inst_health_o[31:0]), //o
    .endat_sck_i  (CLK_IN                           ), //i
    .endat_dat_i  (DATA_IN                          ), //i
    .posn_o       (endat_sniffer_inst_posn_o[31:0]  ), //o
    .posn_valid_o (endat_sniffer_inst_posn_valid_o  ), //o
    .clk_i        (clk_i                            )  //i
  );
  iobuf_registered IOBUF_Am0 (
    .I     (endat_master_inst_endat_dat_o), //i
    .O     (IOBUF_Am0_O                  ), //o
    .T     (IOBUF_Am0_T                  ), //i
    .IO    (Am0_pad_io                   ), //~
    .clk_i (clk_i                        )  //i
  );
  iobuf_registered IOBUF_Bm0 (
    .I     (CLK_OUT    ), //i
    .O     (IOBUF_Bm0_O), //o
    .T     (IOBUF_Bm0_T), //i
    .IO    (Bm0_pad_io ), //~
    .clk_i (clk_i      )  //i
  );
  iobuf_registered IOBUF_Zm0 (
    .I     (IOBUF_Zm0_I), //i
    .O     (IOBUF_Zm0_O), //o
    .T     (IOBUF_Zm0_T), //i
    .IO    (Zm0_pad_io ), //~
    .clk_i (clk_i      )  //i
  );
  delay_filter a_filt (
    .reset_i (reset_i      ), //i
    .pulse_i (IOBUF_Am0_O  ), //i
    .filt_o  (a_filt_filt_o), //o
    .clk_i   (clk_i        )  //i
  );
  delay_filter b_filt (
    .reset_i (reset_i      ), //i
    .pulse_i (IOBUF_Bm0_O  ), //i
    .filt_o  (b_filt_filt_o), //o
    .clk_i   (clk_i        )  //i
  );
  delay_filter z_filt (
    .reset_i (reset_i      ), //i
    .pulse_i (IOBUF_Zm0_O  ), //i
    .filt_o  (z_filt_filt_o), //o
    .clk_i   (clk_i        )  //i
  );
  delay_filter datain_filt (
    .reset_i (reset_i           ), //i
    .pulse_i (IOBUF_Am0_O       ), //i
    .filt_o  (datain_filt_filt_o), //o
    .clk_i   (clk_i             )  //i
  );
  iobuf_registered IOBUF_As0 (
    .I     (IOBUF_As0_I), //i
    .O     (IOBUF_As0_O), //o
    .T     (IOBUF_As0_T), //i
    .IO    (As0_pad_io ), //~
    .clk_i (clk_i      )  //i
  );
  iobuf_registered IOBUF_Bs0 (
    .I     (B_OUT      ), //i
    .O     (IOBUF_Bs0_O), //o
    .T     (IOBUF_Bs0_T), //i
    .IO    (Bs0_pad_io ), //~
    .clk_i (clk_i      )  //i
  );
  iobuf_registered IOBUF_Zs0 (
    .I     (IOBUF_Zs0_I), //i
    .O     (IOBUF_Zs0_O), //o
    .T     (IOBUF_Zs0_T), //i
    .IO    (Zs0_pad_io ), //~
    .clk_i (clk_i      )  //i
  );
  delay_filter clkin_filt (
    .reset_i (reset_i          ), //i
    .pulse_i (IOBUF_Bs0_O      ), //i
    .filt_o  (clkin_filt_filt_o), //o
    .clk_i   (clk_i            )  //i
  );
  delay_filter sdatin_filt (
    .reset_i (reset_i           ), //i
    .pulse_i (IOBUF_As0_O       ), //i
    .filt_o  (sdatin_filt_filt_o), //o
    .clk_i   (clk_i             )  //i
  );
  initial begin
    OUTENC_HEALTH_o = 32'h0;
    STATUS_o = 32'h0;
    INENC_HEALTH_o = 32'h0;
    HOMED_o = 32'h0;
    posn_o = 32'h0;
    posn = 32'h0;
    bits_not_used = 5'h0;
    inenc_ctrl_4 = 3'b111;
    outenc_ctrl_4 = 3'b000;
  end

  assign c_ABZ_PASSTHROUGH = 3'b100;
  assign c_DATA_PASSTHROUGH = 3'b101;
  assign c_BISS = 3'b010;
  assign c_enDat = 3'b011;
  assign inenc_dir = 1'b1;
  assign outenc_dir = 1'b0;
  assign monitor_card = (DCARD_MODE_i[3 : 1] == 3'b011);
  assign OUTENC_PROTOCOL = (monitor_card ? INENC_PROTOCOL_i : OUTENC_PROTOCOL_i);
  assign QSTATE_o = qenc_inst_QSTATE;
  assign endat_slave_inst_BITS = OUTENC_BITS_i[5 : 0];
  assign endat_slave_oe = (((OUTENC_PROTOCOL == c_enDat) && (! monitor_card)) ? endat_slave_inst_endat_dat_oe_o : 1'b0);
  assign A_OUT = ((OUTENC_PROTOCOL == c_ABZ_PASSTHROUGH) ? a_ext_i : qenc_inst_a_o);
  assign B_OUT = ((OUTENC_PROTOCOL == c_ABZ_PASSTHROUGH) ? b_ext_i : qenc_inst_b_o);
  assign Z_OUT = ((OUTENC_PROTOCOL == c_ABZ_PASSTHROUGH) ? z_ext_i : 1'b0);
  assign DATA_OUT = ((OUTENC_PROTOCOL == c_DATA_PASSTHROUGH) ? data_ext_i : ((OUTENC_PROTOCOL == c_BISS) ? biss_slave_inst_biss_dat_o : ((OUTENC_PROTOCOL == c_enDat) ? endat_slave_inst_endat_dat_o : ssi_slave_inst_ssi_dat_o)));
  assign when_encoders_l161 = (DCARD_MODE_i[18 : 16] != OUTENC_PROTOCOL);
  assign topIdx = (_zz_topIdx - LSB_DISCARD_i);
  assign signIdx = (5'h1f - _zz_signIdx);
  assign isUnsigned = ((INENC_ENCODING_i == 2'b00) || (INENC_ENCODING_i == 2'b01));
  assign when_encoders_l182 = (topIdx < 5'h1f);
  assign when_encoders_l182_1 = (topIdx < 5'h1e);
  assign when_encoders_l182_2 = (topIdx < 5'h1d);
  assign when_encoders_l182_3 = (topIdx < 5'h1c);
  assign when_encoders_l182_4 = (topIdx < 5'h1b);
  assign when_encoders_l182_5 = (topIdx < 5'h1a);
  assign when_encoders_l182_6 = (topIdx < 5'h19);
  assign when_encoders_l182_7 = (topIdx < 5'h18);
  assign when_encoders_l182_8 = (topIdx < 5'h17);
  assign when_encoders_l182_9 = (topIdx < 5'h16);
  assign when_encoders_l182_10 = (topIdx < 5'h15);
  assign when_encoders_l182_11 = (topIdx < 5'h14);
  assign when_encoders_l182_12 = (topIdx < 5'h13);
  assign when_encoders_l182_13 = (topIdx < 5'h12);
  assign when_encoders_l182_14 = (topIdx < 5'h11);
  assign when_encoders_l182_15 = (topIdx < 5'h10);
  assign when_encoders_l182_16 = (topIdx < 5'h0f);
  assign when_encoders_l182_17 = (topIdx < 5'h0e);
  assign when_encoders_l182_18 = (topIdx < 5'h0d);
  assign when_encoders_l182_19 = (topIdx < 5'h0c);
  assign when_encoders_l182_20 = (topIdx < 5'h0b);
  assign when_encoders_l182_21 = (topIdx < 5'h0a);
  assign when_encoders_l182_22 = (topIdx < 5'h09);
  assign when_encoders_l182_23 = (topIdx < 5'h08);
  assign when_encoders_l182_24 = (topIdx < 5'h07);
  assign when_encoders_l182_25 = (topIdx < 5'h06);
  assign when_encoders_l182_26 = (topIdx < 5'h05);
  assign when_encoders_l182_27 = (topIdx < 5'h04);
  assign when_encoders_l182_28 = (topIdx < 5'h03);
  assign when_encoders_l182_29 = (topIdx < 5'h02);
  assign when_encoders_l182_30 = (topIdx < 5'h01);
  assign when_encoders_l182_31 = (topIdx < 5'h0);
  assign linkup_incr = (! DCARD_MODE_i[0]);
  assign qdec_inst_LINKUP_INCR = {31'h0,linkup_incr};
  assign ssi_err_det_inst_ssi_frame_i = (monitor_card ? ssi_sniffer_inst_ssi_frame_o : ssi_master_inst_ssi_frame_o);
  assign endat_master_inst_BITS = INENC_BITS_i[5 : 0];
  assign endat_sniffer_inst_BITS = INENC_BITS_i[5 : 0];
  assign endat_master_oe = (((INENC_PROTOCOL_i == c_enDat) && (! monitor_card)) ? endat_master_inst_endat_dat_oe_o : 1'b0);
  assign CLK_OUT = (CLK_SRC_i ? clk_out_ext_i : ((INENC_PROTOCOL_i == c_BISS) ? biss_master_inst_biss_sck_o : ((INENC_PROTOCOL_i == c_enDat) ? endat_master_inst_endat_sck_o : ssi_master_inst_ssi_sck_o)));
  assign when_encoders_l271 = (DCARD_MODE_i[10 : 8] != INENC_PROTOCOL_i);
  assign IOBUF_Am0_T = inenc_ctrl_4[2];
  assign IOBUF_Bm0_T = inenc_ctrl_4[1];
  assign IOBUF_Zm0_I = ((INENC_PROTOCOL_i == c_enDat) ? endat_master_oe : (! inenc_dir));
  assign IOBUF_Zm0_T = inenc_ctrl_4[0];
  assign A_IN = a_filt_filt_o;
  assign B_IN = b_filt_filt_o;
  assign Z_IN = z_filt_filt_o;
  assign DATA_IN = datain_filt_filt_o;
  assign outenc_abz = (OUTENC_PROTOCOL[1 : 0] == 2'b00);
  assign IOBUF_As0_I = (outenc_abz ? A_OUT : DATA_OUT);
  assign IOBUF_As0_T = outenc_ctrl_4[2];
  assign IOBUF_Bs0_T = outenc_ctrl_4[1];
  assign IOBUF_Zs0_I = (outenc_abz ? Z_OUT : ((OUTENC_PROTOCOL == c_enDat) ? endat_slave_oe : (! outenc_dir)));
  assign IOBUF_Zs0_T = outenc_ctrl_4[0];
  assign INENC_A_o = A_IN;
  assign INENC_B_o = B_IN;
  assign INENC_Z_o = Z_IN;
  assign INENC_DATA_o = DATA_IN;
  assign clk_int_o = CLK_IN;
  assign CLK_IN = clkin_filt_filt_o;
  assign SDAT_IN = sdatin_filt_filt_o;
  always @(posedge clk_i) begin
    if(monitor_card) begin
      OUTENC_HEALTH_o <= 32'h00000003;
    end else begin
      if(when_encoders_l161) begin
        OUTENC_HEALTH_o <= 32'h00000004;
      end else begin
        if((OUTENC_PROTOCOL == c_BISS)) begin
            OUTENC_HEALTH_o <= biss_slave_inst_health_o;
        end else if((OUTENC_PROTOCOL == c_enDat)) begin
            OUTENC_HEALTH_o <= endat_slave_inst_health_o;
        end else begin
            OUTENC_HEALTH_o <= 32'h0;
        end
      end
    end
    bits_not_used <= (5'h1f - _zz_bits_not_used);
    if(when_encoders_l182) begin
      posn_o[31] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[31] <= posn[_zz_posn_o];
    end
    if(when_encoders_l182_1) begin
      posn_o[30] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[30] <= posn[_zz_posn_o_1];
    end
    if(when_encoders_l182_2) begin
      posn_o[29] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[29] <= posn[_zz_posn_o_2];
    end
    if(when_encoders_l182_3) begin
      posn_o[28] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[28] <= posn[_zz_posn_o_3];
    end
    if(when_encoders_l182_4) begin
      posn_o[27] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[27] <= posn[_zz_posn_o_4];
    end
    if(when_encoders_l182_5) begin
      posn_o[26] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[26] <= posn[_zz_posn_o_5];
    end
    if(when_encoders_l182_6) begin
      posn_o[25] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[25] <= posn[_zz_posn_o_6];
    end
    if(when_encoders_l182_7) begin
      posn_o[24] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[24] <= posn[_zz_posn_o_7];
    end
    if(when_encoders_l182_8) begin
      posn_o[23] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[23] <= posn[_zz_posn_o_8];
    end
    if(when_encoders_l182_9) begin
      posn_o[22] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[22] <= posn[_zz_posn_o_9];
    end
    if(when_encoders_l182_10) begin
      posn_o[21] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[21] <= posn[_zz_posn_o_10];
    end
    if(when_encoders_l182_11) begin
      posn_o[20] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[20] <= posn[_zz_posn_o_11];
    end
    if(when_encoders_l182_12) begin
      posn_o[19] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[19] <= posn[_zz_posn_o_12];
    end
    if(when_encoders_l182_13) begin
      posn_o[18] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[18] <= posn[_zz_posn_o_13];
    end
    if(when_encoders_l182_14) begin
      posn_o[17] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[17] <= posn[_zz_posn_o_14];
    end
    if(when_encoders_l182_15) begin
      posn_o[16] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[16] <= posn[_zz_posn_o_15];
    end
    if(when_encoders_l182_16) begin
      posn_o[15] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[15] <= posn[_zz_posn_o_16];
    end
    if(when_encoders_l182_17) begin
      posn_o[14] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[14] <= posn[_zz_posn_o_17];
    end
    if(when_encoders_l182_18) begin
      posn_o[13] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[13] <= posn[_zz_posn_o_18];
    end
    if(when_encoders_l182_19) begin
      posn_o[12] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[12] <= posn[_zz_posn_o_19];
    end
    if(when_encoders_l182_20) begin
      posn_o[11] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[11] <= posn[_zz_posn_o_20];
    end
    if(when_encoders_l182_21) begin
      posn_o[10] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[10] <= posn[_zz_posn_o_21];
    end
    if(when_encoders_l182_22) begin
      posn_o[9] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[9] <= posn[_zz_posn_o_22];
    end
    if(when_encoders_l182_23) begin
      posn_o[8] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[8] <= posn[_zz_posn_o_23];
    end
    if(when_encoders_l182_24) begin
      posn_o[7] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[7] <= posn[_zz_posn_o_24];
    end
    if(when_encoders_l182_25) begin
      posn_o[6] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[6] <= posn[_zz_posn_o_25];
    end
    if(when_encoders_l182_26) begin
      posn_o[5] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[5] <= posn[_zz_posn_o_26];
    end
    if(when_encoders_l182_27) begin
      posn_o[4] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[4] <= posn[_zz_posn_o_27];
    end
    if(when_encoders_l182_28) begin
      posn_o[3] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[3] <= posn[_zz_posn_o_28];
    end
    if(when_encoders_l182_29) begin
      posn_o[2] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[2] <= posn[_zz_posn_o_29];
    end
    if(when_encoders_l182_30) begin
      posn_o[1] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[1] <= posn[_zz_posn_o_30];
    end
    if(when_encoders_l182_31) begin
      posn_o[0] <= (isUnsigned ? 1'b0 : posn[signIdx]);
    end else begin
      posn_o[0] <= posn[_zz_posn_o_31];
    end
    if(when_encoders_l271) begin
      INENC_HEALTH_o <= 32'h00000006;
    end else begin
      if((INENC_PROTOCOL_i == 3'b000)) begin
          posn <= qdec_inst_out_o;
          STATUS_o[0] <= linkup_incr;
          INENC_HEALTH_o[0] <= (! linkup_incr);
          INENC_HEALTH_o[31 : 1] <= 31'h0;
          HOMED_o <= qdec_inst_HOMED;
      end else if((INENC_PROTOCOL_i == 3'b001)) begin
          posn <= (monitor_card ? ssi_sniffer_inst_posn_o : ssi_master_inst_posn_o);
          HOMED_o <= 32'h00000001;
          STATUS_o[0] <= ssi_err_det_inst_link_up_o;
          INENC_HEALTH_o <= (ssi_err_det_inst_link_up_o ? 32'h0 : 32'h00000002);
      end else if((INENC_PROTOCOL_i == 3'b010)) begin
          if(monitor_card) begin
            posn <= biss_sniffer_inst_posn_o;
            STATUS_o[0] <= biss_sniffer_inst_link_up_o;
            INENC_HEALTH_o <= biss_sniffer_inst_health_o;
          end else begin
            posn <= biss_master_inst_posn_o;
            STATUS_o[0] <= biss_master_inst_link_up_o;
            INENC_HEALTH_o <= biss_master_inst_health_o;
          end
          HOMED_o <= 32'h00000001;
      end else if((INENC_PROTOCOL_i == c_enDat)) begin
          if(monitor_card) begin
            posn <= endat_sniffer_inst_posn_o;
            STATUS_o[0] <= endat_sniffer_inst_link_up_o;
            INENC_HEALTH_o <= endat_sniffer_inst_health_o;
          end else begin
            posn <= endat_master_inst_posn_o;
            STATUS_o[0] <= endat_master_inst_link_up_o;
            INENC_HEALTH_o <= endat_master_inst_health_o;
          end
          HOMED_o <= 32'h00000001;
      end else begin
          INENC_HEALTH_o <= 32'h00000005;
          posn <= 32'h0;
          STATUS_o <= 32'h0;
          HOMED_o <= 32'h00000001;
      end
    end
    if(reset_i) begin
      inenc_ctrl_4 <= 3'b111;
    end else begin
      case(INENC_PROTOCOL_i)
        3'b001 : begin
          inenc_ctrl_4 <= 3'b100;
        end
        3'b010 : begin
          inenc_ctrl_4 <= {inenc_dir,2'b00};
        end
        3'b011 : begin
          inenc_ctrl_4 <= {(! endat_master_oe),2'b00};
        end
        default : begin
          inenc_ctrl_4 <= 3'b111;
        end
      endcase
    end
    if(reset_i) begin
      outenc_ctrl_4 <= 3'b000;
    end else begin
      case(OUTENC_PROTOCOL)
        3'b001, 3'b101 : begin
          outenc_ctrl_4 <= 3'b010;
        end
        3'b010 : begin
          outenc_ctrl_4 <= {outenc_dir,2'b10};
        end
        3'b011 : begin
          outenc_ctrl_4 <= {(! endat_slave_oe),2'b10};
        end
        default : begin
          outenc_ctrl_4 <= 3'b000;
        end
      endcase
    end
  end


endmodule

module inenc_ctrl (
  input  wire          reset_i,
  input  wire [127:0]  bit_bus_i,
  input  wire [31:0]   pos_bus_i_0,
  input  wire [31:0]   pos_bus_i_1,
  input  wire [31:0]   pos_bus_i_2,
  input  wire [31:0]   pos_bus_i_3,
  input  wire [31:0]   pos_bus_i_4,
  input  wire [31:0]   pos_bus_i_5,
  input  wire [31:0]   pos_bus_i_6,
  input  wire [31:0]   pos_bus_i_7,
  input  wire [31:0]   pos_bus_i_8,
  input  wire [31:0]   pos_bus_i_9,
  input  wire [31:0]   pos_bus_i_10,
  input  wire [31:0]   pos_bus_i_11,
  input  wire [31:0]   pos_bus_i_12,
  input  wire [31:0]   pos_bus_i_13,
  input  wire [31:0]   pos_bus_i_14,
  input  wire [31:0]   pos_bus_i_15,
  input  wire [31:0]   pos_bus_i_16,
  input  wire [31:0]   pos_bus_i_17,
  input  wire [31:0]   pos_bus_i_18,
  input  wire [31:0]   pos_bus_i_19,
  input  wire [31:0]   pos_bus_i_20,
  input  wire [31:0]   pos_bus_i_21,
  input  wire [31:0]   pos_bus_i_22,
  input  wire [31:0]   pos_bus_i_23,
  input  wire [31:0]   pos_bus_i_24,
  input  wire [31:0]   pos_bus_i_25,
  input  wire [31:0]   pos_bus_i_26,
  input  wire [31:0]   pos_bus_i_27,
  input  wire [31:0]   pos_bus_i_28,
  input  wire [31:0]   pos_bus_i_29,
  input  wire [31:0]   pos_bus_i_30,
  input  wire [31:0]   pos_bus_i_31,
  output wire          clk_from_bus,
  output reg  [31:0]   PROTOCOL,
  output reg           PROTOCOL_WSTB,
  output reg  [31:0]   ENCODING,
  output reg           ENCODING_WSTB,
  output reg  [31:0]   CLK_SRC,
  output reg           CLK_SRC_WSTB,
  output reg  [31:0]   CLK_PERIOD,
  output reg           CLK_PERIOD_WSTB,
  output reg  [31:0]   FRAME_PERIOD,
  output reg           FRAME_PERIOD_WSTB,
  output reg  [31:0]   DELAY_COMP,
  output reg           DELAY_COMP_WSTB,
  output reg  [31:0]   BITS,
  output reg           BITS_WSTB,
  output reg  [31:0]   LSB_DISCARD,
  output reg           LSB_DISCARD_WSTB,
  output reg  [31:0]   MSB_DISCARD,
  output reg           MSB_DISCARD_WSTB,
  output reg  [31:0]   SETP,
  output reg           SETP_WSTB,
  output reg  [31:0]   RST_ON_Z,
  output reg           RST_ON_Z_WSTB,
  input  wire [31:0]   HOMED,
  input  wire [31:0]   HEALTH,
  input  wire [31:0]   DCARD_TYPE,
  input  wire          read_strobe_i,
  input  wire [5:0]    read_address_i,
  output reg  [31:0]   read_data_o,
  output wire          read_ack_o,
  input  wire          write_strobe_i,
  input  wire [5:0]    write_address_i,
  input  wire [31:0]   write_data_i,
  output wire          write_ack_o,
  input  wire          clk_i
);

  wire       [0:0]    read_ack_delay_data_i;
  wire       [0:0]    read_ack_delay_data_o;
  wire                bitmux_CLK_bit_o;
  reg        [31:0]   clkReg;
  wire                when_inencctrl_l14;
  reg        [31:0]   clkDlyReg;
  wire                when_inencctrl_l14_1;
  wire                when_inencctrl_l14_2;
  wire                when_inencctrl_l14_3;
  wire                when_inencctrl_l14_4;
  wire                when_inencctrl_l14_5;
  wire                when_inencctrl_l14_6;
  wire                when_inencctrl_l14_7;
  wire                when_inencctrl_l14_8;
  wire                when_inencctrl_l14_9;
  wire                when_inencctrl_l14_10;
  wire                when_inencctrl_l14_11;
  wire                when_inencctrl_l14_12;

  delay_line read_ack_delay (
    .data_i  (read_ack_delay_data_i), //i
    .data_o  (read_ack_delay_data_o), //o
    .delay_i (5'h02                ), //i
    .clk_i   (clk_i                )  //i
  );
  bitmux bitmux_CLK (
    .bit_bus_i    (bit_bus_i[127:0]), //i
    .bit_o        (bitmux_CLK_bit_o), //o
    .bitmux_sel_i (clkReg[31:0]    ), //i
    .bit_dly_i    (clkDlyReg[31:0] ), //i
    .clk_i        (clk_i           )  //i
  );
  initial begin
    PROTOCOL = 32'h0;
    PROTOCOL_WSTB = 1'b0;
    ENCODING = 32'h0;
    ENCODING_WSTB = 1'b0;
    CLK_SRC = 32'h0;
    CLK_SRC_WSTB = 1'b0;
    CLK_PERIOD = 32'h0;
    CLK_PERIOD_WSTB = 1'b0;
    FRAME_PERIOD = 32'h0;
    FRAME_PERIOD_WSTB = 1'b0;
    DELAY_COMP = 32'h0;
    DELAY_COMP_WSTB = 1'b0;
    BITS = 32'h0;
    BITS_WSTB = 1'b0;
    LSB_DISCARD = 32'h0;
    LSB_DISCARD_WSTB = 1'b0;
    MSB_DISCARD = 32'h0;
    MSB_DISCARD_WSTB = 1'b0;
    SETP = 32'h0;
    SETP_WSTB = 1'b0;
    RST_ON_Z = 32'h0;
    RST_ON_Z_WSTB = 1'b0;
    read_data_o = 32'h0;
    clkReg = 32'h0;
    clkDlyReg = 32'h0;
  end

  assign when_inencctrl_l14 = (write_strobe_i && (write_address_i == 6'h0));
  assign when_inencctrl_l14_1 = (write_strobe_i && (write_address_i == 6'h01));
  assign when_inencctrl_l14_2 = (write_strobe_i && (write_address_i == 6'h02));
  assign when_inencctrl_l14_3 = (write_strobe_i && (write_address_i == 6'h03));
  assign when_inencctrl_l14_4 = (write_strobe_i && (write_address_i == 6'h04));
  assign when_inencctrl_l14_5 = (write_strobe_i && (write_address_i == 6'h05));
  assign when_inencctrl_l14_6 = (write_strobe_i && (write_address_i == 6'h06));
  assign when_inencctrl_l14_7 = (write_strobe_i && (write_address_i == 6'h07));
  assign when_inencctrl_l14_8 = (write_strobe_i && (write_address_i == 6'h08));
  assign when_inencctrl_l14_9 = (write_strobe_i && (write_address_i == 6'h09));
  assign when_inencctrl_l14_10 = (write_strobe_i && (write_address_i == 6'h0a));
  assign when_inencctrl_l14_11 = (write_strobe_i && (write_address_i == 6'h0b));
  assign when_inencctrl_l14_12 = (write_strobe_i && (write_address_i == 6'h0c));
  assign read_ack_delay_data_i = read_strobe_i;
  assign read_ack_o = read_ack_delay_data_o[0];
  assign write_ack_o = 1'b1;
  assign clk_from_bus = bitmux_CLK_bit_o;
  always @(posedge clk_i) begin
    if(when_inencctrl_l14) begin
      clkReg <= write_data_i;
    end
    if(when_inencctrl_l14_1) begin
      clkDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_2) begin
      PROTOCOL <= write_data_i;
    end
    PROTOCOL_WSTB <= when_inencctrl_l14_2;
    if(when_inencctrl_l14_3) begin
      ENCODING <= write_data_i;
    end
    ENCODING_WSTB <= when_inencctrl_l14_3;
    if(when_inencctrl_l14_4) begin
      CLK_SRC <= write_data_i;
    end
    CLK_SRC_WSTB <= when_inencctrl_l14_4;
    if(when_inencctrl_l14_5) begin
      CLK_PERIOD <= write_data_i;
    end
    CLK_PERIOD_WSTB <= when_inencctrl_l14_5;
    if(when_inencctrl_l14_6) begin
      FRAME_PERIOD <= write_data_i;
    end
    FRAME_PERIOD_WSTB <= when_inencctrl_l14_6;
    if(when_inencctrl_l14_7) begin
      DELAY_COMP <= write_data_i;
    end
    DELAY_COMP_WSTB <= when_inencctrl_l14_7;
    if(when_inencctrl_l14_8) begin
      BITS <= write_data_i;
    end
    BITS_WSTB <= when_inencctrl_l14_8;
    if(when_inencctrl_l14_9) begin
      LSB_DISCARD <= write_data_i;
    end
    LSB_DISCARD_WSTB <= when_inencctrl_l14_9;
    if(when_inencctrl_l14_10) begin
      MSB_DISCARD <= write_data_i;
    end
    MSB_DISCARD_WSTB <= when_inencctrl_l14_10;
    if(when_inencctrl_l14_11) begin
      SETP <= write_data_i;
    end
    SETP_WSTB <= when_inencctrl_l14_11;
    if(when_inencctrl_l14_12) begin
      RST_ON_Z <= write_data_i;
    end
    RST_ON_Z_WSTB <= when_inencctrl_l14_12;
    case(read_address_i)
      6'h0d : begin
        read_data_o <= HOMED;
      end
      6'h0e : begin
        read_data_o <= HEALTH;
      end
      6'h0f : begin
        read_data_o <= DCARD_TYPE;
      end
      default : begin
        read_data_o <= 32'h0;
      end
    endcase
  end


endmodule

module outenc_ctrl (
  input  wire          reset_i,
  input  wire [127:0]  bit_bus_i,
  input  wire [31:0]   pos_bus_i_0,
  input  wire [31:0]   pos_bus_i_1,
  input  wire [31:0]   pos_bus_i_2,
  input  wire [31:0]   pos_bus_i_3,
  input  wire [31:0]   pos_bus_i_4,
  input  wire [31:0]   pos_bus_i_5,
  input  wire [31:0]   pos_bus_i_6,
  input  wire [31:0]   pos_bus_i_7,
  input  wire [31:0]   pos_bus_i_8,
  input  wire [31:0]   pos_bus_i_9,
  input  wire [31:0]   pos_bus_i_10,
  input  wire [31:0]   pos_bus_i_11,
  input  wire [31:0]   pos_bus_i_12,
  input  wire [31:0]   pos_bus_i_13,
  input  wire [31:0]   pos_bus_i_14,
  input  wire [31:0]   pos_bus_i_15,
  input  wire [31:0]   pos_bus_i_16,
  input  wire [31:0]   pos_bus_i_17,
  input  wire [31:0]   pos_bus_i_18,
  input  wire [31:0]   pos_bus_i_19,
  input  wire [31:0]   pos_bus_i_20,
  input  wire [31:0]   pos_bus_i_21,
  input  wire [31:0]   pos_bus_i_22,
  input  wire [31:0]   pos_bus_i_23,
  input  wire [31:0]   pos_bus_i_24,
  input  wire [31:0]   pos_bus_i_25,
  input  wire [31:0]   pos_bus_i_26,
  input  wire [31:0]   pos_bus_i_27,
  input  wire [31:0]   pos_bus_i_28,
  input  wire [31:0]   pos_bus_i_29,
  input  wire [31:0]   pos_bus_i_30,
  input  wire [31:0]   pos_bus_i_31,
  output wire          enable_from_bus,
  output wire          a_from_bus,
  output wire          b_from_bus,
  output wire          z_from_bus,
  output wire          data_from_bus,
  output wire [31:0]   val_from_bus,
  output reg  [31:0]   GENERATOR_ERROR,
  output reg           GENERATOR_ERROR_WSTB,
  output reg  [31:0]   PROTOCOL,
  output reg           PROTOCOL_WSTB,
  output reg  [31:0]   ENCODING,
  output reg           ENCODING_WSTB,
  output reg  [31:0]   BITS,
  output reg           BITS_WSTB,
  output reg  [31:0]   QPERIOD,
  output reg           QPERIOD_WSTB,
  input  wire [31:0]   HEALTH,
  input  wire [31:0]   DCARD_TYPE,
  input  wire [31:0]   QSTATE,
  input  wire          read_strobe_i,
  input  wire [5:0]    read_address_i,
  output reg  [31:0]   read_data_o,
  output wire          read_ack_o,
  input  wire          write_strobe_i,
  input  wire [5:0]    write_address_i,
  input  wire [31:0]   write_data_i,
  output wire          write_ack_o,
  input  wire          clk_i
);

  wire       [0:0]    read_ack_delay_data_i;
  wire       [0:0]    read_ack_delay_data_o;
  wire                bitmux_ENABLE_bit_o;
  wire                bitmux_A_bit_o;
  wire                bitmux_B_bit_o;
  wire                bitmux_Z_bit_o;
  wire                bitmux_DATA_bit_o;
  wire       [31:0]   posmux_VAL_posn_o;
  reg        [31:0]   enableReg;
  wire                when_inencctrl_l14;
  reg        [31:0]   enableDlyReg;
  wire                when_inencctrl_l14_1;
  reg        [31:0]   aReg;
  wire                when_inencctrl_l14_2;
  reg        [31:0]   aDlyReg;
  wire                when_inencctrl_l14_3;
  reg        [31:0]   bReg;
  wire                when_inencctrl_l14_4;
  reg        [31:0]   bDlyReg;
  wire                when_inencctrl_l14_5;
  reg        [31:0]   zReg;
  wire                when_inencctrl_l14_6;
  reg        [31:0]   zDlyReg;
  wire                when_inencctrl_l14_7;
  reg        [31:0]   dataReg;
  wire                when_inencctrl_l14_8;
  reg        [31:0]   dataDlyReg;
  wire                when_inencctrl_l14_9;
  reg        [31:0]   valReg;
  wire                when_inencctrl_l14_10;
  wire                when_inencctrl_l14_11;
  wire                when_inencctrl_l14_12;
  wire                when_inencctrl_l14_13;
  wire                when_inencctrl_l14_14;
  wire                when_inencctrl_l14_15;

  delay_line read_ack_delay (
    .data_i  (read_ack_delay_data_i), //i
    .data_o  (read_ack_delay_data_o), //o
    .delay_i (5'h02                ), //i
    .clk_i   (clk_i                )  //i
  );
  bitmux bitmux_ENABLE (
    .bit_bus_i    (bit_bus_i[127:0]   ), //i
    .bit_o        (bitmux_ENABLE_bit_o), //o
    .bitmux_sel_i (enableReg[31:0]    ), //i
    .bit_dly_i    (enableDlyReg[31:0] ), //i
    .clk_i        (clk_i              )  //i
  );
  bitmux bitmux_A (
    .bit_bus_i    (bit_bus_i[127:0]), //i
    .bit_o        (bitmux_A_bit_o  ), //o
    .bitmux_sel_i (aReg[31:0]      ), //i
    .bit_dly_i    (aDlyReg[31:0]   ), //i
    .clk_i        (clk_i           )  //i
  );
  bitmux bitmux_B (
    .bit_bus_i    (bit_bus_i[127:0]), //i
    .bit_o        (bitmux_B_bit_o  ), //o
    .bitmux_sel_i (bReg[31:0]      ), //i
    .bit_dly_i    (bDlyReg[31:0]   ), //i
    .clk_i        (clk_i           )  //i
  );
  bitmux bitmux_Z (
    .bit_bus_i    (bit_bus_i[127:0]), //i
    .bit_o        (bitmux_Z_bit_o  ), //o
    .bitmux_sel_i (zReg[31:0]      ), //i
    .bit_dly_i    (zDlyReg[31:0]   ), //i
    .clk_i        (clk_i           )  //i
  );
  bitmux bitmux_DATA (
    .bit_bus_i    (bit_bus_i[127:0] ), //i
    .bit_o        (bitmux_DATA_bit_o), //o
    .bitmux_sel_i (dataReg[31:0]    ), //i
    .bit_dly_i    (dataDlyReg[31:0] ), //i
    .clk_i        (clk_i            )  //i
  );
  posmux posmux_VAL (
    .pos_bus_i_0  (pos_bus_i_0[31:0]      ), //i
    .pos_bus_i_1  (pos_bus_i_1[31:0]      ), //i
    .pos_bus_i_2  (pos_bus_i_2[31:0]      ), //i
    .pos_bus_i_3  (pos_bus_i_3[31:0]      ), //i
    .pos_bus_i_4  (pos_bus_i_4[31:0]      ), //i
    .pos_bus_i_5  (pos_bus_i_5[31:0]      ), //i
    .pos_bus_i_6  (pos_bus_i_6[31:0]      ), //i
    .pos_bus_i_7  (pos_bus_i_7[31:0]      ), //i
    .pos_bus_i_8  (pos_bus_i_8[31:0]      ), //i
    .pos_bus_i_9  (pos_bus_i_9[31:0]      ), //i
    .pos_bus_i_10 (pos_bus_i_10[31:0]     ), //i
    .pos_bus_i_11 (pos_bus_i_11[31:0]     ), //i
    .pos_bus_i_12 (pos_bus_i_12[31:0]     ), //i
    .pos_bus_i_13 (pos_bus_i_13[31:0]     ), //i
    .pos_bus_i_14 (pos_bus_i_14[31:0]     ), //i
    .pos_bus_i_15 (pos_bus_i_15[31:0]     ), //i
    .pos_bus_i_16 (pos_bus_i_16[31:0]     ), //i
    .pos_bus_i_17 (pos_bus_i_17[31:0]     ), //i
    .pos_bus_i_18 (pos_bus_i_18[31:0]     ), //i
    .pos_bus_i_19 (pos_bus_i_19[31:0]     ), //i
    .pos_bus_i_20 (pos_bus_i_20[31:0]     ), //i
    .pos_bus_i_21 (pos_bus_i_21[31:0]     ), //i
    .pos_bus_i_22 (pos_bus_i_22[31:0]     ), //i
    .pos_bus_i_23 (pos_bus_i_23[31:0]     ), //i
    .pos_bus_i_24 (pos_bus_i_24[31:0]     ), //i
    .pos_bus_i_25 (pos_bus_i_25[31:0]     ), //i
    .pos_bus_i_26 (pos_bus_i_26[31:0]     ), //i
    .pos_bus_i_27 (pos_bus_i_27[31:0]     ), //i
    .pos_bus_i_28 (pos_bus_i_28[31:0]     ), //i
    .pos_bus_i_29 (pos_bus_i_29[31:0]     ), //i
    .pos_bus_i_30 (pos_bus_i_30[31:0]     ), //i
    .pos_bus_i_31 (pos_bus_i_31[31:0]     ), //i
    .posn_o       (posmux_VAL_posn_o[31:0]), //o
    .posmux_sel_i (valReg[31:0]           ), //i
    .clk_i        (clk_i                  )  //i
  );
  initial begin
    GENERATOR_ERROR = 32'h0;
    GENERATOR_ERROR_WSTB = 1'b0;
    PROTOCOL = 32'h0;
    PROTOCOL_WSTB = 1'b0;
    ENCODING = 32'h0;
    ENCODING_WSTB = 1'b0;
    BITS = 32'h0;
    BITS_WSTB = 1'b0;
    QPERIOD = 32'h0;
    QPERIOD_WSTB = 1'b0;
    read_data_o = 32'h0;
    enableReg = 32'h0;
    enableDlyReg = 32'h0;
    aReg = 32'h0;
    aDlyReg = 32'h0;
    bReg = 32'h0;
    bDlyReg = 32'h0;
    zReg = 32'h0;
    zDlyReg = 32'h0;
    dataReg = 32'h0;
    dataDlyReg = 32'h0;
    valReg = 32'h0;
  end

  assign when_inencctrl_l14 = (write_strobe_i && (write_address_i == 6'h0));
  assign when_inencctrl_l14_1 = (write_strobe_i && (write_address_i == 6'h01));
  assign when_inencctrl_l14_2 = (write_strobe_i && (write_address_i == 6'h03));
  assign when_inencctrl_l14_3 = (write_strobe_i && (write_address_i == 6'h04));
  assign when_inencctrl_l14_4 = (write_strobe_i && (write_address_i == 6'h05));
  assign when_inencctrl_l14_5 = (write_strobe_i && (write_address_i == 6'h06));
  assign when_inencctrl_l14_6 = (write_strobe_i && (write_address_i == 6'h07));
  assign when_inencctrl_l14_7 = (write_strobe_i && (write_address_i == 6'h08));
  assign when_inencctrl_l14_8 = (write_strobe_i && (write_address_i == 6'h09));
  assign when_inencctrl_l14_9 = (write_strobe_i && (write_address_i == 6'h0a));
  assign when_inencctrl_l14_10 = (write_strobe_i && (write_address_i == 6'h0f));
  assign when_inencctrl_l14_11 = (write_strobe_i && (write_address_i == 6'h02));
  assign when_inencctrl_l14_12 = (write_strobe_i && (write_address_i == 6'h0b));
  assign when_inencctrl_l14_13 = (write_strobe_i && (write_address_i == 6'h0c));
  assign when_inencctrl_l14_14 = (write_strobe_i && (write_address_i == 6'h0d));
  assign when_inencctrl_l14_15 = (write_strobe_i && (write_address_i == 6'h0e));
  assign read_ack_delay_data_i = read_strobe_i;
  assign read_ack_o = read_ack_delay_data_o[0];
  assign write_ack_o = 1'b1;
  assign enable_from_bus = bitmux_ENABLE_bit_o;
  assign a_from_bus = bitmux_A_bit_o;
  assign b_from_bus = bitmux_B_bit_o;
  assign z_from_bus = bitmux_Z_bit_o;
  assign data_from_bus = bitmux_DATA_bit_o;
  assign val_from_bus = posmux_VAL_posn_o;
  always @(posedge clk_i) begin
    if(when_inencctrl_l14) begin
      enableReg <= write_data_i;
    end
    if(when_inencctrl_l14_1) begin
      enableDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_2) begin
      aReg <= write_data_i;
    end
    if(when_inencctrl_l14_3) begin
      aDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_4) begin
      bReg <= write_data_i;
    end
    if(when_inencctrl_l14_5) begin
      bDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_6) begin
      zReg <= write_data_i;
    end
    if(when_inencctrl_l14_7) begin
      zDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_8) begin
      dataReg <= write_data_i;
    end
    if(when_inencctrl_l14_9) begin
      dataDlyReg <= write_data_i;
    end
    if(when_inencctrl_l14_10) begin
      valReg <= write_data_i;
    end
    if(when_inencctrl_l14_11) begin
      GENERATOR_ERROR <= write_data_i;
    end
    GENERATOR_ERROR_WSTB <= when_inencctrl_l14_11;
    if(when_inencctrl_l14_12) begin
      PROTOCOL <= write_data_i;
    end
    PROTOCOL_WSTB <= when_inencctrl_l14_12;
    if(when_inencctrl_l14_13) begin
      ENCODING <= write_data_i;
    end
    ENCODING_WSTB <= when_inencctrl_l14_13;
    if(when_inencctrl_l14_14) begin
      BITS <= write_data_i;
    end
    BITS_WSTB <= when_inencctrl_l14_14;
    if(when_inencctrl_l14_15) begin
      QPERIOD <= write_data_i;
    end
    QPERIOD_WSTB <= when_inencctrl_l14_15;
    case(read_address_i)
      6'h10 : begin
        read_data_o <= HEALTH;
      end
      6'h11 : begin
        read_data_o <= DCARD_TYPE;
      end
      6'h12 : begin
        read_data_o <= QSTATE;
      end
      default : begin
        read_data_o <= 32'h0;
      end
    endcase
  end


endmodule

//delay_filter_23 replaced by delay_filter

//delay_filter_22 replaced by delay_filter

//iobuf_registered_23 replaced by iobuf_registered

//iobuf_registered_22 replaced by iobuf_registered

//iobuf_registered_21 replaced by iobuf_registered

//delay_filter_21 replaced by delay_filter

//delay_filter_20 replaced by delay_filter

//delay_filter_19 replaced by delay_filter

//delay_filter_18 replaced by delay_filter

//iobuf_registered_20 replaced by iobuf_registered

//iobuf_registered_19 replaced by iobuf_registered

//iobuf_registered_18 replaced by iobuf_registered

//endat_sniffer_3 replaced by endat_sniffer

//endat_master_3 replaced by endat_master

//biss_sniffer_3 replaced by biss_sniffer

//biss_master_3 replaced by biss_master

//ssi_error_detect_3 replaced by ssi_error_detect

//ssi_sniffer_3 replaced by ssi_sniffer

//ssi_master_3 replaced by ssi_master

//qdec_3 replaced by qdec

//endat_slave_3 replaced by endat_slave

//biss_slave_3 replaced by biss_slave

//ssi_slave_3 replaced by ssi_slave

//qenc_3 replaced by qenc

//bitmux_23 replaced by bitmux

//delay_line_31 replaced by delay_line

//posmux_3 replaced by posmux

//bitmux_22 replaced by bitmux

//bitmux_21 replaced by bitmux

//bitmux_20 replaced by bitmux

//bitmux_19 replaced by bitmux

//bitmux_18 replaced by bitmux

//delay_line_29 replaced by delay_line

//delay_filter_17 replaced by delay_filter

//delay_filter_16 replaced by delay_filter

//iobuf_registered_17 replaced by iobuf_registered

//iobuf_registered_16 replaced by iobuf_registered

//iobuf_registered_15 replaced by iobuf_registered

//delay_filter_15 replaced by delay_filter

//delay_filter_14 replaced by delay_filter

//delay_filter_13 replaced by delay_filter

//delay_filter_12 replaced by delay_filter

//iobuf_registered_14 replaced by iobuf_registered

//iobuf_registered_13 replaced by iobuf_registered

//iobuf_registered_12 replaced by iobuf_registered

//endat_sniffer_2 replaced by endat_sniffer

//endat_master_2 replaced by endat_master

//biss_sniffer_2 replaced by biss_sniffer

//biss_master_2 replaced by biss_master

//ssi_error_detect_2 replaced by ssi_error_detect

//ssi_sniffer_2 replaced by ssi_sniffer

//ssi_master_2 replaced by ssi_master

//qdec_2 replaced by qdec

//endat_slave_2 replaced by endat_slave

//biss_slave_2 replaced by biss_slave

//ssi_slave_2 replaced by ssi_slave

//qenc_2 replaced by qenc

//bitmux_17 replaced by bitmux

//delay_line_23 replaced by delay_line

//posmux_2 replaced by posmux

//bitmux_16 replaced by bitmux

//bitmux_15 replaced by bitmux

//bitmux_14 replaced by bitmux

//bitmux_13 replaced by bitmux

//bitmux_12 replaced by bitmux

//delay_line_21 replaced by delay_line

//delay_filter_11 replaced by delay_filter

//delay_filter_10 replaced by delay_filter

//iobuf_registered_11 replaced by iobuf_registered

//iobuf_registered_10 replaced by iobuf_registered

//iobuf_registered_9 replaced by iobuf_registered

//delay_filter_9 replaced by delay_filter

//delay_filter_8 replaced by delay_filter

//delay_filter_7 replaced by delay_filter

//delay_filter_6 replaced by delay_filter

//iobuf_registered_8 replaced by iobuf_registered

//iobuf_registered_7 replaced by iobuf_registered

//iobuf_registered_6 replaced by iobuf_registered

//endat_sniffer_1 replaced by endat_sniffer

//endat_master_1 replaced by endat_master

//biss_sniffer_1 replaced by biss_sniffer

//biss_master_1 replaced by biss_master

//ssi_error_detect_1 replaced by ssi_error_detect

//ssi_sniffer_1 replaced by ssi_sniffer

//ssi_master_1 replaced by ssi_master

//qdec_1 replaced by qdec

//endat_slave_1 replaced by endat_slave

//biss_slave_1 replaced by biss_slave

//ssi_slave_1 replaced by ssi_slave

//qenc_1 replaced by qenc

//bitmux_11 replaced by bitmux

//delay_line_15 replaced by delay_line

//posmux_1 replaced by posmux

//bitmux_10 replaced by bitmux

//bitmux_9 replaced by bitmux

//bitmux_8 replaced by bitmux

//bitmux_7 replaced by bitmux

//bitmux_6 replaced by bitmux

//delay_line_13 replaced by delay_line

//delay_filter_5 replaced by delay_filter

//delay_filter_4 replaced by delay_filter

//iobuf_registered_5 replaced by iobuf_registered

//iobuf_registered_4 replaced by iobuf_registered

//iobuf_registered_3 replaced by iobuf_registered

//delay_filter_3 replaced by delay_filter

//delay_filter_2 replaced by delay_filter

//delay_filter_1 replaced by delay_filter

module delay_filter (
  input  wire          reset_i,
  input  wire          pulse_i,
  output wire          filt_o,
  input  wire          clk_i
);

  (* async_reg = "TRUE" *) reg        [2:0]    pulse_buf;
  reg                 filt;
  reg        [1:0]    jk;

  initial begin
    pulse_buf = 3'b000;
    filt = 1'b0;
  end

  always @(*) begin
    jk[1] = ((pulse_buf[2] && pulse_buf[1]) && pulse_buf[0]);
    jk[0] = (! ((pulse_buf[2] || pulse_buf[1]) || pulse_buf[0]));
  end

  assign filt_o = filt;
  always @(posedge clk_i) begin
    pulse_buf <= {pulse_buf[1 : 0],pulse_i};
    if(reset_i) begin
      filt <= 1'b0;
    end else begin
      case(jk)
        2'b00 : begin
          filt <= filt;
        end
        2'b01 : begin
          filt <= 1'b0;
        end
        2'b10 : begin
          filt <= 1'b1;
        end
        default : begin
          filt <= (! filt);
        end
      endcase
    end
  end


endmodule

//iobuf_registered_2 replaced by iobuf_registered

//iobuf_registered_1 replaced by iobuf_registered

module iobuf_registered (
  input  wire          I,
  output wire          O,
  input  wire          T,
  inout  wire          IO,
  input  wire          clk_i
);

  wire                IOBUF_inst_O;
  wire                opad;
  reg                 O_1;
  reg                 ipad;

  IOBUF IOBUF_inst (
    .I  (ipad        ), //i
    .O  (IOBUF_inst_O), //o
    .T  (T           ), //i
    .IO (IO          )  //~
  );
  assign O = O_1;
  assign opad = IOBUF_inst_O;
  always @(posedge clk_i) begin
    O_1 <= opad;
    ipad <= I;
  end


endmodule

module endat_sniffer (
  input  wire          reset_i,
  input  wire [5:0]    BITS,
  output reg           link_up_o,
  output reg  [31:0]   health_o,
  input  wire          endat_sck_i,
  input  wire          endat_dat_i,
  output reg  [31:0]   posn_o,
  output reg           posn_valid_o,
  input  wire          clk_i
);
  localparam endat_sniffer_state_t_STATE_IDLE = 4'd0;
  localparam endat_sniffer_state_t_STATE_GAP = 4'd1;
  localparam endat_sniffer_state_t_STATE_MODE = 4'd2;
  localparam endat_sniffer_state_t_STATE_SKIP = 4'd3;
  localparam endat_sniffer_state_t_STATE_TURNAROUND1 = 4'd4;
  localparam endat_sniffer_state_t_STATE_TURNAROUND2 = 4'd5;
  localparam endat_sniffer_state_t_STATE_TCAL = 4'd6;
  localparam endat_sniffer_state_t_STATE_ERRBIT = 4'd7;
  localparam endat_sniffer_state_t_STATE_POSN = 4'd8;
  localparam endat_sniffer_state_t_STATE_CRC = 4'd9;
  localparam endat_sniffer_state_t_STATE_RESULT = 4'd10;

  wire                endat_crc_inst_reset_i;
  wire       [4:0]    endat_crc_inst_crc_o;
  wire       [31:0]   _zz_clock_stopped;
  wire       [30:0]   _zz_clock_stopped_1;
  wire       [7:0]    _zz_when_endatsniffer_l223;
  wire       [5:0]    _zz_when_endatsniffer_l223_1;
  wire       [5:0]    MODE_COMMAND;
  wire       [31:0]   HEALTH_OK;
  wire       [31:0]   HEALTH_TIMEOUT;
  wire       [31:0]   HEALTH_CRC;
  wire       [31:0]   HEALTH_ERROR_BIT;
  reg        [3:0]    state;
  reg                 sck_d1;
  reg                 sck_d2;
  reg                 dat_d1;
  wire                sck_fall;
  reg        [31:0]   fall_cnt;
  reg        [31:0]   period;
  reg                 period_valid;
  wire                clock_stopped;
  reg        [24:0]   timeout_cnt;
  reg        [5:0]    bits_lat;
  reg        [7:0]    bit_cnt;
  reg        [5:0]    mode_sr;
  reg                 err_bit;
  reg        [31:0]   posn_sr;
  reg        [4:0]    crc_rx;
  reg                 crc_reset;
  reg                 crc_bit;
  reg                 crc_strb;
  wire       [4:0]    crc_calc;
  reg                 configured;
  wire                when_endatsniffer_l104;
  wire                when_endatsniffer_l106;
  wire                when_endatsniffer_l136;
  wire                when_endatsniffer_l143;
  wire                when_endatsniffer_l165;
  wire                when_endatsniffer_l167;
  wire                when_endatsniffer_l193;
  wire                when_endatsniffer_l200;
  wire                when_endatsniffer_l218;
  wire                when_endatsniffer_l223;
  wire                when_endatsniffer_l235;
  wire                when_endatsniffer_l243;
  wire                when_endatsniffer_l246;
  wire                when_endatsniffer_l264;
  `ifndef SYNTHESIS
  reg [135:0] state_string;
  `endif


  assign _zz_clock_stopped_1 = fall_cnt[31 : 1];
  assign _zz_clock_stopped = {1'd0, _zz_clock_stopped_1};
  assign _zz_when_endatsniffer_l223_1 = (bits_lat - 6'h01);
  assign _zz_when_endatsniffer_l223 = {2'd0, _zz_when_endatsniffer_l223_1};
  endat_crc endat_crc_inst (
    .reset_i   (endat_crc_inst_reset_i   ), //i
    .bitval_i  (crc_bit                  ), //i
    .bitstrb_i (crc_strb                 ), //i
    .crc_o     (endat_crc_inst_crc_o[4:0]), //o
    .clk_i     (clk_i                    )  //i
  );
  initial begin
    period_valid = 1'b0;
    timeout_cnt = 25'h0;
    configured = 1'b0;
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(state)
      endat_sniffer_state_t_STATE_IDLE : state_string = "STATE_IDLE       ";
      endat_sniffer_state_t_STATE_GAP : state_string = "STATE_GAP        ";
      endat_sniffer_state_t_STATE_MODE : state_string = "STATE_MODE       ";
      endat_sniffer_state_t_STATE_SKIP : state_string = "STATE_SKIP       ";
      endat_sniffer_state_t_STATE_TURNAROUND1 : state_string = "STATE_TURNAROUND1";
      endat_sniffer_state_t_STATE_TURNAROUND2 : state_string = "STATE_TURNAROUND2";
      endat_sniffer_state_t_STATE_TCAL : state_string = "STATE_TCAL       ";
      endat_sniffer_state_t_STATE_ERRBIT : state_string = "STATE_ERRBIT     ";
      endat_sniffer_state_t_STATE_POSN : state_string = "STATE_POSN       ";
      endat_sniffer_state_t_STATE_CRC : state_string = "STATE_CRC        ";
      endat_sniffer_state_t_STATE_RESULT : state_string = "STATE_RESULT     ";
      default : state_string = "?????????????????";
    endcase
  end
  `endif

  assign MODE_COMMAND = 6'h07;
  assign HEALTH_OK = 32'h0;
  assign HEALTH_TIMEOUT = 32'h00000002;
  assign HEALTH_CRC = 32'h00000003;
  assign HEALTH_ERROR_BIT = 32'h00000004;
  assign sck_fall = (sck_d2 && (! sck_d1));
  assign when_endatsniffer_l104 = (reset_i || sck_fall);
  assign when_endatsniffer_l106 = (! (&fall_cnt));
  assign clock_stopped = (period_valid && (period <= _zz_clock_stopped));
  assign when_endatsniffer_l136 = (sck_fall && configured);
  assign when_endatsniffer_l143 = (timeout_cnt == 25'h17d783f);
  assign when_endatsniffer_l165 = (bit_cnt == 8'h05);
  assign when_endatsniffer_l167 = ({mode_sr[4 : 0],dat_d1} == MODE_COMMAND);
  assign when_endatsniffer_l193 = (sck_fall && (! dat_d1));
  assign when_endatsniffer_l200 = (sck_fall && dat_d1);
  assign when_endatsniffer_l218 = (bit_cnt < 8'h20);
  assign when_endatsniffer_l223 = (bit_cnt == _zz_when_endatsniffer_l223);
  assign when_endatsniffer_l235 = (bit_cnt == 8'h04);
  assign when_endatsniffer_l243 = (crc_rx != crc_calc);
  assign when_endatsniffer_l246 = (1'b0 && (err_bit == 1'b0));
  assign when_endatsniffer_l264 = (((clock_stopped && (state != endat_sniffer_state_t_STATE_IDLE)) && (state != endat_sniffer_state_t_STATE_SKIP)) && (state != endat_sniffer_state_t_STATE_RESULT));
  assign endat_crc_inst_reset_i = (reset_i || crc_reset);
  assign crc_calc = endat_crc_inst_crc_o;
  always @(posedge clk_i) begin
    configured <= (|BITS);
    if(reset_i) begin
      period_valid <= 1'b0;
      timeout_cnt <= 25'h0;
    end else begin
      case(state)
        endat_sniffer_state_t_STATE_IDLE : begin
          period_valid <= 1'b0;
          if(!when_endatsniffer_l143) begin
            timeout_cnt <= (timeout_cnt + 25'h0000001);
          end
        end
        endat_sniffer_state_t_STATE_GAP : begin
          if(sck_fall) begin
            period_valid <= 1'b1;
          end
        end
        endat_sniffer_state_t_STATE_MODE : begin
        end
        endat_sniffer_state_t_STATE_SKIP : begin
        end
        endat_sniffer_state_t_STATE_TURNAROUND1 : begin
        end
        endat_sniffer_state_t_STATE_TURNAROUND2 : begin
        end
        endat_sniffer_state_t_STATE_TCAL : begin
        end
        endat_sniffer_state_t_STATE_ERRBIT : begin
        end
        endat_sniffer_state_t_STATE_POSN : begin
        end
        endat_sniffer_state_t_STATE_CRC : begin
        end
        default : begin
          timeout_cnt <= 25'h0;
        end
      endcase
      if(when_endatsniffer_l264) begin
        timeout_cnt <= 25'h0;
      end
    end
  end

  always @(posedge clk_i) begin
    sck_d1 <= endat_sck_i;
    sck_d2 <= sck_d1;
    dat_d1 <= endat_dat_i;
    if(when_endatsniffer_l104) begin
      fall_cnt <= 32'h00000001;
    end else begin
      if(when_endatsniffer_l106) begin
        fall_cnt <= (fall_cnt + 32'h00000001);
      end
    end
    if(reset_i) begin
      state <= endat_sniffer_state_t_STATE_IDLE;
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      posn_valid_o <= 1'b0;
      posn_o <= 32'h0;
      link_up_o <= 1'b0;
      health_o <= HEALTH_TIMEOUT;
    end else begin
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      crc_bit <= dat_d1;
      posn_valid_o <= 1'b0;
      case(state)
        endat_sniffer_state_t_STATE_IDLE : begin
          if(when_endatsniffer_l136) begin
            crc_reset <= 1'b1;
            bit_cnt <= 8'h0;
            posn_sr <= 32'h0;
            bits_lat <= BITS;
            state <= endat_sniffer_state_t_STATE_GAP;
          end
          if(when_endatsniffer_l143) begin
            link_up_o <= 1'b0;
            health_o <= HEALTH_TIMEOUT;
          end
        end
        endat_sniffer_state_t_STATE_GAP : begin
          if(sck_fall) begin
            period <= fall_cnt;
            state <= endat_sniffer_state_t_STATE_MODE;
          end
        end
        endat_sniffer_state_t_STATE_MODE : begin
          if(sck_fall) begin
            period <= fall_cnt;
            mode_sr <= {mode_sr[4 : 0],dat_d1};
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatsniffer_l165) begin
              bit_cnt <= 8'h0;
              if(when_endatsniffer_l167) begin
                state <= endat_sniffer_state_t_STATE_TURNAROUND1;
              end else begin
                state <= endat_sniffer_state_t_STATE_SKIP;
              end
            end
          end
        end
        endat_sniffer_state_t_STATE_SKIP : begin
          if(clock_stopped) begin
            state <= endat_sniffer_state_t_STATE_IDLE;
          end
        end
        endat_sniffer_state_t_STATE_TURNAROUND1 : begin
          if(sck_fall) begin
            state <= endat_sniffer_state_t_STATE_TURNAROUND2;
          end
        end
        endat_sniffer_state_t_STATE_TURNAROUND2 : begin
          if(when_endatsniffer_l193) begin
            state <= endat_sniffer_state_t_STATE_TCAL;
          end
        end
        endat_sniffer_state_t_STATE_TCAL : begin
          if(when_endatsniffer_l200) begin
            state <= endat_sniffer_state_t_STATE_ERRBIT;
          end
        end
        endat_sniffer_state_t_STATE_ERRBIT : begin
          if(sck_fall) begin
            crc_strb <= 1'b1;
            err_bit <= dat_d1;
            state <= endat_sniffer_state_t_STATE_POSN;
          end
        end
        endat_sniffer_state_t_STATE_POSN : begin
          if(sck_fall) begin
            crc_strb <= 1'b1;
            if(when_endatsniffer_l218) begin
              posn_sr[bit_cnt[4 : 0]] <= dat_d1;
            end
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatsniffer_l223) begin
              bit_cnt <= 8'h0;
              state <= endat_sniffer_state_t_STATE_CRC;
            end
          end
        end
        endat_sniffer_state_t_STATE_CRC : begin
          if(sck_fall) begin
            crc_rx <= {crc_rx[3 : 0],dat_d1};
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatsniffer_l235) begin
              state <= endat_sniffer_state_t_STATE_RESULT;
            end
          end
        end
        default : begin
          if(when_endatsniffer_l243) begin
            link_up_o <= 1'b0;
            health_o <= HEALTH_CRC;
          end else begin
            if(when_endatsniffer_l246) begin
              link_up_o <= 1'b0;
              health_o <= HEALTH_ERROR_BIT;
            end else begin
              posn_o <= posn_sr;
              posn_valid_o <= 1'b1;
              link_up_o <= 1'b1;
              health_o <= HEALTH_OK;
            end
          end
          state <= endat_sniffer_state_t_STATE_IDLE;
        end
      endcase
      if(when_endatsniffer_l264) begin
        link_up_o <= 1'b0;
        health_o <= HEALTH_TIMEOUT;
        state <= endat_sniffer_state_t_STATE_IDLE;
      end
    end
  end


endmodule

module endat_master (
  input  wire          reset_i,
  input  wire [5:0]    BITS,
  input  wire [31:0]   CLK_PERIOD,
  input  wire [31:0]   FRAME_PERIOD,
  input  wire [15:0]   DELAY_COMP,
  output reg           link_up_o,
  output reg  [31:0]   health_o,
  output wire          endat_sck_o,
  input  wire          endat_dat_i,
  output wire          endat_dat_o,
  output wire          endat_dat_oe_o,
  output reg  [31:0]   posn_o,
  output reg           posn_valid_o,
  input  wire          clk_i
);
  localparam endat_master_state_t_STATE_IDLE = 4'd0;
  localparam endat_master_state_t_STATE_LATCH = 4'd1;
  localparam endat_master_state_t_STATE_MODE = 4'd2;
  localparam endat_master_state_t_STATE_TURNAROUND1 = 4'd3;
  localparam endat_master_state_t_STATE_TURNAROUND2 = 4'd4;
  localparam endat_master_state_t_STATE_TCAL = 4'd5;
  localparam endat_master_state_t_STATE_ERRBIT = 4'd6;
  localparam endat_master_state_t_STATE_POSN = 4'd7;
  localparam endat_master_state_t_STATE_CRC = 4'd8;
  localparam endat_master_state_t_STATE_RESULT = 4'd9;

  wire                endat_crc_inst_reset_i;
  wire                frame_presc_pulse_o;
  wire       [4:0]    endat_crc_inst_crc_o;
  wire       [30:0]   _zz_when_endatmaster_l133;
  wire       [7:0]    _zz_when_endatmaster_l286;
  wire       [5:0]    _zz_when_endatmaster_l286_1;
  wire       [5:0]    MODE_COMMAND;
  wire       [31:0]   HEALTH_OK;
  wire       [31:0]   HEALTH_TIMEOUT;
  wire       [31:0]   HEALTH_CRC;
  wire       [31:0]   HEALTH_ERROR_BIT;
  reg        [3:0]    state;
  wire                frame_pulse;
  reg                 frame_pending;
  reg                 run;
  reg                 sck;
  reg                 sck_rise;
  reg                 sck_fall;
  wire       [30:0]   half_period;
  reg                 configured;
  reg        [30:0]   half_cnt;
  reg                 start_gap;
  reg                 sample_pend;
  reg        [15:0]   sample_cnt;
  reg                 sample;
  reg        [5:0]    bits_lat;
  reg        [7:0]    bit_cnt;
  reg        [5:0]    mode_sr;
  reg                 dat_oe;
  reg        [16:0]   tcal_cnt;
  reg                 err_bit;
  reg        [31:0]   posn_sr;
  reg        [4:0]    crc_rx;
  reg                 crc_reset;
  reg                 crc_bit;
  reg                 crc_strb;
  wire       [4:0]    crc_calc;
  wire                when_endatmaster_l120;
  wire                when_endatmaster_l125;
  wire                when_endatmaster_l124;
  wire                when_endatmaster_l133;
  wire                when_endatmaster_l146;
  wire                when_endatmaster_l153;
  wire                when_endatmaster_l196;
  wire                when_endatmaster_l212;
  wire                when_endatmaster_l225;
  wire                when_endatmaster_l245;
  wire                when_endatmaster_l247;
  wire                when_endatmaster_l258;
  wire                when_endatmaster_l260;
  wire                when_endatmaster_l281;
  wire                when_endatmaster_l286;
  wire                when_endatmaster_l298;
  wire                when_endatmaster_l306;
  wire                when_endatmaster_l309;
  `ifndef SYNTHESIS
  reg [135:0] state_string;
  `endif


  assign _zz_when_endatmaster_l133 = (half_period - 31'h00000001);
  assign _zz_when_endatmaster_l286_1 = (bits_lat - 6'h01);
  assign _zz_when_endatmaster_l286 = {2'd0, _zz_when_endatmaster_l286_1};
  prescaler frame_presc (
    .reset_i (reset_i            ), //i
    .PERIOD  (FRAME_PERIOD[31:0] ), //i
    .pulse_o (frame_presc_pulse_o), //o
    .clk_i   (clk_i              )  //i
  );
  endat_crc endat_crc_inst (
    .reset_i   (endat_crc_inst_reset_i   ), //i
    .bitval_i  (crc_bit                  ), //i
    .bitstrb_i (crc_strb                 ), //i
    .crc_o     (endat_crc_inst_crc_o[4:0]), //o
    .clk_i     (clk_i                    )  //i
  );
  initial begin
    configured = 1'b0;
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(state)
      endat_master_state_t_STATE_IDLE : state_string = "STATE_IDLE       ";
      endat_master_state_t_STATE_LATCH : state_string = "STATE_LATCH      ";
      endat_master_state_t_STATE_MODE : state_string = "STATE_MODE       ";
      endat_master_state_t_STATE_TURNAROUND1 : state_string = "STATE_TURNAROUND1";
      endat_master_state_t_STATE_TURNAROUND2 : state_string = "STATE_TURNAROUND2";
      endat_master_state_t_STATE_TCAL : state_string = "STATE_TCAL       ";
      endat_master_state_t_STATE_ERRBIT : state_string = "STATE_ERRBIT     ";
      endat_master_state_t_STATE_POSN : state_string = "STATE_POSN       ";
      endat_master_state_t_STATE_CRC : state_string = "STATE_CRC        ";
      endat_master_state_t_STATE_RESULT : state_string = "STATE_RESULT     ";
      default : state_string = "?????????????????";
    endcase
  end
  `endif

  assign MODE_COMMAND = 6'h07;
  assign HEALTH_OK = 32'h0;
  assign HEALTH_TIMEOUT = 32'h00000002;
  assign HEALTH_CRC = 32'h00000003;
  assign HEALTH_ERROR_BIT = 32'h00000004;
  assign endat_sck_o = sck;
  assign endat_dat_o = mode_sr[5];
  assign endat_dat_oe_o = dat_oe;
  assign frame_pulse = frame_presc_pulse_o;
  assign half_period = CLK_PERIOD[31 : 1];
  assign when_endatmaster_l120 = ((reset_i || (! run)) || (! configured));
  assign when_endatmaster_l125 = (half_cnt == 31'h000000f9);
  assign when_endatmaster_l124 = (start_gap && (! sck));
  assign when_endatmaster_l133 = (half_cnt == _zz_when_endatmaster_l133);
  assign when_endatmaster_l146 = (reset_i || (! run));
  assign when_endatmaster_l153 = (sample_cnt == 16'h0);
  assign when_endatmaster_l196 = ((frame_pending && (! endat_dat_i)) && configured);
  assign when_endatmaster_l212 = (bit_cnt == 8'h01);
  assign when_endatmaster_l225 = (bit_cnt == 8'h05);
  assign when_endatmaster_l245 = (sample && (! endat_dat_i));
  assign when_endatmaster_l247 = (tcal_cnt == 17'h1e847);
  assign when_endatmaster_l258 = (sample && endat_dat_i);
  assign when_endatmaster_l260 = (tcal_cnt == 17'h1e847);
  assign when_endatmaster_l281 = (bit_cnt < 8'h20);
  assign when_endatmaster_l286 = (bit_cnt == _zz_when_endatmaster_l286);
  assign when_endatmaster_l298 = (bit_cnt == 8'h04);
  assign when_endatmaster_l306 = (crc_rx != crc_calc);
  assign when_endatmaster_l309 = (1'b0 && (err_bit == 1'b0));
  assign endat_crc_inst_reset_i = (reset_i || crc_reset);
  assign crc_calc = endat_crc_inst_crc_o;
  always @(posedge clk_i) begin
    configured <= ((|half_period) && (|BITS));
  end

  always @(posedge clk_i) begin
    sck_rise <= 1'b0;
    sck_fall <= 1'b0;
    if(when_endatmaster_l120) begin
      sck <= 1'b1;
      half_cnt <= 31'h0;
      start_gap <= 1'b1;
    end else begin
      if(when_endatmaster_l124) begin
        if(when_endatmaster_l125) begin
          half_cnt <= 31'h0;
          sck <= 1'b1;
          sck_rise <= 1'b1;
          start_gap <= 1'b0;
        end else begin
          half_cnt <= (half_cnt + 31'h00000001);
        end
      end else begin
        if(when_endatmaster_l133) begin
          half_cnt <= 31'h0;
          sck <= (! sck);
          sck_fall <= sck;
          sck_rise <= (! sck);
        end else begin
          half_cnt <= (half_cnt + 31'h00000001);
        end
      end
    end
    sample <= 1'b0;
    if(when_endatmaster_l146) begin
      sample_pend <= 1'b0;
      sample_cnt <= 16'h0;
    end else begin
      if(sck_fall) begin
        sample_pend <= 1'b1;
        sample_cnt <= DELAY_COMP;
      end else begin
        if(sample_pend) begin
          if(when_endatmaster_l153) begin
            sample <= 1'b1;
            sample_pend <= 1'b0;
          end else begin
            sample_cnt <= (sample_cnt - 16'h0001);
          end
        end
      end
    end
    if(reset_i) begin
      state <= endat_master_state_t_STATE_IDLE;
      frame_pending <= 1'b0;
      run <= 1'b0;
      dat_oe <= 1'b0;
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      posn_valid_o <= 1'b0;
      posn_o <= 32'h0;
      link_up_o <= 1'b0;
      health_o <= HEALTH_TIMEOUT;
    end else begin
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      crc_bit <= endat_dat_i;
      posn_valid_o <= 1'b0;
      if(frame_pulse) begin
        if(frame_pending) begin
          link_up_o <= 1'b0;
          health_o <= HEALTH_TIMEOUT;
        end
        frame_pending <= 1'b1;
      end
      case(state)
        endat_master_state_t_STATE_IDLE : begin
          run <= 1'b0;
          dat_oe <= 1'b0;
          if(when_endatmaster_l196) begin
            frame_pending <= 1'b0;
            run <= 1'b1;
            crc_reset <= 1'b1;
            bit_cnt <= 8'h0;
            posn_sr <= 32'h0;
            bits_lat <= BITS;
            mode_sr <= MODE_COMMAND;
            state <= endat_master_state_t_STATE_LATCH;
          end
        end
        endat_master_state_t_STATE_LATCH : begin
          if(sck_rise) begin
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatmaster_l212) begin
              bit_cnt <= 8'h0;
              dat_oe <= 1'b1;
              state <= endat_master_state_t_STATE_MODE;
            end
          end
        end
        endat_master_state_t_STATE_MODE : begin
          if(sck_rise) begin
            bit_cnt <= (bit_cnt + 8'h01);
            mode_sr <= {mode_sr[4 : 0],1'b0};
            if(when_endatmaster_l225) begin
              bit_cnt <= 8'h0;
              dat_oe <= 1'b0;
              tcal_cnt <= 17'h0;
              state <= endat_master_state_t_STATE_TURNAROUND1;
            end
          end
        end
        endat_master_state_t_STATE_TURNAROUND1 : begin
          if(sample) begin
            state <= endat_master_state_t_STATE_TURNAROUND2;
          end
        end
        endat_master_state_t_STATE_TURNAROUND2 : begin
          tcal_cnt <= (tcal_cnt + 17'h00001);
          if(when_endatmaster_l245) begin
            state <= endat_master_state_t_STATE_TCAL;
          end else begin
            if(when_endatmaster_l247) begin
              run <= 1'b0;
              link_up_o <= 1'b0;
              health_o <= HEALTH_TIMEOUT;
              state <= endat_master_state_t_STATE_IDLE;
            end
          end
        end
        endat_master_state_t_STATE_TCAL : begin
          tcal_cnt <= (tcal_cnt + 17'h00001);
          if(when_endatmaster_l258) begin
            state <= endat_master_state_t_STATE_ERRBIT;
          end else begin
            if(when_endatmaster_l260) begin
              run <= 1'b0;
              link_up_o <= 1'b0;
              health_o <= HEALTH_TIMEOUT;
              state <= endat_master_state_t_STATE_IDLE;
            end
          end
        end
        endat_master_state_t_STATE_ERRBIT : begin
          if(sample) begin
            crc_strb <= 1'b1;
            err_bit <= endat_dat_i;
            state <= endat_master_state_t_STATE_POSN;
          end
        end
        endat_master_state_t_STATE_POSN : begin
          if(sample) begin
            crc_strb <= 1'b1;
            if(when_endatmaster_l281) begin
              posn_sr[bit_cnt[4 : 0]] <= endat_dat_i;
            end
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatmaster_l286) begin
              bit_cnt <= 8'h0;
              state <= endat_master_state_t_STATE_CRC;
            end
          end
        end
        endat_master_state_t_STATE_CRC : begin
          if(sample) begin
            crc_rx <= {crc_rx[3 : 0],endat_dat_i};
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatmaster_l298) begin
              run <= 1'b0;
              state <= endat_master_state_t_STATE_RESULT;
            end
          end
        end
        default : begin
          if(when_endatmaster_l306) begin
            link_up_o <= 1'b0;
            health_o <= HEALTH_CRC;
          end else begin
            if(when_endatmaster_l309) begin
              link_up_o <= 1'b0;
              health_o <= HEALTH_ERROR_BIT;
            end else begin
              posn_o <= posn_sr;
              posn_valid_o <= 1'b1;
              link_up_o <= 1'b1;
              health_o <= HEALTH_OK;
            end
          end
          state <= endat_master_state_t_STATE_IDLE;
        end
      endcase
    end
  end


endmodule

module biss_sniffer (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  output wire          link_up_o,
  output wire [31:0]   health_o,
  output wire          error_o,
  input  wire          ssi_sck_i,
  input  wire          ssi_dat_i,
  output wire [31:0]   posn_o,
  input  wire          clk_i
);
  localparam biss_sniffer_biss_fsm_t_IDLE = 3'd0;
  localparam biss_sniffer_biss_fsm_t_ACK = 3'd1;
  localparam biss_sniffer_biss_fsm_t_START = 3'd2;
  localparam biss_sniffer_biss_fsm_t_WAIT_ZERO = 3'd3;
  localparam biss_sniffer_biss_fsm_t_DATA_RANGE = 3'd4;
  localparam biss_sniffer_biss_fsm_t_TIMEOUT = 3'd5;

  wire                biss_crc_inst_reset_i;
  wire                biss_crc_inst_bitstrb_i;
  wire                link_detect_inst_link_up_o;
  wire       [31:0]   data_in_inst_data_o;
  wire                data_in_inst_data_valid_o;
  wire       [1:0]    nError_in_inst_data_o;
  wire                nError_in_inst_data_valid_o;
  wire       [5:0]    crc_in_inst_data_o;
  wire                crc_in_inst_data_valid_o;
  wire       [5:0]    biss_crc_inst_crc_o;
  wire       [7:0]    _zz_DATA_BITS;
  wire       [7:0]    _zz_in_data;
  wire       [7:0]    _zz_in_nError;
  wire       [7:0]    _zz_in_nError_1;
  wire       [4:0]    _zz_sign_bit;
  wire       [7:0]    _zz_sign_bit_1;
  wire       [7:0]    uBITS;
  wire       [7:0]    uSTATUS_BITS;
  wire       [7:0]    uCRC_BITS;
  wire       [7:0]    DATA_BITS;
  reg        [7:0]    data_count;
  reg        [2:0]    biss_fsm;
  reg                 biss_frame;
  reg                 data_valid;
  reg                 nError_valid;
  reg                 crc_valid;
  reg        [31:0]   health_biss_sniffer;
  reg                 link_up_reg;
  reg        [31:0]   posn;
  reg                 ssi_sck_i_regNext;
  wire                serial_clock_rise;
  reg                 ssi_dat_i_regNext;
  wire                serial_data_rise;
  wire                reset;
  wire                when_bisssniffer_l90;
  wire                when_bisssniffer_l91;
  wire                when_bisssniffer_l92;
  wire                when_bisssniffer_l93;
  wire                when_bisssniffer_l94;
  wire                when_bisssniffer_l99;
  wire                when_bisssniffer_l102;
  wire                in_range;
  wire                in_data;
  wire                in_nError;
  wire                when_bisssniffer_l121;
  wire                sign_bit;
  wire                when_bisssniffer_l162;
  wire                when_bisssniffer_l165;
  wire                when_bisssniffer_l172;
  wire                when_bisssniffer_l172_1;
  wire                when_bisssniffer_l172_2;
  wire                when_bisssniffer_l172_3;
  wire                when_bisssniffer_l172_4;
  wire                when_bisssniffer_l172_5;
  wire                when_bisssniffer_l172_6;
  wire                when_bisssniffer_l172_7;
  wire                when_bisssniffer_l172_8;
  wire                when_bisssniffer_l172_9;
  wire                when_bisssniffer_l172_10;
  wire                when_bisssniffer_l172_11;
  wire                when_bisssniffer_l172_12;
  wire                when_bisssniffer_l172_13;
  wire                when_bisssniffer_l172_14;
  wire                when_bisssniffer_l172_15;
  wire                when_bisssniffer_l172_16;
  wire                when_bisssniffer_l172_17;
  wire                when_bisssniffer_l172_18;
  wire                when_bisssniffer_l172_19;
  wire                when_bisssniffer_l172_20;
  wire                when_bisssniffer_l172_21;
  wire                when_bisssniffer_l172_22;
  wire                when_bisssniffer_l172_23;
  wire                when_bisssniffer_l172_24;
  wire                when_bisssniffer_l172_25;
  wire                when_bisssniffer_l172_26;
  wire                when_bisssniffer_l172_27;
  wire                when_bisssniffer_l172_28;
  wire                when_bisssniffer_l172_29;
  wire                when_bisssniffer_l172_30;
  wire                when_bisssniffer_l172_31;
  wire                when_bisssniffer_l167;
  `ifndef SYNTHESIS
  reg [79:0] biss_fsm_string;
  `endif


  assign _zz_DATA_BITS = (uBITS + uSTATUS_BITS);
  assign _zz_in_data = (uBITS - 8'h01);
  assign _zz_in_nError = (_zz_in_nError_1 - 8'h01);
  assign _zz_in_nError_1 = (uBITS + uSTATUS_BITS);
  assign _zz_sign_bit_1 = (uBITS - 8'h01);
  assign _zz_sign_bit = _zz_sign_bit_1[4:0];
  serial_link_detect link_detect_inst (
    .reset_i   (reset_i                   ), //i
    .clock_i   (ssi_sck_i                 ), //i
    .active_i  (biss_frame                ), //i
    .link_up_o (link_detect_inst_link_up_o), //o
    .clk_i     (clk_i                     )  //i
  );
  shifter_in data_in_inst (
    .reset_i      (reset                    ), //i
    .ENCODING     (ENCODING[1:0]            ), //i
    .enable_i     (data_valid               ), //i
    .clock_i      (serial_clock_rise        ), //i
    .data_i       (ssi_dat_i                ), //i
    .data_o       (data_in_inst_data_o[31:0]), //o
    .data_valid_o (data_in_inst_data_valid_o), //o
    .clk_i        (clk_i                    )  //i
  );
  shifter_in_3 nError_in_inst (
    .reset_i      (reset                      ), //i
    .ENCODING     (2'b00                      ), //i
    .enable_i     (nError_valid               ), //i
    .clock_i      (serial_clock_rise          ), //i
    .data_i       (ssi_dat_i                  ), //i
    .data_o       (nError_in_inst_data_o[1:0] ), //o
    .data_valid_o (nError_in_inst_data_valid_o), //o
    .clk_i        (clk_i                      )  //i
  );
  shifter_in_4 crc_in_inst (
    .reset_i      (reset                   ), //i
    .ENCODING     (2'b00                   ), //i
    .enable_i     (crc_valid               ), //i
    .clock_i      (serial_clock_rise       ), //i
    .data_i       (ssi_dat_i               ), //i
    .data_o       (crc_in_inst_data_o[5:0] ), //o
    .data_valid_o (crc_in_inst_data_valid_o), //o
    .clk_i        (clk_i                   )  //i
  );
  biss_crc biss_crc_inst (
    .reset_i   (biss_crc_inst_reset_i   ), //i
    .bitval_i  (ssi_dat_i               ), //i
    .bitstrb_i (biss_crc_inst_bitstrb_i ), //i
    .crc_o     (biss_crc_inst_crc_o[5:0]), //o
    .clk_i     (clk_i                   )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(biss_fsm)
      biss_sniffer_biss_fsm_t_IDLE : biss_fsm_string = "IDLE      ";
      biss_sniffer_biss_fsm_t_ACK : biss_fsm_string = "ACK       ";
      biss_sniffer_biss_fsm_t_START : biss_fsm_string = "START     ";
      biss_sniffer_biss_fsm_t_WAIT_ZERO : biss_fsm_string = "WAIT_ZERO ";
      biss_sniffer_biss_fsm_t_DATA_RANGE : biss_fsm_string = "DATA_RANGE";
      biss_sniffer_biss_fsm_t_TIMEOUT : biss_fsm_string = "TIMEOUT   ";
      default : biss_fsm_string = "??????????";
    endcase
  end
  `endif

  assign uBITS = BITS;
  assign uSTATUS_BITS = 8'h02;
  assign uCRC_BITS = 8'h06;
  assign DATA_BITS = (_zz_DATA_BITS + uCRC_BITS);
  assign link_up_o = link_up_reg;
  assign posn_o = posn;
  assign serial_clock_rise = (ssi_sck_i && (! ssi_sck_i_regNext));
  assign serial_data_rise = (ssi_dat_i && (! ssi_dat_i_regNext));
  assign reset = (reset_i || (! link_detect_inst_link_up_o));
  assign when_bisssniffer_l90 = ((! ssi_sck_i) && (! ssi_dat_i));
  assign when_bisssniffer_l91 = (serial_clock_rise && (! ssi_dat_i));
  assign when_bisssniffer_l92 = (serial_clock_rise && ssi_dat_i);
  assign when_bisssniffer_l93 = (serial_clock_rise && (! ssi_dat_i));
  assign when_bisssniffer_l94 = (data_count == DATA_BITS);
  assign when_bisssniffer_l99 = ((biss_fsm == biss_sniffer_biss_fsm_t_IDLE) && (! ssi_sck_i));
  assign when_bisssniffer_l102 = (biss_fsm == biss_sniffer_biss_fsm_t_TIMEOUT);
  assign in_range = (biss_fsm == biss_sniffer_biss_fsm_t_DATA_RANGE);
  assign in_data = (data_count <= _zz_in_data);
  assign in_nError = ((! in_data) && (data_count <= _zz_in_nError));
  assign when_bisssniffer_l121 = (biss_fsm == biss_sniffer_biss_fsm_t_DATA_RANGE);
  assign biss_crc_inst_reset_i = (biss_fsm == biss_sniffer_biss_fsm_t_START);
  assign biss_crc_inst_bitstrb_i = (serial_clock_rise && (data_valid || nError_valid));
  assign sign_bit = data_in_inst_data_o[_zz_sign_bit];
  assign when_bisssniffer_l162 = (! link_detect_inst_link_up_o);
  assign when_bisssniffer_l165 = (crc_in_inst_data_o != biss_crc_inst_crc_o);
  assign when_bisssniffer_l172 = (8'h0 < uBITS);
  assign when_bisssniffer_l172_1 = (8'h01 < uBITS);
  assign when_bisssniffer_l172_2 = (8'h02 < uBITS);
  assign when_bisssniffer_l172_3 = (8'h03 < uBITS);
  assign when_bisssniffer_l172_4 = (8'h04 < uBITS);
  assign when_bisssniffer_l172_5 = (8'h05 < uBITS);
  assign when_bisssniffer_l172_6 = (8'h06 < uBITS);
  assign when_bisssniffer_l172_7 = (8'h07 < uBITS);
  assign when_bisssniffer_l172_8 = (8'h08 < uBITS);
  assign when_bisssniffer_l172_9 = (8'h09 < uBITS);
  assign when_bisssniffer_l172_10 = (8'h0a < uBITS);
  assign when_bisssniffer_l172_11 = (8'h0b < uBITS);
  assign when_bisssniffer_l172_12 = (8'h0c < uBITS);
  assign when_bisssniffer_l172_13 = (8'h0d < uBITS);
  assign when_bisssniffer_l172_14 = (8'h0e < uBITS);
  assign when_bisssniffer_l172_15 = (8'h0f < uBITS);
  assign when_bisssniffer_l172_16 = (8'h10 < uBITS);
  assign when_bisssniffer_l172_17 = (8'h11 < uBITS);
  assign when_bisssniffer_l172_18 = (8'h12 < uBITS);
  assign when_bisssniffer_l172_19 = (8'h13 < uBITS);
  assign when_bisssniffer_l172_20 = (8'h14 < uBITS);
  assign when_bisssniffer_l172_21 = (8'h15 < uBITS);
  assign when_bisssniffer_l172_22 = (8'h16 < uBITS);
  assign when_bisssniffer_l172_23 = (8'h17 < uBITS);
  assign when_bisssniffer_l172_24 = (8'h18 < uBITS);
  assign when_bisssniffer_l172_25 = (8'h19 < uBITS);
  assign when_bisssniffer_l172_26 = (8'h1a < uBITS);
  assign when_bisssniffer_l172_27 = (8'h1b < uBITS);
  assign when_bisssniffer_l172_28 = (8'h1c < uBITS);
  assign when_bisssniffer_l172_29 = (8'h1d < uBITS);
  assign when_bisssniffer_l172_30 = (8'h1e < uBITS);
  assign when_bisssniffer_l172_31 = (8'h1f < uBITS);
  assign when_bisssniffer_l167 = (! nError_in_inst_data_o[1]);
  assign health_o = health_biss_sniffer;
  assign error_o = (crc_in_inst_data_valid_o && ((crc_in_inst_data_o != biss_crc_inst_crc_o) || (! nError_in_inst_data_o[1])));
  always @(posedge clk_i) begin
    ssi_sck_i_regNext <= ssi_sck_i;
    ssi_dat_i_regNext <= ssi_dat_i;
    if(reset) begin
      biss_fsm <= biss_sniffer_biss_fsm_t_IDLE;
      biss_frame <= 1'b0;
      link_up_reg <= 1'b0;
    end else begin
      case(biss_fsm)
        biss_sniffer_biss_fsm_t_IDLE : begin
          if(when_bisssniffer_l90) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_ACK;
          end
        end
        biss_sniffer_biss_fsm_t_ACK : begin
          if(when_bisssniffer_l91) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_START;
          end
        end
        biss_sniffer_biss_fsm_t_START : begin
          if(when_bisssniffer_l92) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_WAIT_ZERO;
          end
        end
        biss_sniffer_biss_fsm_t_WAIT_ZERO : begin
          if(when_bisssniffer_l93) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_DATA_RANGE;
          end
        end
        biss_sniffer_biss_fsm_t_DATA_RANGE : begin
          if(when_bisssniffer_l94) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_TIMEOUT;
          end
        end
        default : begin
          if(serial_data_rise) begin
            biss_fsm <= biss_sniffer_biss_fsm_t_IDLE;
          end
        end
      endcase
      if(when_bisssniffer_l99) begin
        biss_frame <= 1'b1;
        link_up_reg <= 1'b1;
      end else begin
        if(when_bisssniffer_l102) begin
          biss_frame <= 1'b0;
        end
      end
    end
    if(reset) begin
      data_count <= 8'h0;
      data_valid <= 1'b0;
      nError_valid <= 1'b0;
      crc_valid <= 1'b0;
    end else begin
      if(when_bisssniffer_l121) begin
        if(serial_clock_rise) begin
          data_count <= (data_count + 8'h01);
        end
      end else begin
        data_count <= 8'h0;
      end
      data_valid <= (in_range && in_data);
      nError_valid <= (in_range && in_nError);
      crc_valid <= ((in_range && (! in_data)) && (! in_nError));
    end
    if(reset_i) begin
      health_biss_sniffer <= 32'h00000002;
    end else begin
      if(when_bisssniffer_l162) begin
        health_biss_sniffer <= 32'h00000002;
      end else begin
        if(crc_in_inst_data_valid_o) begin
          if(when_bisssniffer_l165) begin
            health_biss_sniffer <= 32'h00000003;
          end else begin
            if(when_bisssniffer_l167) begin
              health_biss_sniffer <= 32'h00000004;
            end else begin
              if(when_bisssniffer_l172) begin
                posn[0] <= data_in_inst_data_o[0];
              end else begin
                posn[0] <= sign_bit;
              end
              if(when_bisssniffer_l172_1) begin
                posn[1] <= data_in_inst_data_o[1];
              end else begin
                posn[1] <= sign_bit;
              end
              if(when_bisssniffer_l172_2) begin
                posn[2] <= data_in_inst_data_o[2];
              end else begin
                posn[2] <= sign_bit;
              end
              if(when_bisssniffer_l172_3) begin
                posn[3] <= data_in_inst_data_o[3];
              end else begin
                posn[3] <= sign_bit;
              end
              if(when_bisssniffer_l172_4) begin
                posn[4] <= data_in_inst_data_o[4];
              end else begin
                posn[4] <= sign_bit;
              end
              if(when_bisssniffer_l172_5) begin
                posn[5] <= data_in_inst_data_o[5];
              end else begin
                posn[5] <= sign_bit;
              end
              if(when_bisssniffer_l172_6) begin
                posn[6] <= data_in_inst_data_o[6];
              end else begin
                posn[6] <= sign_bit;
              end
              if(when_bisssniffer_l172_7) begin
                posn[7] <= data_in_inst_data_o[7];
              end else begin
                posn[7] <= sign_bit;
              end
              if(when_bisssniffer_l172_8) begin
                posn[8] <= data_in_inst_data_o[8];
              end else begin
                posn[8] <= sign_bit;
              end
              if(when_bisssniffer_l172_9) begin
                posn[9] <= data_in_inst_data_o[9];
              end else begin
                posn[9] <= sign_bit;
              end
              if(when_bisssniffer_l172_10) begin
                posn[10] <= data_in_inst_data_o[10];
              end else begin
                posn[10] <= sign_bit;
              end
              if(when_bisssniffer_l172_11) begin
                posn[11] <= data_in_inst_data_o[11];
              end else begin
                posn[11] <= sign_bit;
              end
              if(when_bisssniffer_l172_12) begin
                posn[12] <= data_in_inst_data_o[12];
              end else begin
                posn[12] <= sign_bit;
              end
              if(when_bisssniffer_l172_13) begin
                posn[13] <= data_in_inst_data_o[13];
              end else begin
                posn[13] <= sign_bit;
              end
              if(when_bisssniffer_l172_14) begin
                posn[14] <= data_in_inst_data_o[14];
              end else begin
                posn[14] <= sign_bit;
              end
              if(when_bisssniffer_l172_15) begin
                posn[15] <= data_in_inst_data_o[15];
              end else begin
                posn[15] <= sign_bit;
              end
              if(when_bisssniffer_l172_16) begin
                posn[16] <= data_in_inst_data_o[16];
              end else begin
                posn[16] <= sign_bit;
              end
              if(when_bisssniffer_l172_17) begin
                posn[17] <= data_in_inst_data_o[17];
              end else begin
                posn[17] <= sign_bit;
              end
              if(when_bisssniffer_l172_18) begin
                posn[18] <= data_in_inst_data_o[18];
              end else begin
                posn[18] <= sign_bit;
              end
              if(when_bisssniffer_l172_19) begin
                posn[19] <= data_in_inst_data_o[19];
              end else begin
                posn[19] <= sign_bit;
              end
              if(when_bisssniffer_l172_20) begin
                posn[20] <= data_in_inst_data_o[20];
              end else begin
                posn[20] <= sign_bit;
              end
              if(when_bisssniffer_l172_21) begin
                posn[21] <= data_in_inst_data_o[21];
              end else begin
                posn[21] <= sign_bit;
              end
              if(when_bisssniffer_l172_22) begin
                posn[22] <= data_in_inst_data_o[22];
              end else begin
                posn[22] <= sign_bit;
              end
              if(when_bisssniffer_l172_23) begin
                posn[23] <= data_in_inst_data_o[23];
              end else begin
                posn[23] <= sign_bit;
              end
              if(when_bisssniffer_l172_24) begin
                posn[24] <= data_in_inst_data_o[24];
              end else begin
                posn[24] <= sign_bit;
              end
              if(when_bisssniffer_l172_25) begin
                posn[25] <= data_in_inst_data_o[25];
              end else begin
                posn[25] <= sign_bit;
              end
              if(when_bisssniffer_l172_26) begin
                posn[26] <= data_in_inst_data_o[26];
              end else begin
                posn[26] <= sign_bit;
              end
              if(when_bisssniffer_l172_27) begin
                posn[27] <= data_in_inst_data_o[27];
              end else begin
                posn[27] <= sign_bit;
              end
              if(when_bisssniffer_l172_28) begin
                posn[28] <= data_in_inst_data_o[28];
              end else begin
                posn[28] <= sign_bit;
              end
              if(when_bisssniffer_l172_29) begin
                posn[29] <= data_in_inst_data_o[29];
              end else begin
                posn[29] <= sign_bit;
              end
              if(when_bisssniffer_l172_30) begin
                posn[30] <= data_in_inst_data_o[30];
              end else begin
                posn[30] <= sign_bit;
              end
              if(when_bisssniffer_l172_31) begin
                posn[31] <= data_in_inst_data_o[31];
              end else begin
                posn[31] <= sign_bit;
              end
              health_biss_sniffer <= 32'h0;
            end
          end
        end
      end
    end
  end


endmodule

module biss_master (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  output wire          link_up_o,
  output wire [31:0]   health_o,
  input  wire [31:0]   CLK_PERIOD,
  input  wire [31:0]   FRAME_PERIOD,
  output wire          biss_sck_o,
  input  wire          biss_dat_i,
  output wire [31:0]   posn_o,
  output wire          posn_valid_o,
  input  wire          clk_i
);
  localparam biss_master_t_SM_DATA_STATE_SYNCH = 3'd0;
  localparam biss_master_t_SM_DATA_STATE_ACK = 3'd1;
  localparam biss_master_t_SM_DATA_STATE_START = 3'd2;
  localparam biss_master_t_SM_DATA_STATE_ZERO = 3'd3;
  localparam biss_master_t_SM_DATA_STATE_DATA = 3'd4;
  localparam biss_master_t_SM_DATA_STATE_nEnW = 3'd5;
  localparam biss_master_t_SM_DATA_STATE_CRC = 3'd6;
  localparam biss_master_t_SM_DATA_STATE_TIMEOUT = 3'd7;

  wire                clock_train_inst_reset_i;
  wire                biss_crc_inst_reset_i;
  wire                biss_crc_inst_bitstrb_i;
  wire                frame_presc_pulse_o;
  wire                clock_train_inst_clock_pulse_o;
  wire                clock_train_inst_active_o;
  wire                clock_train_inst_busy_o;
  wire       [5:0]    biss_crc_inst_crc_o;
  wire       [31:0]   shifter_data_in_inst_data_o;
  wire                shifter_data_in_inst_data_valid_o;
  wire       [1:0]    shifter_nEnW_in_inst_data_o;
  wire                shifter_nEnW_in_inst_data_valid_o;
  wire       [5:0]    shifter_CRC_in_inst_data_o;
  wire                shifter_CRC_in_inst_data_valid_o;
  wire       [7:0]    _zz_DATA_BITS;
  wire       [7:0]    _zz_DATA_BITS_1;
  wire       [7:0]    _zz_DATA_BITS_2;
  wire       [7:0]    _zz_DATA_BITS_3;
  wire       [7:0]    _zz_when_bissmaster_l207;
  wire       [7:0]    _zz_when_bissmaster_l224;
  wire       [7:0]    _zz_when_bissmaster_l224_1;
  wire       [7:0]    _zz_when_bissmaster_l229;
  wire       [7:0]    _zz_when_bissmaster_l239;
  wire       [7:0]    _zz_when_bissmaster_l239_1;
  wire       [7:0]    _zz_when_bissmaster_l239_2;
  wire       [4:0]    _zz_sign_bit;
  wire       [7:0]    _zz_sign_bit_1;
  wire       [12:0]   c_LINE_DELAY;
  wire       [12:0]   c_timeout;
  wire       [12:0]   c_MAX_START_TIMEOUT;
  wire       [7:0]    uSTART_ZERO;
  wire       [7:0]    uBITS;
  wire       [7:0]    uSTATUS_BITS;
  wire       [7:0]    uCRC_BITS;
  wire       [7:0]    DATA_BITS;
  reg        [2:0]    SM_DATA;
  reg        [7:0]    data_cnt;
  reg                 start_line_delay_cnt;
  reg        [12:0]   line_delay_cnt;
  reg        [12:0]   timeout_cnt;
  reg        [12:0]   start_timeout;
  reg                 crc_reset;
  reg                 biss_clk_reset;
  reg                 data_enable_i;
  reg                 nEnW_enable_i;
  reg                 crc_enable_i;
  reg                 enable_cnt_i;
  reg                 link_up;
  reg                 link_up_crc_nEbit;
  reg        [31:0]   health_biss_master;
  reg        [31:0]   posn;
  reg                 posn_valid;
  reg                 clock_train_inst_clock_pulse_o_regNext;
  wire                biss_sck_rising_edge;
  wire                when_bissmaster_l146;
  wire                when_bissmaster_l148;
  wire                when_bissmaster_l153;
  wire                when_bissmaster_l162;
  wire                when_bissmaster_l172;
  wire                when_bissmaster_l177;
  wire                when_bissmaster_l189;
  wire                when_bissmaster_l207;
  wire                when_bissmaster_l212;
  wire                when_bissmaster_l224;
  wire                when_bissmaster_l229;
  wire                when_bissmaster_l239;
  wire                when_bissmaster_l251;
  wire                sign_bit;
  wire                when_bissmaster_l270;
  wire                when_bissmaster_l274;
  wire                when_bissmaster_l286;
  wire                when_bissmaster_l286_1;
  wire                when_bissmaster_l286_2;
  wire                when_bissmaster_l286_3;
  wire                when_bissmaster_l286_4;
  wire                when_bissmaster_l286_5;
  wire                when_bissmaster_l286_6;
  wire                when_bissmaster_l286_7;
  wire                when_bissmaster_l286_8;
  wire                when_bissmaster_l286_9;
  wire                when_bissmaster_l286_10;
  wire                when_bissmaster_l286_11;
  wire                when_bissmaster_l286_12;
  wire                when_bissmaster_l286_13;
  wire                when_bissmaster_l286_14;
  wire                when_bissmaster_l286_15;
  wire                when_bissmaster_l286_16;
  wire                when_bissmaster_l286_17;
  wire                when_bissmaster_l286_18;
  wire                when_bissmaster_l286_19;
  wire                when_bissmaster_l286_20;
  wire                when_bissmaster_l286_21;
  wire                when_bissmaster_l286_22;
  wire                when_bissmaster_l286_23;
  wire                when_bissmaster_l286_24;
  wire                when_bissmaster_l286_25;
  wire                when_bissmaster_l286_26;
  wire                when_bissmaster_l286_27;
  wire                when_bissmaster_l286_28;
  wire                when_bissmaster_l286_29;
  wire                when_bissmaster_l286_30;
  wire                when_bissmaster_l286_31;
  wire                when_bissmaster_l278;
  `ifndef SYNTHESIS
  reg [103:0] SM_DATA_string;
  `endif


  assign _zz_DATA_BITS = (_zz_DATA_BITS_1 + uCRC_BITS);
  assign _zz_DATA_BITS_1 = (_zz_DATA_BITS_2 + uSTATUS_BITS);
  assign _zz_DATA_BITS_2 = (_zz_DATA_BITS_3 - 8'h01);
  assign _zz_DATA_BITS_3 = (uSTART_ZERO + uBITS);
  assign _zz_when_bissmaster_l207 = (uBITS - 8'h01);
  assign _zz_when_bissmaster_l224 = (_zz_when_bissmaster_l224_1 - 8'h01);
  assign _zz_when_bissmaster_l224_1 = (uBITS + uSTATUS_BITS);
  assign _zz_when_bissmaster_l229 = (uBITS + uSTATUS_BITS);
  assign _zz_when_bissmaster_l239 = (_zz_when_bissmaster_l239_1 - 8'h01);
  assign _zz_when_bissmaster_l239_1 = (_zz_when_bissmaster_l239_2 + uCRC_BITS);
  assign _zz_when_bissmaster_l239_2 = (uBITS + uSTATUS_BITS);
  assign _zz_sign_bit_1 = (uBITS - 8'h01);
  assign _zz_sign_bit = _zz_sign_bit_1[4:0];
  prescaler frame_presc (
    .reset_i (reset_i            ), //i
    .PERIOD  (FRAME_PERIOD[31:0] ), //i
    .pulse_o (frame_presc_pulse_o), //o
    .clk_i   (clk_i              )  //i
  );
  biss_clock_gen clock_train_inst (
    .reset_i       (clock_train_inst_reset_i      ), //i
    .N             (DATA_BITS[7:0]                ), //i
    .CLK_PERIOD    (CLK_PERIOD[31:0]              ), //i
    .start_i       (frame_presc_pulse_o           ), //i
    .enable_cnt_i  (enable_cnt_i                  ), //i
    .clock_pulse_o (clock_train_inst_clock_pulse_o), //o
    .active_o      (clock_train_inst_active_o     ), //o
    .busy_o        (clock_train_inst_busy_o       ), //o
    .clk_i         (clk_i                         )  //i
  );
  biss_crc biss_crc_inst (
    .reset_i   (biss_crc_inst_reset_i   ), //i
    .bitval_i  (biss_dat_i              ), //i
    .bitstrb_i (biss_crc_inst_bitstrb_i ), //i
    .crc_o     (biss_crc_inst_crc_o[5:0]), //o
    .clk_i     (clk_i                   )  //i
  );
  shifter_in shifter_data_in_inst (
    .reset_i      (reset_i                          ), //i
    .ENCODING     (ENCODING[1:0]                    ), //i
    .enable_i     (data_enable_i                    ), //i
    .clock_i      (biss_sck_rising_edge             ), //i
    .data_i       (biss_dat_i                       ), //i
    .data_o       (shifter_data_in_inst_data_o[31:0]), //o
    .data_valid_o (shifter_data_in_inst_data_valid_o), //o
    .clk_i        (clk_i                            )  //i
  );
  shifter_in_3 shifter_nEnW_in_inst (
    .reset_i      (reset_i                          ), //i
    .ENCODING     (2'b00                            ), //i
    .enable_i     (nEnW_enable_i                    ), //i
    .clock_i      (biss_sck_rising_edge             ), //i
    .data_i       (biss_dat_i                       ), //i
    .data_o       (shifter_nEnW_in_inst_data_o[1:0] ), //o
    .data_valid_o (shifter_nEnW_in_inst_data_valid_o), //o
    .clk_i        (clk_i                            )  //i
  );
  shifter_in_4 shifter_CRC_in_inst (
    .reset_i      (reset_i                         ), //i
    .ENCODING     (2'b00                           ), //i
    .enable_i     (crc_enable_i                    ), //i
    .clock_i      (biss_sck_rising_edge            ), //i
    .data_i       (biss_dat_i                      ), //i
    .data_o       (shifter_CRC_in_inst_data_o[5:0] ), //o
    .data_valid_o (shifter_CRC_in_inst_data_valid_o), //o
    .clk_i        (clk_i                           )  //i
  );
  initial begin
    crc_reset = 1'b0;
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(SM_DATA)
      biss_master_t_SM_DATA_STATE_SYNCH : SM_DATA_string = "STATE_SYNCH  ";
      biss_master_t_SM_DATA_STATE_ACK : SM_DATA_string = "STATE_ACK    ";
      biss_master_t_SM_DATA_STATE_START : SM_DATA_string = "STATE_START  ";
      biss_master_t_SM_DATA_STATE_ZERO : SM_DATA_string = "STATE_ZERO   ";
      biss_master_t_SM_DATA_STATE_DATA : SM_DATA_string = "STATE_DATA   ";
      biss_master_t_SM_DATA_STATE_nEnW : SM_DATA_string = "STATE_nEnW   ";
      biss_master_t_SM_DATA_STATE_CRC : SM_DATA_string = "STATE_CRC    ";
      biss_master_t_SM_DATA_STATE_TIMEOUT : SM_DATA_string = "STATE_TIMEOUT";
      default : SM_DATA_string = "?????????????";
    endcase
  end
  `endif

  assign c_LINE_DELAY = 13'h1388;
  assign c_timeout = 13'h09c4;
  assign c_MAX_START_TIMEOUT = 13'h1388;
  assign uSTART_ZERO = 8'h01;
  assign uBITS = BITS;
  assign uSTATUS_BITS = 8'h02;
  assign uCRC_BITS = 8'h06;
  assign DATA_BITS = _zz_DATA_BITS;
  assign link_up_o = (link_up && link_up_crc_nEbit);
  assign health_o = health_biss_master;
  assign posn_o = posn;
  assign posn_valid_o = posn_valid;
  assign clock_train_inst_reset_i = (reset_i || biss_clk_reset);
  assign biss_sck_o = clock_train_inst_clock_pulse_o;
  assign biss_sck_rising_edge = (clock_train_inst_clock_pulse_o && (! clock_train_inst_clock_pulse_o_regNext));
  assign biss_crc_inst_reset_i = (reset_i || crc_reset);
  assign biss_crc_inst_bitstrb_i = ((data_enable_i || nEnW_enable_i) && biss_sck_rising_edge);
  assign when_bissmaster_l146 = (! clock_train_inst_clock_pulse_o);
  assign when_bissmaster_l148 = (! biss_dat_i);
  assign when_bissmaster_l153 = (c_LINE_DELAY <= line_delay_cnt);
  assign when_bissmaster_l162 = (! biss_dat_i);
  assign when_bissmaster_l172 = (start_timeout == c_MAX_START_TIMEOUT);
  assign when_bissmaster_l177 = (biss_sck_rising_edge && biss_dat_i);
  assign when_bissmaster_l189 = (! biss_dat_i);
  assign when_bissmaster_l207 = (data_cnt == _zz_when_bissmaster_l207);
  assign when_bissmaster_l212 = (data_cnt == uBITS);
  assign when_bissmaster_l224 = (data_cnt == _zz_when_bissmaster_l224);
  assign when_bissmaster_l229 = (data_cnt == _zz_when_bissmaster_l229);
  assign when_bissmaster_l239 = (data_cnt == _zz_when_bissmaster_l239);
  assign when_bissmaster_l251 = (timeout_cnt == c_timeout);
  assign sign_bit = shifter_data_in_inst_data_o[_zz_sign_bit];
  assign when_bissmaster_l270 = (! link_up);
  assign when_bissmaster_l274 = (shifter_CRC_in_inst_data_o != biss_crc_inst_crc_o);
  assign when_bissmaster_l286 = (8'h0 < uBITS);
  assign when_bissmaster_l286_1 = (8'h01 < uBITS);
  assign when_bissmaster_l286_2 = (8'h02 < uBITS);
  assign when_bissmaster_l286_3 = (8'h03 < uBITS);
  assign when_bissmaster_l286_4 = (8'h04 < uBITS);
  assign when_bissmaster_l286_5 = (8'h05 < uBITS);
  assign when_bissmaster_l286_6 = (8'h06 < uBITS);
  assign when_bissmaster_l286_7 = (8'h07 < uBITS);
  assign when_bissmaster_l286_8 = (8'h08 < uBITS);
  assign when_bissmaster_l286_9 = (8'h09 < uBITS);
  assign when_bissmaster_l286_10 = (8'h0a < uBITS);
  assign when_bissmaster_l286_11 = (8'h0b < uBITS);
  assign when_bissmaster_l286_12 = (8'h0c < uBITS);
  assign when_bissmaster_l286_13 = (8'h0d < uBITS);
  assign when_bissmaster_l286_14 = (8'h0e < uBITS);
  assign when_bissmaster_l286_15 = (8'h0f < uBITS);
  assign when_bissmaster_l286_16 = (8'h10 < uBITS);
  assign when_bissmaster_l286_17 = (8'h11 < uBITS);
  assign when_bissmaster_l286_18 = (8'h12 < uBITS);
  assign when_bissmaster_l286_19 = (8'h13 < uBITS);
  assign when_bissmaster_l286_20 = (8'h14 < uBITS);
  assign when_bissmaster_l286_21 = (8'h15 < uBITS);
  assign when_bissmaster_l286_22 = (8'h16 < uBITS);
  assign when_bissmaster_l286_23 = (8'h17 < uBITS);
  assign when_bissmaster_l286_24 = (8'h18 < uBITS);
  assign when_bissmaster_l286_25 = (8'h19 < uBITS);
  assign when_bissmaster_l286_26 = (8'h1a < uBITS);
  assign when_bissmaster_l286_27 = (8'h1b < uBITS);
  assign when_bissmaster_l286_28 = (8'h1c < uBITS);
  assign when_bissmaster_l286_29 = (8'h1d < uBITS);
  assign when_bissmaster_l286_30 = (8'h1e < uBITS);
  assign when_bissmaster_l286_31 = (8'h1f < uBITS);
  assign when_bissmaster_l278 = (! shifter_nEnW_in_inst_data_o[1]);
  always @(posedge clk_i) begin
    if(reset_i) begin
      crc_reset <= 1'b0;
    end else begin
      case(SM_DATA)
        biss_master_t_SM_DATA_STATE_SYNCH : begin
          crc_reset <= 1'b0;
        end
        biss_master_t_SM_DATA_STATE_ACK : begin
        end
        biss_master_t_SM_DATA_STATE_START : begin
          if(!when_bissmaster_l172) begin
            if(when_bissmaster_l177) begin
              crc_reset <= 1'b1;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_ZERO : begin
          if(biss_sck_rising_edge) begin
            if(when_bissmaster_l189) begin
              crc_reset <= 1'b0;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_DATA : begin
        end
        biss_master_t_SM_DATA_STATE_nEnW : begin
        end
        biss_master_t_SM_DATA_STATE_CRC : begin
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge clk_i) begin
    clock_train_inst_clock_pulse_o_regNext <= clock_train_inst_clock_pulse_o;
    line_delay_cnt <= 13'h0;
    if(reset_i) begin
      crc_enable_i <= 1'b0;
      enable_cnt_i <= 1'b0;
      data_enable_i <= 1'b0;
      nEnW_enable_i <= 1'b0;
      start_timeout <= 13'h0;
      data_cnt <= 8'h0;
      timeout_cnt <= 13'h0;
      biss_clk_reset <= 1'b1;
      link_up <= 1'b0;
      start_line_delay_cnt <= 1'b0;
      SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
    end else begin
      case(SM_DATA)
        biss_master_t_SM_DATA_STATE_SYNCH : begin
          biss_clk_reset <= 1'b0;
          crc_enable_i <= 1'b0;
          enable_cnt_i <= 1'b0;
          data_enable_i <= 1'b0;
          nEnW_enable_i <= 1'b0;
          start_timeout <= 13'h0;
          if(start_line_delay_cnt) begin
            line_delay_cnt <= (line_delay_cnt + 13'h0001);
          end
          if(when_bissmaster_l146) begin
            start_line_delay_cnt <= 1'b1;
            if(when_bissmaster_l148) begin
              data_cnt <= 8'h0;
              timeout_cnt <= 13'h0;
              SM_DATA <= biss_master_t_SM_DATA_STATE_ACK;
              start_line_delay_cnt <= 1'b0;
            end else begin
              if(when_bissmaster_l153) begin
                SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
                biss_clk_reset <= 1'b1;
                start_line_delay_cnt <= 1'b0;
                link_up <= 1'b0;
              end
            end
          end
        end
        biss_master_t_SM_DATA_STATE_ACK : begin
          if(biss_sck_rising_edge) begin
            if(when_bissmaster_l162) begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_START;
            end else begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
              biss_clk_reset <= 1'b1;
              start_line_delay_cnt <= 1'b0;
              link_up <= 1'b0;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_START : begin
          if(when_bissmaster_l172) begin
            start_timeout <= 13'h0;
            SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
            biss_clk_reset <= 1'b1;
            start_line_delay_cnt <= 1'b0;
            link_up <= 1'b0;
          end else begin
            start_timeout <= (start_timeout + 13'h0001);
            if(when_bissmaster_l177) begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_ZERO;
              start_timeout <= 13'h0;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_ZERO : begin
          if(biss_sck_rising_edge) begin
            if(when_bissmaster_l189) begin
              enable_cnt_i <= 1'b1;
              data_enable_i <= 1'b1;
              SM_DATA <= biss_master_t_SM_DATA_STATE_DATA;
            end else begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
              biss_clk_reset <= 1'b1;
              start_line_delay_cnt <= 1'b0;
              link_up <= 1'b0;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_DATA : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt + 8'h01);
            if(when_bissmaster_l207) begin
              data_enable_i <= 1'b0;
              nEnW_enable_i <= 1'b1;
            end
            if(when_bissmaster_l212) begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_nEnW;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_nEnW : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt + 8'h01);
            if(when_bissmaster_l224) begin
              nEnW_enable_i <= 1'b0;
              crc_enable_i <= 1'b1;
            end
            if(when_bissmaster_l229) begin
              SM_DATA <= biss_master_t_SM_DATA_STATE_CRC;
            end
          end
        end
        biss_master_t_SM_DATA_STATE_CRC : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt + 8'h01);
            if(when_bissmaster_l239) begin
              crc_enable_i <= 1'b0;
              SM_DATA <= biss_master_t_SM_DATA_STATE_TIMEOUT;
            end
          end
        end
        default : begin
          enable_cnt_i <= 1'b0;
          timeout_cnt <= (timeout_cnt + 13'h0001);
          if(when_bissmaster_l251) begin
            SM_DATA <= biss_master_t_SM_DATA_STATE_SYNCH;
            link_up <= 1'b1;
            start_line_delay_cnt <= 1'b0;
          end
        end
      endcase
    end
    if(reset_i) begin
      posn_valid <= 1'b0;
      link_up_crc_nEbit <= 1'b0;
      health_biss_master <= 32'h00000002;
    end else begin
      if(when_bissmaster_l270) begin
        posn_valid <= 1'b0;
        health_biss_master <= 32'h00000002;
      end else begin
        if(shifter_CRC_in_inst_data_valid_o) begin
          if(when_bissmaster_l274) begin
            health_biss_master <= 32'h00000003;
            posn_valid <= 1'b0;
            link_up_crc_nEbit <= 1'b0;
          end else begin
            if(when_bissmaster_l278) begin
              health_biss_master <= 32'h00000004;
              posn_valid <= 1'b0;
              link_up_crc_nEbit <= 1'b0;
            end else begin
              posn_valid <= 1'b1;
              if(when_bissmaster_l286) begin
                posn[0] <= shifter_data_in_inst_data_o[0];
              end else begin
                posn[0] <= sign_bit;
              end
              if(when_bissmaster_l286_1) begin
                posn[1] <= shifter_data_in_inst_data_o[1];
              end else begin
                posn[1] <= sign_bit;
              end
              if(when_bissmaster_l286_2) begin
                posn[2] <= shifter_data_in_inst_data_o[2];
              end else begin
                posn[2] <= sign_bit;
              end
              if(when_bissmaster_l286_3) begin
                posn[3] <= shifter_data_in_inst_data_o[3];
              end else begin
                posn[3] <= sign_bit;
              end
              if(when_bissmaster_l286_4) begin
                posn[4] <= shifter_data_in_inst_data_o[4];
              end else begin
                posn[4] <= sign_bit;
              end
              if(when_bissmaster_l286_5) begin
                posn[5] <= shifter_data_in_inst_data_o[5];
              end else begin
                posn[5] <= sign_bit;
              end
              if(when_bissmaster_l286_6) begin
                posn[6] <= shifter_data_in_inst_data_o[6];
              end else begin
                posn[6] <= sign_bit;
              end
              if(when_bissmaster_l286_7) begin
                posn[7] <= shifter_data_in_inst_data_o[7];
              end else begin
                posn[7] <= sign_bit;
              end
              if(when_bissmaster_l286_8) begin
                posn[8] <= shifter_data_in_inst_data_o[8];
              end else begin
                posn[8] <= sign_bit;
              end
              if(when_bissmaster_l286_9) begin
                posn[9] <= shifter_data_in_inst_data_o[9];
              end else begin
                posn[9] <= sign_bit;
              end
              if(when_bissmaster_l286_10) begin
                posn[10] <= shifter_data_in_inst_data_o[10];
              end else begin
                posn[10] <= sign_bit;
              end
              if(when_bissmaster_l286_11) begin
                posn[11] <= shifter_data_in_inst_data_o[11];
              end else begin
                posn[11] <= sign_bit;
              end
              if(when_bissmaster_l286_12) begin
                posn[12] <= shifter_data_in_inst_data_o[12];
              end else begin
                posn[12] <= sign_bit;
              end
              if(when_bissmaster_l286_13) begin
                posn[13] <= shifter_data_in_inst_data_o[13];
              end else begin
                posn[13] <= sign_bit;
              end
              if(when_bissmaster_l286_14) begin
                posn[14] <= shifter_data_in_inst_data_o[14];
              end else begin
                posn[14] <= sign_bit;
              end
              if(when_bissmaster_l286_15) begin
                posn[15] <= shifter_data_in_inst_data_o[15];
              end else begin
                posn[15] <= sign_bit;
              end
              if(when_bissmaster_l286_16) begin
                posn[16] <= shifter_data_in_inst_data_o[16];
              end else begin
                posn[16] <= sign_bit;
              end
              if(when_bissmaster_l286_17) begin
                posn[17] <= shifter_data_in_inst_data_o[17];
              end else begin
                posn[17] <= sign_bit;
              end
              if(when_bissmaster_l286_18) begin
                posn[18] <= shifter_data_in_inst_data_o[18];
              end else begin
                posn[18] <= sign_bit;
              end
              if(when_bissmaster_l286_19) begin
                posn[19] <= shifter_data_in_inst_data_o[19];
              end else begin
                posn[19] <= sign_bit;
              end
              if(when_bissmaster_l286_20) begin
                posn[20] <= shifter_data_in_inst_data_o[20];
              end else begin
                posn[20] <= sign_bit;
              end
              if(when_bissmaster_l286_21) begin
                posn[21] <= shifter_data_in_inst_data_o[21];
              end else begin
                posn[21] <= sign_bit;
              end
              if(when_bissmaster_l286_22) begin
                posn[22] <= shifter_data_in_inst_data_o[22];
              end else begin
                posn[22] <= sign_bit;
              end
              if(when_bissmaster_l286_23) begin
                posn[23] <= shifter_data_in_inst_data_o[23];
              end else begin
                posn[23] <= sign_bit;
              end
              if(when_bissmaster_l286_24) begin
                posn[24] <= shifter_data_in_inst_data_o[24];
              end else begin
                posn[24] <= sign_bit;
              end
              if(when_bissmaster_l286_25) begin
                posn[25] <= shifter_data_in_inst_data_o[25];
              end else begin
                posn[25] <= sign_bit;
              end
              if(when_bissmaster_l286_26) begin
                posn[26] <= shifter_data_in_inst_data_o[26];
              end else begin
                posn[26] <= sign_bit;
              end
              if(when_bissmaster_l286_27) begin
                posn[27] <= shifter_data_in_inst_data_o[27];
              end else begin
                posn[27] <= sign_bit;
              end
              if(when_bissmaster_l286_28) begin
                posn[28] <= shifter_data_in_inst_data_o[28];
              end else begin
                posn[28] <= sign_bit;
              end
              if(when_bissmaster_l286_29) begin
                posn[29] <= shifter_data_in_inst_data_o[29];
              end else begin
                posn[29] <= sign_bit;
              end
              if(when_bissmaster_l286_30) begin
                posn[30] <= shifter_data_in_inst_data_o[30];
              end else begin
                posn[30] <= sign_bit;
              end
              if(when_bissmaster_l286_31) begin
                posn[31] <= shifter_data_in_inst_data_o[31];
              end else begin
                posn[31] <= sign_bit;
              end
              link_up_crc_nEbit <= 1'b1;
              health_biss_master <= 32'h0;
            end
          end
        end else begin
          posn_valid <= 1'b0;
        end
      end
    end
  end


endmodule

module ssi_error_detect (
  input  wire          serial_dat_i,
  input  wire          ssi_frame_i,
  output wire          link_up_o,
  input  wire          clk_i
);

  reg                 ssi_frame_prev;
  reg                 timeout_cnt_en;
  reg        [10:0]   timeout_ctr;
  reg                 frame_start;
  reg                 frame_end;
  reg                 link_up;
  wire                when_ssierrordetect_l34;
  wire                when_ssierrordetect_l42;
  wire                when_ssierrordetect_l38;

  assign when_ssierrordetect_l34 = (ssi_frame_i && (! ssi_frame_prev));
  assign when_ssierrordetect_l42 = (timeout_ctr == 11'h4e1);
  assign when_ssierrordetect_l38 = ((! ssi_frame_i) && ssi_frame_prev);
  assign link_up_o = link_up;
  always @(posedge clk_i) begin
    ssi_frame_prev <= ssi_frame_i;
    if(when_ssierrordetect_l34) begin
      frame_start <= serial_dat_i;
      timeout_cnt_en <= 1'b0;
    end else begin
      if(when_ssierrordetect_l38) begin
        timeout_cnt_en <= 1'b1;
        timeout_ctr <= 11'h0;
      end else begin
        if(timeout_cnt_en) begin
          if(when_ssierrordetect_l42) begin
            frame_end <= serial_dat_i;
            timeout_ctr <= 11'h0;
            timeout_cnt_en <= 1'b0;
          end else begin
            timeout_ctr <= (timeout_ctr + 11'h001);
          end
        end
      end
    end
    link_up <= (frame_start && (! frame_end));
  end


endmodule

module ssi_sniffer (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  output wire          error_o,
  input  wire          ssi_sck_i,
  input  wire          ssi_dat_i,
  output wire [31:0]   posn_o,
  output wire          ssi_frame_o,
  input  wire          clk_i
);

  wire                link_detect_inst_link_up_o;
  wire       [31:0]   shifter_in_inst_data_o;
  wire                shifter_in_inst_data_valid_o;
  wire       [4:0]    _zz_sign_bit;
  wire       [7:0]    _zz_sign_bit_1;
  wire       [7:0]    uBITS;
  reg                 ssi_frame;
  reg        [7:0]    shift_counter;
  reg                 shift_enabled;
  reg                 serial_clock_prev;
  wire                serial_clock_fall;
  wire                serial_clock_rise;
  wire                reset;
  wire                when_ssisniffer_l70;
  wire                when_ssisniffer_l72;
  wire                when_ssisniffer_l85;
  wire                when_ssisniffer_l87;
  wire                sign_bit;
  reg        [31:0]   posn;
  wire                when_ssisniffer_l109;
  wire                when_ssisniffer_l109_1;
  wire                when_ssisniffer_l109_2;
  wire                when_ssisniffer_l109_3;
  wire                when_ssisniffer_l109_4;
  wire                when_ssisniffer_l109_5;
  wire                when_ssisniffer_l109_6;
  wire                when_ssisniffer_l109_7;
  wire                when_ssisniffer_l109_8;
  wire                when_ssisniffer_l109_9;
  wire                when_ssisniffer_l109_10;
  wire                when_ssisniffer_l109_11;
  wire                when_ssisniffer_l109_12;
  wire                when_ssisniffer_l109_13;
  wire                when_ssisniffer_l109_14;
  wire                when_ssisniffer_l109_15;
  wire                when_ssisniffer_l109_16;
  wire                when_ssisniffer_l109_17;
  wire                when_ssisniffer_l109_18;
  wire                when_ssisniffer_l109_19;
  wire                when_ssisniffer_l109_20;
  wire                when_ssisniffer_l109_21;
  wire                when_ssisniffer_l109_22;
  wire                when_ssisniffer_l109_23;
  wire                when_ssisniffer_l109_24;
  wire                when_ssisniffer_l109_25;
  wire                when_ssisniffer_l109_26;
  wire                when_ssisniffer_l109_27;
  wire                when_ssisniffer_l109_28;
  wire                when_ssisniffer_l109_29;
  wire                when_ssisniffer_l109_30;
  wire                when_ssisniffer_l109_31;

  assign _zz_sign_bit_1 = (uBITS - 8'h01);
  assign _zz_sign_bit = _zz_sign_bit_1[4:0];
  serial_link_detect link_detect_inst (
    .reset_i   (reset_i                   ), //i
    .clock_i   (ssi_sck_i                 ), //i
    .active_i  (ssi_frame                 ), //i
    .link_up_o (link_detect_inst_link_up_o), //o
    .clk_i     (clk_i                     )  //i
  );
  shifter_in shifter_in_inst (
    .reset_i      (reset                       ), //i
    .ENCODING     (ENCODING[1:0]               ), //i
    .enable_i     (shift_enabled               ), //i
    .clock_i      (serial_clock_fall           ), //i
    .data_i       (ssi_dat_i                   ), //i
    .data_o       (shifter_in_inst_data_o[31:0]), //o
    .data_valid_o (shifter_in_inst_data_valid_o), //o
    .clk_i        (clk_i                       )  //i
  );
  assign error_o = 1'b0;
  assign uBITS = BITS;
  assign ssi_frame_o = ssi_frame;
  assign serial_clock_fall = ((! ssi_sck_i) && serial_clock_prev);
  assign serial_clock_rise = (ssi_sck_i && (! serial_clock_prev));
  assign reset = (reset_i || (! link_detect_inst_link_up_o));
  assign when_ssisniffer_l70 = (serial_clock_fall && (! ssi_frame));
  assign when_ssisniffer_l72 = (serial_clock_rise && (shift_counter == uBITS));
  assign when_ssisniffer_l85 = (serial_clock_rise && (shift_counter == 8'h0));
  assign when_ssisniffer_l87 = (serial_clock_rise && (shift_counter == uBITS));
  assign sign_bit = shifter_in_inst_data_o[_zz_sign_bit];
  assign when_ssisniffer_l109 = (8'h0 < uBITS);
  assign when_ssisniffer_l109_1 = (8'h01 < uBITS);
  assign when_ssisniffer_l109_2 = (8'h02 < uBITS);
  assign when_ssisniffer_l109_3 = (8'h03 < uBITS);
  assign when_ssisniffer_l109_4 = (8'h04 < uBITS);
  assign when_ssisniffer_l109_5 = (8'h05 < uBITS);
  assign when_ssisniffer_l109_6 = (8'h06 < uBITS);
  assign when_ssisniffer_l109_7 = (8'h07 < uBITS);
  assign when_ssisniffer_l109_8 = (8'h08 < uBITS);
  assign when_ssisniffer_l109_9 = (8'h09 < uBITS);
  assign when_ssisniffer_l109_10 = (8'h0a < uBITS);
  assign when_ssisniffer_l109_11 = (8'h0b < uBITS);
  assign when_ssisniffer_l109_12 = (8'h0c < uBITS);
  assign when_ssisniffer_l109_13 = (8'h0d < uBITS);
  assign when_ssisniffer_l109_14 = (8'h0e < uBITS);
  assign when_ssisniffer_l109_15 = (8'h0f < uBITS);
  assign when_ssisniffer_l109_16 = (8'h10 < uBITS);
  assign when_ssisniffer_l109_17 = (8'h11 < uBITS);
  assign when_ssisniffer_l109_18 = (8'h12 < uBITS);
  assign when_ssisniffer_l109_19 = (8'h13 < uBITS);
  assign when_ssisniffer_l109_20 = (8'h14 < uBITS);
  assign when_ssisniffer_l109_21 = (8'h15 < uBITS);
  assign when_ssisniffer_l109_22 = (8'h16 < uBITS);
  assign when_ssisniffer_l109_23 = (8'h17 < uBITS);
  assign when_ssisniffer_l109_24 = (8'h18 < uBITS);
  assign when_ssisniffer_l109_25 = (8'h19 < uBITS);
  assign when_ssisniffer_l109_26 = (8'h1a < uBITS);
  assign when_ssisniffer_l109_27 = (8'h1b < uBITS);
  assign when_ssisniffer_l109_28 = (8'h1c < uBITS);
  assign when_ssisniffer_l109_29 = (8'h1d < uBITS);
  assign when_ssisniffer_l109_30 = (8'h1e < uBITS);
  assign when_ssisniffer_l109_31 = (8'h1f < uBITS);
  assign posn_o = posn;
  always @(posedge clk_i) begin
    serial_clock_prev <= ssi_sck_i;
    if(reset) begin
      shift_counter <= 8'h0;
      ssi_frame <= 1'b0;
      shift_enabled <= 1'b0;
    end else begin
      if(when_ssisniffer_l70) begin
        ssi_frame <= 1'b1;
      end else begin
        if(when_ssisniffer_l72) begin
          ssi_frame <= 1'b0;
        end
      end
      if(ssi_frame) begin
        if(serial_clock_rise) begin
          shift_counter <= (shift_counter + 8'h01);
        end
      end else begin
        shift_counter <= 8'h0;
      end
      if(when_ssisniffer_l85) begin
        shift_enabled <= 1'b1;
      end else begin
        if(when_ssisniffer_l87) begin
          shift_enabled <= 1'b0;
        end
      end
    end
    if(shifter_in_inst_data_valid_o) begin
      if(when_ssisniffer_l109) begin
        posn[0] <= shifter_in_inst_data_o[0];
      end else begin
        posn[0] <= sign_bit;
      end
      if(when_ssisniffer_l109_1) begin
        posn[1] <= shifter_in_inst_data_o[1];
      end else begin
        posn[1] <= sign_bit;
      end
      if(when_ssisniffer_l109_2) begin
        posn[2] <= shifter_in_inst_data_o[2];
      end else begin
        posn[2] <= sign_bit;
      end
      if(when_ssisniffer_l109_3) begin
        posn[3] <= shifter_in_inst_data_o[3];
      end else begin
        posn[3] <= sign_bit;
      end
      if(when_ssisniffer_l109_4) begin
        posn[4] <= shifter_in_inst_data_o[4];
      end else begin
        posn[4] <= sign_bit;
      end
      if(when_ssisniffer_l109_5) begin
        posn[5] <= shifter_in_inst_data_o[5];
      end else begin
        posn[5] <= sign_bit;
      end
      if(when_ssisniffer_l109_6) begin
        posn[6] <= shifter_in_inst_data_o[6];
      end else begin
        posn[6] <= sign_bit;
      end
      if(when_ssisniffer_l109_7) begin
        posn[7] <= shifter_in_inst_data_o[7];
      end else begin
        posn[7] <= sign_bit;
      end
      if(when_ssisniffer_l109_8) begin
        posn[8] <= shifter_in_inst_data_o[8];
      end else begin
        posn[8] <= sign_bit;
      end
      if(when_ssisniffer_l109_9) begin
        posn[9] <= shifter_in_inst_data_o[9];
      end else begin
        posn[9] <= sign_bit;
      end
      if(when_ssisniffer_l109_10) begin
        posn[10] <= shifter_in_inst_data_o[10];
      end else begin
        posn[10] <= sign_bit;
      end
      if(when_ssisniffer_l109_11) begin
        posn[11] <= shifter_in_inst_data_o[11];
      end else begin
        posn[11] <= sign_bit;
      end
      if(when_ssisniffer_l109_12) begin
        posn[12] <= shifter_in_inst_data_o[12];
      end else begin
        posn[12] <= sign_bit;
      end
      if(when_ssisniffer_l109_13) begin
        posn[13] <= shifter_in_inst_data_o[13];
      end else begin
        posn[13] <= sign_bit;
      end
      if(when_ssisniffer_l109_14) begin
        posn[14] <= shifter_in_inst_data_o[14];
      end else begin
        posn[14] <= sign_bit;
      end
      if(when_ssisniffer_l109_15) begin
        posn[15] <= shifter_in_inst_data_o[15];
      end else begin
        posn[15] <= sign_bit;
      end
      if(when_ssisniffer_l109_16) begin
        posn[16] <= shifter_in_inst_data_o[16];
      end else begin
        posn[16] <= sign_bit;
      end
      if(when_ssisniffer_l109_17) begin
        posn[17] <= shifter_in_inst_data_o[17];
      end else begin
        posn[17] <= sign_bit;
      end
      if(when_ssisniffer_l109_18) begin
        posn[18] <= shifter_in_inst_data_o[18];
      end else begin
        posn[18] <= sign_bit;
      end
      if(when_ssisniffer_l109_19) begin
        posn[19] <= shifter_in_inst_data_o[19];
      end else begin
        posn[19] <= sign_bit;
      end
      if(when_ssisniffer_l109_20) begin
        posn[20] <= shifter_in_inst_data_o[20];
      end else begin
        posn[20] <= sign_bit;
      end
      if(when_ssisniffer_l109_21) begin
        posn[21] <= shifter_in_inst_data_o[21];
      end else begin
        posn[21] <= sign_bit;
      end
      if(when_ssisniffer_l109_22) begin
        posn[22] <= shifter_in_inst_data_o[22];
      end else begin
        posn[22] <= sign_bit;
      end
      if(when_ssisniffer_l109_23) begin
        posn[23] <= shifter_in_inst_data_o[23];
      end else begin
        posn[23] <= sign_bit;
      end
      if(when_ssisniffer_l109_24) begin
        posn[24] <= shifter_in_inst_data_o[24];
      end else begin
        posn[24] <= sign_bit;
      end
      if(when_ssisniffer_l109_25) begin
        posn[25] <= shifter_in_inst_data_o[25];
      end else begin
        posn[25] <= sign_bit;
      end
      if(when_ssisniffer_l109_26) begin
        posn[26] <= shifter_in_inst_data_o[26];
      end else begin
        posn[26] <= sign_bit;
      end
      if(when_ssisniffer_l109_27) begin
        posn[27] <= shifter_in_inst_data_o[27];
      end else begin
        posn[27] <= sign_bit;
      end
      if(when_ssisniffer_l109_28) begin
        posn[28] <= shifter_in_inst_data_o[28];
      end else begin
        posn[28] <= sign_bit;
      end
      if(when_ssisniffer_l109_29) begin
        posn[29] <= shifter_in_inst_data_o[29];
      end else begin
        posn[29] <= sign_bit;
      end
      if(when_ssisniffer_l109_30) begin
        posn[30] <= shifter_in_inst_data_o[30];
      end else begin
        posn[30] <= sign_bit;
      end
      if(when_ssisniffer_l109_31) begin
        posn[31] <= shifter_in_inst_data_o[31];
      end else begin
        posn[31] <= sign_bit;
      end
    end
  end


endmodule

module ssi_master (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  input  wire [31:0]   CLK_PERIOD,
  input  wire [31:0]   FRAME_PERIOD,
  output wire          ssi_sck_o,
  input  wire          ssi_dat_i,
  output wire [31:0]   posn_o,
  output wire          posn_valid_o,
  output wire          ssi_frame_o,
  input  wire          clk_i
);

  wire                frame_presc_pulse_o;
  wire                clock_train_inst_clock_pulse_o;
  wire                clock_train_inst_active_o;
  wire                clock_train_inst_busy_o;
  wire       [31:0]   shifter_in_inst_data_o;
  wire                shifter_in_inst_data_valid_o;
  wire       [4:0]    _zz_sign_bit;
  wire       [7:0]    _zz_sign_bit_1;
  reg                 serial_clock_prev;
  reg                 shift_enable_prev;
  reg                 ssi_frame;
  wire                shift_clock;
  wire                when_ssimaster_l76;
  wire                when_ssimaster_l79;
  wire       [7:0]    intBITS;
  wire                sign_bit;
  reg        [31:0]   posn;
  wire                when_ssimaster_l100;
  wire                when_ssimaster_l102;
  wire                when_ssimaster_l100_1;
  wire                when_ssimaster_l102_1;
  wire                when_ssimaster_l100_2;
  wire                when_ssimaster_l102_2;
  wire                when_ssimaster_l100_3;
  wire                when_ssimaster_l102_3;
  wire                when_ssimaster_l100_4;
  wire                when_ssimaster_l102_4;
  wire                when_ssimaster_l100_5;
  wire                when_ssimaster_l102_5;
  wire                when_ssimaster_l100_6;
  wire                when_ssimaster_l102_6;
  wire                when_ssimaster_l100_7;
  wire                when_ssimaster_l102_7;
  wire                when_ssimaster_l100_8;
  wire                when_ssimaster_l102_8;
  wire                when_ssimaster_l100_9;
  wire                when_ssimaster_l102_9;
  wire                when_ssimaster_l100_10;
  wire                when_ssimaster_l102_10;
  wire                when_ssimaster_l100_11;
  wire                when_ssimaster_l102_11;
  wire                when_ssimaster_l100_12;
  wire                when_ssimaster_l102_12;
  wire                when_ssimaster_l100_13;
  wire                when_ssimaster_l102_13;
  wire                when_ssimaster_l100_14;
  wire                when_ssimaster_l102_14;
  wire                when_ssimaster_l100_15;
  wire                when_ssimaster_l102_15;
  wire                when_ssimaster_l100_16;
  wire                when_ssimaster_l102_16;
  wire                when_ssimaster_l100_17;
  wire                when_ssimaster_l102_17;
  wire                when_ssimaster_l100_18;
  wire                when_ssimaster_l102_18;
  wire                when_ssimaster_l100_19;
  wire                when_ssimaster_l102_19;
  wire                when_ssimaster_l100_20;
  wire                when_ssimaster_l102_20;
  wire                when_ssimaster_l100_21;
  wire                when_ssimaster_l102_21;
  wire                when_ssimaster_l100_22;
  wire                when_ssimaster_l102_22;
  wire                when_ssimaster_l100_23;
  wire                when_ssimaster_l102_23;
  wire                when_ssimaster_l100_24;
  wire                when_ssimaster_l102_24;
  wire                when_ssimaster_l100_25;
  wire                when_ssimaster_l102_25;
  wire                when_ssimaster_l100_26;
  wire                when_ssimaster_l102_26;
  wire                when_ssimaster_l100_27;
  wire                when_ssimaster_l102_27;
  wire                when_ssimaster_l100_28;
  wire                when_ssimaster_l102_28;
  wire                when_ssimaster_l100_29;
  wire                when_ssimaster_l102_29;
  wire                when_ssimaster_l100_30;
  wire                when_ssimaster_l102_30;
  wire                when_ssimaster_l100_31;
  wire                when_ssimaster_l102_31;

  assign _zz_sign_bit_1 = (intBITS - 8'h01);
  assign _zz_sign_bit = _zz_sign_bit_1[4:0];
  prescaler frame_presc (
    .reset_i (reset_i            ), //i
    .PERIOD  (FRAME_PERIOD[31:0] ), //i
    .pulse_o (frame_presc_pulse_o), //o
    .clk_i   (clk_i              )  //i
  );
  ssi_clock_gen clock_train_inst (
    .reset_i       (reset_i                       ), //i
    .N             (BITS[7:0]                     ), //i
    .CLK_PERIOD    (CLK_PERIOD[31:0]              ), //i
    .start_i       (frame_presc_pulse_o           ), //i
    .clock_pulse_o (clock_train_inst_clock_pulse_o), //o
    .active_o      (clock_train_inst_active_o     ), //o
    .busy_o        (clock_train_inst_busy_o       ), //o
    .clk_i         (clk_i                         )  //i
  );
  shifter_in shifter_in_inst (
    .reset_i      (reset_i                     ), //i
    .ENCODING     (ENCODING[1:0]               ), //i
    .enable_i     (clock_train_inst_active_o   ), //i
    .clock_i      (shift_clock                 ), //i
    .data_i       (ssi_dat_i                   ), //i
    .data_o       (shifter_in_inst_data_o[31:0]), //o
    .data_valid_o (shifter_in_inst_data_valid_o), //o
    .clk_i        (clk_i                       )  //i
  );
  assign ssi_frame_o = ssi_frame;
  assign ssi_sck_o = clock_train_inst_clock_pulse_o;
  assign shift_clock = ((! clock_train_inst_clock_pulse_o) && serial_clock_prev);
  assign when_ssimaster_l76 = (shift_clock && (! ssi_frame));
  assign when_ssimaster_l79 = ((! clock_train_inst_active_o) && shift_enable_prev);
  assign posn_valid_o = shifter_in_inst_data_valid_o;
  assign intBITS = BITS;
  assign sign_bit = shifter_in_inst_data_o[_zz_sign_bit];
  assign when_ssimaster_l100 = (intBITS == 8'h0);
  assign when_ssimaster_l102 = (8'h0 < intBITS);
  assign when_ssimaster_l100_1 = (intBITS == 8'h0);
  assign when_ssimaster_l102_1 = (8'h01 < intBITS);
  assign when_ssimaster_l100_2 = (intBITS == 8'h0);
  assign when_ssimaster_l102_2 = (8'h02 < intBITS);
  assign when_ssimaster_l100_3 = (intBITS == 8'h0);
  assign when_ssimaster_l102_3 = (8'h03 < intBITS);
  assign when_ssimaster_l100_4 = (intBITS == 8'h0);
  assign when_ssimaster_l102_4 = (8'h04 < intBITS);
  assign when_ssimaster_l100_5 = (intBITS == 8'h0);
  assign when_ssimaster_l102_5 = (8'h05 < intBITS);
  assign when_ssimaster_l100_6 = (intBITS == 8'h0);
  assign when_ssimaster_l102_6 = (8'h06 < intBITS);
  assign when_ssimaster_l100_7 = (intBITS == 8'h0);
  assign when_ssimaster_l102_7 = (8'h07 < intBITS);
  assign when_ssimaster_l100_8 = (intBITS == 8'h0);
  assign when_ssimaster_l102_8 = (8'h08 < intBITS);
  assign when_ssimaster_l100_9 = (intBITS == 8'h0);
  assign when_ssimaster_l102_9 = (8'h09 < intBITS);
  assign when_ssimaster_l100_10 = (intBITS == 8'h0);
  assign when_ssimaster_l102_10 = (8'h0a < intBITS);
  assign when_ssimaster_l100_11 = (intBITS == 8'h0);
  assign when_ssimaster_l102_11 = (8'h0b < intBITS);
  assign when_ssimaster_l100_12 = (intBITS == 8'h0);
  assign when_ssimaster_l102_12 = (8'h0c < intBITS);
  assign when_ssimaster_l100_13 = (intBITS == 8'h0);
  assign when_ssimaster_l102_13 = (8'h0d < intBITS);
  assign when_ssimaster_l100_14 = (intBITS == 8'h0);
  assign when_ssimaster_l102_14 = (8'h0e < intBITS);
  assign when_ssimaster_l100_15 = (intBITS == 8'h0);
  assign when_ssimaster_l102_15 = (8'h0f < intBITS);
  assign when_ssimaster_l100_16 = (intBITS == 8'h0);
  assign when_ssimaster_l102_16 = (8'h10 < intBITS);
  assign when_ssimaster_l100_17 = (intBITS == 8'h0);
  assign when_ssimaster_l102_17 = (8'h11 < intBITS);
  assign when_ssimaster_l100_18 = (intBITS == 8'h0);
  assign when_ssimaster_l102_18 = (8'h12 < intBITS);
  assign when_ssimaster_l100_19 = (intBITS == 8'h0);
  assign when_ssimaster_l102_19 = (8'h13 < intBITS);
  assign when_ssimaster_l100_20 = (intBITS == 8'h0);
  assign when_ssimaster_l102_20 = (8'h14 < intBITS);
  assign when_ssimaster_l100_21 = (intBITS == 8'h0);
  assign when_ssimaster_l102_21 = (8'h15 < intBITS);
  assign when_ssimaster_l100_22 = (intBITS == 8'h0);
  assign when_ssimaster_l102_22 = (8'h16 < intBITS);
  assign when_ssimaster_l100_23 = (intBITS == 8'h0);
  assign when_ssimaster_l102_23 = (8'h17 < intBITS);
  assign when_ssimaster_l100_24 = (intBITS == 8'h0);
  assign when_ssimaster_l102_24 = (8'h18 < intBITS);
  assign when_ssimaster_l100_25 = (intBITS == 8'h0);
  assign when_ssimaster_l102_25 = (8'h19 < intBITS);
  assign when_ssimaster_l100_26 = (intBITS == 8'h0);
  assign when_ssimaster_l102_26 = (8'h1a < intBITS);
  assign when_ssimaster_l100_27 = (intBITS == 8'h0);
  assign when_ssimaster_l102_27 = (8'h1b < intBITS);
  assign when_ssimaster_l100_28 = (intBITS == 8'h0);
  assign when_ssimaster_l102_28 = (8'h1c < intBITS);
  assign when_ssimaster_l100_29 = (intBITS == 8'h0);
  assign when_ssimaster_l102_29 = (8'h1d < intBITS);
  assign when_ssimaster_l100_30 = (intBITS == 8'h0);
  assign when_ssimaster_l102_30 = (8'h1e < intBITS);
  assign when_ssimaster_l100_31 = (intBITS == 8'h0);
  assign when_ssimaster_l102_31 = (8'h1f < intBITS);
  assign posn_o = posn;
  always @(posedge clk_i) begin
    if(reset_i) begin
      serial_clock_prev <= 1'b0;
      shift_enable_prev <= 1'b0;
      ssi_frame <= 1'b0;
    end else begin
      serial_clock_prev <= clock_train_inst_clock_pulse_o;
      shift_enable_prev <= clock_train_inst_active_o;
      if(when_ssimaster_l76) begin
        ssi_frame <= 1'b1;
      end else begin
        if(when_ssimaster_l79) begin
          ssi_frame <= 1'b0;
        end
      end
    end
    if(when_ssimaster_l100) begin
      posn[0] <= 1'b0;
    end else begin
      if(when_ssimaster_l102) begin
        posn[0] <= shifter_in_inst_data_o[0];
      end else begin
        posn[0] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_1) begin
      posn[1] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_1) begin
        posn[1] <= shifter_in_inst_data_o[1];
      end else begin
        posn[1] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_2) begin
      posn[2] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_2) begin
        posn[2] <= shifter_in_inst_data_o[2];
      end else begin
        posn[2] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_3) begin
      posn[3] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_3) begin
        posn[3] <= shifter_in_inst_data_o[3];
      end else begin
        posn[3] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_4) begin
      posn[4] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_4) begin
        posn[4] <= shifter_in_inst_data_o[4];
      end else begin
        posn[4] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_5) begin
      posn[5] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_5) begin
        posn[5] <= shifter_in_inst_data_o[5];
      end else begin
        posn[5] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_6) begin
      posn[6] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_6) begin
        posn[6] <= shifter_in_inst_data_o[6];
      end else begin
        posn[6] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_7) begin
      posn[7] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_7) begin
        posn[7] <= shifter_in_inst_data_o[7];
      end else begin
        posn[7] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_8) begin
      posn[8] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_8) begin
        posn[8] <= shifter_in_inst_data_o[8];
      end else begin
        posn[8] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_9) begin
      posn[9] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_9) begin
        posn[9] <= shifter_in_inst_data_o[9];
      end else begin
        posn[9] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_10) begin
      posn[10] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_10) begin
        posn[10] <= shifter_in_inst_data_o[10];
      end else begin
        posn[10] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_11) begin
      posn[11] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_11) begin
        posn[11] <= shifter_in_inst_data_o[11];
      end else begin
        posn[11] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_12) begin
      posn[12] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_12) begin
        posn[12] <= shifter_in_inst_data_o[12];
      end else begin
        posn[12] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_13) begin
      posn[13] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_13) begin
        posn[13] <= shifter_in_inst_data_o[13];
      end else begin
        posn[13] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_14) begin
      posn[14] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_14) begin
        posn[14] <= shifter_in_inst_data_o[14];
      end else begin
        posn[14] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_15) begin
      posn[15] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_15) begin
        posn[15] <= shifter_in_inst_data_o[15];
      end else begin
        posn[15] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_16) begin
      posn[16] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_16) begin
        posn[16] <= shifter_in_inst_data_o[16];
      end else begin
        posn[16] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_17) begin
      posn[17] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_17) begin
        posn[17] <= shifter_in_inst_data_o[17];
      end else begin
        posn[17] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_18) begin
      posn[18] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_18) begin
        posn[18] <= shifter_in_inst_data_o[18];
      end else begin
        posn[18] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_19) begin
      posn[19] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_19) begin
        posn[19] <= shifter_in_inst_data_o[19];
      end else begin
        posn[19] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_20) begin
      posn[20] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_20) begin
        posn[20] <= shifter_in_inst_data_o[20];
      end else begin
        posn[20] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_21) begin
      posn[21] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_21) begin
        posn[21] <= shifter_in_inst_data_o[21];
      end else begin
        posn[21] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_22) begin
      posn[22] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_22) begin
        posn[22] <= shifter_in_inst_data_o[22];
      end else begin
        posn[22] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_23) begin
      posn[23] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_23) begin
        posn[23] <= shifter_in_inst_data_o[23];
      end else begin
        posn[23] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_24) begin
      posn[24] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_24) begin
        posn[24] <= shifter_in_inst_data_o[24];
      end else begin
        posn[24] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_25) begin
      posn[25] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_25) begin
        posn[25] <= shifter_in_inst_data_o[25];
      end else begin
        posn[25] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_26) begin
      posn[26] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_26) begin
        posn[26] <= shifter_in_inst_data_o[26];
      end else begin
        posn[26] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_27) begin
      posn[27] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_27) begin
        posn[27] <= shifter_in_inst_data_o[27];
      end else begin
        posn[27] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_28) begin
      posn[28] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_28) begin
        posn[28] <= shifter_in_inst_data_o[28];
      end else begin
        posn[28] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_29) begin
      posn[29] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_29) begin
        posn[29] <= shifter_in_inst_data_o[29];
      end else begin
        posn[29] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_30) begin
      posn[30] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_30) begin
        posn[30] <= shifter_in_inst_data_o[30];
      end else begin
        posn[30] <= sign_bit;
      end
    end
    if(when_ssimaster_l100_31) begin
      posn[31] <= 1'b0;
    end else begin
      if(when_ssimaster_l102_31) begin
        posn[31] <= shifter_in_inst_data_o[31];
      end else begin
        posn[31] <= sign_bit;
      end
    end
  end


endmodule

module qdec (
  input  wire [31:0]   LINKUP_INCR,
  input  wire          a_i,
  input  wire          b_i,
  input  wire          z_i,
  input  wire [31:0]   RST_ON_Z,
  input  wire [31:0]   SETP,
  input  wire          SETP_WSTB,
  output reg  [31:0]   HOMED,
  output wire [31:0]   out_o,
  input  wire          clk_i
);

  wire                qdecoder_inst_quad_reset_o;
  wire                qdecoder_inst_quad_trans_o;
  wire                qdecoder_inst_quad_dir_o;
  wire       [31:0]   _zz_quad_count;
  wire       [31:0]   _zz_quad_count_1;
  reg        [31:0]   quad_count;
  reg                 homed_1;
  wire                when_qdec_l40;
  wire                when_qdec_l54;
  wire                when_qdec_l42;

  assign _zz_quad_count = (quad_count + 32'h00000001);
  assign _zz_quad_count_1 = (quad_count - 32'h00000001);
  qdecoder qdecoder_inst (
    .reset        (1'b0                      ), //i
    .a_i          (a_i                       ), //i
    .b_i          (b_i                       ), //i
    .quad_reset_o (qdecoder_inst_quad_reset_o), //o
    .quad_trans_o (qdecoder_inst_quad_trans_o), //o
    .quad_dir_o   (qdecoder_inst_quad_dir_o  ), //o
    .clk_i        (clk_i                     )  //i
  );
  initial begin
    quad_count = 32'h0;
  end

  assign when_qdec_l40 = (! LINKUP_INCR[0]);
  assign when_qdec_l54 = (! qdecoder_inst_quad_dir_o);
  assign when_qdec_l42 = (RST_ON_Z[0] && z_i);
  always @(*) begin
    HOMED[31 : 1] = 31'h0;
    HOMED[0] = homed_1;
  end

  assign out_o = quad_count;
  always @(posedge clk_i) begin
    if(!when_qdec_l40) begin
      if(when_qdec_l42) begin
        quad_count <= 32'h0;
      end else begin
        if(SETP_WSTB) begin
          quad_count <= SETP;
        end else begin
          if(qdecoder_inst_quad_trans_o) begin
            if(qdecoder_inst_quad_reset_o) begin
              quad_count <= 32'h0;
            end else begin
              if(when_qdec_l54) begin
                quad_count <= _zz_quad_count;
              end else begin
                quad_count <= _zz_quad_count_1;
              end
            end
          end
        end
      end
    end
  end

  always @(posedge clk_i) begin
    if(when_qdec_l40) begin
      homed_1 <= 1'b0;
    end else begin
      if(when_qdec_l42) begin
        homed_1 <= 1'b1;
      end else begin
        if(SETP_WSTB) begin
          homed_1 <= 1'b1;
        end
      end
    end
  end


endmodule

module endat_slave (
  input  wire          reset_i,
  input  wire [5:0]    BITS,
  input  wire          GENERATOR_ERROR,
  output reg  [31:0]   health_o,
  input  wire [31:0]   posn_i,
  input  wire          endat_sck_i,
  input  wire          endat_dat_i,
  output wire          endat_dat_o,
  output wire          endat_dat_oe_o,
  input  wire          clk_i
);
  localparam endat_slave_state_t_STATE_IDLE = 4'd0;
  localparam endat_slave_state_t_STATE_LATCH = 4'd1;
  localparam endat_slave_state_t_STATE_MODE = 4'd2;
  localparam endat_slave_state_t_STATE_SKIP = 4'd3;
  localparam endat_slave_state_t_STATE_TURNAROUND = 4'd4;
  localparam endat_slave_state_t_STATE_TCAL = 4'd5;
  localparam endat_slave_state_t_STATE_ERRBIT = 4'd6;
  localparam endat_slave_state_t_STATE_POSN = 4'd7;
  localparam endat_slave_state_t_STATE_CRC = 4'd8;
  localparam endat_slave_state_t_STATE_RECOVERY = 4'd9;

  wire                endat_crc_inst_reset_i;
  wire       [4:0]    endat_crc_inst_crc_o;
  wire       [31:0]   _zz_clock_stopped;
  wire       [30:0]   _zz_clock_stopped_1;
  wire       [7:0]    _zz_when_endatslave_l229;
  wire       [5:0]    _zz_when_endatslave_l229_1;
  wire       [2:0]    _zz_dat;
  wire       [5:0]    MODE_COMMAND;
  wire       [31:0]   HEALTH_OK;
  wire       [31:0]   HEALTH_TIMEOUT;
  reg        [3:0]    state;
  reg                 sck_q;
  reg                 sck_qq;
  reg                 dat_q;
  wire                sck_fall;
  wire                sck_rise;
  reg        [31:0]   fall_cnt;
  reg        [31:0]   period;
  reg                 period_valid;
  wire                clock_stopped;
  reg        [10:0]   recovery_cnt;
  reg        [5:0]    bits_lat;
  reg        [31:0]   posn_lat;
  reg        [7:0]    bit_cnt;
  reg        [5:0]    mode_sr;
  wire                f1;
  reg                 dat;
  reg                 dat_oe;
  reg                 crc_reset;
  reg                 crc_bit;
  reg                 crc_strb;
  wire       [4:0]    crc_calc;
  wire                when_endatslave_l106;
  wire                when_endatslave_l108;
  wire       [5:0]    next_mode_sr;
  wire                when_endatslave_l140;
  wire                when_endatslave_l166;
  wire                when_endatslave_l168;
  wire                when_endatslave_l198;
  wire                when_endatslave_l219;
  wire                when_endatslave_l229;
  wire                when_endatslave_l241;
  wire                when_endatslave_l257;
  wire                when_endatslave_l267;
  `ifndef SYNTHESIS
  reg [127:0] state_string;
  `endif


  assign _zz_clock_stopped_1 = fall_cnt[31 : 1];
  assign _zz_clock_stopped = {1'd0, _zz_clock_stopped_1};
  assign _zz_when_endatslave_l229_1 = (bits_lat - 6'h01);
  assign _zz_when_endatslave_l229 = {2'd0, _zz_when_endatslave_l229_1};
  assign _zz_dat = (3'b100 - bit_cnt[2 : 0]);
  endat_crc endat_crc_inst (
    .reset_i   (endat_crc_inst_reset_i   ), //i
    .bitval_i  (crc_bit                  ), //i
    .bitstrb_i (crc_strb                 ), //i
    .crc_o     (endat_crc_inst_crc_o[4:0]), //o
    .clk_i     (clk_i                    )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(state)
      endat_slave_state_t_STATE_IDLE : state_string = "STATE_IDLE      ";
      endat_slave_state_t_STATE_LATCH : state_string = "STATE_LATCH     ";
      endat_slave_state_t_STATE_MODE : state_string = "STATE_MODE      ";
      endat_slave_state_t_STATE_SKIP : state_string = "STATE_SKIP      ";
      endat_slave_state_t_STATE_TURNAROUND : state_string = "STATE_TURNAROUND";
      endat_slave_state_t_STATE_TCAL : state_string = "STATE_TCAL      ";
      endat_slave_state_t_STATE_ERRBIT : state_string = "STATE_ERRBIT    ";
      endat_slave_state_t_STATE_POSN : state_string = "STATE_POSN      ";
      endat_slave_state_t_STATE_CRC : state_string = "STATE_CRC       ";
      endat_slave_state_t_STATE_RECOVERY : state_string = "STATE_RECOVERY  ";
      default : state_string = "????????????????";
    endcase
  end
  `endif

  assign MODE_COMMAND = 6'h07;
  assign HEALTH_OK = 32'h0;
  assign HEALTH_TIMEOUT = 32'h00000002;
  assign endat_dat_o = dat;
  assign endat_dat_oe_o = dat_oe;
  assign f1 = (GENERATOR_ERROR ? 1'b0 : 1'b1);
  assign sck_fall = (sck_qq && (! sck_q));
  assign sck_rise = (sck_q && (! sck_qq));
  assign when_endatslave_l106 = (reset_i || sck_fall);
  assign when_endatslave_l108 = (! (&fall_cnt));
  assign clock_stopped = (period_valid && (period <= _zz_clock_stopped));
  assign next_mode_sr = {mode_sr[4 : 0],dat_q};
  assign when_endatslave_l140 = (sck_fall && (|BITS));
  assign when_endatslave_l166 = (bit_cnt == 8'h05);
  assign when_endatslave_l168 = (next_mode_sr == MODE_COMMAND);
  assign when_endatslave_l198 = (bit_cnt == 8'h01);
  assign when_endatslave_l219 = (bit_cnt < 8'h20);
  assign when_endatslave_l229 = (bit_cnt == _zz_when_endatslave_l229);
  assign when_endatslave_l241 = (bit_cnt == 8'h05);
  assign when_endatslave_l257 = (recovery_cnt == 11'h4e1);
  assign when_endatslave_l267 = (((clock_stopped && (state != endat_slave_state_t_STATE_IDLE)) && (state != endat_slave_state_t_STATE_SKIP)) && (state != endat_slave_state_t_STATE_RECOVERY));
  assign endat_crc_inst_reset_i = (reset_i || crc_reset);
  assign crc_calc = endat_crc_inst_crc_o;
  always @(posedge clk_i) begin
    sck_q <= endat_sck_i;
    sck_qq <= sck_q;
    dat_q <= endat_dat_i;
    if(when_endatslave_l106) begin
      fall_cnt <= 32'h00000001;
    end else begin
      if(when_endatslave_l108) begin
        fall_cnt <= (fall_cnt + 32'h00000001);
      end
    end
    if(reset_i) begin
      state <= endat_slave_state_t_STATE_IDLE;
      period_valid <= 1'b0;
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      dat <= 1'b0;
      dat_oe <= 1'b0;
      health_o <= HEALTH_TIMEOUT;
    end else begin
      crc_reset <= 1'b0;
      crc_strb <= 1'b0;
      case(state)
        endat_slave_state_t_STATE_IDLE : begin
          dat <= 1'b0;
          dat_oe <= (|BITS);
          if(when_endatslave_l140) begin
            dat_oe <= 1'b0;
            period_valid <= 1'b0;
            crc_reset <= 1'b1;
            bit_cnt <= 8'h0;
            bits_lat <= BITS;
            posn_lat <= posn_i;
            state <= endat_slave_state_t_STATE_LATCH;
          end
        end
        endat_slave_state_t_STATE_LATCH : begin
          if(sck_fall) begin
            period <= fall_cnt;
            period_valid <= 1'b1;
            state <= endat_slave_state_t_STATE_MODE;
          end
        end
        endat_slave_state_t_STATE_MODE : begin
          if(sck_fall) begin
            period <= fall_cnt;
            mode_sr <= next_mode_sr;
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatslave_l166) begin
              bit_cnt <= 8'h0;
              if(when_endatslave_l168) begin
                state <= endat_slave_state_t_STATE_TURNAROUND;
              end else begin
                state <= endat_slave_state_t_STATE_SKIP;
              end
            end
          end
        end
        endat_slave_state_t_STATE_SKIP : begin
          if(clock_stopped) begin
            state <= endat_slave_state_t_STATE_IDLE;
          end
        end
        endat_slave_state_t_STATE_TURNAROUND : begin
          if(sck_rise) begin
            dat <= 1'b0;
            dat_oe <= 1'b1;
            state <= endat_slave_state_t_STATE_TCAL;
          end
        end
        endat_slave_state_t_STATE_TCAL : begin
          if(sck_rise) begin
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatslave_l198) begin
              bit_cnt <= 8'h0;
              dat <= 1'b1;
              state <= endat_slave_state_t_STATE_ERRBIT;
            end
          end
        end
        endat_slave_state_t_STATE_ERRBIT : begin
          if(sck_rise) begin
            dat <= f1;
            crc_bit <= f1;
            crc_strb <= 1'b1;
            state <= endat_slave_state_t_STATE_POSN;
          end
        end
        endat_slave_state_t_STATE_POSN : begin
          if(sck_rise) begin
            if(when_endatslave_l219) begin
              dat <= posn_lat[bit_cnt[4 : 0]];
              crc_bit <= posn_lat[bit_cnt[4 : 0]];
            end else begin
              dat <= 1'b0;
              crc_bit <= 1'b0;
            end
            crc_strb <= 1'b1;
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatslave_l229) begin
              bit_cnt <= 8'h0;
              state <= endat_slave_state_t_STATE_CRC;
            end
          end
        end
        endat_slave_state_t_STATE_CRC : begin
          if(sck_rise) begin
            bit_cnt <= (bit_cnt + 8'h01);
            if(when_endatslave_l241) begin
              dat <= 1'b1;
              recovery_cnt <= 11'h0;
              health_o <= HEALTH_OK;
              state <= endat_slave_state_t_STATE_RECOVERY;
            end else begin
              dat <= crc_calc[_zz_dat];
            end
          end
        end
        default : begin
          recovery_cnt <= (recovery_cnt + 11'h001);
          if(when_endatslave_l257) begin
            dat <= 1'b0;
            state <= endat_slave_state_t_STATE_IDLE;
          end
        end
      endcase
      if(when_endatslave_l267) begin
        dat <= 1'b0;
        dat_oe <= 1'b1;
        health_o <= HEALTH_TIMEOUT;
        state <= endat_slave_state_t_STATE_IDLE;
      end
    end
  end


endmodule

module biss_slave (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  input  wire          enable_i,
  input  wire          GENERATOR_ERROR,
  output wire [31:0]   health_o,
  input  wire [31:0]   posn_i,
  input  wire          biss_sck_i,
  output wire          biss_dat_o,
  input  wire          clk_i
);
  localparam biss_slave_t_SM_DATA_STATE_SYNCH = 4'd0;
  localparam biss_slave_t_SM_DATA_STATE_ACK = 4'd1;
  localparam biss_slave_t_SM_DATA_STATE_START = 4'd2;
  localparam biss_slave_t_SM_DATA_STATE_ZERO = 4'd3;
  localparam biss_slave_t_SM_DATA_STATE_DATA = 4'd4;
  localparam biss_slave_t_SM_DATA_STATE_nEnW = 4'd5;
  localparam biss_slave_t_SM_DATA_STATE_CRC = 4'd6;
  localparam biss_slave_t_SM_DATA_STATE_STOP = 4'd7;
  localparam biss_slave_t_SM_DATA_STATE_TIMEOUT = 4'd8;

  wire                biss_crc_inst_reset_i;
  wire       [5:0]    biss_crc_inst_crc_o;
  wire       [7:0]    _zz_frame_bits;
  wire       [4:0]    _zz__zz_biss_dat;
  wire       [7:0]    _zz__zz_biss_dat_1;
  wire       [4:0]    _zz_biss_dat_1;
  wire       [7:0]    _zz_biss_dat_2;
  wire       [0:0]    _zz_biss_dat_3;
  wire       [7:0]    _zz_biss_dat_4;
  wire       [2:0]    _zz_biss_dat_5;
  wire       [7:0]    _zz_biss_dat_6;
  wire       [7:0]    c_nEnW_size;
  wire       [7:0]    c_CRC_size;
  wire       [11:0]   c_timeout;
  wire       [12:0]   c_MAX_TIMEOUT;
  wire       [1:0]    c_nEnW;
  reg        [3:0]    SM_DATA;
  reg                 data_enable;
  reg                 nEnW_enable;
  reg        [1:0]    nEnW_i;
  reg                 crc_reset;
  reg                 biss_dat;
  reg        [31:0]   posn_latched;
  reg        [7:0]    data_cnt;
  reg        [11:0]   timeout_cnt;
  reg        [12:0]   sck_timeout_cnt;
  reg        [31:0]   health_biss_slave;
  wire       [7:0]    frame_bits;
  reg                 biss_sck_i_regNext;
  wire                biss_sck_rising_edge;
  wire                when_bissslave_l68;
  wire                when_bissslave_l73;
  wire                when_bissslave_l71;
  reg                 calc_enable_i;
  wire                when_bissslave_l137;
  wire                when_bissslave_l95;
  wire                when_bissslave_l95_1;
  wire                when_bissslave_l95_2;
  wire                _zz_biss_dat;
  wire                when_bissslave_l186;
  wire                when_bissslave_l190;
  wire                when_bissslave_l196;
  wire                when_bissslave_l95_3;
  wire                when_bissslave_l209;
  wire                when_bissslave_l95_4;
  wire                when_bissslave_l221;
  wire                when_bissslave_l95_5;
  wire                when_bissslave_l95_6;
  wire                when_bissslave_l241;
  `ifndef SYNTHESIS
  reg [103:0] SM_DATA_string;
  `endif


  assign _zz_frame_bits = (BITS + c_nEnW_size);
  assign _zz__zz_biss_dat_1 = (data_cnt - 8'h09);
  assign _zz__zz_biss_dat = _zz__zz_biss_dat_1[4:0];
  assign _zz_biss_dat_2 = (data_cnt - 8'h08);
  assign _zz_biss_dat_1 = _zz_biss_dat_2[4:0];
  assign _zz_biss_dat_4 = (data_cnt - 8'h07);
  assign _zz_biss_dat_3 = _zz_biss_dat_4[0:0];
  assign _zz_biss_dat_6 = (data_cnt - 8'h01);
  assign _zz_biss_dat_5 = _zz_biss_dat_6[2:0];
  biss_crc biss_crc_inst (
    .reset_i   (biss_crc_inst_reset_i   ), //i
    .bitval_i  (biss_dat                ), //i
    .bitstrb_i (calc_enable_i           ), //i
    .crc_o     (biss_crc_inst_crc_o[5:0]), //o
    .clk_i     (clk_i                   )  //i
  );
  initial begin
    crc_reset = 1'b1;
    biss_dat = 1'b1;
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(SM_DATA)
      biss_slave_t_SM_DATA_STATE_SYNCH : SM_DATA_string = "STATE_SYNCH  ";
      biss_slave_t_SM_DATA_STATE_ACK : SM_DATA_string = "STATE_ACK    ";
      biss_slave_t_SM_DATA_STATE_START : SM_DATA_string = "STATE_START  ";
      biss_slave_t_SM_DATA_STATE_ZERO : SM_DATA_string = "STATE_ZERO   ";
      biss_slave_t_SM_DATA_STATE_DATA : SM_DATA_string = "STATE_DATA   ";
      biss_slave_t_SM_DATA_STATE_nEnW : SM_DATA_string = "STATE_nEnW   ";
      biss_slave_t_SM_DATA_STATE_CRC : SM_DATA_string = "STATE_CRC    ";
      biss_slave_t_SM_DATA_STATE_STOP : SM_DATA_string = "STATE_STOP   ";
      biss_slave_t_SM_DATA_STATE_TIMEOUT : SM_DATA_string = "STATE_TIMEOUT";
      default : SM_DATA_string = "?????????????";
    endcase
  end
  `endif

  assign c_nEnW_size = 8'h02;
  assign c_CRC_size = 8'h06;
  assign c_timeout = 12'h9c4;
  assign c_MAX_TIMEOUT = 13'h1388;
  assign c_nEnW = 2'b11;
  assign biss_dat_o = biss_dat;
  assign health_o = health_biss_slave;
  assign frame_bits = (_zz_frame_bits + c_CRC_size);
  assign biss_sck_rising_edge = (biss_sck_i && (! biss_sck_i_regNext));
  assign when_bissslave_l68 = (SM_DATA == biss_slave_t_SM_DATA_STATE_SYNCH);
  assign when_bissslave_l73 = (timeout_cnt != c_timeout);
  assign when_bissslave_l71 = (SM_DATA == biss_slave_t_SM_DATA_STATE_TIMEOUT);
  assign biss_crc_inst_reset_i = (reset_i || crc_reset);
  assign when_bissslave_l137 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l95 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l95_1 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l95_2 = (sck_timeout_cnt == 13'h0);
  assign _zz_biss_dat = posn_latched[_zz__zz_biss_dat];
  assign when_bissslave_l186 = ((ENCODING == 2'b00) || (ENCODING == 2'b10));
  assign when_bissslave_l190 = (data_cnt == frame_bits);
  assign when_bissslave_l196 = (data_cnt == 8'h09);
  assign when_bissslave_l95_3 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l209 = (data_cnt == 8'h07);
  assign when_bissslave_l95_4 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l221 = (data_cnt == 8'h01);
  assign when_bissslave_l95_5 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l95_6 = (sck_timeout_cnt == 13'h0);
  assign when_bissslave_l241 = (timeout_cnt == c_timeout);
  always @(posedge clk_i) begin
    if(reset_i) begin
      biss_dat <= 1'b1;
      crc_reset <= 1'b1;
    end else begin
      case(SM_DATA)
        biss_slave_t_SM_DATA_STATE_SYNCH : begin
          if(enable_i) begin
            if(biss_sck_rising_edge) begin
              crc_reset <= 1'b1;
              biss_dat <= 1'b1;
            end else begin
              if(when_bissslave_l137) begin
                biss_dat <= 1'b1;
                crc_reset <= 1'b1;
              end else begin
                biss_dat <= 1'b1;
              end
            end
          end else begin
            biss_dat <= 1'b1;
            crc_reset <= 1'b1;
          end
        end
        biss_slave_t_SM_DATA_STATE_ACK : begin
          if(biss_sck_rising_edge) begin
            crc_reset <= 1'b0;
            biss_dat <= 1'b0;
          end else begin
            if(when_bissslave_l95) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_START : begin
          if(biss_sck_rising_edge) begin
            biss_dat <= 1'b1;
          end else begin
            if(when_bissslave_l95_1) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_ZERO : begin
          if(biss_sck_rising_edge) begin
            biss_dat <= 1'b0;
          end else begin
            if(when_bissslave_l95_2) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_DATA : begin
          if(biss_sck_rising_edge) begin
            if(when_bissslave_l186) begin
              biss_dat <= _zz_biss_dat;
            end else begin
              if(when_bissslave_l190) begin
                biss_dat <= _zz_biss_dat;
              end else begin
                biss_dat <= (_zz_biss_dat ^ posn_latched[_zz_biss_dat_1]);
              end
            end
          end else begin
            if(when_bissslave_l95_3) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_nEnW : begin
          if(biss_sck_rising_edge) begin
            biss_dat <= nEnW_i[_zz_biss_dat_3];
          end else begin
            if(when_bissslave_l95_4) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_CRC : begin
          if(biss_sck_rising_edge) begin
            biss_dat <= biss_crc_inst_crc_o[_zz_biss_dat_5];
          end else begin
            if(when_bissslave_l95_5) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_STOP : begin
          if(biss_sck_rising_edge) begin
            biss_dat <= 1'b0;
          end else begin
            if(when_bissslave_l95_6) begin
              biss_dat <= 1'b1;
              crc_reset <= 1'b1;
            end
          end
        end
        default : begin
          biss_dat <= 1'b0;
          if(when_bissslave_l241) begin
            biss_dat <= 1'b1;
          end
        end
      endcase
    end
  end

  always @(posedge clk_i) begin
    nEnW_i <= {(! GENERATOR_ERROR),c_nEnW[0]};
    biss_sck_i_regNext <= biss_sck_i;
    if(when_bissslave_l68) begin
      timeout_cnt <= 12'h0;
    end else begin
      if(when_bissslave_l71) begin
        if(when_bissslave_l73) begin
          timeout_cnt <= (timeout_cnt + 12'h001);
        end
      end
    end
    calc_enable_i <= ((data_enable || nEnW_enable) && biss_sck_rising_edge);
    if(reset_i) begin
      data_enable <= 1'b0;
      nEnW_enable <= 1'b0;
      posn_latched <= posn_i;
      data_cnt <= frame_bits;
      SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
      sck_timeout_cnt <= c_MAX_TIMEOUT;
      health_biss_slave <= 32'h00000001;
    end else begin
      case(SM_DATA)
        biss_slave_t_SM_DATA_STATE_SYNCH : begin
          if(enable_i) begin
            if(biss_sck_rising_edge) begin
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_ACK;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h0;
            end else begin
              if(when_bissslave_l137) begin
                data_enable <= 1'b0;
                nEnW_enable <= 1'b0;
                data_cnt <= frame_bits;
                SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
              end else begin
                data_enable <= 1'b0;
                nEnW_enable <= 1'b0;
                sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
              end
            end
          end else begin
            data_enable <= 1'b0;
            nEnW_enable <= 1'b0;
            data_cnt <= frame_bits;
            SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
            sck_timeout_cnt <= c_MAX_TIMEOUT;
          end
        end
        biss_slave_t_SM_DATA_STATE_ACK : begin
          if(biss_sck_rising_edge) begin
            SM_DATA <= biss_slave_t_SM_DATA_STATE_START;
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_START : begin
          if(biss_sck_rising_edge) begin
            SM_DATA <= biss_slave_t_SM_DATA_STATE_ZERO;
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_1) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_ZERO : begin
          if(biss_sck_rising_edge) begin
            data_enable <= 1'b1;
            SM_DATA <= biss_slave_t_SM_DATA_STATE_DATA;
            posn_latched <= posn_i;
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_2) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_DATA : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt - 8'h01);
            if(when_bissslave_l196) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b1;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_nEnW;
            end
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_3) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_nEnW : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt - 8'h01);
            if(when_bissslave_l209) begin
              nEnW_enable <= 1'b0;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_CRC;
            end
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_4) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_CRC : begin
          if(biss_sck_rising_edge) begin
            data_cnt <= (data_cnt - 8'h01);
            if(when_bissslave_l221) begin
              SM_DATA <= biss_slave_t_SM_DATA_STATE_STOP;
            end
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_5) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        biss_slave_t_SM_DATA_STATE_STOP : begin
          if(biss_sck_rising_edge) begin
            SM_DATA <= biss_slave_t_SM_DATA_STATE_TIMEOUT;
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= 32'h0;
          end else begin
            if(when_bissslave_l95_6) begin
              data_enable <= 1'b0;
              nEnW_enable <= 1'b0;
              data_cnt <= frame_bits;
              SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= 32'h00000001;
            end else begin
              sck_timeout_cnt <= (sck_timeout_cnt - 13'h0001);
            end
          end
        end
        default : begin
          sck_timeout_cnt <= c_MAX_TIMEOUT;
          health_biss_slave <= 32'h0;
          if(when_bissslave_l241) begin
            SM_DATA <= biss_slave_t_SM_DATA_STATE_SYNCH;
          end
        end
      endcase
    end
  end


endmodule

module ssi_slave (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire [7:0]    BITS,
  input  wire [31:0]   posn_i,
  input  wire          ssi_sck_i,
  output wire          ssi_dat_o,
  input  wire          clk_i
);
  localparam ssi_slave_state_t_IDLE = 2'd0;
  localparam ssi_slave_state_t_SHIFTING = 2'd1;
  localparam ssi_slave_state_t_DATA_VALID = 2'd2;
  localparam ssi_slave_state_t_MONOTIME = 2'd3;

  wire                serial_link_detect_inst_link_up_o;
  wire       [4:0]    _zz_msb_bit;
  wire       [7:0]    _zz_msb_bit_1;
  wire       [7:0]    _zz_when_ssislave_l109;
  wire       [7:0]    _zz_when_ssislave_l109_1;
  reg        [1:0]    fsm_state;
  reg                 serial_clock;
  reg                 serial_clock_prev;
  wire                shift_clock;
  reg        [11:0]   mono_counter;
  reg        [31:0]   shift_reg;
  reg        [5:0]    shift_counter;
  wire                link_up;
  wire                ssi_active;
  reg                 data_prev;
  reg                 ssi_dat;
  wire                msb_bit;
  wire                when_ssislave_l72;
  wire                when_ssislave_l86;
  wire                when_ssislave_l98;
  wire                when_ssislave_l109;
  wire                when_ssislave_l119;
  `ifndef SYNTHESIS
  reg [79:0] fsm_state_string;
  `endif


  assign _zz_msb_bit_1 = (BITS - 8'h01);
  assign _zz_msb_bit = _zz_msb_bit_1[4:0];
  assign _zz_when_ssislave_l109 = {2'd0, shift_counter};
  assign _zz_when_ssislave_l109_1 = (BITS + 8'h01);
  serial_link_detect serial_link_detect_inst (
    .reset_i   (reset_i                          ), //i
    .clock_i   (serial_clock                     ), //i
    .active_i  (ssi_active                       ), //i
    .link_up_o (serial_link_detect_inst_link_up_o), //o
    .clk_i     (clk_i                            )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(fsm_state)
      ssi_slave_state_t_IDLE : fsm_state_string = "IDLE      ";
      ssi_slave_state_t_SHIFTING : fsm_state_string = "SHIFTING  ";
      ssi_slave_state_t_DATA_VALID : fsm_state_string = "DATA_VALID";
      ssi_slave_state_t_MONOTIME : fsm_state_string = "MONOTIME  ";
      default : fsm_state_string = "??????????";
    endcase
  end
  `endif

  assign ssi_dat_o = ssi_dat;
  assign shift_clock = (serial_clock && (! serial_clock_prev));
  assign ssi_active = (fsm_state == ssi_slave_state_t_SHIFTING);
  assign link_up = serial_link_detect_inst_link_up_o;
  assign msb_bit = shift_reg[_zz_msb_bit];
  assign when_ssislave_l72 = (reset_i || (! link_up));
  assign when_ssislave_l86 = (! ssi_sck_i);
  assign when_ssislave_l98 = ((ENCODING == 2'b00) || (ENCODING == 2'b10));
  assign when_ssislave_l109 = (_zz_when_ssislave_l109 == _zz_when_ssislave_l109_1);
  assign when_ssislave_l119 = (mono_counter == 12'h9c3);
  always @(posedge clk_i) begin
    serial_clock <= ssi_sck_i;
    serial_clock_prev <= serial_clock;
    if(when_ssislave_l72) begin
      fsm_state <= ssi_slave_state_t_IDLE;
      shift_counter <= 6'h0;
      mono_counter <= 12'h0;
      ssi_dat <= 1'b1;
      shift_reg <= 32'h0;
      data_prev <= 1'b0;
    end else begin
      case(fsm_state)
        ssi_slave_state_t_IDLE : begin
          shift_counter <= 6'h0;
          mono_counter <= 12'h0;
          ssi_dat <= 1'b1;
          if(when_ssislave_l86) begin
            fsm_state <= ssi_slave_state_t_SHIFTING;
            shift_reg <= posn_i;
            data_prev <= 1'b0;
          end
        end
        ssi_slave_state_t_SHIFTING : begin
          if(shift_clock) begin
            shift_reg <= {shift_reg[30 : 0],shift_reg[31]};
            shift_counter <= (shift_counter + 6'h01);
            if(when_ssislave_l98) begin
              ssi_dat <= msb_bit;
            end else begin
              ssi_dat <= (data_prev ^ msb_bit);
            end
            data_prev <= msb_bit;
          end
          if(when_ssislave_l109) begin
            fsm_state <= ssi_slave_state_t_MONOTIME;
          end
        end
        ssi_slave_state_t_MONOTIME : begin
          ssi_dat <= 1'b0;
          mono_counter <= (mono_counter + 12'h001);
          if(when_ssislave_l119) begin
            fsm_state <= ssi_slave_state_t_IDLE;
          end
        end
        default : begin
        end
      endcase
    end
  end


endmodule

module qenc (
  input  wire          reset_i,
  input  wire          enable_i,
  input  wire [31:0]   posn_i,
  input  wire [31:0]   QPERIOD,
  input  wire          QPERIOD_WSTB,
  output wire [31:0]   QSTATE,
  output wire          a_o,
  output wire          b_o,
  output wire          step_o,
  output wire          dir_o,
  input  wire          clk_i
);

  wire                prescalar_inst_pulse_o;
  wire                qencoder_core_a_o;
  wire                qencoder_core_b_o;
  wire       [1:0]    _zz_QSTATE;
  reg        [31:0]   posn_tracker;
  reg                 posn_tracking;
  reg                 qenc_dir;
  reg                 qenc_trans;
  reg                 enable;
  wire                enable_rise;
  wire       [31:0]   posn;
  wire                when_qenc_l63;
  wire                when_qenc_l59;
  wire                when_qenc_l77;

  assign _zz_QSTATE = {(enable && posn_tracking),(enable && (! posn_tracking))};
  prescaler_pos prescalar_inst (
    .reset_i (QPERIOD_WSTB          ), //i
    .PERIOD  (QPERIOD[31:0]         ), //i
    .pulse_o (prescalar_inst_pulse_o), //o
    .clk_i   (clk_i                 )  //i
  );
  qencoder qencoder_core (
    .reset_i      (reset_i          ), //i
    .quad_trans_i (qenc_trans       ), //i
    .quad_dir_i   (qenc_dir         ), //i
    .a_o          (qencoder_core_a_o), //o
    .b_o          (qencoder_core_b_o), //o
    .clk_i        (clk_i            )  //i
  );
  assign step_o = qenc_trans;
  assign dir_o = qenc_dir;
  assign enable_rise = (enable_i && (! enable));
  assign posn = posn_i;
  assign when_qenc_l63 = ($signed(posn_tracker) < $signed(posn));
  assign when_qenc_l59 = (enable && ($signed(posn_tracker) != $signed(posn)));
  assign when_qenc_l77 = ($signed(posn_tracker) < $signed(posn));
  assign a_o = qencoder_core_a_o;
  assign b_o = qencoder_core_b_o;
  assign QSTATE = {30'd0, _zz_QSTATE};
  always @(posedge clk_i) begin
    enable <= enable_i;
    if(reset_i) begin
      posn_tracker <= 32'h0;
      posn_tracking <= 1'b0;
      qenc_dir <= 1'b0;
      qenc_trans <= 1'b0;
    end else begin
      if(enable_rise) begin
        posn_tracker <= posn;
        posn_tracking <= 1'b0;
        qenc_trans <= 1'b0;
      end else begin
        if(when_qenc_l59) begin
          posn_tracking <= 1'b1;
          if(prescalar_inst_pulse_o) begin
            qenc_trans <= 1'b1;
            if(when_qenc_l63) begin
              posn_tracker <= ($signed(posn_tracker) + $signed(32'h00000001));
            end else begin
              posn_tracker <= ($signed(posn_tracker) - $signed(32'h00000001));
            end
          end else begin
            qenc_trans <= 1'b0;
          end
        end else begin
          posn_tracking <= 1'b0;
          qenc_trans <= 1'b0;
        end
      end
      if(when_qenc_l77) begin
        qenc_dir <= 1'b0;
      end else begin
        qenc_dir <= 1'b1;
      end
    end
  end


endmodule

//bitmux_5 replaced by bitmux

//delay_line_7 replaced by delay_line

module posmux (
  input  wire [31:0]   pos_bus_i_0,
  input  wire [31:0]   pos_bus_i_1,
  input  wire [31:0]   pos_bus_i_2,
  input  wire [31:0]   pos_bus_i_3,
  input  wire [31:0]   pos_bus_i_4,
  input  wire [31:0]   pos_bus_i_5,
  input  wire [31:0]   pos_bus_i_6,
  input  wire [31:0]   pos_bus_i_7,
  input  wire [31:0]   pos_bus_i_8,
  input  wire [31:0]   pos_bus_i_9,
  input  wire [31:0]   pos_bus_i_10,
  input  wire [31:0]   pos_bus_i_11,
  input  wire [31:0]   pos_bus_i_12,
  input  wire [31:0]   pos_bus_i_13,
  input  wire [31:0]   pos_bus_i_14,
  input  wire [31:0]   pos_bus_i_15,
  input  wire [31:0]   pos_bus_i_16,
  input  wire [31:0]   pos_bus_i_17,
  input  wire [31:0]   pos_bus_i_18,
  input  wire [31:0]   pos_bus_i_19,
  input  wire [31:0]   pos_bus_i_20,
  input  wire [31:0]   pos_bus_i_21,
  input  wire [31:0]   pos_bus_i_22,
  input  wire [31:0]   pos_bus_i_23,
  input  wire [31:0]   pos_bus_i_24,
  input  wire [31:0]   pos_bus_i_25,
  input  wire [31:0]   pos_bus_i_26,
  input  wire [31:0]   pos_bus_i_27,
  input  wire [31:0]   pos_bus_i_28,
  input  wire [31:0]   pos_bus_i_29,
  input  wire [31:0]   pos_bus_i_30,
  input  wire [31:0]   pos_bus_i_31,
  output wire [31:0]   posn_o,
  input  wire [31:0]   posmux_sel_i,
  input  wire          clk_i
);

  reg        [31:0]   _zz_posn;
  wire       [4:0]    _zz_posn_1;
  reg        [31:0]   posn;

  assign _zz_posn_1 = posmux_sel_i[4 : 0];
  initial begin
    posn = 32'h0;
  end

  always @(*) begin
    case(_zz_posn_1)
      5'b00000 : _zz_posn = pos_bus_i_0;
      5'b00001 : _zz_posn = pos_bus_i_1;
      5'b00010 : _zz_posn = pos_bus_i_2;
      5'b00011 : _zz_posn = pos_bus_i_3;
      5'b00100 : _zz_posn = pos_bus_i_4;
      5'b00101 : _zz_posn = pos_bus_i_5;
      5'b00110 : _zz_posn = pos_bus_i_6;
      5'b00111 : _zz_posn = pos_bus_i_7;
      5'b01000 : _zz_posn = pos_bus_i_8;
      5'b01001 : _zz_posn = pos_bus_i_9;
      5'b01010 : _zz_posn = pos_bus_i_10;
      5'b01011 : _zz_posn = pos_bus_i_11;
      5'b01100 : _zz_posn = pos_bus_i_12;
      5'b01101 : _zz_posn = pos_bus_i_13;
      5'b01110 : _zz_posn = pos_bus_i_14;
      5'b01111 : _zz_posn = pos_bus_i_15;
      5'b10000 : _zz_posn = pos_bus_i_16;
      5'b10001 : _zz_posn = pos_bus_i_17;
      5'b10010 : _zz_posn = pos_bus_i_18;
      5'b10011 : _zz_posn = pos_bus_i_19;
      5'b10100 : _zz_posn = pos_bus_i_20;
      5'b10101 : _zz_posn = pos_bus_i_21;
      5'b10110 : _zz_posn = pos_bus_i_22;
      5'b10111 : _zz_posn = pos_bus_i_23;
      5'b11000 : _zz_posn = pos_bus_i_24;
      5'b11001 : _zz_posn = pos_bus_i_25;
      5'b11010 : _zz_posn = pos_bus_i_26;
      5'b11011 : _zz_posn = pos_bus_i_27;
      5'b11100 : _zz_posn = pos_bus_i_28;
      5'b11101 : _zz_posn = pos_bus_i_29;
      5'b11110 : _zz_posn = pos_bus_i_30;
      default : _zz_posn = pos_bus_i_31;
    endcase
  end

  assign posn_o = posn;
  always @(posedge clk_i) begin
    posn <= (posmux_sel_i[5] ? 32'h0 : _zz_posn);
  end


endmodule

//bitmux_4 replaced by bitmux

//bitmux_3 replaced by bitmux

//bitmux_2 replaced by bitmux

//bitmux_1 replaced by bitmux

module bitmux (
  input  wire [127:0]  bit_bus_i,
  output wire          bit_o,
  input  wire [31:0]   bitmux_sel_i,
  input  wire [31:0]   bit_dly_i,
  input  wire          clk_i
);

  wire       [4:0]    delay_line_inst_delay_i;
  wire       [0:0]    delay_line_inst_data_o;
  wire       [0:0]    bit_in;

  delay_line delay_line_inst (
    .data_i  (bit_in                      ), //i
    .data_o  (delay_line_inst_data_o      ), //o
    .delay_i (delay_line_inst_delay_i[4:0]), //i
    .clk_i   (clk_i                       )  //i
  );
  assign bit_in = (bitmux_sel_i[7] ? bitmux_sel_i[0] : bit_bus_i[bitmux_sel_i[6 : 0]]);
  assign delay_line_inst_delay_i = bit_dly_i[4 : 0];
  assign bit_o = delay_line_inst_data_o[0];

endmodule

//delay_line_5 replaced by delay_line

//endat_crc_11 replaced by endat_crc

//endat_crc_10 replaced by endat_crc

//prescaler_19 replaced by prescaler

//biss_crc_11 replaced by biss_crc

//shifter_in_31 replaced by shifter_in_4

//shifter_in_30 replaced by shifter_in_3

//shifter_in_29 replaced by shifter_in

//serial_link_detect_11 replaced by serial_link_detect

//shifter_in_28 replaced by shifter_in_4

//shifter_in_27 replaced by shifter_in_3

//shifter_in_26 replaced by shifter_in

//biss_crc_10 replaced by biss_crc

//biss_clock_gen_3 replaced by biss_clock_gen

//prescaler_18 replaced by prescaler

//shifter_in_25 replaced by shifter_in

//serial_link_detect_10 replaced by serial_link_detect

//shifter_in_24 replaced by shifter_in

//ssi_clock_gen_3 replaced by ssi_clock_gen

//prescaler_16 replaced by prescaler

//qdecoder_3 replaced by qdecoder

//endat_crc_9 replaced by endat_crc

//biss_crc_9 replaced by biss_crc

//serial_link_detect_9 replaced by serial_link_detect

//qencoder_3 replaced by qencoder

//prescaler_pos_3 replaced by prescaler_pos

//delay_line_30 replaced by delay_line

//delay_line_28 replaced by delay_line

//delay_line_27 replaced by delay_line

//delay_line_26 replaced by delay_line

//delay_line_25 replaced by delay_line

//delay_line_24 replaced by delay_line

//endat_crc_8 replaced by endat_crc

//endat_crc_7 replaced by endat_crc

//prescaler_14 replaced by prescaler

//biss_crc_8 replaced by biss_crc

//shifter_in_23 replaced by shifter_in_4

//shifter_in_22 replaced by shifter_in_3

//shifter_in_21 replaced by shifter_in

//serial_link_detect_8 replaced by serial_link_detect

//shifter_in_20 replaced by shifter_in_4

//shifter_in_19 replaced by shifter_in_3

//shifter_in_18 replaced by shifter_in

//biss_crc_7 replaced by biss_crc

//biss_clock_gen_2 replaced by biss_clock_gen

//prescaler_13 replaced by prescaler

//shifter_in_17 replaced by shifter_in

//serial_link_detect_7 replaced by serial_link_detect

//shifter_in_16 replaced by shifter_in

//ssi_clock_gen_2 replaced by ssi_clock_gen

//prescaler_11 replaced by prescaler

//qdecoder_2 replaced by qdecoder

//endat_crc_6 replaced by endat_crc

//biss_crc_6 replaced by biss_crc

//serial_link_detect_6 replaced by serial_link_detect

//qencoder_2 replaced by qencoder

//prescaler_pos_2 replaced by prescaler_pos

//delay_line_22 replaced by delay_line

//delay_line_20 replaced by delay_line

//delay_line_19 replaced by delay_line

//delay_line_18 replaced by delay_line

//delay_line_17 replaced by delay_line

//delay_line_16 replaced by delay_line

//endat_crc_5 replaced by endat_crc

//endat_crc_4 replaced by endat_crc

//prescaler_9 replaced by prescaler

//biss_crc_5 replaced by biss_crc

//shifter_in_15 replaced by shifter_in_4

//shifter_in_14 replaced by shifter_in_3

//shifter_in_13 replaced by shifter_in

//serial_link_detect_5 replaced by serial_link_detect

//shifter_in_12 replaced by shifter_in_4

//shifter_in_11 replaced by shifter_in_3

//shifter_in_10 replaced by shifter_in

//biss_crc_4 replaced by biss_crc

//biss_clock_gen_1 replaced by biss_clock_gen

//prescaler_8 replaced by prescaler

//shifter_in_9 replaced by shifter_in

//serial_link_detect_4 replaced by serial_link_detect

//shifter_in_8 replaced by shifter_in

//ssi_clock_gen_1 replaced by ssi_clock_gen

//prescaler_6 replaced by prescaler

//qdecoder_1 replaced by qdecoder

//endat_crc_3 replaced by endat_crc

//biss_crc_3 replaced by biss_crc

//serial_link_detect_3 replaced by serial_link_detect

//qencoder_1 replaced by qencoder

//prescaler_pos_1 replaced by prescaler_pos

//delay_line_14 replaced by delay_line

//delay_line_12 replaced by delay_line

//delay_line_11 replaced by delay_line

//delay_line_10 replaced by delay_line

//delay_line_9 replaced by delay_line

//delay_line_8 replaced by delay_line

//endat_crc_2 replaced by endat_crc

//endat_crc_1 replaced by endat_crc

//prescaler_4 replaced by prescaler

//biss_crc_2 replaced by biss_crc

//shifter_in_7 replaced by shifter_in_4

//shifter_in_6 replaced by shifter_in_3

//shifter_in_5 replaced by shifter_in

//serial_link_detect_2 replaced by serial_link_detect

module shifter_in_4 (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire          enable_i,
  input  wire          clock_i,
  input  wire          data_i,
  output wire [5:0]    data_o,
  output wire          data_valid_o,
  input  wire          clk_i
);

  reg        [5:0]    smpl_hold;
  reg                 valid_prev;
  reg        [5:0]    data;
  reg                 data_valid;
  wire                valid_fall;
  wire                when_shifterin_l48;

  assign valid_fall = ((! enable_i) && valid_prev);
  assign when_shifterin_l48 = ((ENCODING == 2'b00) || (ENCODING == 2'b10));
  assign data_o = data;
  assign data_valid_o = data_valid;
  always @(posedge clk_i) begin
    if(reset_i) begin
      smpl_hold <= 6'h0;
      data <= 6'h0;
      data_valid <= 1'b0;
    end else begin
      valid_prev <= enable_i;
      data_valid <= 1'b0;
      if(valid_fall) begin
        data <= smpl_hold;
        data_valid <= 1'b1;
        smpl_hold <= 6'h0;
      end else begin
        if(enable_i) begin
          if(clock_i) begin
            if(when_shifterin_l48) begin
              smpl_hold <= {smpl_hold[4 : 0],data_i};
            end else begin
              smpl_hold <= {smpl_hold[4 : 0],(data_i ^ smpl_hold[0])};
            end
          end
        end
      end
    end
  end


endmodule

module shifter_in_3 (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire          enable_i,
  input  wire          clock_i,
  input  wire          data_i,
  output wire [1:0]    data_o,
  output wire          data_valid_o,
  input  wire          clk_i
);

  reg        [1:0]    smpl_hold;
  reg                 valid_prev;
  reg        [1:0]    data;
  reg                 data_valid;
  wire                valid_fall;
  wire                when_shifterin_l48;

  assign valid_fall = ((! enable_i) && valid_prev);
  assign when_shifterin_l48 = ((ENCODING == 2'b00) || (ENCODING == 2'b10));
  assign data_o = data;
  assign data_valid_o = data_valid;
  always @(posedge clk_i) begin
    if(reset_i) begin
      smpl_hold <= 2'b00;
      data <= 2'b00;
      data_valid <= 1'b0;
    end else begin
      valid_prev <= enable_i;
      data_valid <= 1'b0;
      if(valid_fall) begin
        data <= smpl_hold;
        data_valid <= 1'b1;
        smpl_hold <= 2'b00;
      end else begin
        if(enable_i) begin
          if(clock_i) begin
            if(when_shifterin_l48) begin
              smpl_hold <= {smpl_hold[0 : 0],data_i};
            end else begin
              smpl_hold <= {smpl_hold[0 : 0],(data_i ^ smpl_hold[0])};
            end
          end
        end
      end
    end
  end


endmodule

//shifter_in_2 replaced by shifter_in

//biss_crc_1 replaced by biss_crc

module biss_clock_gen (
  input  wire          reset_i,
  input  wire [7:0]    N,
  input  wire [31:0]   CLK_PERIOD,
  input  wire          start_i,
  input  wire          enable_cnt_i,
  output wire          clock_pulse_o,
  output wire          active_o,
  output wire          busy_o,
  input  wire          clk_i
);
  localparam ssi_clock_gen_fsm_state_t_WAIT_START = 2'd0;
  localparam ssi_clock_gen_fsm_state_t_SYNC_TO_CLK = 2'd1;
  localparam ssi_clock_gen_fsm_state_t_GEN_MCLK = 2'd2;
  localparam ssi_clock_gen_fsm_state_t_DEADTIME = 2'd3;

  wire       [31:0]   fsm_serial_clk_presc_PERIOD;
  wire                fsm_serial_clk_presc_pulse_o;
  reg        [1:0]    fsm_fsm_state;
  reg                 fsm_serial_clk;
  reg        [7:0]    fsm_clock_counter;
  reg        [11:0]   fsm_dead_counter;
  reg                 fsm_active;
  wire                when_ssiclockgen_l69;
  wire                when_ssiclockgen_l71;
  wire                when_ssiclockgen_l80;
  wire                fsm_busy;
  `ifndef SYNTHESIS
  reg [87:0] fsm_fsm_state_string;
  `endif


  prescaler fsm_serial_clk_presc (
    .reset_i (reset_i                          ), //i
    .PERIOD  (fsm_serial_clk_presc_PERIOD[31:0]), //i
    .pulse_o (fsm_serial_clk_presc_pulse_o     ), //o
    .clk_i   (clk_i                            )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(fsm_fsm_state)
      ssi_clock_gen_fsm_state_t_WAIT_START : fsm_fsm_state_string = "WAIT_START ";
      ssi_clock_gen_fsm_state_t_SYNC_TO_CLK : fsm_fsm_state_string = "SYNC_TO_CLK";
      ssi_clock_gen_fsm_state_t_GEN_MCLK : fsm_fsm_state_string = "GEN_MCLK   ";
      ssi_clock_gen_fsm_state_t_DEADTIME : fsm_fsm_state_string = "DEADTIME   ";
      default : fsm_fsm_state_string = "???????????";
    endcase
  end
  `endif

  assign fsm_serial_clk_presc_PERIOD = {1'b0,CLK_PERIOD[31 : 1]};
  assign when_ssiclockgen_l69 = (fsm_serial_clk_presc_pulse_o && (! fsm_serial_clk));
  assign when_ssiclockgen_l71 = (fsm_clock_counter == N);
  assign when_ssiclockgen_l80 = (fsm_dead_counter == 12'h9c3);
  assign fsm_busy = (! (fsm_fsm_state == ssi_clock_gen_fsm_state_t_WAIT_START));
  assign clock_pulse_o = fsm_serial_clk;
  assign active_o = fsm_active;
  assign busy_o = fsm_busy;
  always @(posedge clk_i) begin
    if(reset_i) begin
      fsm_serial_clk <= 1'b1;
      fsm_clock_counter <= 8'h0;
      fsm_dead_counter <= 12'h0;
      fsm_active <= 1'b0;
      fsm_fsm_state <= ssi_clock_gen_fsm_state_t_WAIT_START;
    end else begin
      case(fsm_fsm_state)
        ssi_clock_gen_fsm_state_t_WAIT_START : begin
          fsm_serial_clk <= 1'b1;
          fsm_clock_counter <= 8'h0;
          fsm_dead_counter <= 12'h0;
          if(start_i) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_SYNC_TO_CLK;
          end
        end
        ssi_clock_gen_fsm_state_t_SYNC_TO_CLK : begin
          if(fsm_serial_clk_presc_pulse_o) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_GEN_MCLK;
            fsm_serial_clk <= 1'b0;
          end
        end
        ssi_clock_gen_fsm_state_t_GEN_MCLK : begin
          if(fsm_serial_clk_presc_pulse_o) begin
            fsm_active <= 1'b1;
            fsm_serial_clk <= (! fsm_serial_clk);
          end
          if(when_ssiclockgen_l69) begin
            if(enable_cnt_i) begin
              fsm_clock_counter <= (fsm_clock_counter + 8'h01);
            end
            if(when_ssiclockgen_l71) begin
              fsm_fsm_state <= ssi_clock_gen_fsm_state_t_DEADTIME;
              fsm_active <= 1'b0;
            end
          end
        end
        default : begin
          fsm_dead_counter <= (fsm_dead_counter + 12'h001);
          if(when_ssiclockgen_l80) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_WAIT_START;
          end
        end
      endcase
    end
  end


endmodule

//prescaler_3 replaced by prescaler

//shifter_in_1 replaced by shifter_in

//serial_link_detect_1 replaced by serial_link_detect

module shifter_in (
  input  wire          reset_i,
  input  wire [1:0]    ENCODING,
  input  wire          enable_i,
  input  wire          clock_i,
  input  wire          data_i,
  output wire [31:0]   data_o,
  output wire          data_valid_o,
  input  wire          clk_i
);

  reg        [31:0]   smpl_hold;
  reg                 valid_prev;
  reg        [31:0]   data;
  reg                 data_valid;
  wire                valid_fall;
  wire                when_shifterin_l48;

  assign valid_fall = ((! enable_i) && valid_prev);
  assign when_shifterin_l48 = ((ENCODING == 2'b00) || (ENCODING == 2'b10));
  assign data_o = data;
  assign data_valid_o = data_valid;
  always @(posedge clk_i) begin
    if(reset_i) begin
      smpl_hold <= 32'h0;
      data <= 32'h0;
      data_valid <= 1'b0;
    end else begin
      valid_prev <= enable_i;
      data_valid <= 1'b0;
      if(valid_fall) begin
        data <= smpl_hold;
        data_valid <= 1'b1;
        smpl_hold <= 32'h0;
      end else begin
        if(enable_i) begin
          if(clock_i) begin
            if(when_shifterin_l48) begin
              smpl_hold <= {smpl_hold[30 : 0],data_i};
            end else begin
              smpl_hold <= {smpl_hold[30 : 0],(data_i ^ smpl_hold[0])};
            end
          end
        end
      end
    end
  end


endmodule

module ssi_clock_gen (
  input  wire          reset_i,
  input  wire [7:0]    N,
  input  wire [31:0]   CLK_PERIOD,
  input  wire          start_i,
  output wire          clock_pulse_o,
  output wire          active_o,
  output wire          busy_o,
  input  wire          clk_i
);
  localparam ssi_clock_gen_fsm_state_t_WAIT_START = 2'd0;
  localparam ssi_clock_gen_fsm_state_t_SYNC_TO_CLK = 2'd1;
  localparam ssi_clock_gen_fsm_state_t_GEN_MCLK = 2'd2;
  localparam ssi_clock_gen_fsm_state_t_DEADTIME = 2'd3;

  wire       [31:0]   fsm_serial_clk_presc_PERIOD;
  wire                fsm_serial_clk_presc_pulse_o;
  wire                when_ssiclockgen_l70;
  reg        [1:0]    fsm_fsm_state;
  reg                 fsm_serial_clk;
  reg        [7:0]    fsm_clock_counter;
  reg        [10:0]   fsm_dead_counter;
  reg                 fsm_active;
  wire                when_ssiclockgen_l69;
  wire                when_ssiclockgen_l71;
  wire                when_ssiclockgen_l80;
  wire                fsm_busy;
  `ifndef SYNTHESIS
  reg [87:0] fsm_fsm_state_string;
  `endif


  prescaler fsm_serial_clk_presc (
    .reset_i (reset_i                          ), //i
    .PERIOD  (fsm_serial_clk_presc_PERIOD[31:0]), //i
    .pulse_o (fsm_serial_clk_presc_pulse_o     ), //o
    .clk_i   (clk_i                            )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(fsm_fsm_state)
      ssi_clock_gen_fsm_state_t_WAIT_START : fsm_fsm_state_string = "WAIT_START ";
      ssi_clock_gen_fsm_state_t_SYNC_TO_CLK : fsm_fsm_state_string = "SYNC_TO_CLK";
      ssi_clock_gen_fsm_state_t_GEN_MCLK : fsm_fsm_state_string = "GEN_MCLK   ";
      ssi_clock_gen_fsm_state_t_DEADTIME : fsm_fsm_state_string = "DEADTIME   ";
      default : fsm_fsm_state_string = "???????????";
    endcase
  end
  `endif

  assign when_ssiclockgen_l70 = 1'b1;
  assign fsm_serial_clk_presc_PERIOD = {1'b0,CLK_PERIOD[31 : 1]};
  assign when_ssiclockgen_l69 = (fsm_serial_clk_presc_pulse_o && (! fsm_serial_clk));
  assign when_ssiclockgen_l71 = (fsm_clock_counter == N);
  assign when_ssiclockgen_l80 = (fsm_dead_counter == 11'h4e1);
  assign fsm_busy = (! (fsm_fsm_state == ssi_clock_gen_fsm_state_t_WAIT_START));
  assign clock_pulse_o = fsm_serial_clk;
  assign active_o = fsm_active;
  assign busy_o = fsm_busy;
  always @(posedge clk_i) begin
    if(reset_i) begin
      fsm_serial_clk <= 1'b1;
      fsm_clock_counter <= 8'h0;
      fsm_dead_counter <= 11'h0;
      fsm_active <= 1'b0;
      fsm_fsm_state <= ssi_clock_gen_fsm_state_t_WAIT_START;
    end else begin
      case(fsm_fsm_state)
        ssi_clock_gen_fsm_state_t_WAIT_START : begin
          fsm_serial_clk <= 1'b1;
          fsm_clock_counter <= 8'h0;
          fsm_dead_counter <= 11'h0;
          if(start_i) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_SYNC_TO_CLK;
          end
        end
        ssi_clock_gen_fsm_state_t_SYNC_TO_CLK : begin
          if(fsm_serial_clk_presc_pulse_o) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_GEN_MCLK;
            fsm_serial_clk <= 1'b0;
          end
        end
        ssi_clock_gen_fsm_state_t_GEN_MCLK : begin
          if(fsm_serial_clk_presc_pulse_o) begin
            fsm_active <= 1'b1;
            fsm_serial_clk <= (! fsm_serial_clk);
          end
          if(when_ssiclockgen_l69) begin
            if(when_ssiclockgen_l70) begin
              fsm_clock_counter <= (fsm_clock_counter + 8'h01);
            end
            if(when_ssiclockgen_l71) begin
              fsm_fsm_state <= ssi_clock_gen_fsm_state_t_DEADTIME;
              fsm_active <= 1'b0;
            end
          end
        end
        default : begin
          fsm_dead_counter <= (fsm_dead_counter + 11'h001);
          if(when_ssiclockgen_l80) begin
            fsm_fsm_state <= ssi_clock_gen_fsm_state_t_WAIT_START;
          end
        end
      endcase
    end
  end


endmodule

//prescaler_1 replaced by prescaler

module qdecoder (
  input  wire          reset,
  input  wire          a_i,
  input  wire          b_i,
  output wire          quad_reset_o,
  output wire          quad_trans_o,
  output wire          quad_dir_o,
  input  wire          clk_i
);

  reg        [1:0]    quad_st_new;
  reg        [1:0]    quad_st_old;
  reg                 quad_trans;
  reg                 quad_dir;
  wire       [1:0]    ba;

  assign quad_reset_o = 1'b0;
  assign ba = {b_i,a_i};
  assign quad_trans_o = quad_trans;
  assign quad_dir_o = quad_dir;
  always @(posedge clk_i) begin
    if(reset) begin
      quad_st_old <= ba;
      quad_st_new <= ba;
      quad_trans <= 1'b0;
      quad_dir <= 1'b0;
    end else begin
      quad_st_new <= ba;
      quad_st_old <= quad_st_new;
      case(quad_st_new)
        2'b00 : begin
          case(quad_st_old)
            2'b00 : begin
              quad_trans <= 1'b0;
            end
            2'b10 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b0;
            end
            2'b01 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b1;
            end
            default : begin
              quad_trans <= 1'b0;
            end
          endcase
        end
        2'b01 : begin
          case(quad_st_old)
            2'b01 : begin
              quad_trans <= 1'b0;
            end
            2'b00 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b0;
            end
            2'b11 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b1;
            end
            default : begin
              quad_trans <= 1'b0;
            end
          endcase
        end
        2'b11 : begin
          case(quad_st_old)
            2'b11 : begin
              quad_trans <= 1'b0;
            end
            2'b01 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b0;
            end
            2'b10 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b1;
            end
            default : begin
              quad_trans <= 1'b0;
            end
          endcase
        end
        default : begin
          case(quad_st_old)
            2'b10 : begin
              quad_trans <= 1'b0;
            end
            2'b11 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b0;
            end
            2'b00 : begin
              quad_trans <= 1'b1;
              quad_dir <= 1'b1;
            end
            default : begin
              quad_trans <= 1'b0;
            end
          endcase
        end
      endcase
      if(quad_trans) begin
        quad_trans <= 1'b0;
      end
      if(quad_dir) begin
        quad_dir <= 1'b0;
      end
    end
  end


endmodule

module endat_crc (
  input  wire          reset_i,
  input  wire          bitval_i,
  input  wire          bitstrb_i,
  output wire [4:0]    crc_o,
  input  wire          clk_i
);

  wire       [4:0]    c_POLY;
  reg        [4:0]    crc;
  wire                inv;

  assign c_POLY = 5'h0b;
  assign inv = (bitval_i ^ crc[4]);
  assign crc_o = (~ crc);
  always @(posedge clk_i) begin
    if(reset_i) begin
      crc <= 5'h1f;
    end else begin
      if(bitstrb_i) begin
        crc <= ({crc[3 : 0],1'b0} ^ (c_POLY & {5{inv}}));
      end
    end
  end


endmodule

module biss_crc (
  input  wire          reset_i,
  input  wire          bitval_i,
  input  wire          bitstrb_i,
  output wire [5:0]    crc_o,
  input  wire          clk_i
);

  reg        [5:0]    crc;
  wire                inv;

  assign inv = (bitval_i ^ crc[5]);
  assign crc_o = (~ crc);
  always @(posedge clk_i) begin
    if(reset_i) begin
      crc <= 6'h0;
    end else begin
      if(bitstrb_i) begin
        crc <= {{crc[4 : 1],(crc[0] ^ inv)},inv};
      end
    end
  end


endmodule

module serial_link_detect (
  input  wire          reset_i,
  input  wire          clock_i,
  input  wire          active_i,
  output wire          link_up_o,
  input  wire          clk_i
);

  reg        [9:0]    sync_counter;
  reg                 clock_prev;
  reg                 link_up;
  wire                clock_rise;
  wire                when_seriallinkdetect_l35;
  wire                when_seriallinkdetect_l43;
  wire                when_seriallinkdetect_l56;

  assign link_up_o = link_up;
  assign clock_rise = (clock_i && (! clock_prev));
  assign when_seriallinkdetect_l35 = (! link_up);
  assign when_seriallinkdetect_l43 = (sync_counter == 10'h270);
  assign when_seriallinkdetect_l56 = (sync_counter == 10'h270);
  always @(posedge clk_i) begin
    if(reset_i) begin
      link_up <= 1'b0;
      sync_counter <= 10'h0;
      clock_prev <= 1'b0;
    end else begin
      clock_prev <= clock_i;
      if(when_seriallinkdetect_l35) begin
        if(clock_i) begin
          sync_counter <= (sync_counter + 10'h001);
        end else begin
          sync_counter <= 10'h0;
        end
        if(when_seriallinkdetect_l43) begin
          link_up <= 1'b1;
          sync_counter <= 10'h0;
        end
      end else begin
        if(active_i) begin
          if(clock_rise) begin
            sync_counter <= 10'h0;
          end else begin
            sync_counter <= (sync_counter + 10'h001);
          end
          if(when_seriallinkdetect_l56) begin
            link_up <= 1'b0;
            sync_counter <= 10'h0;
          end
        end else begin
          sync_counter <= 10'h0;
        end
      end
    end
  end


endmodule

module qencoder (
  input  wire          reset_i,
  input  wire          quad_trans_i,
  input  wire          quad_dir_i,
  output wire          a_o,
  output wire          b_o,
  input  wire          clk_i
);

  reg        [1:0]    quad_st;

  initial begin
    quad_st = 2'b00;
  end

  assign a_o = quad_st[0];
  assign b_o = quad_st[1];
  always @(posedge clk_i) begin
    if(reset_i) begin
      quad_st <= 2'b00;
    end else begin
      if(quad_trans_i) begin
        case(quad_st)
          2'b00 : begin
            quad_st <= (quad_dir_i ? 2'b10 : 2'b01);
          end
          2'b01 : begin
            quad_st <= (quad_dir_i ? 2'b00 : 2'b11);
          end
          2'b11 : begin
            quad_st <= (quad_dir_i ? 2'b01 : 2'b10);
          end
          default : begin
            quad_st <= (quad_dir_i ? 2'b11 : 2'b00);
          end
        endcase
      end
    end
  end


endmodule

module prescaler_pos (
  input  wire          reset_i,
  input  wire [31:0]   PERIOD,
  output wire          pulse_o,
  input  wire          clk_i
);

  wire       [31:0]   _zz_period_rollover;
  wire       [31:0]   c_zeros;
  reg        [31:0]   clk_cnt;
  wire       [31:0]   period_rollover;
  wire                when_prescalerpos_l29;

  assign _zz_period_rollover = (PERIOD - 32'h00000001);
  initial begin
    clk_cnt = 32'h0;
  end

  assign c_zeros = 32'h0;
  assign period_rollover = ((PERIOD < 32'h00000001) ? c_zeros : _zz_period_rollover);
  assign pulse_o = (clk_cnt == period_rollover);
  assign when_prescalerpos_l29 = (clk_cnt == period_rollover);
  always @(posedge clk_i) begin
    if(reset_i) begin
      clk_cnt <= 32'h0;
    end else begin
      if(when_prescalerpos_l29) begin
        clk_cnt <= 32'h0;
      end else begin
        clk_cnt <= (clk_cnt + 32'h00000001);
      end
    end
  end


endmodule

//delay_line_6 replaced by delay_line

//delay_line_4 replaced by delay_line

//delay_line_3 replaced by delay_line

//delay_line_2 replaced by delay_line

//delay_line_1 replaced by delay_line

module delay_line (
  input  wire [0:0]    data_i,
  output wire [0:0]    data_o,
  input  wire [4:0]    delay_i,
  input  wire          clk_i
);

  reg        [0:0]    _zz_noReset_data;
  wire       [4:0]    _zz_noReset_data_1;
  reg        [0:0]    noReset_taps_line_0;
  reg        [0:0]    noReset_taps_line_1;
  reg        [0:0]    noReset_taps_line_2;
  reg        [0:0]    noReset_taps_line_3;
  reg        [0:0]    noReset_taps_line_4;
  reg        [0:0]    noReset_taps_line_5;
  reg        [0:0]    noReset_taps_line_6;
  reg        [0:0]    noReset_taps_line_7;
  reg        [0:0]    noReset_taps_line_8;
  reg        [0:0]    noReset_taps_line_9;
  reg        [0:0]    noReset_taps_line_10;
  reg        [0:0]    noReset_taps_line_11;
  reg        [0:0]    noReset_taps_line_12;
  reg        [0:0]    noReset_taps_line_13;
  reg        [0:0]    noReset_taps_line_14;
  reg        [0:0]    noReset_taps_line_15;
  reg        [0:0]    noReset_taps_line_16;
  reg        [0:0]    noReset_taps_line_17;
  reg        [0:0]    noReset_taps_line_18;
  reg        [0:0]    noReset_taps_line_19;
  reg        [0:0]    noReset_taps_line_20;
  reg        [0:0]    noReset_taps_line_21;
  reg        [0:0]    noReset_taps_line_22;
  reg        [0:0]    noReset_taps_line_23;
  reg        [0:0]    noReset_taps_line_24;
  reg        [0:0]    noReset_taps_line_25;
  reg        [0:0]    noReset_taps_line_26;
  reg        [0:0]    noReset_taps_line_27;
  reg        [0:0]    noReset_taps_line_28;
  reg        [0:0]    noReset_taps_line_29;
  reg        [0:0]    noReset_taps_line_30;
  reg        [0:0]    noReset_taps_line_31;
  reg        [0:0]    noReset_data;

  assign _zz_noReset_data_1 = delay_i;
  initial begin
    noReset_taps_line_0 = 1'b0;
    noReset_taps_line_1 = 1'b0;
    noReset_taps_line_2 = 1'b0;
    noReset_taps_line_3 = 1'b0;
    noReset_taps_line_4 = 1'b0;
    noReset_taps_line_5 = 1'b0;
    noReset_taps_line_6 = 1'b0;
    noReset_taps_line_7 = 1'b0;
    noReset_taps_line_8 = 1'b0;
    noReset_taps_line_9 = 1'b0;
    noReset_taps_line_10 = 1'b0;
    noReset_taps_line_11 = 1'b0;
    noReset_taps_line_12 = 1'b0;
    noReset_taps_line_13 = 1'b0;
    noReset_taps_line_14 = 1'b0;
    noReset_taps_line_15 = 1'b0;
    noReset_taps_line_16 = 1'b0;
    noReset_taps_line_17 = 1'b0;
    noReset_taps_line_18 = 1'b0;
    noReset_taps_line_19 = 1'b0;
    noReset_taps_line_20 = 1'b0;
    noReset_taps_line_21 = 1'b0;
    noReset_taps_line_22 = 1'b0;
    noReset_taps_line_23 = 1'b0;
    noReset_taps_line_24 = 1'b0;
    noReset_taps_line_25 = 1'b0;
    noReset_taps_line_26 = 1'b0;
    noReset_taps_line_27 = 1'b0;
    noReset_taps_line_28 = 1'b0;
    noReset_taps_line_29 = 1'b0;
    noReset_taps_line_30 = 1'b0;
    noReset_taps_line_31 = 1'b0;
  end

  always @(*) begin
    case(_zz_noReset_data_1)
      5'b00000 : _zz_noReset_data = noReset_taps_line_0;
      5'b00001 : _zz_noReset_data = noReset_taps_line_1;
      5'b00010 : _zz_noReset_data = noReset_taps_line_2;
      5'b00011 : _zz_noReset_data = noReset_taps_line_3;
      5'b00100 : _zz_noReset_data = noReset_taps_line_4;
      5'b00101 : _zz_noReset_data = noReset_taps_line_5;
      5'b00110 : _zz_noReset_data = noReset_taps_line_6;
      5'b00111 : _zz_noReset_data = noReset_taps_line_7;
      5'b01000 : _zz_noReset_data = noReset_taps_line_8;
      5'b01001 : _zz_noReset_data = noReset_taps_line_9;
      5'b01010 : _zz_noReset_data = noReset_taps_line_10;
      5'b01011 : _zz_noReset_data = noReset_taps_line_11;
      5'b01100 : _zz_noReset_data = noReset_taps_line_12;
      5'b01101 : _zz_noReset_data = noReset_taps_line_13;
      5'b01110 : _zz_noReset_data = noReset_taps_line_14;
      5'b01111 : _zz_noReset_data = noReset_taps_line_15;
      5'b10000 : _zz_noReset_data = noReset_taps_line_16;
      5'b10001 : _zz_noReset_data = noReset_taps_line_17;
      5'b10010 : _zz_noReset_data = noReset_taps_line_18;
      5'b10011 : _zz_noReset_data = noReset_taps_line_19;
      5'b10100 : _zz_noReset_data = noReset_taps_line_20;
      5'b10101 : _zz_noReset_data = noReset_taps_line_21;
      5'b10110 : _zz_noReset_data = noReset_taps_line_22;
      5'b10111 : _zz_noReset_data = noReset_taps_line_23;
      5'b11000 : _zz_noReset_data = noReset_taps_line_24;
      5'b11001 : _zz_noReset_data = noReset_taps_line_25;
      5'b11010 : _zz_noReset_data = noReset_taps_line_26;
      5'b11011 : _zz_noReset_data = noReset_taps_line_27;
      5'b11100 : _zz_noReset_data = noReset_taps_line_28;
      5'b11101 : _zz_noReset_data = noReset_taps_line_29;
      5'b11110 : _zz_noReset_data = noReset_taps_line_30;
      default : _zz_noReset_data = noReset_taps_line_31;
    endcase
  end

  assign data_o = noReset_data;
  always @(posedge clk_i) begin
    noReset_taps_line_0 <= data_i;
    noReset_taps_line_1 <= noReset_taps_line_0;
    noReset_taps_line_2 <= noReset_taps_line_1;
    noReset_taps_line_3 <= noReset_taps_line_2;
    noReset_taps_line_4 <= noReset_taps_line_3;
    noReset_taps_line_5 <= noReset_taps_line_4;
    noReset_taps_line_6 <= noReset_taps_line_5;
    noReset_taps_line_7 <= noReset_taps_line_6;
    noReset_taps_line_8 <= noReset_taps_line_7;
    noReset_taps_line_9 <= noReset_taps_line_8;
    noReset_taps_line_10 <= noReset_taps_line_9;
    noReset_taps_line_11 <= noReset_taps_line_10;
    noReset_taps_line_12 <= noReset_taps_line_11;
    noReset_taps_line_13 <= noReset_taps_line_12;
    noReset_taps_line_14 <= noReset_taps_line_13;
    noReset_taps_line_15 <= noReset_taps_line_14;
    noReset_taps_line_16 <= noReset_taps_line_15;
    noReset_taps_line_17 <= noReset_taps_line_16;
    noReset_taps_line_18 <= noReset_taps_line_17;
    noReset_taps_line_19 <= noReset_taps_line_18;
    noReset_taps_line_20 <= noReset_taps_line_19;
    noReset_taps_line_21 <= noReset_taps_line_20;
    noReset_taps_line_22 <= noReset_taps_line_21;
    noReset_taps_line_23 <= noReset_taps_line_22;
    noReset_taps_line_24 <= noReset_taps_line_23;
    noReset_taps_line_25 <= noReset_taps_line_24;
    noReset_taps_line_26 <= noReset_taps_line_25;
    noReset_taps_line_27 <= noReset_taps_line_26;
    noReset_taps_line_28 <= noReset_taps_line_27;
    noReset_taps_line_29 <= noReset_taps_line_28;
    noReset_taps_line_30 <= noReset_taps_line_29;
    noReset_taps_line_31 <= noReset_taps_line_30;
  end

  always @(posedge clk_i) begin
    noReset_data <= _zz_noReset_data;
  end


endmodule

//prescaler_17 replaced by prescaler

//prescaler_15 replaced by prescaler

//prescaler_12 replaced by prescaler

//prescaler_10 replaced by prescaler

//prescaler_7 replaced by prescaler

//prescaler_5 replaced by prescaler

//prescaler_2 replaced by prescaler

module prescaler (
  input  wire          reset_i,
  input  wire [31:0]   PERIOD,
  output wire          pulse_o,
  input  wire          clk_i
);

  wire       [31:0]   _zz_when_prescaler_l24;
  reg        [31:0]   clk_cnt;
  reg                 pulse;
  wire                when_prescaler_l24;

  assign _zz_when_prescaler_l24 = (PERIOD - 32'h00000001);
  initial begin
    clk_cnt = 32'h0;
  end

  assign when_prescaler_l24 = (clk_cnt == _zz_when_prescaler_l24);
  assign pulse_o = pulse;
  always @(posedge clk_i) begin
    if(reset_i) begin
      clk_cnt <= 32'h0;
    end else begin
      if(when_prescaler_l24) begin
        clk_cnt <= 32'h0;
      end else begin
        clk_cnt <= (clk_cnt + 32'h00000001);
      end
    end
  end

  always @(posedge clk_i) begin
    if(reset_i) begin
      pulse <= 1'b0;
    end else begin
      if(when_prescaler_l24) begin
        pulse <= 1'b1;
      end else begin
        pulse <= 1'b0;
      end
    end
  end


endmodule
