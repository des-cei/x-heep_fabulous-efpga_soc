 // NumberOfConfigBits: 49
module S_CVXIF_REGISTER2_left_switch_matrix
    #(
        parameter NoConfigBits=49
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
        input  right2left_REGISTER_READY0,
        input  REGISTER_VALID,
        input  REGISTER_ID0,
        input  REGISTER_ID1,
        input  REGISTER_ID2,
        input  REGISTER_ID3,
        input  REGISTER_RSA0,
        input  REGISTER_RSA1,
        input  REGISTER_RSA2,
        input  REGISTER_RSA3,
        input  REGISTER_RSA4,
        input  REGISTER_RSA5,
        input  REGISTER_RSA6,
        input  REGISTER_RSA7,
        input  REGISTER_RSA8,
        input  REGISTER_RSA9,
        input  REGISTER_RSA10,
        input  REGISTER_RSA11,
        input  REGISTER_RSA12,
        input  REGISTER_RSA13,
        input  REGISTER_RSA14,
        input  REGISTER_RSA15,
        input  REGISTER_RSA16,
        input  REGISTER_RSA17,
        input  REGISTER_RSA18,
        input  REGISTER_RSA19,
        input  REGISTER_RSA20,
        input  REGISTER_RSA21,
        input  REGISTER_RSA22,
        input  REGISTER_RSA23,
        input  REGISTER_RSA24,
        input  REGISTER_RSA25,
        input  REGISTER_RSA26,
        input  REGISTER_RSA27,
        input  REGISTER_RSA28,
        input  REGISTER_RSA29,
        input  REGISTER_RSA30,
        input  REGISTER_RSA31,
        input  REGISTER_RSB0,
        input  REGISTER_RSB1,
        input  REGISTER_RSB2,
        input  REGISTER_RSB3,
        input  REGISTER_RSB4,
        input  REGISTER_RSB5,
        input  REGISTER_RSB6,
        input  REGISTER_RSB7,
        input  REGISTER_RSB8,
        input  REGISTER_RSB9,
        input  REGISTER_RSB10,
        input  REGISTER_RSB11,
        input  REGISTER_RSB12,
        input  REGISTER_RSB13,
        input  REGISTER_RSB14,
        input  REGISTER_RSB15,
        input  REGISTER_RSB16,
        input  REGISTER_RSB17,
        input  REGISTER_RSB18,
        input  REGISTER_RSB19,
        input  REGISTER_RSB20,
        input  REGISTER_RSB21,
        input  REGISTER_RSB22,
        input  REGISTER_RSB23,
        input  REGISTER_RSB24,
        input  REGISTER_RSB25,
        input  REGISTER_RSB26,
        input  REGISTER_RSB27,
        input  REGISTER_RSB28,
        input  REGISTER_RSB29,
        input  REGISTER_RSB30,
        input  REGISTER_RSB31,
        input  REGISTER_RS_VALID0,
        input  REGISTER_RS_VALID1,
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
        output  left2right_REGISTER_ID0,
        output  left2right_REGISTER_ID1,
        output  left2right_REGISTER_ID2,
        output  left2right_REGISTER_ID3,
        output  left2right_REGISTER_VALID0,
        output  left2right_REGISTER_RS_VALID0,
        output  left2right_REGISTER_RS_VALID1,
        output  left2right_REGISTER_RSB0,
        output  left2right_REGISTER_RSB1,
        output  left2right_REGISTER_RSB2,
        output  left2right_REGISTER_RSB3,
        output  left2right_REGISTER_RSB4,
        output  left2right_REGISTER_RSB5,
        output  left2right_REGISTER_RSB6,
        output  left2right_REGISTER_RSB7,
        output  left2right_REGISTER_RSB8,
        output  left2right_REGISTER_RSB9,
        output  left2right_REGISTER_RSB10,
        output  left2right_REGISTER_RSB11,
        output  left2right_REGISTER_RSB12,
        output  left2right_REGISTER_RSB13,
        output  left2right_REGISTER_RSB14,
        output  left2right_REGISTER_RSB15,
        output  left2right_REGISTER_RSB16,
        output  left2right_REGISTER_RSB17,
        output  left2right_REGISTER_RSB18,
        output  left2right_REGISTER_RSB19,
        output  left2right_REGISTER_RSB20,
        output  left2right_REGISTER_RSB21,
        output  left2right_REGISTER_RSB22,
        output  left2right_REGISTER_RSB23,
        output  left2right_REGISTER_RSB24,
        output  left2right_REGISTER_RSB25,
        output  left2right_REGISTER_RSB26,
        output  left2right_REGISTER_RSB27,
        output  left2right_REGISTER_RSB28,
        output  left2right_REGISTER_RSB29,
        output  left2right_REGISTER_RSB30,
        output  left2right_REGISTER_RSB31,
        output  REGISTER_READY,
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
wire[2-1:0] N1BEG2_input;
wire[2-1:0] N1BEG3_input;
wire[2-1:0] N2BEG0_input;
wire[2-1:0] N2BEG1_input;
wire[2-1:0] N2BEG2_input;
wire[2-1:0] N2BEG3_input;
wire[2-1:0] N2BEG4_input;
wire[2-1:0] N2BEG5_input;
wire[2-1:0] N2BEGb0_input;
wire[2-1:0] N2BEGb1_input;
wire[2-1:0] N2BEGb2_input;
wire[2-1:0] N2BEGb3_input;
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
wire[2-1:0] N4BEG14_input;
wire[2-1:0] N4BEG15_input;
wire[2-1:0] NN4BEG0_input;
wire[2-1:0] NN4BEG1_input;
wire[2-1:0] NN4BEG2_input;
wire[2-1:0] NN4BEG3_input;
wire[2-1:0] NN4BEG4_input;
wire[2-1:0] NN4BEG5_input;
wire[2-1:0] NN4BEG6_input;
wire[2-1:0] NN4BEG7_input;
wire[2-1:0] NN4BEG8_input;
wire[2-1:0] NN4BEG9_input;
wire[2-1:0] NN4BEG10_input;
wire[2-1:0] NN4BEG11_input;
wire[2-1:0] NN4BEG12_input;
wire[2-1:0] NN4BEG13_input;
wire[2-1:0] NN4BEG14_input;
wire[2-1:0] NN4BEG15_input;
wire[7-1:0] REGISTER_READY_input;
 //The configuration bits (if any) are just a long shift register
 //This shift register is padded to an even number of flops/latches
 //switch matrix multiplexer N1BEG0 MUX-2
assign N1BEG0_input = {REGISTER_ID0,S1END3};
cus_mux21 inst_cus_mux21_N1BEG0 (
    .A0(N1BEG0_input[0]),
    .A1(N1BEG0_input[1]),
    .S(ConfigBits[0+0]),
    .X(N1BEG0)
);

 //switch matrix multiplexer N1BEG1 MUX-2
assign N1BEG1_input = {REGISTER_ID1,S1END2};
cus_mux21 inst_cus_mux21_N1BEG1 (
    .A0(N1BEG1_input[0]),
    .A1(N1BEG1_input[1]),
    .S(ConfigBits[1+0]),
    .X(N1BEG1)
);

 //switch matrix multiplexer N1BEG2 MUX-2
assign N1BEG2_input = {REGISTER_ID2,S1END1};
cus_mux21 inst_cus_mux21_N1BEG2 (
    .A0(N1BEG2_input[0]),
    .A1(N1BEG2_input[1]),
    .S(ConfigBits[2+0]),
    .X(N1BEG2)
);

 //switch matrix multiplexer N1BEG3 MUX-2
assign N1BEG3_input = {REGISTER_ID3,S1END0};
cus_mux21 inst_cus_mux21_N1BEG3 (
    .A0(N1BEG3_input[0]),
    .A1(N1BEG3_input[1]),
    .S(ConfigBits[3+0]),
    .X(N1BEG3)
);

 //switch matrix multiplexer N2BEG0 MUX-2
assign N2BEG0_input = {REGISTER_VALID,S2MID7};
cus_mux21 inst_cus_mux21_N2BEG0 (
    .A0(N2BEG0_input[0]),
    .A1(N2BEG0_input[1]),
    .S(ConfigBits[4+0]),
    .X(N2BEG0)
);

 //switch matrix multiplexer N2BEG1 MUX-2
assign N2BEG1_input = {REGISTER_VALID,S2MID6};
cus_mux21 inst_cus_mux21_N2BEG1 (
    .A0(N2BEG1_input[0]),
    .A1(N2BEG1_input[1]),
    .S(ConfigBits[5+0]),
    .X(N2BEG1)
);

 //switch matrix multiplexer N2BEG2 MUX-2
assign N2BEG2_input = {REGISTER_VALID,S2MID5};
cus_mux21 inst_cus_mux21_N2BEG2 (
    .A0(N2BEG2_input[0]),
    .A1(N2BEG2_input[1]),
    .S(ConfigBits[6+0]),
    .X(N2BEG2)
);

 //switch matrix multiplexer N2BEG3 MUX-2
assign N2BEG3_input = {REGISTER_VALID,S2MID4};
cus_mux21 inst_cus_mux21_N2BEG3 (
    .A0(N2BEG3_input[0]),
    .A1(N2BEG3_input[1]),
    .S(ConfigBits[7+0]),
    .X(N2BEG3)
);

 //switch matrix multiplexer N2BEG4 MUX-2
assign N2BEG4_input = {REGISTER_RS_VALID0,S2MID3};
cus_mux21 inst_cus_mux21_N2BEG4 (
    .A0(N2BEG4_input[0]),
    .A1(N2BEG4_input[1]),
    .S(ConfigBits[8+0]),
    .X(N2BEG4)
);

 //switch matrix multiplexer N2BEG5 MUX-2
assign N2BEG5_input = {REGISTER_RS_VALID1,S2MID2};
cus_mux21 inst_cus_mux21_N2BEG5 (
    .A0(N2BEG5_input[0]),
    .A1(N2BEG5_input[1]),
    .S(ConfigBits[9+0]),
    .X(N2BEG5)
);

 //switch matrix multiplexer N2BEG6 MUX-1
assign N2BEG6 = S2MID1;

 //switch matrix multiplexer N2BEG7 MUX-1
assign N2BEG7 = S2MID0;

 //switch matrix multiplexer N2BEGb0 MUX-2
assign N2BEGb0_input = {REGISTER_ID0,S2END7};
cus_mux21 inst_cus_mux21_N2BEGb0 (
    .A0(N2BEGb0_input[0]),
    .A1(N2BEGb0_input[1]),
    .S(ConfigBits[10+0]),
    .X(N2BEGb0)
);

 //switch matrix multiplexer N2BEGb1 MUX-2
assign N2BEGb1_input = {REGISTER_ID1,S2END6};
cus_mux21 inst_cus_mux21_N2BEGb1 (
    .A0(N2BEGb1_input[0]),
    .A1(N2BEGb1_input[1]),
    .S(ConfigBits[11+0]),
    .X(N2BEGb1)
);

 //switch matrix multiplexer N2BEGb2 MUX-2
assign N2BEGb2_input = {REGISTER_ID2,S2END5};
cus_mux21 inst_cus_mux21_N2BEGb2 (
    .A0(N2BEGb2_input[0]),
    .A1(N2BEGb2_input[1]),
    .S(ConfigBits[12+0]),
    .X(N2BEGb2)
);

 //switch matrix multiplexer N2BEGb3 MUX-2
assign N2BEGb3_input = {REGISTER_ID3,S2END4};
cus_mux21 inst_cus_mux21_N2BEGb3 (
    .A0(N2BEGb3_input[0]),
    .A1(N2BEGb3_input[1]),
    .S(ConfigBits[13+0]),
    .X(N2BEGb3)
);

 //switch matrix multiplexer N2BEGb4 MUX-1
assign N2BEGb4 = S2END3;

 //switch matrix multiplexer N2BEGb5 MUX-1
assign N2BEGb5 = S2END2;

 //switch matrix multiplexer N2BEGb6 MUX-1
assign N2BEGb6 = S2END1;

 //switch matrix multiplexer N2BEGb7 MUX-1
assign N2BEGb7 = S2END0;

 //switch matrix multiplexer N4BEG0 MUX-2
assign N4BEG0_input = {REGISTER_RSA0,S4END15};
cus_mux21 inst_cus_mux21_N4BEG0 (
    .A0(N4BEG0_input[0]),
    .A1(N4BEG0_input[1]),
    .S(ConfigBits[14+0]),
    .X(N4BEG0)
);

 //switch matrix multiplexer N4BEG1 MUX-2
assign N4BEG1_input = {REGISTER_RSA1,S4END14};
cus_mux21 inst_cus_mux21_N4BEG1 (
    .A0(N4BEG1_input[0]),
    .A1(N4BEG1_input[1]),
    .S(ConfigBits[15+0]),
    .X(N4BEG1)
);

 //switch matrix multiplexer N4BEG2 MUX-2
assign N4BEG2_input = {REGISTER_RSA2,S4END13};
cus_mux21 inst_cus_mux21_N4BEG2 (
    .A0(N4BEG2_input[0]),
    .A1(N4BEG2_input[1]),
    .S(ConfigBits[16+0]),
    .X(N4BEG2)
);

 //switch matrix multiplexer N4BEG3 MUX-2
assign N4BEG3_input = {REGISTER_RSA3,S4END12};
cus_mux21 inst_cus_mux21_N4BEG3 (
    .A0(N4BEG3_input[0]),
    .A1(N4BEG3_input[1]),
    .S(ConfigBits[17+0]),
    .X(N4BEG3)
);

 //switch matrix multiplexer N4BEG4 MUX-2
assign N4BEG4_input = {REGISTER_RSA4,S4END11};
cus_mux21 inst_cus_mux21_N4BEG4 (
    .A0(N4BEG4_input[0]),
    .A1(N4BEG4_input[1]),
    .S(ConfigBits[18+0]),
    .X(N4BEG4)
);

 //switch matrix multiplexer N4BEG5 MUX-2
assign N4BEG5_input = {REGISTER_RSA5,S4END10};
cus_mux21 inst_cus_mux21_N4BEG5 (
    .A0(N4BEG5_input[0]),
    .A1(N4BEG5_input[1]),
    .S(ConfigBits[19+0]),
    .X(N4BEG5)
);

 //switch matrix multiplexer N4BEG6 MUX-2
assign N4BEG6_input = {REGISTER_RSA6,S4END9};
cus_mux21 inst_cus_mux21_N4BEG6 (
    .A0(N4BEG6_input[0]),
    .A1(N4BEG6_input[1]),
    .S(ConfigBits[20+0]),
    .X(N4BEG6)
);

 //switch matrix multiplexer N4BEG7 MUX-2
assign N4BEG7_input = {REGISTER_RSA7,S4END8};
cus_mux21 inst_cus_mux21_N4BEG7 (
    .A0(N4BEG7_input[0]),
    .A1(N4BEG7_input[1]),
    .S(ConfigBits[21+0]),
    .X(N4BEG7)
);

 //switch matrix multiplexer N4BEG8 MUX-2
assign N4BEG8_input = {REGISTER_RSA8,S4END7};
cus_mux21 inst_cus_mux21_N4BEG8 (
    .A0(N4BEG8_input[0]),
    .A1(N4BEG8_input[1]),
    .S(ConfigBits[22+0]),
    .X(N4BEG8)
);

 //switch matrix multiplexer N4BEG9 MUX-2
assign N4BEG9_input = {REGISTER_RSA9,S4END6};
cus_mux21 inst_cus_mux21_N4BEG9 (
    .A0(N4BEG9_input[0]),
    .A1(N4BEG9_input[1]),
    .S(ConfigBits[23+0]),
    .X(N4BEG9)
);

 //switch matrix multiplexer N4BEG10 MUX-2
assign N4BEG10_input = {REGISTER_RSA10,S4END5};
cus_mux21 inst_cus_mux21_N4BEG10 (
    .A0(N4BEG10_input[0]),
    .A1(N4BEG10_input[1]),
    .S(ConfigBits[24+0]),
    .X(N4BEG10)
);

 //switch matrix multiplexer N4BEG11 MUX-2
assign N4BEG11_input = {REGISTER_RSA11,S4END4};
cus_mux21 inst_cus_mux21_N4BEG11 (
    .A0(N4BEG11_input[0]),
    .A1(N4BEG11_input[1]),
    .S(ConfigBits[25+0]),
    .X(N4BEG11)
);

 //switch matrix multiplexer N4BEG12 MUX-2
assign N4BEG12_input = {REGISTER_RSA12,S4END3};
cus_mux21 inst_cus_mux21_N4BEG12 (
    .A0(N4BEG12_input[0]),
    .A1(N4BEG12_input[1]),
    .S(ConfigBits[26+0]),
    .X(N4BEG12)
);

 //switch matrix multiplexer N4BEG13 MUX-2
assign N4BEG13_input = {REGISTER_RSA13,S4END2};
cus_mux21 inst_cus_mux21_N4BEG13 (
    .A0(N4BEG13_input[0]),
    .A1(N4BEG13_input[1]),
    .S(ConfigBits[27+0]),
    .X(N4BEG13)
);

 //switch matrix multiplexer N4BEG14 MUX-2
assign N4BEG14_input = {REGISTER_RSA14,S4END1};
cus_mux21 inst_cus_mux21_N4BEG14 (
    .A0(N4BEG14_input[0]),
    .A1(N4BEG14_input[1]),
    .S(ConfigBits[28+0]),
    .X(N4BEG14)
);

 //switch matrix multiplexer N4BEG15 MUX-2
assign N4BEG15_input = {REGISTER_RSA15,S4END0};
cus_mux21 inst_cus_mux21_N4BEG15 (
    .A0(N4BEG15_input[0]),
    .A1(N4BEG15_input[1]),
    .S(ConfigBits[29+0]),
    .X(N4BEG15)
);

 //switch matrix multiplexer NN4BEG0 MUX-2
assign NN4BEG0_input = {REGISTER_RSA16,SS4END15};
cus_mux21 inst_cus_mux21_NN4BEG0 (
    .A0(NN4BEG0_input[0]),
    .A1(NN4BEG0_input[1]),
    .S(ConfigBits[30+0]),
    .X(NN4BEG0)
);

 //switch matrix multiplexer NN4BEG1 MUX-2
assign NN4BEG1_input = {REGISTER_RSA17,SS4END14};
cus_mux21 inst_cus_mux21_NN4BEG1 (
    .A0(NN4BEG1_input[0]),
    .A1(NN4BEG1_input[1]),
    .S(ConfigBits[31+0]),
    .X(NN4BEG1)
);

 //switch matrix multiplexer NN4BEG2 MUX-2
assign NN4BEG2_input = {REGISTER_RSA18,SS4END13};
cus_mux21 inst_cus_mux21_NN4BEG2 (
    .A0(NN4BEG2_input[0]),
    .A1(NN4BEG2_input[1]),
    .S(ConfigBits[32+0]),
    .X(NN4BEG2)
);

 //switch matrix multiplexer NN4BEG3 MUX-2
assign NN4BEG3_input = {REGISTER_RSA19,SS4END12};
cus_mux21 inst_cus_mux21_NN4BEG3 (
    .A0(NN4BEG3_input[0]),
    .A1(NN4BEG3_input[1]),
    .S(ConfigBits[33+0]),
    .X(NN4BEG3)
);

 //switch matrix multiplexer NN4BEG4 MUX-2
assign NN4BEG4_input = {REGISTER_RSA20,SS4END11};
cus_mux21 inst_cus_mux21_NN4BEG4 (
    .A0(NN4BEG4_input[0]),
    .A1(NN4BEG4_input[1]),
    .S(ConfigBits[34+0]),
    .X(NN4BEG4)
);

 //switch matrix multiplexer NN4BEG5 MUX-2
assign NN4BEG5_input = {REGISTER_RSA21,SS4END10};
cus_mux21 inst_cus_mux21_NN4BEG5 (
    .A0(NN4BEG5_input[0]),
    .A1(NN4BEG5_input[1]),
    .S(ConfigBits[35+0]),
    .X(NN4BEG5)
);

 //switch matrix multiplexer NN4BEG6 MUX-2
assign NN4BEG6_input = {REGISTER_RSA22,SS4END9};
cus_mux21 inst_cus_mux21_NN4BEG6 (
    .A0(NN4BEG6_input[0]),
    .A1(NN4BEG6_input[1]),
    .S(ConfigBits[36+0]),
    .X(NN4BEG6)
);

 //switch matrix multiplexer NN4BEG7 MUX-2
assign NN4BEG7_input = {REGISTER_RSA23,SS4END8};
cus_mux21 inst_cus_mux21_NN4BEG7 (
    .A0(NN4BEG7_input[0]),
    .A1(NN4BEG7_input[1]),
    .S(ConfigBits[37+0]),
    .X(NN4BEG7)
);

 //switch matrix multiplexer NN4BEG8 MUX-2
assign NN4BEG8_input = {REGISTER_RSA24,SS4END7};
cus_mux21 inst_cus_mux21_NN4BEG8 (
    .A0(NN4BEG8_input[0]),
    .A1(NN4BEG8_input[1]),
    .S(ConfigBits[38+0]),
    .X(NN4BEG8)
);

 //switch matrix multiplexer NN4BEG9 MUX-2
assign NN4BEG9_input = {REGISTER_RSA25,SS4END6};
cus_mux21 inst_cus_mux21_NN4BEG9 (
    .A0(NN4BEG9_input[0]),
    .A1(NN4BEG9_input[1]),
    .S(ConfigBits[39+0]),
    .X(NN4BEG9)
);

 //switch matrix multiplexer NN4BEG10 MUX-2
assign NN4BEG10_input = {REGISTER_RSA26,SS4END5};
cus_mux21 inst_cus_mux21_NN4BEG10 (
    .A0(NN4BEG10_input[0]),
    .A1(NN4BEG10_input[1]),
    .S(ConfigBits[40+0]),
    .X(NN4BEG10)
);

 //switch matrix multiplexer NN4BEG11 MUX-2
assign NN4BEG11_input = {REGISTER_RSA27,SS4END4};
cus_mux21 inst_cus_mux21_NN4BEG11 (
    .A0(NN4BEG11_input[0]),
    .A1(NN4BEG11_input[1]),
    .S(ConfigBits[41+0]),
    .X(NN4BEG11)
);

 //switch matrix multiplexer NN4BEG12 MUX-2
assign NN4BEG12_input = {REGISTER_RSA28,SS4END3};
cus_mux21 inst_cus_mux21_NN4BEG12 (
    .A0(NN4BEG12_input[0]),
    .A1(NN4BEG12_input[1]),
    .S(ConfigBits[42+0]),
    .X(NN4BEG12)
);

 //switch matrix multiplexer NN4BEG13 MUX-2
assign NN4BEG13_input = {REGISTER_RSA29,SS4END2};
cus_mux21 inst_cus_mux21_NN4BEG13 (
    .A0(NN4BEG13_input[0]),
    .A1(NN4BEG13_input[1]),
    .S(ConfigBits[43+0]),
    .X(NN4BEG13)
);

 //switch matrix multiplexer NN4BEG14 MUX-2
assign NN4BEG14_input = {REGISTER_RSA30,SS4END1};
cus_mux21 inst_cus_mux21_NN4BEG14 (
    .A0(NN4BEG14_input[0]),
    .A1(NN4BEG14_input[1]),
    .S(ConfigBits[44+0]),
    .X(NN4BEG14)
);

 //switch matrix multiplexer NN4BEG15 MUX-2
assign NN4BEG15_input = {REGISTER_RSA31,SS4END0};
cus_mux21 inst_cus_mux21_NN4BEG15 (
    .A0(NN4BEG15_input[0]),
    .A1(NN4BEG15_input[1]),
    .S(ConfigBits[45+0]),
    .X(NN4BEG15)
);

 //switch matrix multiplexer Co0 MUX-1
assign Co0 = GND0;

 //switch matrix multiplexer left2right_REGISTER_ID0 MUX-1
assign left2right_REGISTER_ID0 = REGISTER_ID0;

 //switch matrix multiplexer left2right_REGISTER_ID1 MUX-1
assign left2right_REGISTER_ID1 = REGISTER_ID1;

 //switch matrix multiplexer left2right_REGISTER_ID2 MUX-1
assign left2right_REGISTER_ID2 = REGISTER_ID2;

 //switch matrix multiplexer left2right_REGISTER_ID3 MUX-1
assign left2right_REGISTER_ID3 = REGISTER_ID3;

 //switch matrix multiplexer left2right_REGISTER_VALID0 MUX-1
assign left2right_REGISTER_VALID0 = REGISTER_VALID;

 //switch matrix multiplexer left2right_REGISTER_RS_VALID0 MUX-1
assign left2right_REGISTER_RS_VALID0 = REGISTER_RS_VALID0;

 //switch matrix multiplexer left2right_REGISTER_RS_VALID1 MUX-1
assign left2right_REGISTER_RS_VALID1 = REGISTER_RS_VALID1;

 //switch matrix multiplexer left2right_REGISTER_RSB0 MUX-1
assign left2right_REGISTER_RSB0 = REGISTER_RSB0;

 //switch matrix multiplexer left2right_REGISTER_RSB1 MUX-1
assign left2right_REGISTER_RSB1 = REGISTER_RSB1;

 //switch matrix multiplexer left2right_REGISTER_RSB2 MUX-1
assign left2right_REGISTER_RSB2 = REGISTER_RSB2;

 //switch matrix multiplexer left2right_REGISTER_RSB3 MUX-1
assign left2right_REGISTER_RSB3 = REGISTER_RSB3;

 //switch matrix multiplexer left2right_REGISTER_RSB4 MUX-1
assign left2right_REGISTER_RSB4 = REGISTER_RSB4;

 //switch matrix multiplexer left2right_REGISTER_RSB5 MUX-1
assign left2right_REGISTER_RSB5 = REGISTER_RSB5;

 //switch matrix multiplexer left2right_REGISTER_RSB6 MUX-1
assign left2right_REGISTER_RSB6 = REGISTER_RSB6;

 //switch matrix multiplexer left2right_REGISTER_RSB7 MUX-1
assign left2right_REGISTER_RSB7 = REGISTER_RSB7;

 //switch matrix multiplexer left2right_REGISTER_RSB8 MUX-1
assign left2right_REGISTER_RSB8 = REGISTER_RSB8;

 //switch matrix multiplexer left2right_REGISTER_RSB9 MUX-1
assign left2right_REGISTER_RSB9 = REGISTER_RSB9;

 //switch matrix multiplexer left2right_REGISTER_RSB10 MUX-1
assign left2right_REGISTER_RSB10 = REGISTER_RSB10;

 //switch matrix multiplexer left2right_REGISTER_RSB11 MUX-1
assign left2right_REGISTER_RSB11 = REGISTER_RSB11;

 //switch matrix multiplexer left2right_REGISTER_RSB12 MUX-1
assign left2right_REGISTER_RSB12 = REGISTER_RSB12;

 //switch matrix multiplexer left2right_REGISTER_RSB13 MUX-1
assign left2right_REGISTER_RSB13 = REGISTER_RSB13;

 //switch matrix multiplexer left2right_REGISTER_RSB14 MUX-1
assign left2right_REGISTER_RSB14 = REGISTER_RSB14;

 //switch matrix multiplexer left2right_REGISTER_RSB15 MUX-1
assign left2right_REGISTER_RSB15 = REGISTER_RSB15;

 //switch matrix multiplexer left2right_REGISTER_RSB16 MUX-1
assign left2right_REGISTER_RSB16 = REGISTER_RSB16;

 //switch matrix multiplexer left2right_REGISTER_RSB17 MUX-1
assign left2right_REGISTER_RSB17 = REGISTER_RSB17;

 //switch matrix multiplexer left2right_REGISTER_RSB18 MUX-1
assign left2right_REGISTER_RSB18 = REGISTER_RSB18;

 //switch matrix multiplexer left2right_REGISTER_RSB19 MUX-1
assign left2right_REGISTER_RSB19 = REGISTER_RSB19;

 //switch matrix multiplexer left2right_REGISTER_RSB20 MUX-1
assign left2right_REGISTER_RSB20 = REGISTER_RSB20;

 //switch matrix multiplexer left2right_REGISTER_RSB21 MUX-1
assign left2right_REGISTER_RSB21 = REGISTER_RSB21;

 //switch matrix multiplexer left2right_REGISTER_RSB22 MUX-1
assign left2right_REGISTER_RSB22 = REGISTER_RSB22;

 //switch matrix multiplexer left2right_REGISTER_RSB23 MUX-1
assign left2right_REGISTER_RSB23 = REGISTER_RSB23;

 //switch matrix multiplexer left2right_REGISTER_RSB24 MUX-1
assign left2right_REGISTER_RSB24 = REGISTER_RSB24;

 //switch matrix multiplexer left2right_REGISTER_RSB25 MUX-1
assign left2right_REGISTER_RSB25 = REGISTER_RSB25;

 //switch matrix multiplexer left2right_REGISTER_RSB26 MUX-1
assign left2right_REGISTER_RSB26 = REGISTER_RSB26;

 //switch matrix multiplexer left2right_REGISTER_RSB27 MUX-1
assign left2right_REGISTER_RSB27 = REGISTER_RSB27;

 //switch matrix multiplexer left2right_REGISTER_RSB28 MUX-1
assign left2right_REGISTER_RSB28 = REGISTER_RSB28;

 //switch matrix multiplexer left2right_REGISTER_RSB29 MUX-1
assign left2right_REGISTER_RSB29 = REGISTER_RSB29;

 //switch matrix multiplexer left2right_REGISTER_RSB30 MUX-1
assign left2right_REGISTER_RSB30 = REGISTER_RSB30;

 //switch matrix multiplexer left2right_REGISTER_RSB31 MUX-1
assign left2right_REGISTER_RSB31 = REGISTER_RSB31;

 //switch matrix multiplexer REGISTER_READY MUX-7
assign REGISTER_READY_input = {VCC0,GND0,right2left_REGISTER_READY0,S1END3,S1END2,S1END1,S1END0};
cus_mux81 inst_cus_mux81_REGISTER_READY (
    .A0(REGISTER_READY_input[0]),
    .A1(REGISTER_READY_input[1]),
    .A2(REGISTER_READY_input[2]),
    .A3(REGISTER_READY_input[3]),
    .A4(REGISTER_READY_input[4]),
    .A5(REGISTER_READY_input[5]),
    .A6(REGISTER_READY_input[6]),
    .A7(GND0),
    .S0(ConfigBits[46+0]),
    .S0N(ConfigBits_N[46+0]),
    .S1(ConfigBits[46+1]),
    .S1N(ConfigBits_N[46+1]),
    .S2(ConfigBits[46+2]),
    .S2N(ConfigBits_N[46+2]),
    .X(REGISTER_READY)
);

endmodule