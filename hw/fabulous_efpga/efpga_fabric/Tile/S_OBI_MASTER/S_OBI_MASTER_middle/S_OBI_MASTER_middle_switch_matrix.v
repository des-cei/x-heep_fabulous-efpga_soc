 // NumberOfConfigBits: 72
module S_OBI_MASTER_middle_switch_matrix
    #(
        parameter NoConfigBits=72
    )
    (
        input  S1END0,
        input  S1END1,
        input  S1END2,
        input  S1END3,
        input  S2MID0,
        input  S2MID1,
        input  S2MID2,
        input  S2MID3,
        input  S2MID4,
        input  S2MID5,
        input  S2MID6,
        input  S2MID7,
        input  S2END0,
        input  S2END1,
        input  S2END2,
        input  S2END3,
        input  S2END4,
        input  S2END5,
        input  S2END6,
        input  S2END7,
        input  S4END0,
        input  S4END1,
        input  S4END2,
        input  S4END3,
        input  S4END4,
        input  S4END5,
        input  S4END6,
        input  S4END7,
        input  S4END8,
        input  S4END9,
        input  S4END10,
        input  S4END11,
        input  S4END12,
        input  S4END13,
        input  S4END14,
        input  S4END15,
        input  SS4END0,
        input  SS4END1,
        input  SS4END2,
        input  SS4END3,
        input  SS4END4,
        input  SS4END5,
        input  SS4END6,
        input  SS4END7,
        input  SS4END8,
        input  SS4END9,
        input  SS4END10,
        input  SS4END11,
        input  SS4END12,
        input  SS4END13,
        input  SS4END14,
        input  SS4END15,
        input  left2middle_REQ0,
        input  left2middle_WE0,
        input  left2middle_BE0,
        input  left2middle_BE1,
        input  left2middle_BE2,
        input  left2middle_BE3,
        input  left2middle_ADDR0,
        input  left2middle_ADDR1,
        input  left2middle_ADDR2,
        input  left2middle_ADDR3,
        input  left2middle_ADDR4,
        input  left2middle_ADDR5,
        input  left2middle_ADDR6,
        input  left2middle_ADDR7,
        input  left2middle_ADDR8,
        input  left2middle_ADDR9,
        input  left2middle_WDATA0,
        input  left2middle_WDATA1,
        input  left2middle_WDATA2,
        input  left2middle_WDATA3,
        input  left2middle_WDATA4,
        input  left2middle_WDATA5,
        input  left2middle_WDATA6,
        input  left2middle_WDATA7,
        input  left2middle_WDATA8,
        input  left2middle_WDATA9,
        input  right2middle_REQ0,
        input  right2middle_WE0,
        input  right2middle_BE0,
        input  right2middle_BE1,
        input  right2middle_BE2,
        input  right2middle_BE3,
        input  right2middle_ADDR0,
        input  right2middle_ADDR1,
        input  right2middle_ADDR2,
        input  right2middle_ADDR3,
        input  right2middle_ADDR4,
        input  right2middle_ADDR5,
        input  right2middle_ADDR6,
        input  right2middle_ADDR7,
        input  right2middle_ADDR8,
        input  right2middle_ADDR9,
        input  right2middle_WDATA0,
        input  right2middle_WDATA1,
        input  right2middle_WDATA2,
        input  right2middle_WDATA3,
        input  right2middle_WDATA4,
        input  right2middle_WDATA5,
        input  right2middle_WDATA6,
        input  right2middle_WDATA7,
        input  right2middle_WDATA8,
        input  right2middle_WDATA9,
        input  GNT,
        input  RVALID,
        input  RDATA0,
        input  RDATA1,
        input  RDATA2,
        input  RDATA3,
        input  RDATA4,
        input  RDATA5,
        input  RDATA6,
        input  RDATA7,
        input  RDATA8,
        input  RDATA9,
        input  RDATA10,
        input  RDATA11,
        input  RDATA12,
        input  RDATA13,
        input  RDATA14,
        input  RDATA15,
        input  RDATA16,
        input  RDATA17,
        input  RDATA18,
        input  RDATA19,
        input  RDATA20,
        input  RDATA21,
        input  RDATA22,
        input  RDATA23,
        input  RDATA24,
        input  RDATA25,
        input  RDATA26,
        input  RDATA27,
        input  RDATA28,
        input  RDATA29,
        input  RDATA30,
        input  RDATA31,
        output  N1BEG0,
        output  N1BEG1,
        output  N1BEG2,
        output  N1BEG3,
        output  N2BEG0,
        output  N2BEG1,
        output  N2BEG2,
        output  N2BEG3,
        output  N2BEG4,
        output  N2BEG5,
        output  N2BEG6,
        output  N2BEG7,
        output  N2BEGb0,
        output  N2BEGb1,
        output  N2BEGb2,
        output  N2BEGb3,
        output  N2BEGb4,
        output  N2BEGb5,
        output  N2BEGb6,
        output  N2BEGb7,
        output  N4BEG0,
        output  N4BEG1,
        output  N4BEG2,
        output  N4BEG3,
        output  N4BEG4,
        output  N4BEG5,
        output  N4BEG6,
        output  N4BEG7,
        output  N4BEG8,
        output  N4BEG9,
        output  N4BEG10,
        output  N4BEG11,
        output  N4BEG12,
        output  N4BEG13,
        output  N4BEG14,
        output  N4BEG15,
        output  NN4BEG0,
        output  NN4BEG1,
        output  NN4BEG2,
        output  NN4BEG3,
        output  NN4BEG4,
        output  NN4BEG5,
        output  NN4BEG6,
        output  NN4BEG7,
        output  NN4BEG8,
        output  NN4BEG9,
        output  NN4BEG10,
        output  NN4BEG11,
        output  NN4BEG12,
        output  NN4BEG13,
        output  NN4BEG14,
        output  NN4BEG15,
        output  Co0,
        output  middle2left_GNT0,
        output  middle2left_RDATA0,
        output  middle2left_RDATA1,
        output  middle2left_RDATA2,
        output  middle2left_RDATA3,
        output  middle2left_RDATA4,
        output  middle2left_RDATA5,
        output  middle2left_RDATA6,
        output  middle2left_RDATA7,
        output  middle2left_RDATA8,
        output  middle2left_RDATA9,
        output  middle2left_RVALID0,
        output  middle2right_GNT0,
        output  middle2right_RDATA0,
        output  middle2right_RDATA1,
        output  middle2right_RDATA2,
        output  middle2right_RDATA3,
        output  middle2right_RDATA4,
        output  middle2right_RDATA5,
        output  middle2right_RDATA6,
        output  middle2right_RDATA7,
        output  middle2right_RDATA8,
        output  middle2right_RDATA9,
        output  middle2right_RVALID0,
        output  REQ,
        output  WE,
        output  BE0,
        output  BE1,
        output  BE2,
        output  BE3,
        output  ADDR0,
        output  ADDR1,
        output  ADDR2,
        output  ADDR3,
        output  ADDR4,
        output  ADDR5,
        output  ADDR6,
        output  ADDR7,
        output  ADDR8,
        output  ADDR9,
        output  ADDR10,
        output  ADDR11,
        output  ADDR12,
        output  ADDR13,
        output  ADDR14,
        output  ADDR15,
        output  ADDR16,
        output  ADDR17,
        output  ADDR18,
        output  ADDR19,
        output  ADDR20,
        output  ADDR21,
        output  ADDR22,
        output  ADDR23,
        output  WDATA0,
        output  WDATA1,
        output  WDATA2,
        output  WDATA3,
        output  WDATA4,
        output  WDATA5,
        output  WDATA6,
        output  WDATA7,
        output  WDATA8,
        output  WDATA9,
        output  WDATA10,
        output  WDATA11,
        output  WDATA12,
        output  WDATA13,
        output  WDATA14,
        output  WDATA15,
        output  WDATA16,
        output  WDATA17,
        output  WDATA18,
        output  WDATA19,
        output  WDATA20,
        output  WDATA21,
        output  WDATA22,
        output  WDATA23,
        output  WDATA24,
        output  WDATA25,
        output  WDATA26,
        output  WDATA27,
        output  WDATA28,
        output  WDATA29,
        output  WDATA30,
        output  WDATA31,
 //global
        input  [NoConfigBits-1:0] ConfigBits,
        input  [NoConfigBits-1:0] ConfigBits_N
);
parameter GND0 = 1'b0;
parameter GND = 1'b0;
parameter VCC0 = 1'b1;
parameter VCC = 1'b1;
parameter VDD0 = 1'b1;
parameter VDD = 1'b1;

wire[2-1:0] N1BEG0_input;
wire[2-1:0] N1BEG1_input;
wire[2-1:0] N2BEG0_input;
wire[2-1:0] N2BEG1_input;
wire[2-1:0] N2BEGb0_input;
wire[2-1:0] N2BEGb1_input;
wire[2-1:0] N4BEG0_input;
wire[2-1:0] N4BEG1_input;
wire[2-1:0] N4BEG2_input;
wire[2-1:0] N4BEG3_input;
wire[2-1:0] N4BEG4_input;
wire[2-1:0] N4BEG5_input;
wire[2-1:0] N4BEG6_input;
wire[2-1:0] N4BEG7_input;
wire[2-1:0] N4BEG8_input;
wire[2-1:0] N4BEG9_input;
wire[2-1:0] N4BEG10_input;
wire[2-1:0] N4BEG11_input;
wire[2-1:0] N4BEG12_input;
wire[2-1:0] N4BEG13_input;
wire[2-1:0] NN4BEG12_input;
wire[2-1:0] NN4BEG13_input;
wire[6-1:0] REQ_input;
wire[6-1:0] WE_input;
wire[6-1:0] BE0_input;
wire[6-1:0] BE1_input;
wire[6-1:0] BE2_input;
wire[6-1:0] BE3_input;
wire[4-1:0] ADDR20_input;
wire[4-1:0] ADDR21_input;
wire[4-1:0] ADDR22_input;
wire[4-1:0] ADDR23_input;
wire[4-1:0] WDATA20_input;
wire[4-1:0] WDATA21_input;
wire[4-1:0] WDATA22_input;
wire[4-1:0] WDATA23_input;
wire[4-1:0] WDATA24_input;
wire[4-1:0] WDATA25_input;
wire[4-1:0] WDATA26_input;
wire[4-1:0] WDATA27_input;
wire[4-1:0] WDATA28_input;
wire[4-1:0] WDATA29_input;
wire[4-1:0] WDATA30_input;
wire[4-1:0] WDATA31_input;
 //The configuration bits (if any) are just a long shift register
 //This shift register is padded to an even number of flops/latches
 //switch matrix multiplexer N1BEG0 MUX-2
assign N1BEG0_input = {GNT,S1END3};
cus_mux21 inst_cus_mux21_N1BEG0 (
    .A0(N1BEG0_input[0]),
    .A1(N1BEG0_input[1]),
    .S(ConfigBits[0+0]),
    .X(N1BEG0)
);

 //switch matrix multiplexer N1BEG1 MUX-2
assign N1BEG1_input = {RVALID,S1END2};
cus_mux21 inst_cus_mux21_N1BEG1 (
    .A0(N1BEG1_input[0]),
    .A1(N1BEG1_input[1]),
    .S(ConfigBits[1+0]),
    .X(N1BEG1)
);

 //switch matrix multiplexer N1BEG2 MUX-1
assign N1BEG2 = S1END1;

 //switch matrix multiplexer N1BEG3 MUX-1
assign N1BEG3 = S1END0;

 //switch matrix multiplexer N2BEG0 MUX-2
assign N2BEG0_input = {GNT,S2MID7};
cus_mux21 inst_cus_mux21_N2BEG0 (
    .A0(N2BEG0_input[0]),
    .A1(N2BEG0_input[1]),
    .S(ConfigBits[2+0]),
    .X(N2BEG0)
);

 //switch matrix multiplexer N2BEG1 MUX-2
assign N2BEG1_input = {RVALID,S2MID6};
cus_mux21 inst_cus_mux21_N2BEG1 (
    .A0(N2BEG1_input[0]),
    .A1(N2BEG1_input[1]),
    .S(ConfigBits[3+0]),
    .X(N2BEG1)
);

 //switch matrix multiplexer N2BEG2 MUX-1
assign N2BEG2 = S2MID5;

 //switch matrix multiplexer N2BEG3 MUX-1
assign N2BEG3 = S2MID4;

 //switch matrix multiplexer N2BEG4 MUX-1
assign N2BEG4 = S2MID3;

 //switch matrix multiplexer N2BEG5 MUX-1
assign N2BEG5 = S2MID2;

 //switch matrix multiplexer N2BEG6 MUX-1
assign N2BEG6 = S2MID1;

 //switch matrix multiplexer N2BEG7 MUX-1
assign N2BEG7 = S2MID0;

 //switch matrix multiplexer N2BEGb0 MUX-2
assign N2BEGb0_input = {GNT,S2END7};
cus_mux21 inst_cus_mux21_N2BEGb0 (
    .A0(N2BEGb0_input[0]),
    .A1(N2BEGb0_input[1]),
    .S(ConfigBits[4+0]),
    .X(N2BEGb0)
);

 //switch matrix multiplexer N2BEGb1 MUX-2
assign N2BEGb1_input = {RVALID,S2END6};
cus_mux21 inst_cus_mux21_N2BEGb1 (
    .A0(N2BEGb1_input[0]),
    .A1(N2BEGb1_input[1]),
    .S(ConfigBits[5+0]),
    .X(N2BEGb1)
);

 //switch matrix multiplexer N2BEGb2 MUX-1
assign N2BEGb2 = S2END5;

 //switch matrix multiplexer N2BEGb3 MUX-1
assign N2BEGb3 = S2END4;

 //switch matrix multiplexer N2BEGb4 MUX-1
assign N2BEGb4 = S2END3;

 //switch matrix multiplexer N2BEGb5 MUX-1
assign N2BEGb5 = S2END2;

 //switch matrix multiplexer N2BEGb6 MUX-1
assign N2BEGb6 = S2END1;

 //switch matrix multiplexer N2BEGb7 MUX-1
assign N2BEGb7 = S2END0;

 //switch matrix multiplexer N4BEG0 MUX-2
assign N4BEG0_input = {RDATA20,S4END15};
cus_mux21 inst_cus_mux21_N4BEG0 (
    .A0(N4BEG0_input[0]),
    .A1(N4BEG0_input[1]),
    .S(ConfigBits[6+0]),
    .X(N4BEG0)
);

 //switch matrix multiplexer N4BEG1 MUX-2
assign N4BEG1_input = {RDATA21,S4END14};
cus_mux21 inst_cus_mux21_N4BEG1 (
    .A0(N4BEG1_input[0]),
    .A1(N4BEG1_input[1]),
    .S(ConfigBits[7+0]),
    .X(N4BEG1)
);

 //switch matrix multiplexer N4BEG2 MUX-2
assign N4BEG2_input = {RDATA22,S4END13};
cus_mux21 inst_cus_mux21_N4BEG2 (
    .A0(N4BEG2_input[0]),
    .A1(N4BEG2_input[1]),
    .S(ConfigBits[8+0]),
    .X(N4BEG2)
);

 //switch matrix multiplexer N4BEG3 MUX-2
assign N4BEG3_input = {RDATA23,S4END12};
cus_mux21 inst_cus_mux21_N4BEG3 (
    .A0(N4BEG3_input[0]),
    .A1(N4BEG3_input[1]),
    .S(ConfigBits[9+0]),
    .X(N4BEG3)
);

 //switch matrix multiplexer N4BEG4 MUX-2
assign N4BEG4_input = {RDATA24,S4END11};
cus_mux21 inst_cus_mux21_N4BEG4 (
    .A0(N4BEG4_input[0]),
    .A1(N4BEG4_input[1]),
    .S(ConfigBits[10+0]),
    .X(N4BEG4)
);

 //switch matrix multiplexer N4BEG5 MUX-2
assign N4BEG5_input = {RDATA25,S4END10};
cus_mux21 inst_cus_mux21_N4BEG5 (
    .A0(N4BEG5_input[0]),
    .A1(N4BEG5_input[1]),
    .S(ConfigBits[11+0]),
    .X(N4BEG5)
);

 //switch matrix multiplexer N4BEG6 MUX-2
assign N4BEG6_input = {RDATA26,S4END9};
cus_mux21 inst_cus_mux21_N4BEG6 (
    .A0(N4BEG6_input[0]),
    .A1(N4BEG6_input[1]),
    .S(ConfigBits[12+0]),
    .X(N4BEG6)
);

 //switch matrix multiplexer N4BEG7 MUX-2
assign N4BEG7_input = {RDATA27,S4END8};
cus_mux21 inst_cus_mux21_N4BEG7 (
    .A0(N4BEG7_input[0]),
    .A1(N4BEG7_input[1]),
    .S(ConfigBits[13+0]),
    .X(N4BEG7)
);

 //switch matrix multiplexer N4BEG8 MUX-2
assign N4BEG8_input = {RDATA28,S4END7};
cus_mux21 inst_cus_mux21_N4BEG8 (
    .A0(N4BEG8_input[0]),
    .A1(N4BEG8_input[1]),
    .S(ConfigBits[14+0]),
    .X(N4BEG8)
);

 //switch matrix multiplexer N4BEG9 MUX-2
assign N4BEG9_input = {RDATA29,S4END6};
cus_mux21 inst_cus_mux21_N4BEG9 (
    .A0(N4BEG9_input[0]),
    .A1(N4BEG9_input[1]),
    .S(ConfigBits[15+0]),
    .X(N4BEG9)
);

 //switch matrix multiplexer N4BEG10 MUX-2
assign N4BEG10_input = {RDATA30,S4END5};
cus_mux21 inst_cus_mux21_N4BEG10 (
    .A0(N4BEG10_input[0]),
    .A1(N4BEG10_input[1]),
    .S(ConfigBits[16+0]),
    .X(N4BEG10)
);

 //switch matrix multiplexer N4BEG11 MUX-2
assign N4BEG11_input = {RDATA31,S4END4};
cus_mux21 inst_cus_mux21_N4BEG11 (
    .A0(N4BEG11_input[0]),
    .A1(N4BEG11_input[1]),
    .S(ConfigBits[17+0]),
    .X(N4BEG11)
);

 //switch matrix multiplexer N4BEG12 MUX-2
assign N4BEG12_input = {GNT,S4END3};
cus_mux21 inst_cus_mux21_N4BEG12 (
    .A0(N4BEG12_input[0]),
    .A1(N4BEG12_input[1]),
    .S(ConfigBits[18+0]),
    .X(N4BEG12)
);

 //switch matrix multiplexer N4BEG13 MUX-2
assign N4BEG13_input = {RVALID,S4END2};
cus_mux21 inst_cus_mux21_N4BEG13 (
    .A0(N4BEG13_input[0]),
    .A1(N4BEG13_input[1]),
    .S(ConfigBits[19+0]),
    .X(N4BEG13)
);

 //switch matrix multiplexer N4BEG14 MUX-1
assign N4BEG14 = S4END1;

 //switch matrix multiplexer N4BEG15 MUX-1
assign N4BEG15 = S4END0;

 //switch matrix multiplexer NN4BEG0 MUX-1
assign NN4BEG0 = SS4END15;

 //switch matrix multiplexer NN4BEG1 MUX-1
assign NN4BEG1 = SS4END14;

 //switch matrix multiplexer NN4BEG2 MUX-1
assign NN4BEG2 = SS4END13;

 //switch matrix multiplexer NN4BEG3 MUX-1
assign NN4BEG3 = SS4END12;

 //switch matrix multiplexer NN4BEG4 MUX-1
assign NN4BEG4 = SS4END11;

 //switch matrix multiplexer NN4BEG5 MUX-1
assign NN4BEG5 = SS4END10;

 //switch matrix multiplexer NN4BEG6 MUX-1
assign NN4BEG6 = SS4END9;

 //switch matrix multiplexer NN4BEG7 MUX-1
assign NN4BEG7 = SS4END8;

 //switch matrix multiplexer NN4BEG8 MUX-1
assign NN4BEG8 = SS4END7;

 //switch matrix multiplexer NN4BEG9 MUX-1
assign NN4BEG9 = SS4END6;

 //switch matrix multiplexer NN4BEG10 MUX-1
assign NN4BEG10 = SS4END5;

 //switch matrix multiplexer NN4BEG11 MUX-1
assign NN4BEG11 = SS4END4;

 //switch matrix multiplexer NN4BEG12 MUX-2
assign NN4BEG12_input = {GNT,SS4END3};
cus_mux21 inst_cus_mux21_NN4BEG12 (
    .A0(NN4BEG12_input[0]),
    .A1(NN4BEG12_input[1]),
    .S(ConfigBits[20+0]),
    .X(NN4BEG12)
);

 //switch matrix multiplexer NN4BEG13 MUX-2
assign NN4BEG13_input = {RVALID,SS4END2};
cus_mux21 inst_cus_mux21_NN4BEG13 (
    .A0(NN4BEG13_input[0]),
    .A1(NN4BEG13_input[1]),
    .S(ConfigBits[21+0]),
    .X(NN4BEG13)
);

 //switch matrix multiplexer NN4BEG14 MUX-1
assign NN4BEG14 = SS4END1;

 //switch matrix multiplexer NN4BEG15 MUX-1
assign NN4BEG15 = SS4END0;

 //switch matrix multiplexer Co0 MUX-1
assign Co0 = GND0;

 //switch matrix multiplexer middle2left_GNT0 MUX-1
assign middle2left_GNT0 = GNT;

 //switch matrix multiplexer middle2left_RDATA0 MUX-1
assign middle2left_RDATA0 = RDATA0;

 //switch matrix multiplexer middle2left_RDATA1 MUX-1
assign middle2left_RDATA1 = RDATA1;

 //switch matrix multiplexer middle2left_RDATA2 MUX-1
assign middle2left_RDATA2 = RDATA2;

 //switch matrix multiplexer middle2left_RDATA3 MUX-1
assign middle2left_RDATA3 = RDATA3;

 //switch matrix multiplexer middle2left_RDATA4 MUX-1
assign middle2left_RDATA4 = RDATA4;

 //switch matrix multiplexer middle2left_RDATA5 MUX-1
assign middle2left_RDATA5 = RDATA5;

 //switch matrix multiplexer middle2left_RDATA6 MUX-1
assign middle2left_RDATA6 = RDATA6;

 //switch matrix multiplexer middle2left_RDATA7 MUX-1
assign middle2left_RDATA7 = RDATA7;

 //switch matrix multiplexer middle2left_RDATA8 MUX-1
assign middle2left_RDATA8 = RDATA8;

 //switch matrix multiplexer middle2left_RDATA9 MUX-1
assign middle2left_RDATA9 = RDATA9;

 //switch matrix multiplexer middle2left_RVALID0 MUX-1
assign middle2left_RVALID0 = RVALID;

 //switch matrix multiplexer middle2right_GNT0 MUX-1
assign middle2right_GNT0 = GNT;

 //switch matrix multiplexer middle2right_RDATA0 MUX-1
assign middle2right_RDATA0 = RDATA10;

 //switch matrix multiplexer middle2right_RDATA1 MUX-1
assign middle2right_RDATA1 = RDATA11;

 //switch matrix multiplexer middle2right_RDATA2 MUX-1
assign middle2right_RDATA2 = RDATA12;

 //switch matrix multiplexer middle2right_RDATA3 MUX-1
assign middle2right_RDATA3 = RDATA13;

 //switch matrix multiplexer middle2right_RDATA4 MUX-1
assign middle2right_RDATA4 = RDATA14;

 //switch matrix multiplexer middle2right_RDATA5 MUX-1
assign middle2right_RDATA5 = RDATA15;

 //switch matrix multiplexer middle2right_RDATA6 MUX-1
assign middle2right_RDATA6 = RDATA16;

 //switch matrix multiplexer middle2right_RDATA7 MUX-1
assign middle2right_RDATA7 = RDATA17;

 //switch matrix multiplexer middle2right_RDATA8 MUX-1
assign middle2right_RDATA8 = RDATA18;

 //switch matrix multiplexer middle2right_RDATA9 MUX-1
assign middle2right_RDATA9 = RDATA19;

 //switch matrix multiplexer middle2right_RVALID0 MUX-1
assign middle2right_RVALID0 = RVALID;

 //switch matrix multiplexer REQ MUX-6
assign REQ_input = {VCC0,GND0,right2middle_REQ0,left2middle_REQ0,S2END0,S2MID0};
cus_mux81 inst_cus_mux81_REQ (
    .A0(REQ_input[0]),
    .A1(REQ_input[1]),
    .A2(REQ_input[2]),
    .A3(REQ_input[3]),
    .A4(REQ_input[4]),
    .A5(REQ_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[22+0]),
    .S0N(ConfigBits_N[22+0]),
    .S1(ConfigBits[22+1]),
    .S1N(ConfigBits_N[22+1]),
    .S2(ConfigBits[22+2]),
    .S2N(ConfigBits_N[22+2]),
    .X(REQ)
);

 //switch matrix multiplexer WE MUX-6
assign WE_input = {VCC0,GND0,right2middle_WE0,left2middle_WE0,S2END1,S2MID1};
cus_mux81 inst_cus_mux81_WE (
    .A0(WE_input[0]),
    .A1(WE_input[1]),
    .A2(WE_input[2]),
    .A3(WE_input[3]),
    .A4(WE_input[4]),
    .A5(WE_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[25+0]),
    .S0N(ConfigBits_N[25+0]),
    .S1(ConfigBits[25+1]),
    .S1N(ConfigBits_N[25+1]),
    .S2(ConfigBits[25+2]),
    .S2N(ConfigBits_N[25+2]),
    .X(WE)
);

 //switch matrix multiplexer BE0 MUX-6
assign BE0_input = {VCC0,GND0,right2middle_BE0,left2middle_BE0,S2END6,S1END0};
cus_mux81 inst_cus_mux81_BE0 (
    .A0(BE0_input[0]),
    .A1(BE0_input[1]),
    .A2(BE0_input[2]),
    .A3(BE0_input[3]),
    .A4(BE0_input[4]),
    .A5(BE0_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[28+0]),
    .S0N(ConfigBits_N[28+0]),
    .S1(ConfigBits[28+1]),
    .S1N(ConfigBits_N[28+1]),
    .S2(ConfigBits[28+2]),
    .S2N(ConfigBits_N[28+2]),
    .X(BE0)
);

 //switch matrix multiplexer BE1 MUX-6
assign BE1_input = {VCC0,GND0,right2middle_BE1,left2middle_BE1,S2END7,S1END1};
cus_mux81 inst_cus_mux81_BE1 (
    .A0(BE1_input[0]),
    .A1(BE1_input[1]),
    .A2(BE1_input[2]),
    .A3(BE1_input[3]),
    .A4(BE1_input[4]),
    .A5(BE1_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[31+0]),
    .S0N(ConfigBits_N[31+0]),
    .S1(ConfigBits[31+1]),
    .S1N(ConfigBits_N[31+1]),
    .S2(ConfigBits[31+2]),
    .S2N(ConfigBits_N[31+2]),
    .X(BE1)
);

 //switch matrix multiplexer BE2 MUX-6
assign BE2_input = {VCC0,GND0,right2middle_BE2,left2middle_BE2,S2MID6,S1END2};
cus_mux81 inst_cus_mux81_BE2 (
    .A0(BE2_input[0]),
    .A1(BE2_input[1]),
    .A2(BE2_input[2]),
    .A3(BE2_input[3]),
    .A4(BE2_input[4]),
    .A5(BE2_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[34+0]),
    .S0N(ConfigBits_N[34+0]),
    .S1(ConfigBits[34+1]),
    .S1N(ConfigBits_N[34+1]),
    .S2(ConfigBits[34+2]),
    .S2N(ConfigBits_N[34+2]),
    .X(BE2)
);

 //switch matrix multiplexer BE3 MUX-6
assign BE3_input = {VCC0,GND0,right2middle_BE3,left2middle_BE3,S2MID7,S1END3};
cus_mux81 inst_cus_mux81_BE3 (
    .A0(BE3_input[0]),
    .A1(BE3_input[1]),
    .A2(BE3_input[2]),
    .A3(BE3_input[3]),
    .A4(BE3_input[4]),
    .A5(BE3_input[5]),
    .A6(GND0),
    .A7(GND0),
    .S0(ConfigBits[37+0]),
    .S0N(ConfigBits_N[37+0]),
    .S1(ConfigBits[37+1]),
    .S1N(ConfigBits_N[37+1]),
    .S2(ConfigBits[37+2]),
    .S2N(ConfigBits_N[37+2]),
    .X(BE3)
);

 //switch matrix multiplexer ADDR0 MUX-1
assign ADDR0 = left2middle_ADDR0;

 //switch matrix multiplexer ADDR1 MUX-1
assign ADDR1 = left2middle_ADDR1;

 //switch matrix multiplexer ADDR2 MUX-1
assign ADDR2 = left2middle_ADDR2;

 //switch matrix multiplexer ADDR3 MUX-1
assign ADDR3 = left2middle_ADDR3;

 //switch matrix multiplexer ADDR4 MUX-1
assign ADDR4 = left2middle_ADDR4;

 //switch matrix multiplexer ADDR5 MUX-1
assign ADDR5 = left2middle_ADDR5;

 //switch matrix multiplexer ADDR6 MUX-1
assign ADDR6 = left2middle_ADDR6;

 //switch matrix multiplexer ADDR7 MUX-1
assign ADDR7 = left2middle_ADDR7;

 //switch matrix multiplexer ADDR8 MUX-1
assign ADDR8 = left2middle_ADDR8;

 //switch matrix multiplexer ADDR9 MUX-1
assign ADDR9 = left2middle_ADDR9;

 //switch matrix multiplexer ADDR10 MUX-1
assign ADDR10 = right2middle_ADDR0;

 //switch matrix multiplexer ADDR11 MUX-1
assign ADDR11 = right2middle_ADDR1;

 //switch matrix multiplexer ADDR12 MUX-1
assign ADDR12 = right2middle_ADDR2;

 //switch matrix multiplexer ADDR13 MUX-1
assign ADDR13 = right2middle_ADDR3;

 //switch matrix multiplexer ADDR14 MUX-1
assign ADDR14 = right2middle_ADDR4;

 //switch matrix multiplexer ADDR15 MUX-1
assign ADDR15 = right2middle_ADDR5;

 //switch matrix multiplexer ADDR16 MUX-1
assign ADDR16 = right2middle_ADDR6;

 //switch matrix multiplexer ADDR17 MUX-1
assign ADDR17 = right2middle_ADDR7;

 //switch matrix multiplexer ADDR18 MUX-1
assign ADDR18 = right2middle_ADDR8;

 //switch matrix multiplexer ADDR19 MUX-1
assign ADDR19 = right2middle_ADDR9;

 //switch matrix multiplexer ADDR20 MUX-4
assign ADDR20_input = {VCC0,GND0,SS4END12,S4END12};
cus_mux41 inst_cus_mux41_ADDR20 (
    .A0(ADDR20_input[0]),
    .A1(ADDR20_input[1]),
    .A2(ADDR20_input[2]),
    .A3(ADDR20_input[3]),
    .S0(ConfigBits[40+0]),
    .S0N(ConfigBits_N[40+0]),
    .S1(ConfigBits[40+1]),
    .S1N(ConfigBits_N[40+1]),
    .X(ADDR20)
);

 //switch matrix multiplexer ADDR21 MUX-4
assign ADDR21_input = {VCC0,GND0,SS4END13,S4END13};
cus_mux41 inst_cus_mux41_ADDR21 (
    .A0(ADDR21_input[0]),
    .A1(ADDR21_input[1]),
    .A2(ADDR21_input[2]),
    .A3(ADDR21_input[3]),
    .S0(ConfigBits[42+0]),
    .S0N(ConfigBits_N[42+0]),
    .S1(ConfigBits[42+1]),
    .S1N(ConfigBits_N[42+1]),
    .X(ADDR21)
);

 //switch matrix multiplexer ADDR22 MUX-4
assign ADDR22_input = {VCC0,GND0,SS4END14,S4END14};
cus_mux41 inst_cus_mux41_ADDR22 (
    .A0(ADDR22_input[0]),
    .A1(ADDR22_input[1]),
    .A2(ADDR22_input[2]),
    .A3(ADDR22_input[3]),
    .S0(ConfigBits[44+0]),
    .S0N(ConfigBits_N[44+0]),
    .S1(ConfigBits[44+1]),
    .S1N(ConfigBits_N[44+1]),
    .X(ADDR22)
);

 //switch matrix multiplexer ADDR23 MUX-4
assign ADDR23_input = {VCC0,GND0,SS4END15,S4END15};
cus_mux41 inst_cus_mux41_ADDR23 (
    .A0(ADDR23_input[0]),
    .A1(ADDR23_input[1]),
    .A2(ADDR23_input[2]),
    .A3(ADDR23_input[3]),
    .S0(ConfigBits[46+0]),
    .S0N(ConfigBits_N[46+0]),
    .S1(ConfigBits[46+1]),
    .S1N(ConfigBits_N[46+1]),
    .X(ADDR23)
);

 //switch matrix multiplexer WDATA0 MUX-1
assign WDATA0 = left2middle_WDATA0;

 //switch matrix multiplexer WDATA1 MUX-1
assign WDATA1 = left2middle_WDATA1;

 //switch matrix multiplexer WDATA2 MUX-1
assign WDATA2 = left2middle_WDATA2;

 //switch matrix multiplexer WDATA3 MUX-1
assign WDATA3 = left2middle_WDATA3;

 //switch matrix multiplexer WDATA4 MUX-1
assign WDATA4 = left2middle_WDATA4;

 //switch matrix multiplexer WDATA5 MUX-1
assign WDATA5 = left2middle_WDATA5;

 //switch matrix multiplexer WDATA6 MUX-1
assign WDATA6 = left2middle_WDATA6;

 //switch matrix multiplexer WDATA7 MUX-1
assign WDATA7 = left2middle_WDATA7;

 //switch matrix multiplexer WDATA8 MUX-1
assign WDATA8 = left2middle_WDATA8;

 //switch matrix multiplexer WDATA9 MUX-1
assign WDATA9 = left2middle_WDATA9;

 //switch matrix multiplexer WDATA10 MUX-1
assign WDATA10 = right2middle_WDATA0;

 //switch matrix multiplexer WDATA11 MUX-1
assign WDATA11 = right2middle_WDATA1;

 //switch matrix multiplexer WDATA12 MUX-1
assign WDATA12 = right2middle_WDATA2;

 //switch matrix multiplexer WDATA13 MUX-1
assign WDATA13 = right2middle_WDATA3;

 //switch matrix multiplexer WDATA14 MUX-1
assign WDATA14 = right2middle_WDATA4;

 //switch matrix multiplexer WDATA15 MUX-1
assign WDATA15 = right2middle_WDATA5;

 //switch matrix multiplexer WDATA16 MUX-1
assign WDATA16 = right2middle_WDATA6;

 //switch matrix multiplexer WDATA17 MUX-1
assign WDATA17 = right2middle_WDATA7;

 //switch matrix multiplexer WDATA18 MUX-1
assign WDATA18 = right2middle_WDATA8;

 //switch matrix multiplexer WDATA19 MUX-1
assign WDATA19 = right2middle_WDATA9;

 //switch matrix multiplexer WDATA20 MUX-4
assign WDATA20_input = {VCC0,GND0,SS4END0,S4END0};
cus_mux41 inst_cus_mux41_WDATA20 (
    .A0(WDATA20_input[0]),
    .A1(WDATA20_input[1]),
    .A2(WDATA20_input[2]),
    .A3(WDATA20_input[3]),
    .S0(ConfigBits[48+0]),
    .S0N(ConfigBits_N[48+0]),
    .S1(ConfigBits[48+1]),
    .S1N(ConfigBits_N[48+1]),
    .X(WDATA20)
);

 //switch matrix multiplexer WDATA21 MUX-4
assign WDATA21_input = {VCC0,GND0,SS4END1,S4END1};
cus_mux41 inst_cus_mux41_WDATA21 (
    .A0(WDATA21_input[0]),
    .A1(WDATA21_input[1]),
    .A2(WDATA21_input[2]),
    .A3(WDATA21_input[3]),
    .S0(ConfigBits[50+0]),
    .S0N(ConfigBits_N[50+0]),
    .S1(ConfigBits[50+1]),
    .S1N(ConfigBits_N[50+1]),
    .X(WDATA21)
);

 //switch matrix multiplexer WDATA22 MUX-4
assign WDATA22_input = {VCC0,GND0,SS4END2,S4END2};
cus_mux41 inst_cus_mux41_WDATA22 (
    .A0(WDATA22_input[0]),
    .A1(WDATA22_input[1]),
    .A2(WDATA22_input[2]),
    .A3(WDATA22_input[3]),
    .S0(ConfigBits[52+0]),
    .S0N(ConfigBits_N[52+0]),
    .S1(ConfigBits[52+1]),
    .S1N(ConfigBits_N[52+1]),
    .X(WDATA22)
);

 //switch matrix multiplexer WDATA23 MUX-4
assign WDATA23_input = {VCC0,GND0,SS4END3,S4END3};
cus_mux41 inst_cus_mux41_WDATA23 (
    .A0(WDATA23_input[0]),
    .A1(WDATA23_input[1]),
    .A2(WDATA23_input[2]),
    .A3(WDATA23_input[3]),
    .S0(ConfigBits[54+0]),
    .S0N(ConfigBits_N[54+0]),
    .S1(ConfigBits[54+1]),
    .S1N(ConfigBits_N[54+1]),
    .X(WDATA23)
);

 //switch matrix multiplexer WDATA24 MUX-4
assign WDATA24_input = {VCC0,GND0,SS4END4,S4END4};
cus_mux41 inst_cus_mux41_WDATA24 (
    .A0(WDATA24_input[0]),
    .A1(WDATA24_input[1]),
    .A2(WDATA24_input[2]),
    .A3(WDATA24_input[3]),
    .S0(ConfigBits[56+0]),
    .S0N(ConfigBits_N[56+0]),
    .S1(ConfigBits[56+1]),
    .S1N(ConfigBits_N[56+1]),
    .X(WDATA24)
);

 //switch matrix multiplexer WDATA25 MUX-4
assign WDATA25_input = {VCC0,GND0,SS4END5,S4END5};
cus_mux41 inst_cus_mux41_WDATA25 (
    .A0(WDATA25_input[0]),
    .A1(WDATA25_input[1]),
    .A2(WDATA25_input[2]),
    .A3(WDATA25_input[3]),
    .S0(ConfigBits[58+0]),
    .S0N(ConfigBits_N[58+0]),
    .S1(ConfigBits[58+1]),
    .S1N(ConfigBits_N[58+1]),
    .X(WDATA25)
);

 //switch matrix multiplexer WDATA26 MUX-4
assign WDATA26_input = {VCC0,GND0,SS4END6,S4END6};
cus_mux41 inst_cus_mux41_WDATA26 (
    .A0(WDATA26_input[0]),
    .A1(WDATA26_input[1]),
    .A2(WDATA26_input[2]),
    .A3(WDATA26_input[3]),
    .S0(ConfigBits[60+0]),
    .S0N(ConfigBits_N[60+0]),
    .S1(ConfigBits[60+1]),
    .S1N(ConfigBits_N[60+1]),
    .X(WDATA26)
);

 //switch matrix multiplexer WDATA27 MUX-4
assign WDATA27_input = {VCC0,GND0,SS4END7,S4END7};
cus_mux41 inst_cus_mux41_WDATA27 (
    .A0(WDATA27_input[0]),
    .A1(WDATA27_input[1]),
    .A2(WDATA27_input[2]),
    .A3(WDATA27_input[3]),
    .S0(ConfigBits[62+0]),
    .S0N(ConfigBits_N[62+0]),
    .S1(ConfigBits[62+1]),
    .S1N(ConfigBits_N[62+1]),
    .X(WDATA27)
);

 //switch matrix multiplexer WDATA28 MUX-4
assign WDATA28_input = {VCC0,GND0,SS4END8,S4END8};
cus_mux41 inst_cus_mux41_WDATA28 (
    .A0(WDATA28_input[0]),
    .A1(WDATA28_input[1]),
    .A2(WDATA28_input[2]),
    .A3(WDATA28_input[3]),
    .S0(ConfigBits[64+0]),
    .S0N(ConfigBits_N[64+0]),
    .S1(ConfigBits[64+1]),
    .S1N(ConfigBits_N[64+1]),
    .X(WDATA28)
);

 //switch matrix multiplexer WDATA29 MUX-4
assign WDATA29_input = {VCC0,GND0,SS4END9,S4END9};
cus_mux41 inst_cus_mux41_WDATA29 (
    .A0(WDATA29_input[0]),
    .A1(WDATA29_input[1]),
    .A2(WDATA29_input[2]),
    .A3(WDATA29_input[3]),
    .S0(ConfigBits[66+0]),
    .S0N(ConfigBits_N[66+0]),
    .S1(ConfigBits[66+1]),
    .S1N(ConfigBits_N[66+1]),
    .X(WDATA29)
);

 //switch matrix multiplexer WDATA30 MUX-4
assign WDATA30_input = {VCC0,GND0,SS4END10,S4END10};
cus_mux41 inst_cus_mux41_WDATA30 (
    .A0(WDATA30_input[0]),
    .A1(WDATA30_input[1]),
    .A2(WDATA30_input[2]),
    .A3(WDATA30_input[3]),
    .S0(ConfigBits[68+0]),
    .S0N(ConfigBits_N[68+0]),
    .S1(ConfigBits[68+1]),
    .S1N(ConfigBits_N[68+1]),
    .X(WDATA30)
);

 //switch matrix multiplexer WDATA31 MUX-4
assign WDATA31_input = {VCC0,GND0,SS4END11,S4END11};
cus_mux41 inst_cus_mux41_WDATA31 (
    .A0(WDATA31_input[0]),
    .A1(WDATA31_input[1]),
    .A2(WDATA31_input[2]),
    .A3(WDATA31_input[3]),
    .S0(ConfigBits[70+0]),
    .S0N(ConfigBits_N[70+0]),
    .S1(ConfigBits[70+1]),
    .S1N(ConfigBits_N[70+1]),
    .X(WDATA31)
);

endmodule