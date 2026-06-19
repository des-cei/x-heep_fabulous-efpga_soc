 // NumberOfConfigBits: 58
module S_CVXIF_COMMIT_RESULT_switch_matrix
    #(
        parameter NoConfigBits=58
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
        input  COMMIT_VALID,
        input  COMMIT_ID0,
        input  COMMIT_ID1,
        input  COMMIT_ID2,
        input  COMMIT_ID3,
        input  COMMIT_KILL,
        input  RESULT_READY,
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
        output  RESULT_VALID,
        output  RESULT_ID0,
        output  RESULT_ID1,
        output  RESULT_ID2,
        output  RESULT_ID3,
        output  RESULT_DATA0,
        output  RESULT_DATA1,
        output  RESULT_DATA2,
        output  RESULT_DATA3,
        output  RESULT_DATA4,
        output  RESULT_DATA5,
        output  RESULT_DATA6,
        output  RESULT_DATA7,
        output  RESULT_DATA8,
        output  RESULT_DATA9,
        output  RESULT_DATA10,
        output  RESULT_DATA11,
        output  RESULT_DATA12,
        output  RESULT_DATA13,
        output  RESULT_DATA14,
        output  RESULT_DATA15,
        output  RESULT_DATA16,
        output  RESULT_DATA17,
        output  RESULT_DATA18,
        output  RESULT_DATA19,
        output  RESULT_DATA20,
        output  RESULT_DATA21,
        output  RESULT_DATA22,
        output  RESULT_DATA23,
        output  RESULT_DATA24,
        output  RESULT_DATA25,
        output  RESULT_DATA26,
        output  RESULT_DATA27,
        output  RESULT_DATA28,
        output  RESULT_DATA29,
        output  RESULT_DATA30,
        output  RESULT_DATA31,
        output  RESULT_RD0,
        output  RESULT_RD1,
        output  RESULT_RD2,
        output  RESULT_RD3,
        output  RESULT_RD4,
        output  RESULT_WE,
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
wire[2-1:0] N2BEGb0_input;
wire[2-1:0] N2BEGb1_input;
wire[2-1:0] N2BEGb2_input;
wire[2-1:0] N2BEGb3_input;
wire[3-1:0] N2BEGb4_input;
wire[3-1:0] N2BEGb5_input;
wire[3-1:0] N2BEGb6_input;
wire[3-1:0] N2BEGb7_input;
wire[2-1:0] N4BEG0_input;
wire[2-1:0] N4BEG1_input;
wire[2-1:0] N4BEG2_input;
wire[2-1:0] N4BEG3_input;
wire[2-1:0] N4BEG4_input;
wire[2-1:0] N4BEG5_input;
wire[2-1:0] N4BEG6_input;
wire[2-1:0] N4BEG7_input;
wire[2-1:0] NN4BEG0_input;
wire[2-1:0] NN4BEG1_input;
wire[2-1:0] NN4BEG2_input;
wire[2-1:0] NN4BEG3_input;
wire[2-1:0] NN4BEG4_input;
wire[2-1:0] NN4BEG5_input;
wire[2-1:0] NN4BEG6_input;
wire[2-1:0] NN4BEG7_input;
wire[4-1:0] RESULT_VALID_input;
wire[4-1:0] RESULT_ID0_input;
wire[4-1:0] RESULT_ID1_input;
wire[4-1:0] RESULT_ID2_input;
wire[3-1:0] RESULT_ID3_input;
wire[4-1:0] RESULT_RD0_input;
wire[4-1:0] RESULT_RD1_input;
wire[4-1:0] RESULT_RD2_input;
wire[4-1:0] RESULT_RD3_input;
wire[4-1:0] RESULT_RD4_input;
wire[3-1:0] RESULT_WE_input;
 //The configuration bits (if any) are just a long shift register
 //This shift register is padded to an even number of flops/latches
 //switch matrix multiplexer N1BEG0 MUX-2
assign N1BEG0_input = {RESULT_READY,S1END3};
cus_mux21 inst_cus_mux21_N1BEG0 (
    .A0(N1BEG0_input[0]),
    .A1(N1BEG0_input[1]),
    .S(ConfigBits[0+0]),
    .X(N1BEG0)
);

 //switch matrix multiplexer N1BEG1 MUX-2
assign N1BEG1_input = {RESULT_READY,S1END2};
cus_mux21 inst_cus_mux21_N1BEG1 (
    .A0(N1BEG1_input[0]),
    .A1(N1BEG1_input[1]),
    .S(ConfigBits[1+0]),
    .X(N1BEG1)
);

 //switch matrix multiplexer N1BEG2 MUX-2
assign N1BEG2_input = {RESULT_READY,S1END1};
cus_mux21 inst_cus_mux21_N1BEG2 (
    .A0(N1BEG2_input[0]),
    .A1(N1BEG2_input[1]),
    .S(ConfigBits[2+0]),
    .X(N1BEG2)
);

 //switch matrix multiplexer N1BEG3 MUX-2
assign N1BEG3_input = {RESULT_READY,S1END0};
cus_mux21 inst_cus_mux21_N1BEG3 (
    .A0(N1BEG3_input[0]),
    .A1(N1BEG3_input[1]),
    .S(ConfigBits[3+0]),
    .X(N1BEG3)
);

 //switch matrix multiplexer N2BEG0 MUX-2
assign N2BEG0_input = {COMMIT_KILL,S2MID7};
cus_mux21 inst_cus_mux21_N2BEG0 (
    .A0(N2BEG0_input[0]),
    .A1(N2BEG0_input[1]),
    .S(ConfigBits[4+0]),
    .X(N2BEG0)
);

 //switch matrix multiplexer N2BEG1 MUX-2
assign N2BEG1_input = {COMMIT_KILL,S2MID6};
cus_mux21 inst_cus_mux21_N2BEG1 (
    .A0(N2BEG1_input[0]),
    .A1(N2BEG1_input[1]),
    .S(ConfigBits[5+0]),
    .X(N2BEG1)
);

 //switch matrix multiplexer N2BEG2 MUX-2
assign N2BEG2_input = {COMMIT_KILL,S2MID5};
cus_mux21 inst_cus_mux21_N2BEG2 (
    .A0(N2BEG2_input[0]),
    .A1(N2BEG2_input[1]),
    .S(ConfigBits[6+0]),
    .X(N2BEG2)
);

 //switch matrix multiplexer N2BEG3 MUX-2
assign N2BEG3_input = {COMMIT_KILL,S2MID4};
cus_mux21 inst_cus_mux21_N2BEG3 (
    .A0(N2BEG3_input[0]),
    .A1(N2BEG3_input[1]),
    .S(ConfigBits[7+0]),
    .X(N2BEG3)
);

 //switch matrix multiplexer N2BEG4 MUX-1
assign N2BEG4 = S2MID3;

 //switch matrix multiplexer N2BEG5 MUX-1
assign N2BEG5 = S2MID2;

 //switch matrix multiplexer N2BEG6 MUX-1
assign N2BEG6 = S2MID1;

 //switch matrix multiplexer N2BEG7 MUX-1
assign N2BEG7 = S2MID0;

 //switch matrix multiplexer N2BEGb0 MUX-2
assign N2BEGb0_input = {COMMIT_VALID,S2END7};
cus_mux21 inst_cus_mux21_N2BEGb0 (
    .A0(N2BEGb0_input[0]),
    .A1(N2BEGb0_input[1]),
    .S(ConfigBits[8+0]),
    .X(N2BEGb0)
);

 //switch matrix multiplexer N2BEGb1 MUX-2
assign N2BEGb1_input = {COMMIT_VALID,S2END6};
cus_mux21 inst_cus_mux21_N2BEGb1 (
    .A0(N2BEGb1_input[0]),
    .A1(N2BEGb1_input[1]),
    .S(ConfigBits[9+0]),
    .X(N2BEGb1)
);

 //switch matrix multiplexer N2BEGb2 MUX-2
assign N2BEGb2_input = {COMMIT_VALID,S2END5};
cus_mux21 inst_cus_mux21_N2BEGb2 (
    .A0(N2BEGb2_input[0]),
    .A1(N2BEGb2_input[1]),
    .S(ConfigBits[10+0]),
    .X(N2BEGb2)
);

 //switch matrix multiplexer N2BEGb3 MUX-2
assign N2BEGb3_input = {COMMIT_VALID,S2END4};
cus_mux21 inst_cus_mux21_N2BEGb3 (
    .A0(N2BEGb3_input[0]),
    .A1(N2BEGb3_input[1]),
    .S(ConfigBits[11+0]),
    .X(N2BEGb3)
);

 //switch matrix multiplexer N2BEGb4 MUX-3
assign N2BEGb4_input = {RESULT_READY,COMMIT_ID0,S2END3};
cus_mux41 inst_cus_mux41_N2BEGb4 (
    .A0(N2BEGb4_input[0]),
    .A1(N2BEGb4_input[1]),
    .A2(N2BEGb4_input[2]),
    .A3(GND0),
    .S0(ConfigBits[12+0]),
    .S0N(ConfigBits_N[12+0]),
    .S1(ConfigBits[12+1]),
    .S1N(ConfigBits_N[12+1]),
    .X(N2BEGb4)
);

 //switch matrix multiplexer N2BEGb5 MUX-3
assign N2BEGb5_input = {RESULT_READY,COMMIT_ID1,S2END2};
cus_mux41 inst_cus_mux41_N2BEGb5 (
    .A0(N2BEGb5_input[0]),
    .A1(N2BEGb5_input[1]),
    .A2(N2BEGb5_input[2]),
    .A3(GND0),
    .S0(ConfigBits[14+0]),
    .S0N(ConfigBits_N[14+0]),
    .S1(ConfigBits[14+1]),
    .S1N(ConfigBits_N[14+1]),
    .X(N2BEGb5)
);

 //switch matrix multiplexer N2BEGb6 MUX-3
assign N2BEGb6_input = {RESULT_READY,COMMIT_ID2,S2END1};
cus_mux41 inst_cus_mux41_N2BEGb6 (
    .A0(N2BEGb6_input[0]),
    .A1(N2BEGb6_input[1]),
    .A2(N2BEGb6_input[2]),
    .A3(GND0),
    .S0(ConfigBits[16+0]),
    .S0N(ConfigBits_N[16+0]),
    .S1(ConfigBits[16+1]),
    .S1N(ConfigBits_N[16+1]),
    .X(N2BEGb6)
);

 //switch matrix multiplexer N2BEGb7 MUX-3
assign N2BEGb7_input = {RESULT_READY,COMMIT_ID3,S2END0};
cus_mux41 inst_cus_mux41_N2BEGb7 (
    .A0(N2BEGb7_input[0]),
    .A1(N2BEGb7_input[1]),
    .A2(N2BEGb7_input[2]),
    .A3(GND0),
    .S0(ConfigBits[18+0]),
    .S0N(ConfigBits_N[18+0]),
    .S1(ConfigBits[18+1]),
    .S1N(ConfigBits_N[18+1]),
    .X(N2BEGb7)
);

 //switch matrix multiplexer N4BEG0 MUX-2
assign N4BEG0_input = {COMMIT_ID0,S4END15};
cus_mux21 inst_cus_mux21_N4BEG0 (
    .A0(N4BEG0_input[0]),
    .A1(N4BEG0_input[1]),
    .S(ConfigBits[20+0]),
    .X(N4BEG0)
);

 //switch matrix multiplexer N4BEG1 MUX-2
assign N4BEG1_input = {COMMIT_ID1,S4END14};
cus_mux21 inst_cus_mux21_N4BEG1 (
    .A0(N4BEG1_input[0]),
    .A1(N4BEG1_input[1]),
    .S(ConfigBits[21+0]),
    .X(N4BEG1)
);

 //switch matrix multiplexer N4BEG2 MUX-2
assign N4BEG2_input = {COMMIT_ID2,S4END13};
cus_mux21 inst_cus_mux21_N4BEG2 (
    .A0(N4BEG2_input[0]),
    .A1(N4BEG2_input[1]),
    .S(ConfigBits[22+0]),
    .X(N4BEG2)
);

 //switch matrix multiplexer N4BEG3 MUX-2
assign N4BEG3_input = {COMMIT_ID3,S4END12};
cus_mux21 inst_cus_mux21_N4BEG3 (
    .A0(N4BEG3_input[0]),
    .A1(N4BEG3_input[1]),
    .S(ConfigBits[23+0]),
    .X(N4BEG3)
);

 //switch matrix multiplexer N4BEG4 MUX-2
assign N4BEG4_input = {COMMIT_KILL,S4END11};
cus_mux21 inst_cus_mux21_N4BEG4 (
    .A0(N4BEG4_input[0]),
    .A1(N4BEG4_input[1]),
    .S(ConfigBits[24+0]),
    .X(N4BEG4)
);

 //switch matrix multiplexer N4BEG5 MUX-2
assign N4BEG5_input = {COMMIT_KILL,S4END10};
cus_mux21 inst_cus_mux21_N4BEG5 (
    .A0(N4BEG5_input[0]),
    .A1(N4BEG5_input[1]),
    .S(ConfigBits[25+0]),
    .X(N4BEG5)
);

 //switch matrix multiplexer N4BEG6 MUX-2
assign N4BEG6_input = {COMMIT_KILL,S4END9};
cus_mux21 inst_cus_mux21_N4BEG6 (
    .A0(N4BEG6_input[0]),
    .A1(N4BEG6_input[1]),
    .S(ConfigBits[26+0]),
    .X(N4BEG6)
);

 //switch matrix multiplexer N4BEG7 MUX-2
assign N4BEG7_input = {COMMIT_KILL,S4END8};
cus_mux21 inst_cus_mux21_N4BEG7 (
    .A0(N4BEG7_input[0]),
    .A1(N4BEG7_input[1]),
    .S(ConfigBits[27+0]),
    .X(N4BEG7)
);

 //switch matrix multiplexer N4BEG8 MUX-1
assign N4BEG8 = S4END7;

 //switch matrix multiplexer N4BEG9 MUX-1
assign N4BEG9 = S4END6;

 //switch matrix multiplexer N4BEG10 MUX-1
assign N4BEG10 = S4END5;

 //switch matrix multiplexer N4BEG11 MUX-1
assign N4BEG11 = S4END4;

 //switch matrix multiplexer N4BEG12 MUX-1
assign N4BEG12 = S4END3;

 //switch matrix multiplexer N4BEG13 MUX-1
assign N4BEG13 = S4END2;

 //switch matrix multiplexer N4BEG14 MUX-1
assign N4BEG14 = S4END1;

 //switch matrix multiplexer N4BEG15 MUX-1
assign N4BEG15 = S4END0;

 //switch matrix multiplexer NN4BEG0 MUX-2
assign NN4BEG0_input = {COMMIT_ID0,SS4END15};
cus_mux21 inst_cus_mux21_NN4BEG0 (
    .A0(NN4BEG0_input[0]),
    .A1(NN4BEG0_input[1]),
    .S(ConfigBits[28+0]),
    .X(NN4BEG0)
);

 //switch matrix multiplexer NN4BEG1 MUX-2
assign NN4BEG1_input = {COMMIT_ID1,SS4END14};
cus_mux21 inst_cus_mux21_NN4BEG1 (
    .A0(NN4BEG1_input[0]),
    .A1(NN4BEG1_input[1]),
    .S(ConfigBits[29+0]),
    .X(NN4BEG1)
);

 //switch matrix multiplexer NN4BEG2 MUX-2
assign NN4BEG2_input = {COMMIT_ID2,SS4END13};
cus_mux21 inst_cus_mux21_NN4BEG2 (
    .A0(NN4BEG2_input[0]),
    .A1(NN4BEG2_input[1]),
    .S(ConfigBits[30+0]),
    .X(NN4BEG2)
);

 //switch matrix multiplexer NN4BEG3 MUX-2
assign NN4BEG3_input = {COMMIT_ID3,SS4END12};
cus_mux21 inst_cus_mux21_NN4BEG3 (
    .A0(NN4BEG3_input[0]),
    .A1(NN4BEG3_input[1]),
    .S(ConfigBits[31+0]),
    .X(NN4BEG3)
);

 //switch matrix multiplexer NN4BEG4 MUX-2
assign NN4BEG4_input = {COMMIT_VALID,SS4END11};
cus_mux21 inst_cus_mux21_NN4BEG4 (
    .A0(NN4BEG4_input[0]),
    .A1(NN4BEG4_input[1]),
    .S(ConfigBits[32+0]),
    .X(NN4BEG4)
);

 //switch matrix multiplexer NN4BEG5 MUX-2
assign NN4BEG5_input = {COMMIT_VALID,SS4END10};
cus_mux21 inst_cus_mux21_NN4BEG5 (
    .A0(NN4BEG5_input[0]),
    .A1(NN4BEG5_input[1]),
    .S(ConfigBits[33+0]),
    .X(NN4BEG5)
);

 //switch matrix multiplexer NN4BEG6 MUX-2
assign NN4BEG6_input = {COMMIT_VALID,SS4END9};
cus_mux21 inst_cus_mux21_NN4BEG6 (
    .A0(NN4BEG6_input[0]),
    .A1(NN4BEG6_input[1]),
    .S(ConfigBits[34+0]),
    .X(NN4BEG6)
);

 //switch matrix multiplexer NN4BEG7 MUX-2
assign NN4BEG7_input = {COMMIT_VALID,SS4END8};
cus_mux21 inst_cus_mux21_NN4BEG7 (
    .A0(NN4BEG7_input[0]),
    .A1(NN4BEG7_input[1]),
    .S(ConfigBits[35+0]),
    .X(NN4BEG7)
);

 //switch matrix multiplexer NN4BEG8 MUX-1
assign NN4BEG8 = SS4END7;

 //switch matrix multiplexer NN4BEG9 MUX-1
assign NN4BEG9 = SS4END6;

 //switch matrix multiplexer NN4BEG10 MUX-1
assign NN4BEG10 = SS4END5;

 //switch matrix multiplexer NN4BEG11 MUX-1
assign NN4BEG11 = SS4END4;

 //switch matrix multiplexer NN4BEG12 MUX-1
assign NN4BEG12 = SS4END3;

 //switch matrix multiplexer NN4BEG13 MUX-1
assign NN4BEG13 = SS4END2;

 //switch matrix multiplexer NN4BEG14 MUX-1
assign NN4BEG14 = SS4END1;

 //switch matrix multiplexer NN4BEG15 MUX-1
assign NN4BEG15 = SS4END0;

 //switch matrix multiplexer Co0 MUX-1
assign Co0 = GND0;

 //switch matrix multiplexer RESULT_VALID MUX-4
assign RESULT_VALID_input = {VCC0,GND0,S2MID7,S2MID6};
cus_mux41 inst_cus_mux41_RESULT_VALID (
    .A0(RESULT_VALID_input[0]),
    .A1(RESULT_VALID_input[1]),
    .A2(RESULT_VALID_input[2]),
    .A3(RESULT_VALID_input[3]),
    .S0(ConfigBits[36+0]),
    .S0N(ConfigBits_N[36+0]),
    .S1(ConfigBits[36+1]),
    .S1N(ConfigBits_N[36+1]),
    .X(RESULT_VALID)
);

 //switch matrix multiplexer RESULT_ID0 MUX-4
assign RESULT_ID0_input = {VCC0,GND0,S2END0,S1END0};
cus_mux41 inst_cus_mux41_RESULT_ID0 (
    .A0(RESULT_ID0_input[0]),
    .A1(RESULT_ID0_input[1]),
    .A2(RESULT_ID0_input[2]),
    .A3(RESULT_ID0_input[3]),
    .S0(ConfigBits[38+0]),
    .S0N(ConfigBits_N[38+0]),
    .S1(ConfigBits[38+1]),
    .S1N(ConfigBits_N[38+1]),
    .X(RESULT_ID0)
);

 //switch matrix multiplexer RESULT_ID1 MUX-4
assign RESULT_ID1_input = {VCC0,GND0,S2END1,S1END1};
cus_mux41 inst_cus_mux41_RESULT_ID1 (
    .A0(RESULT_ID1_input[0]),
    .A1(RESULT_ID1_input[1]),
    .A2(RESULT_ID1_input[2]),
    .A3(RESULT_ID1_input[3]),
    .S0(ConfigBits[40+0]),
    .S0N(ConfigBits_N[40+0]),
    .S1(ConfigBits[40+1]),
    .S1N(ConfigBits_N[40+1]),
    .X(RESULT_ID1)
);

 //switch matrix multiplexer RESULT_ID2 MUX-4
assign RESULT_ID2_input = {VCC0,GND0,S2END2,S1END2};
cus_mux41 inst_cus_mux41_RESULT_ID2 (
    .A0(RESULT_ID2_input[0]),
    .A1(RESULT_ID2_input[1]),
    .A2(RESULT_ID2_input[2]),
    .A3(RESULT_ID2_input[3]),
    .S0(ConfigBits[42+0]),
    .S0N(ConfigBits_N[42+0]),
    .S1(ConfigBits[42+1]),
    .S1N(ConfigBits_N[42+1]),
    .X(RESULT_ID2)
);

 //switch matrix multiplexer RESULT_ID3 MUX-3
assign RESULT_ID3_input = {VCC0,GND0,S1END3};
cus_mux41 inst_cus_mux41_RESULT_ID3 (
    .A0(RESULT_ID3_input[0]),
    .A1(RESULT_ID3_input[1]),
    .A2(RESULT_ID3_input[2]),
    .A3(GND0),
    .S0(ConfigBits[44+0]),
    .S0N(ConfigBits_N[44+0]),
    .S1(ConfigBits[44+1]),
    .S1N(ConfigBits_N[44+1]),
    .X(RESULT_ID3)
);

 //switch matrix multiplexer RESULT_DATA0 MUX-1
assign RESULT_DATA0 = S4END0;

 //switch matrix multiplexer RESULT_DATA1 MUX-1
assign RESULT_DATA1 = S4END1;

 //switch matrix multiplexer RESULT_DATA2 MUX-1
assign RESULT_DATA2 = S4END2;

 //switch matrix multiplexer RESULT_DATA3 MUX-1
assign RESULT_DATA3 = S4END3;

 //switch matrix multiplexer RESULT_DATA4 MUX-1
assign RESULT_DATA4 = S4END4;

 //switch matrix multiplexer RESULT_DATA5 MUX-1
assign RESULT_DATA5 = S4END5;

 //switch matrix multiplexer RESULT_DATA6 MUX-1
assign RESULT_DATA6 = S4END6;

 //switch matrix multiplexer RESULT_DATA7 MUX-1
assign RESULT_DATA7 = S4END7;

 //switch matrix multiplexer RESULT_DATA8 MUX-1
assign RESULT_DATA8 = S4END8;

 //switch matrix multiplexer RESULT_DATA9 MUX-1
assign RESULT_DATA9 = S4END9;

 //switch matrix multiplexer RESULT_DATA10 MUX-1
assign RESULT_DATA10 = S4END10;

 //switch matrix multiplexer RESULT_DATA11 MUX-1
assign RESULT_DATA11 = S4END11;

 //switch matrix multiplexer RESULT_DATA12 MUX-1
assign RESULT_DATA12 = S4END12;

 //switch matrix multiplexer RESULT_DATA13 MUX-1
assign RESULT_DATA13 = S4END13;

 //switch matrix multiplexer RESULT_DATA14 MUX-1
assign RESULT_DATA14 = S4END14;

 //switch matrix multiplexer RESULT_DATA15 MUX-1
assign RESULT_DATA15 = S4END15;

 //switch matrix multiplexer RESULT_DATA16 MUX-1
assign RESULT_DATA16 = SS4END0;

 //switch matrix multiplexer RESULT_DATA17 MUX-1
assign RESULT_DATA17 = SS4END1;

 //switch matrix multiplexer RESULT_DATA18 MUX-1
assign RESULT_DATA18 = SS4END2;

 //switch matrix multiplexer RESULT_DATA19 MUX-1
assign RESULT_DATA19 = SS4END3;

 //switch matrix multiplexer RESULT_DATA20 MUX-1
assign RESULT_DATA20 = SS4END4;

 //switch matrix multiplexer RESULT_DATA21 MUX-1
assign RESULT_DATA21 = SS4END5;

 //switch matrix multiplexer RESULT_DATA22 MUX-1
assign RESULT_DATA22 = SS4END6;

 //switch matrix multiplexer RESULT_DATA23 MUX-1
assign RESULT_DATA23 = SS4END7;

 //switch matrix multiplexer RESULT_DATA24 MUX-1
assign RESULT_DATA24 = SS4END8;

 //switch matrix multiplexer RESULT_DATA25 MUX-1
assign RESULT_DATA25 = SS4END9;

 //switch matrix multiplexer RESULT_DATA26 MUX-1
assign RESULT_DATA26 = SS4END10;

 //switch matrix multiplexer RESULT_DATA27 MUX-1
assign RESULT_DATA27 = SS4END11;

 //switch matrix multiplexer RESULT_DATA28 MUX-1
assign RESULT_DATA28 = SS4END12;

 //switch matrix multiplexer RESULT_DATA29 MUX-1
assign RESULT_DATA29 = SS4END13;

 //switch matrix multiplexer RESULT_DATA30 MUX-1
assign RESULT_DATA30 = SS4END14;

 //switch matrix multiplexer RESULT_DATA31 MUX-1
assign RESULT_DATA31 = SS4END15;

 //switch matrix multiplexer RESULT_RD0 MUX-4
assign RESULT_RD0_input = {VCC0,GND0,S2END3,S2MID0};
cus_mux41 inst_cus_mux41_RESULT_RD0 (
    .A0(RESULT_RD0_input[0]),
    .A1(RESULT_RD0_input[1]),
    .A2(RESULT_RD0_input[2]),
    .A3(RESULT_RD0_input[3]),
    .S0(ConfigBits[46+0]),
    .S0N(ConfigBits_N[46+0]),
    .S1(ConfigBits[46+1]),
    .S1N(ConfigBits_N[46+1]),
    .X(RESULT_RD0)
);

 //switch matrix multiplexer RESULT_RD1 MUX-4
assign RESULT_RD1_input = {VCC0,GND0,S2END4,S2MID1};
cus_mux41 inst_cus_mux41_RESULT_RD1 (
    .A0(RESULT_RD1_input[0]),
    .A1(RESULT_RD1_input[1]),
    .A2(RESULT_RD1_input[2]),
    .A3(RESULT_RD1_input[3]),
    .S0(ConfigBits[48+0]),
    .S0N(ConfigBits_N[48+0]),
    .S1(ConfigBits[48+1]),
    .S1N(ConfigBits_N[48+1]),
    .X(RESULT_RD1)
);

 //switch matrix multiplexer RESULT_RD2 MUX-4
assign RESULT_RD2_input = {VCC0,GND0,S2END5,S2MID2};
cus_mux41 inst_cus_mux41_RESULT_RD2 (
    .A0(RESULT_RD2_input[0]),
    .A1(RESULT_RD2_input[1]),
    .A2(RESULT_RD2_input[2]),
    .A3(RESULT_RD2_input[3]),
    .S0(ConfigBits[50+0]),
    .S0N(ConfigBits_N[50+0]),
    .S1(ConfigBits[50+1]),
    .S1N(ConfigBits_N[50+1]),
    .X(RESULT_RD2)
);

 //switch matrix multiplexer RESULT_RD3 MUX-4
assign RESULT_RD3_input = {VCC0,GND0,S2END6,S2MID3};
cus_mux41 inst_cus_mux41_RESULT_RD3 (
    .A0(RESULT_RD3_input[0]),
    .A1(RESULT_RD3_input[1]),
    .A2(RESULT_RD3_input[2]),
    .A3(RESULT_RD3_input[3]),
    .S0(ConfigBits[52+0]),
    .S0N(ConfigBits_N[52+0]),
    .S1(ConfigBits[52+1]),
    .S1N(ConfigBits_N[52+1]),
    .X(RESULT_RD3)
);

 //switch matrix multiplexer RESULT_RD4 MUX-4
assign RESULT_RD4_input = {VCC0,GND0,S2END7,S2MID4};
cus_mux41 inst_cus_mux41_RESULT_RD4 (
    .A0(RESULT_RD4_input[0]),
    .A1(RESULT_RD4_input[1]),
    .A2(RESULT_RD4_input[2]),
    .A3(RESULT_RD4_input[3]),
    .S0(ConfigBits[54+0]),
    .S0N(ConfigBits_N[54+0]),
    .S1(ConfigBits[54+1]),
    .S1N(ConfigBits_N[54+1]),
    .X(RESULT_RD4)
);

 //switch matrix multiplexer RESULT_WE MUX-3
assign RESULT_WE_input = {VCC0,GND0,S2MID5};
cus_mux41 inst_cus_mux41_RESULT_WE (
    .A0(RESULT_WE_input[0]),
    .A1(RESULT_WE_input[1]),
    .A2(RESULT_WE_input[2]),
    .A3(GND0),
    .S0(ConfigBits[56+0]),
    .S0N(ConfigBits_N[56+0]),
    .S1(ConfigBits[56+1]),
    .S1N(ConfigBits_N[56+1]),
    .X(RESULT_WE)
);

endmodule