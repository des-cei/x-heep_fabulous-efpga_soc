 // NumberOfConfigBits: 156
module S_WIRE_IF_switch_matrix
    #(
        parameter NoConfigBits=156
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
        input  INA0,
        input  INA1,
        input  INA2,
        input  INA3,
        input  INA4,
        input  INA5,
        input  INA6,
        input  INA7,
        input  INA8,
        input  INA9,
        input  INA10,
        input  INA11,
        input  INA12,
        input  INA13,
        input  INA14,
        input  INA15,
        input  INA16,
        input  INA17,
        input  INA18,
        input  INA19,
        input  INA20,
        input  INA21,
        input  INA22,
        input  INA23,
        input  INA24,
        input  INA25,
        input  INA26,
        input  INA27,
        input  INA28,
        input  INA29,
        input  INA30,
        input  INA31,
        input  INB0,
        input  INB1,
        input  INB2,
        input  INB3,
        input  INB4,
        input  INB5,
        input  INB6,
        input  INB7,
        input  INC0,
        input  INC1,
        input  INC2,
        input  INC3,
        input  INC4,
        input  INC5,
        input  INC6,
        input  INC7,
        input  IND0,
        input  IND1,
        input  IND2,
        input  IND3,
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
        output  OUTA0,
        output  OUTA1,
        output  OUTA2,
        output  OUTA3,
        output  OUTA4,
        output  OUTA5,
        output  OUTA6,
        output  OUTA7,
        output  OUTA8,
        output  OUTA9,
        output  OUTA10,
        output  OUTA11,
        output  OUTA12,
        output  OUTA13,
        output  OUTA14,
        output  OUTA15,
        output  OUTA16,
        output  OUTA17,
        output  OUTA18,
        output  OUTA19,
        output  OUTA20,
        output  OUTA21,
        output  OUTA22,
        output  OUTA23,
        output  OUTA24,
        output  OUTA25,
        output  OUTA26,
        output  OUTA27,
        output  OUTA28,
        output  OUTA29,
        output  OUTA30,
        output  OUTA31,
        output  OUTB0,
        output  OUTB1,
        output  OUTB2,
        output  OUTB3,
        output  OUTB4,
        output  OUTB5,
        output  OUTB6,
        output  OUTB7,
        output  OUTC0,
        output  OUTC1,
        output  OUTC2,
        output  OUTC3,
        output  OUTC4,
        output  OUTC5,
        output  OUTC6,
        output  OUTC7,
        output  OUTD0,
        output  OUTD1,
        output  OUTD2,
        output  OUTD3,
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
wire[2-1:0] N2BEG6_input;
wire[2-1:0] N2BEG7_input;
wire[2-1:0] N2BEGb0_input;
wire[2-1:0] N2BEGb1_input;
wire[2-1:0] N2BEGb2_input;
wire[2-1:0] N2BEGb3_input;
wire[2-1:0] N2BEGb4_input;
wire[2-1:0] N2BEGb5_input;
wire[2-1:0] N2BEGb6_input;
wire[2-1:0] N2BEGb7_input;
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
wire[3-1:0] OUTA0_input;
wire[3-1:0] OUTA1_input;
wire[3-1:0] OUTA2_input;
wire[3-1:0] OUTA3_input;
wire[3-1:0] OUTA4_input;
wire[3-1:0] OUTA5_input;
wire[3-1:0] OUTA6_input;
wire[3-1:0] OUTA7_input;
wire[3-1:0] OUTA8_input;
wire[3-1:0] OUTA9_input;
wire[3-1:0] OUTA10_input;
wire[3-1:0] OUTA11_input;
wire[3-1:0] OUTA12_input;
wire[3-1:0] OUTA13_input;
wire[3-1:0] OUTA14_input;
wire[3-1:0] OUTA15_input;
wire[3-1:0] OUTA16_input;
wire[3-1:0] OUTA17_input;
wire[3-1:0] OUTA18_input;
wire[3-1:0] OUTA19_input;
wire[3-1:0] OUTA20_input;
wire[3-1:0] OUTA21_input;
wire[3-1:0] OUTA22_input;
wire[3-1:0] OUTA23_input;
wire[3-1:0] OUTA24_input;
wire[3-1:0] OUTA25_input;
wire[3-1:0] OUTA26_input;
wire[3-1:0] OUTA27_input;
wire[3-1:0] OUTA28_input;
wire[3-1:0] OUTA29_input;
wire[3-1:0] OUTA30_input;
wire[3-1:0] OUTA31_input;
wire[3-1:0] OUTB0_input;
wire[3-1:0] OUTB1_input;
wire[3-1:0] OUTB2_input;
wire[3-1:0] OUTB3_input;
wire[3-1:0] OUTB4_input;
wire[3-1:0] OUTB5_input;
wire[3-1:0] OUTB6_input;
wire[3-1:0] OUTB7_input;
wire[3-1:0] OUTC0_input;
wire[3-1:0] OUTC1_input;
wire[3-1:0] OUTC2_input;
wire[3-1:0] OUTC3_input;
wire[3-1:0] OUTC4_input;
wire[3-1:0] OUTC5_input;
wire[3-1:0] OUTC6_input;
wire[3-1:0] OUTC7_input;
wire[3-1:0] OUTD0_input;
wire[3-1:0] OUTD1_input;
wire[3-1:0] OUTD2_input;
wire[3-1:0] OUTD3_input;
 //The configuration bits (if any) are just a long shift register
 //This shift register is padded to an even number of flops/latches
 //switch matrix multiplexer N1BEG0 MUX-2
assign N1BEG0_input = {IND0,S1END3};
cus_mux21 inst_cus_mux21_N1BEG0 (
    .A0(N1BEG0_input[0]),
    .A1(N1BEG0_input[1]),
    .S(ConfigBits[0+0]),
    .X(N1BEG0)
);

 //switch matrix multiplexer N1BEG1 MUX-2
assign N1BEG1_input = {IND1,S1END2};
cus_mux21 inst_cus_mux21_N1BEG1 (
    .A0(N1BEG1_input[0]),
    .A1(N1BEG1_input[1]),
    .S(ConfigBits[1+0]),
    .X(N1BEG1)
);

 //switch matrix multiplexer N1BEG2 MUX-2
assign N1BEG2_input = {IND2,S1END1};
cus_mux21 inst_cus_mux21_N1BEG2 (
    .A0(N1BEG2_input[0]),
    .A1(N1BEG2_input[1]),
    .S(ConfigBits[2+0]),
    .X(N1BEG2)
);

 //switch matrix multiplexer N1BEG3 MUX-2
assign N1BEG3_input = {IND3,S1END0};
cus_mux21 inst_cus_mux21_N1BEG3 (
    .A0(N1BEG3_input[0]),
    .A1(N1BEG3_input[1]),
    .S(ConfigBits[3+0]),
    .X(N1BEG3)
);

 //switch matrix multiplexer N2BEG0 MUX-2
assign N2BEG0_input = {INC0,S2MID7};
cus_mux21 inst_cus_mux21_N2BEG0 (
    .A0(N2BEG0_input[0]),
    .A1(N2BEG0_input[1]),
    .S(ConfigBits[4+0]),
    .X(N2BEG0)
);

 //switch matrix multiplexer N2BEG1 MUX-2
assign N2BEG1_input = {INC1,S2MID6};
cus_mux21 inst_cus_mux21_N2BEG1 (
    .A0(N2BEG1_input[0]),
    .A1(N2BEG1_input[1]),
    .S(ConfigBits[5+0]),
    .X(N2BEG1)
);

 //switch matrix multiplexer N2BEG2 MUX-2
assign N2BEG2_input = {INC2,S2MID5};
cus_mux21 inst_cus_mux21_N2BEG2 (
    .A0(N2BEG2_input[0]),
    .A1(N2BEG2_input[1]),
    .S(ConfigBits[6+0]),
    .X(N2BEG2)
);

 //switch matrix multiplexer N2BEG3 MUX-2
assign N2BEG3_input = {INC3,S2MID4};
cus_mux21 inst_cus_mux21_N2BEG3 (
    .A0(N2BEG3_input[0]),
    .A1(N2BEG3_input[1]),
    .S(ConfigBits[7+0]),
    .X(N2BEG3)
);

 //switch matrix multiplexer N2BEG4 MUX-2
assign N2BEG4_input = {INC4,S2MID3};
cus_mux21 inst_cus_mux21_N2BEG4 (
    .A0(N2BEG4_input[0]),
    .A1(N2BEG4_input[1]),
    .S(ConfigBits[8+0]),
    .X(N2BEG4)
);

 //switch matrix multiplexer N2BEG5 MUX-2
assign N2BEG5_input = {INC5,S2MID2};
cus_mux21 inst_cus_mux21_N2BEG5 (
    .A0(N2BEG5_input[0]),
    .A1(N2BEG5_input[1]),
    .S(ConfigBits[9+0]),
    .X(N2BEG5)
);

 //switch matrix multiplexer N2BEG6 MUX-2
assign N2BEG6_input = {INC6,S2MID1};
cus_mux21 inst_cus_mux21_N2BEG6 (
    .A0(N2BEG6_input[0]),
    .A1(N2BEG6_input[1]),
    .S(ConfigBits[10+0]),
    .X(N2BEG6)
);

 //switch matrix multiplexer N2BEG7 MUX-2
assign N2BEG7_input = {INC7,S2MID0};
cus_mux21 inst_cus_mux21_N2BEG7 (
    .A0(N2BEG7_input[0]),
    .A1(N2BEG7_input[1]),
    .S(ConfigBits[11+0]),
    .X(N2BEG7)
);

 //switch matrix multiplexer N2BEGb0 MUX-2
assign N2BEGb0_input = {INB0,S2END7};
cus_mux21 inst_cus_mux21_N2BEGb0 (
    .A0(N2BEGb0_input[0]),
    .A1(N2BEGb0_input[1]),
    .S(ConfigBits[12+0]),
    .X(N2BEGb0)
);

 //switch matrix multiplexer N2BEGb1 MUX-2
assign N2BEGb1_input = {INB1,S2END6};
cus_mux21 inst_cus_mux21_N2BEGb1 (
    .A0(N2BEGb1_input[0]),
    .A1(N2BEGb1_input[1]),
    .S(ConfigBits[13+0]),
    .X(N2BEGb1)
);

 //switch matrix multiplexer N2BEGb2 MUX-2
assign N2BEGb2_input = {INB2,S2END5};
cus_mux21 inst_cus_mux21_N2BEGb2 (
    .A0(N2BEGb2_input[0]),
    .A1(N2BEGb2_input[1]),
    .S(ConfigBits[14+0]),
    .X(N2BEGb2)
);

 //switch matrix multiplexer N2BEGb3 MUX-2
assign N2BEGb3_input = {INB3,S2END4};
cus_mux21 inst_cus_mux21_N2BEGb3 (
    .A0(N2BEGb3_input[0]),
    .A1(N2BEGb3_input[1]),
    .S(ConfigBits[15+0]),
    .X(N2BEGb3)
);

 //switch matrix multiplexer N2BEGb4 MUX-2
assign N2BEGb4_input = {INB4,S2END3};
cus_mux21 inst_cus_mux21_N2BEGb4 (
    .A0(N2BEGb4_input[0]),
    .A1(N2BEGb4_input[1]),
    .S(ConfigBits[16+0]),
    .X(N2BEGb4)
);

 //switch matrix multiplexer N2BEGb5 MUX-2
assign N2BEGb5_input = {INB5,S2END2};
cus_mux21 inst_cus_mux21_N2BEGb5 (
    .A0(N2BEGb5_input[0]),
    .A1(N2BEGb5_input[1]),
    .S(ConfigBits[17+0]),
    .X(N2BEGb5)
);

 //switch matrix multiplexer N2BEGb6 MUX-2
assign N2BEGb6_input = {INB6,S2END1};
cus_mux21 inst_cus_mux21_N2BEGb6 (
    .A0(N2BEGb6_input[0]),
    .A1(N2BEGb6_input[1]),
    .S(ConfigBits[18+0]),
    .X(N2BEGb6)
);

 //switch matrix multiplexer N2BEGb7 MUX-2
assign N2BEGb7_input = {INB7,S2END0};
cus_mux21 inst_cus_mux21_N2BEGb7 (
    .A0(N2BEGb7_input[0]),
    .A1(N2BEGb7_input[1]),
    .S(ConfigBits[19+0]),
    .X(N2BEGb7)
);

 //switch matrix multiplexer N4BEG0 MUX-2
assign N4BEG0_input = {INA0,S4END15};
cus_mux21 inst_cus_mux21_N4BEG0 (
    .A0(N4BEG0_input[0]),
    .A1(N4BEG0_input[1]),
    .S(ConfigBits[20+0]),
    .X(N4BEG0)
);

 //switch matrix multiplexer N4BEG1 MUX-2
assign N4BEG1_input = {INA1,S4END14};
cus_mux21 inst_cus_mux21_N4BEG1 (
    .A0(N4BEG1_input[0]),
    .A1(N4BEG1_input[1]),
    .S(ConfigBits[21+0]),
    .X(N4BEG1)
);

 //switch matrix multiplexer N4BEG2 MUX-2
assign N4BEG2_input = {INA2,S4END13};
cus_mux21 inst_cus_mux21_N4BEG2 (
    .A0(N4BEG2_input[0]),
    .A1(N4BEG2_input[1]),
    .S(ConfigBits[22+0]),
    .X(N4BEG2)
);

 //switch matrix multiplexer N4BEG3 MUX-2
assign N4BEG3_input = {INA3,S4END12};
cus_mux21 inst_cus_mux21_N4BEG3 (
    .A0(N4BEG3_input[0]),
    .A1(N4BEG3_input[1]),
    .S(ConfigBits[23+0]),
    .X(N4BEG3)
);

 //switch matrix multiplexer N4BEG4 MUX-2
assign N4BEG4_input = {INA4,S4END11};
cus_mux21 inst_cus_mux21_N4BEG4 (
    .A0(N4BEG4_input[0]),
    .A1(N4BEG4_input[1]),
    .S(ConfigBits[24+0]),
    .X(N4BEG4)
);

 //switch matrix multiplexer N4BEG5 MUX-2
assign N4BEG5_input = {INA5,S4END10};
cus_mux21 inst_cus_mux21_N4BEG5 (
    .A0(N4BEG5_input[0]),
    .A1(N4BEG5_input[1]),
    .S(ConfigBits[25+0]),
    .X(N4BEG5)
);

 //switch matrix multiplexer N4BEG6 MUX-2
assign N4BEG6_input = {INA6,S4END9};
cus_mux21 inst_cus_mux21_N4BEG6 (
    .A0(N4BEG6_input[0]),
    .A1(N4BEG6_input[1]),
    .S(ConfigBits[26+0]),
    .X(N4BEG6)
);

 //switch matrix multiplexer N4BEG7 MUX-2
assign N4BEG7_input = {INA7,S4END8};
cus_mux21 inst_cus_mux21_N4BEG7 (
    .A0(N4BEG7_input[0]),
    .A1(N4BEG7_input[1]),
    .S(ConfigBits[27+0]),
    .X(N4BEG7)
);

 //switch matrix multiplexer N4BEG8 MUX-2
assign N4BEG8_input = {INA8,S4END7};
cus_mux21 inst_cus_mux21_N4BEG8 (
    .A0(N4BEG8_input[0]),
    .A1(N4BEG8_input[1]),
    .S(ConfigBits[28+0]),
    .X(N4BEG8)
);

 //switch matrix multiplexer N4BEG9 MUX-2
assign N4BEG9_input = {INA9,S4END6};
cus_mux21 inst_cus_mux21_N4BEG9 (
    .A0(N4BEG9_input[0]),
    .A1(N4BEG9_input[1]),
    .S(ConfigBits[29+0]),
    .X(N4BEG9)
);

 //switch matrix multiplexer N4BEG10 MUX-2
assign N4BEG10_input = {INA10,S4END5};
cus_mux21 inst_cus_mux21_N4BEG10 (
    .A0(N4BEG10_input[0]),
    .A1(N4BEG10_input[1]),
    .S(ConfigBits[30+0]),
    .X(N4BEG10)
);

 //switch matrix multiplexer N4BEG11 MUX-2
assign N4BEG11_input = {INA11,S4END4};
cus_mux21 inst_cus_mux21_N4BEG11 (
    .A0(N4BEG11_input[0]),
    .A1(N4BEG11_input[1]),
    .S(ConfigBits[31+0]),
    .X(N4BEG11)
);

 //switch matrix multiplexer N4BEG12 MUX-2
assign N4BEG12_input = {INA12,S4END3};
cus_mux21 inst_cus_mux21_N4BEG12 (
    .A0(N4BEG12_input[0]),
    .A1(N4BEG12_input[1]),
    .S(ConfigBits[32+0]),
    .X(N4BEG12)
);

 //switch matrix multiplexer N4BEG13 MUX-2
assign N4BEG13_input = {INA13,S4END2};
cus_mux21 inst_cus_mux21_N4BEG13 (
    .A0(N4BEG13_input[0]),
    .A1(N4BEG13_input[1]),
    .S(ConfigBits[33+0]),
    .X(N4BEG13)
);

 //switch matrix multiplexer N4BEG14 MUX-2
assign N4BEG14_input = {INA14,S4END1};
cus_mux21 inst_cus_mux21_N4BEG14 (
    .A0(N4BEG14_input[0]),
    .A1(N4BEG14_input[1]),
    .S(ConfigBits[34+0]),
    .X(N4BEG14)
);

 //switch matrix multiplexer N4BEG15 MUX-2
assign N4BEG15_input = {INA15,S4END0};
cus_mux21 inst_cus_mux21_N4BEG15 (
    .A0(N4BEG15_input[0]),
    .A1(N4BEG15_input[1]),
    .S(ConfigBits[35+0]),
    .X(N4BEG15)
);

 //switch matrix multiplexer NN4BEG0 MUX-2
assign NN4BEG0_input = {INA16,SS4END15};
cus_mux21 inst_cus_mux21_NN4BEG0 (
    .A0(NN4BEG0_input[0]),
    .A1(NN4BEG0_input[1]),
    .S(ConfigBits[36+0]),
    .X(NN4BEG0)
);

 //switch matrix multiplexer NN4BEG1 MUX-2
assign NN4BEG1_input = {INA17,SS4END14};
cus_mux21 inst_cus_mux21_NN4BEG1 (
    .A0(NN4BEG1_input[0]),
    .A1(NN4BEG1_input[1]),
    .S(ConfigBits[37+0]),
    .X(NN4BEG1)
);

 //switch matrix multiplexer NN4BEG2 MUX-2
assign NN4BEG2_input = {INA18,SS4END13};
cus_mux21 inst_cus_mux21_NN4BEG2 (
    .A0(NN4BEG2_input[0]),
    .A1(NN4BEG2_input[1]),
    .S(ConfigBits[38+0]),
    .X(NN4BEG2)
);

 //switch matrix multiplexer NN4BEG3 MUX-2
assign NN4BEG3_input = {INA19,SS4END12};
cus_mux21 inst_cus_mux21_NN4BEG3 (
    .A0(NN4BEG3_input[0]),
    .A1(NN4BEG3_input[1]),
    .S(ConfigBits[39+0]),
    .X(NN4BEG3)
);

 //switch matrix multiplexer NN4BEG4 MUX-2
assign NN4BEG4_input = {INA20,SS4END11};
cus_mux21 inst_cus_mux21_NN4BEG4 (
    .A0(NN4BEG4_input[0]),
    .A1(NN4BEG4_input[1]),
    .S(ConfigBits[40+0]),
    .X(NN4BEG4)
);

 //switch matrix multiplexer NN4BEG5 MUX-2
assign NN4BEG5_input = {INA21,SS4END10};
cus_mux21 inst_cus_mux21_NN4BEG5 (
    .A0(NN4BEG5_input[0]),
    .A1(NN4BEG5_input[1]),
    .S(ConfigBits[41+0]),
    .X(NN4BEG5)
);

 //switch matrix multiplexer NN4BEG6 MUX-2
assign NN4BEG6_input = {INA22,SS4END9};
cus_mux21 inst_cus_mux21_NN4BEG6 (
    .A0(NN4BEG6_input[0]),
    .A1(NN4BEG6_input[1]),
    .S(ConfigBits[42+0]),
    .X(NN4BEG6)
);

 //switch matrix multiplexer NN4BEG7 MUX-2
assign NN4BEG7_input = {INA23,SS4END8};
cus_mux21 inst_cus_mux21_NN4BEG7 (
    .A0(NN4BEG7_input[0]),
    .A1(NN4BEG7_input[1]),
    .S(ConfigBits[43+0]),
    .X(NN4BEG7)
);

 //switch matrix multiplexer NN4BEG8 MUX-2
assign NN4BEG8_input = {INA24,SS4END7};
cus_mux21 inst_cus_mux21_NN4BEG8 (
    .A0(NN4BEG8_input[0]),
    .A1(NN4BEG8_input[1]),
    .S(ConfigBits[44+0]),
    .X(NN4BEG8)
);

 //switch matrix multiplexer NN4BEG9 MUX-2
assign NN4BEG9_input = {INA25,SS4END6};
cus_mux21 inst_cus_mux21_NN4BEG9 (
    .A0(NN4BEG9_input[0]),
    .A1(NN4BEG9_input[1]),
    .S(ConfigBits[45+0]),
    .X(NN4BEG9)
);

 //switch matrix multiplexer NN4BEG10 MUX-2
assign NN4BEG10_input = {INA26,SS4END5};
cus_mux21 inst_cus_mux21_NN4BEG10 (
    .A0(NN4BEG10_input[0]),
    .A1(NN4BEG10_input[1]),
    .S(ConfigBits[46+0]),
    .X(NN4BEG10)
);

 //switch matrix multiplexer NN4BEG11 MUX-2
assign NN4BEG11_input = {INA27,SS4END4};
cus_mux21 inst_cus_mux21_NN4BEG11 (
    .A0(NN4BEG11_input[0]),
    .A1(NN4BEG11_input[1]),
    .S(ConfigBits[47+0]),
    .X(NN4BEG11)
);

 //switch matrix multiplexer NN4BEG12 MUX-2
assign NN4BEG12_input = {INA28,SS4END3};
cus_mux21 inst_cus_mux21_NN4BEG12 (
    .A0(NN4BEG12_input[0]),
    .A1(NN4BEG12_input[1]),
    .S(ConfigBits[48+0]),
    .X(NN4BEG12)
);

 //switch matrix multiplexer NN4BEG13 MUX-2
assign NN4BEG13_input = {INA29,SS4END2};
cus_mux21 inst_cus_mux21_NN4BEG13 (
    .A0(NN4BEG13_input[0]),
    .A1(NN4BEG13_input[1]),
    .S(ConfigBits[49+0]),
    .X(NN4BEG13)
);

 //switch matrix multiplexer NN4BEG14 MUX-2
assign NN4BEG14_input = {INA30,SS4END1};
cus_mux21 inst_cus_mux21_NN4BEG14 (
    .A0(NN4BEG14_input[0]),
    .A1(NN4BEG14_input[1]),
    .S(ConfigBits[50+0]),
    .X(NN4BEG14)
);

 //switch matrix multiplexer NN4BEG15 MUX-2
assign NN4BEG15_input = {INA31,SS4END0};
cus_mux21 inst_cus_mux21_NN4BEG15 (
    .A0(NN4BEG15_input[0]),
    .A1(NN4BEG15_input[1]),
    .S(ConfigBits[51+0]),
    .X(NN4BEG15)
);

 //switch matrix multiplexer Co0 MUX-1
assign Co0 = GND0;

 //switch matrix multiplexer OUTA0 MUX-3
assign OUTA0_input = {VCC0,GND0,S4END0};
cus_mux41 inst_cus_mux41_OUTA0 (
    .A0(OUTA0_input[0]),
    .A1(OUTA0_input[1]),
    .A2(OUTA0_input[2]),
    .A3(GND0),
    .S0(ConfigBits[52+0]),
    .S0N(ConfigBits_N[52+0]),
    .S1(ConfigBits[52+1]),
    .S1N(ConfigBits_N[52+1]),
    .X(OUTA0)
);

 //switch matrix multiplexer OUTA1 MUX-3
assign OUTA1_input = {VCC0,GND0,S4END1};
cus_mux41 inst_cus_mux41_OUTA1 (
    .A0(OUTA1_input[0]),
    .A1(OUTA1_input[1]),
    .A2(OUTA1_input[2]),
    .A3(GND0),
    .S0(ConfigBits[54+0]),
    .S0N(ConfigBits_N[54+0]),
    .S1(ConfigBits[54+1]),
    .S1N(ConfigBits_N[54+1]),
    .X(OUTA1)
);

 //switch matrix multiplexer OUTA2 MUX-3
assign OUTA2_input = {VCC0,GND0,S4END2};
cus_mux41 inst_cus_mux41_OUTA2 (
    .A0(OUTA2_input[0]),
    .A1(OUTA2_input[1]),
    .A2(OUTA2_input[2]),
    .A3(GND0),
    .S0(ConfigBits[56+0]),
    .S0N(ConfigBits_N[56+0]),
    .S1(ConfigBits[56+1]),
    .S1N(ConfigBits_N[56+1]),
    .X(OUTA2)
);

 //switch matrix multiplexer OUTA3 MUX-3
assign OUTA3_input = {VCC0,GND0,S4END3};
cus_mux41 inst_cus_mux41_OUTA3 (
    .A0(OUTA3_input[0]),
    .A1(OUTA3_input[1]),
    .A2(OUTA3_input[2]),
    .A3(GND0),
    .S0(ConfigBits[58+0]),
    .S0N(ConfigBits_N[58+0]),
    .S1(ConfigBits[58+1]),
    .S1N(ConfigBits_N[58+1]),
    .X(OUTA3)
);

 //switch matrix multiplexer OUTA4 MUX-3
assign OUTA4_input = {VCC0,GND0,S4END4};
cus_mux41 inst_cus_mux41_OUTA4 (
    .A0(OUTA4_input[0]),
    .A1(OUTA4_input[1]),
    .A2(OUTA4_input[2]),
    .A3(GND0),
    .S0(ConfigBits[60+0]),
    .S0N(ConfigBits_N[60+0]),
    .S1(ConfigBits[60+1]),
    .S1N(ConfigBits_N[60+1]),
    .X(OUTA4)
);

 //switch matrix multiplexer OUTA5 MUX-3
assign OUTA5_input = {VCC0,GND0,S4END5};
cus_mux41 inst_cus_mux41_OUTA5 (
    .A0(OUTA5_input[0]),
    .A1(OUTA5_input[1]),
    .A2(OUTA5_input[2]),
    .A3(GND0),
    .S0(ConfigBits[62+0]),
    .S0N(ConfigBits_N[62+0]),
    .S1(ConfigBits[62+1]),
    .S1N(ConfigBits_N[62+1]),
    .X(OUTA5)
);

 //switch matrix multiplexer OUTA6 MUX-3
assign OUTA6_input = {VCC0,GND0,S4END6};
cus_mux41 inst_cus_mux41_OUTA6 (
    .A0(OUTA6_input[0]),
    .A1(OUTA6_input[1]),
    .A2(OUTA6_input[2]),
    .A3(GND0),
    .S0(ConfigBits[64+0]),
    .S0N(ConfigBits_N[64+0]),
    .S1(ConfigBits[64+1]),
    .S1N(ConfigBits_N[64+1]),
    .X(OUTA6)
);

 //switch matrix multiplexer OUTA7 MUX-3
assign OUTA7_input = {VCC0,GND0,S4END7};
cus_mux41 inst_cus_mux41_OUTA7 (
    .A0(OUTA7_input[0]),
    .A1(OUTA7_input[1]),
    .A2(OUTA7_input[2]),
    .A3(GND0),
    .S0(ConfigBits[66+0]),
    .S0N(ConfigBits_N[66+0]),
    .S1(ConfigBits[66+1]),
    .S1N(ConfigBits_N[66+1]),
    .X(OUTA7)
);

 //switch matrix multiplexer OUTA8 MUX-3
assign OUTA8_input = {VCC0,GND0,S4END8};
cus_mux41 inst_cus_mux41_OUTA8 (
    .A0(OUTA8_input[0]),
    .A1(OUTA8_input[1]),
    .A2(OUTA8_input[2]),
    .A3(GND0),
    .S0(ConfigBits[68+0]),
    .S0N(ConfigBits_N[68+0]),
    .S1(ConfigBits[68+1]),
    .S1N(ConfigBits_N[68+1]),
    .X(OUTA8)
);

 //switch matrix multiplexer OUTA9 MUX-3
assign OUTA9_input = {VCC0,GND0,S4END9};
cus_mux41 inst_cus_mux41_OUTA9 (
    .A0(OUTA9_input[0]),
    .A1(OUTA9_input[1]),
    .A2(OUTA9_input[2]),
    .A3(GND0),
    .S0(ConfigBits[70+0]),
    .S0N(ConfigBits_N[70+0]),
    .S1(ConfigBits[70+1]),
    .S1N(ConfigBits_N[70+1]),
    .X(OUTA9)
);

 //switch matrix multiplexer OUTA10 MUX-3
assign OUTA10_input = {VCC0,GND0,S4END10};
cus_mux41 inst_cus_mux41_OUTA10 (
    .A0(OUTA10_input[0]),
    .A1(OUTA10_input[1]),
    .A2(OUTA10_input[2]),
    .A3(GND0),
    .S0(ConfigBits[72+0]),
    .S0N(ConfigBits_N[72+0]),
    .S1(ConfigBits[72+1]),
    .S1N(ConfigBits_N[72+1]),
    .X(OUTA10)
);

 //switch matrix multiplexer OUTA11 MUX-3
assign OUTA11_input = {VCC0,GND0,S4END11};
cus_mux41 inst_cus_mux41_OUTA11 (
    .A0(OUTA11_input[0]),
    .A1(OUTA11_input[1]),
    .A2(OUTA11_input[2]),
    .A3(GND0),
    .S0(ConfigBits[74+0]),
    .S0N(ConfigBits_N[74+0]),
    .S1(ConfigBits[74+1]),
    .S1N(ConfigBits_N[74+1]),
    .X(OUTA11)
);

 //switch matrix multiplexer OUTA12 MUX-3
assign OUTA12_input = {VCC0,GND0,S4END12};
cus_mux41 inst_cus_mux41_OUTA12 (
    .A0(OUTA12_input[0]),
    .A1(OUTA12_input[1]),
    .A2(OUTA12_input[2]),
    .A3(GND0),
    .S0(ConfigBits[76+0]),
    .S0N(ConfigBits_N[76+0]),
    .S1(ConfigBits[76+1]),
    .S1N(ConfigBits_N[76+1]),
    .X(OUTA12)
);

 //switch matrix multiplexer OUTA13 MUX-3
assign OUTA13_input = {VCC0,GND0,S4END13};
cus_mux41 inst_cus_mux41_OUTA13 (
    .A0(OUTA13_input[0]),
    .A1(OUTA13_input[1]),
    .A2(OUTA13_input[2]),
    .A3(GND0),
    .S0(ConfigBits[78+0]),
    .S0N(ConfigBits_N[78+0]),
    .S1(ConfigBits[78+1]),
    .S1N(ConfigBits_N[78+1]),
    .X(OUTA13)
);

 //switch matrix multiplexer OUTA14 MUX-3
assign OUTA14_input = {VCC0,GND0,S4END14};
cus_mux41 inst_cus_mux41_OUTA14 (
    .A0(OUTA14_input[0]),
    .A1(OUTA14_input[1]),
    .A2(OUTA14_input[2]),
    .A3(GND0),
    .S0(ConfigBits[80+0]),
    .S0N(ConfigBits_N[80+0]),
    .S1(ConfigBits[80+1]),
    .S1N(ConfigBits_N[80+1]),
    .X(OUTA14)
);

 //switch matrix multiplexer OUTA15 MUX-3
assign OUTA15_input = {VCC0,GND0,S4END15};
cus_mux41 inst_cus_mux41_OUTA15 (
    .A0(OUTA15_input[0]),
    .A1(OUTA15_input[1]),
    .A2(OUTA15_input[2]),
    .A3(GND0),
    .S0(ConfigBits[82+0]),
    .S0N(ConfigBits_N[82+0]),
    .S1(ConfigBits[82+1]),
    .S1N(ConfigBits_N[82+1]),
    .X(OUTA15)
);

 //switch matrix multiplexer OUTA16 MUX-3
assign OUTA16_input = {VCC0,GND0,SS4END0};
cus_mux41 inst_cus_mux41_OUTA16 (
    .A0(OUTA16_input[0]),
    .A1(OUTA16_input[1]),
    .A2(OUTA16_input[2]),
    .A3(GND0),
    .S0(ConfigBits[84+0]),
    .S0N(ConfigBits_N[84+0]),
    .S1(ConfigBits[84+1]),
    .S1N(ConfigBits_N[84+1]),
    .X(OUTA16)
);

 //switch matrix multiplexer OUTA17 MUX-3
assign OUTA17_input = {VCC0,GND0,SS4END1};
cus_mux41 inst_cus_mux41_OUTA17 (
    .A0(OUTA17_input[0]),
    .A1(OUTA17_input[1]),
    .A2(OUTA17_input[2]),
    .A3(GND0),
    .S0(ConfigBits[86+0]),
    .S0N(ConfigBits_N[86+0]),
    .S1(ConfigBits[86+1]),
    .S1N(ConfigBits_N[86+1]),
    .X(OUTA17)
);

 //switch matrix multiplexer OUTA18 MUX-3
assign OUTA18_input = {VCC0,GND0,SS4END2};
cus_mux41 inst_cus_mux41_OUTA18 (
    .A0(OUTA18_input[0]),
    .A1(OUTA18_input[1]),
    .A2(OUTA18_input[2]),
    .A3(GND0),
    .S0(ConfigBits[88+0]),
    .S0N(ConfigBits_N[88+0]),
    .S1(ConfigBits[88+1]),
    .S1N(ConfigBits_N[88+1]),
    .X(OUTA18)
);

 //switch matrix multiplexer OUTA19 MUX-3
assign OUTA19_input = {VCC0,GND0,SS4END3};
cus_mux41 inst_cus_mux41_OUTA19 (
    .A0(OUTA19_input[0]),
    .A1(OUTA19_input[1]),
    .A2(OUTA19_input[2]),
    .A3(GND0),
    .S0(ConfigBits[90+0]),
    .S0N(ConfigBits_N[90+0]),
    .S1(ConfigBits[90+1]),
    .S1N(ConfigBits_N[90+1]),
    .X(OUTA19)
);

 //switch matrix multiplexer OUTA20 MUX-3
assign OUTA20_input = {VCC0,GND0,SS4END4};
cus_mux41 inst_cus_mux41_OUTA20 (
    .A0(OUTA20_input[0]),
    .A1(OUTA20_input[1]),
    .A2(OUTA20_input[2]),
    .A3(GND0),
    .S0(ConfigBits[92+0]),
    .S0N(ConfigBits_N[92+0]),
    .S1(ConfigBits[92+1]),
    .S1N(ConfigBits_N[92+1]),
    .X(OUTA20)
);

 //switch matrix multiplexer OUTA21 MUX-3
assign OUTA21_input = {VCC0,GND0,SS4END5};
cus_mux41 inst_cus_mux41_OUTA21 (
    .A0(OUTA21_input[0]),
    .A1(OUTA21_input[1]),
    .A2(OUTA21_input[2]),
    .A3(GND0),
    .S0(ConfigBits[94+0]),
    .S0N(ConfigBits_N[94+0]),
    .S1(ConfigBits[94+1]),
    .S1N(ConfigBits_N[94+1]),
    .X(OUTA21)
);

 //switch matrix multiplexer OUTA22 MUX-3
assign OUTA22_input = {VCC0,GND0,SS4END6};
cus_mux41 inst_cus_mux41_OUTA22 (
    .A0(OUTA22_input[0]),
    .A1(OUTA22_input[1]),
    .A2(OUTA22_input[2]),
    .A3(GND0),
    .S0(ConfigBits[96+0]),
    .S0N(ConfigBits_N[96+0]),
    .S1(ConfigBits[96+1]),
    .S1N(ConfigBits_N[96+1]),
    .X(OUTA22)
);

 //switch matrix multiplexer OUTA23 MUX-3
assign OUTA23_input = {VCC0,GND0,SS4END7};
cus_mux41 inst_cus_mux41_OUTA23 (
    .A0(OUTA23_input[0]),
    .A1(OUTA23_input[1]),
    .A2(OUTA23_input[2]),
    .A3(GND0),
    .S0(ConfigBits[98+0]),
    .S0N(ConfigBits_N[98+0]),
    .S1(ConfigBits[98+1]),
    .S1N(ConfigBits_N[98+1]),
    .X(OUTA23)
);

 //switch matrix multiplexer OUTA24 MUX-3
assign OUTA24_input = {VCC0,GND0,SS4END8};
cus_mux41 inst_cus_mux41_OUTA24 (
    .A0(OUTA24_input[0]),
    .A1(OUTA24_input[1]),
    .A2(OUTA24_input[2]),
    .A3(GND0),
    .S0(ConfigBits[100+0]),
    .S0N(ConfigBits_N[100+0]),
    .S1(ConfigBits[100+1]),
    .S1N(ConfigBits_N[100+1]),
    .X(OUTA24)
);

 //switch matrix multiplexer OUTA25 MUX-3
assign OUTA25_input = {VCC0,GND0,SS4END9};
cus_mux41 inst_cus_mux41_OUTA25 (
    .A0(OUTA25_input[0]),
    .A1(OUTA25_input[1]),
    .A2(OUTA25_input[2]),
    .A3(GND0),
    .S0(ConfigBits[102+0]),
    .S0N(ConfigBits_N[102+0]),
    .S1(ConfigBits[102+1]),
    .S1N(ConfigBits_N[102+1]),
    .X(OUTA25)
);

 //switch matrix multiplexer OUTA26 MUX-3
assign OUTA26_input = {VCC0,GND0,SS4END10};
cus_mux41 inst_cus_mux41_OUTA26 (
    .A0(OUTA26_input[0]),
    .A1(OUTA26_input[1]),
    .A2(OUTA26_input[2]),
    .A3(GND0),
    .S0(ConfigBits[104+0]),
    .S0N(ConfigBits_N[104+0]),
    .S1(ConfigBits[104+1]),
    .S1N(ConfigBits_N[104+1]),
    .X(OUTA26)
);

 //switch matrix multiplexer OUTA27 MUX-3
assign OUTA27_input = {VCC0,GND0,SS4END11};
cus_mux41 inst_cus_mux41_OUTA27 (
    .A0(OUTA27_input[0]),
    .A1(OUTA27_input[1]),
    .A2(OUTA27_input[2]),
    .A3(GND0),
    .S0(ConfigBits[106+0]),
    .S0N(ConfigBits_N[106+0]),
    .S1(ConfigBits[106+1]),
    .S1N(ConfigBits_N[106+1]),
    .X(OUTA27)
);

 //switch matrix multiplexer OUTA28 MUX-3
assign OUTA28_input = {VCC0,GND0,SS4END12};
cus_mux41 inst_cus_mux41_OUTA28 (
    .A0(OUTA28_input[0]),
    .A1(OUTA28_input[1]),
    .A2(OUTA28_input[2]),
    .A3(GND0),
    .S0(ConfigBits[108+0]),
    .S0N(ConfigBits_N[108+0]),
    .S1(ConfigBits[108+1]),
    .S1N(ConfigBits_N[108+1]),
    .X(OUTA28)
);

 //switch matrix multiplexer OUTA29 MUX-3
assign OUTA29_input = {VCC0,GND0,SS4END13};
cus_mux41 inst_cus_mux41_OUTA29 (
    .A0(OUTA29_input[0]),
    .A1(OUTA29_input[1]),
    .A2(OUTA29_input[2]),
    .A3(GND0),
    .S0(ConfigBits[110+0]),
    .S0N(ConfigBits_N[110+0]),
    .S1(ConfigBits[110+1]),
    .S1N(ConfigBits_N[110+1]),
    .X(OUTA29)
);

 //switch matrix multiplexer OUTA30 MUX-3
assign OUTA30_input = {VCC0,GND0,SS4END14};
cus_mux41 inst_cus_mux41_OUTA30 (
    .A0(OUTA30_input[0]),
    .A1(OUTA30_input[1]),
    .A2(OUTA30_input[2]),
    .A3(GND0),
    .S0(ConfigBits[112+0]),
    .S0N(ConfigBits_N[112+0]),
    .S1(ConfigBits[112+1]),
    .S1N(ConfigBits_N[112+1]),
    .X(OUTA30)
);

 //switch matrix multiplexer OUTA31 MUX-3
assign OUTA31_input = {VCC0,GND0,SS4END15};
cus_mux41 inst_cus_mux41_OUTA31 (
    .A0(OUTA31_input[0]),
    .A1(OUTA31_input[1]),
    .A2(OUTA31_input[2]),
    .A3(GND0),
    .S0(ConfigBits[114+0]),
    .S0N(ConfigBits_N[114+0]),
    .S1(ConfigBits[114+1]),
    .S1N(ConfigBits_N[114+1]),
    .X(OUTA31)
);

 //switch matrix multiplexer OUTB0 MUX-3
assign OUTB0_input = {VCC0,GND0,S2END0};
cus_mux41 inst_cus_mux41_OUTB0 (
    .A0(OUTB0_input[0]),
    .A1(OUTB0_input[1]),
    .A2(OUTB0_input[2]),
    .A3(GND0),
    .S0(ConfigBits[116+0]),
    .S0N(ConfigBits_N[116+0]),
    .S1(ConfigBits[116+1]),
    .S1N(ConfigBits_N[116+1]),
    .X(OUTB0)
);

 //switch matrix multiplexer OUTB1 MUX-3
assign OUTB1_input = {VCC0,GND0,S2END1};
cus_mux41 inst_cus_mux41_OUTB1 (
    .A0(OUTB1_input[0]),
    .A1(OUTB1_input[1]),
    .A2(OUTB1_input[2]),
    .A3(GND0),
    .S0(ConfigBits[118+0]),
    .S0N(ConfigBits_N[118+0]),
    .S1(ConfigBits[118+1]),
    .S1N(ConfigBits_N[118+1]),
    .X(OUTB1)
);

 //switch matrix multiplexer OUTB2 MUX-3
assign OUTB2_input = {VCC0,GND0,S2END2};
cus_mux41 inst_cus_mux41_OUTB2 (
    .A0(OUTB2_input[0]),
    .A1(OUTB2_input[1]),
    .A2(OUTB2_input[2]),
    .A3(GND0),
    .S0(ConfigBits[120+0]),
    .S0N(ConfigBits_N[120+0]),
    .S1(ConfigBits[120+1]),
    .S1N(ConfigBits_N[120+1]),
    .X(OUTB2)
);

 //switch matrix multiplexer OUTB3 MUX-3
assign OUTB3_input = {VCC0,GND0,S2END3};
cus_mux41 inst_cus_mux41_OUTB3 (
    .A0(OUTB3_input[0]),
    .A1(OUTB3_input[1]),
    .A2(OUTB3_input[2]),
    .A3(GND0),
    .S0(ConfigBits[122+0]),
    .S0N(ConfigBits_N[122+0]),
    .S1(ConfigBits[122+1]),
    .S1N(ConfigBits_N[122+1]),
    .X(OUTB3)
);

 //switch matrix multiplexer OUTB4 MUX-3
assign OUTB4_input = {VCC0,GND0,S2END4};
cus_mux41 inst_cus_mux41_OUTB4 (
    .A0(OUTB4_input[0]),
    .A1(OUTB4_input[1]),
    .A2(OUTB4_input[2]),
    .A3(GND0),
    .S0(ConfigBits[124+0]),
    .S0N(ConfigBits_N[124+0]),
    .S1(ConfigBits[124+1]),
    .S1N(ConfigBits_N[124+1]),
    .X(OUTB4)
);

 //switch matrix multiplexer OUTB5 MUX-3
assign OUTB5_input = {VCC0,GND0,S2END5};
cus_mux41 inst_cus_mux41_OUTB5 (
    .A0(OUTB5_input[0]),
    .A1(OUTB5_input[1]),
    .A2(OUTB5_input[2]),
    .A3(GND0),
    .S0(ConfigBits[126+0]),
    .S0N(ConfigBits_N[126+0]),
    .S1(ConfigBits[126+1]),
    .S1N(ConfigBits_N[126+1]),
    .X(OUTB5)
);

 //switch matrix multiplexer OUTB6 MUX-3
assign OUTB6_input = {VCC0,GND0,S2END6};
cus_mux41 inst_cus_mux41_OUTB6 (
    .A0(OUTB6_input[0]),
    .A1(OUTB6_input[1]),
    .A2(OUTB6_input[2]),
    .A3(GND0),
    .S0(ConfigBits[128+0]),
    .S0N(ConfigBits_N[128+0]),
    .S1(ConfigBits[128+1]),
    .S1N(ConfigBits_N[128+1]),
    .X(OUTB6)
);

 //switch matrix multiplexer OUTB7 MUX-3
assign OUTB7_input = {VCC0,GND0,S2END7};
cus_mux41 inst_cus_mux41_OUTB7 (
    .A0(OUTB7_input[0]),
    .A1(OUTB7_input[1]),
    .A2(OUTB7_input[2]),
    .A3(GND0),
    .S0(ConfigBits[130+0]),
    .S0N(ConfigBits_N[130+0]),
    .S1(ConfigBits[130+1]),
    .S1N(ConfigBits_N[130+1]),
    .X(OUTB7)
);

 //switch matrix multiplexer OUTC0 MUX-3
assign OUTC0_input = {VCC0,GND0,S2MID0};
cus_mux41 inst_cus_mux41_OUTC0 (
    .A0(OUTC0_input[0]),
    .A1(OUTC0_input[1]),
    .A2(OUTC0_input[2]),
    .A3(GND0),
    .S0(ConfigBits[132+0]),
    .S0N(ConfigBits_N[132+0]),
    .S1(ConfigBits[132+1]),
    .S1N(ConfigBits_N[132+1]),
    .X(OUTC0)
);

 //switch matrix multiplexer OUTC1 MUX-3
assign OUTC1_input = {VCC0,GND0,S2MID1};
cus_mux41 inst_cus_mux41_OUTC1 (
    .A0(OUTC1_input[0]),
    .A1(OUTC1_input[1]),
    .A2(OUTC1_input[2]),
    .A3(GND0),
    .S0(ConfigBits[134+0]),
    .S0N(ConfigBits_N[134+0]),
    .S1(ConfigBits[134+1]),
    .S1N(ConfigBits_N[134+1]),
    .X(OUTC1)
);

 //switch matrix multiplexer OUTC2 MUX-3
assign OUTC2_input = {VCC0,GND0,S2MID2};
cus_mux41 inst_cus_mux41_OUTC2 (
    .A0(OUTC2_input[0]),
    .A1(OUTC2_input[1]),
    .A2(OUTC2_input[2]),
    .A3(GND0),
    .S0(ConfigBits[136+0]),
    .S0N(ConfigBits_N[136+0]),
    .S1(ConfigBits[136+1]),
    .S1N(ConfigBits_N[136+1]),
    .X(OUTC2)
);

 //switch matrix multiplexer OUTC3 MUX-3
assign OUTC3_input = {VCC0,GND0,S2MID3};
cus_mux41 inst_cus_mux41_OUTC3 (
    .A0(OUTC3_input[0]),
    .A1(OUTC3_input[1]),
    .A2(OUTC3_input[2]),
    .A3(GND0),
    .S0(ConfigBits[138+0]),
    .S0N(ConfigBits_N[138+0]),
    .S1(ConfigBits[138+1]),
    .S1N(ConfigBits_N[138+1]),
    .X(OUTC3)
);

 //switch matrix multiplexer OUTC4 MUX-3
assign OUTC4_input = {VCC0,GND0,S2MID4};
cus_mux41 inst_cus_mux41_OUTC4 (
    .A0(OUTC4_input[0]),
    .A1(OUTC4_input[1]),
    .A2(OUTC4_input[2]),
    .A3(GND0),
    .S0(ConfigBits[140+0]),
    .S0N(ConfigBits_N[140+0]),
    .S1(ConfigBits[140+1]),
    .S1N(ConfigBits_N[140+1]),
    .X(OUTC4)
);

 //switch matrix multiplexer OUTC5 MUX-3
assign OUTC5_input = {VCC0,GND0,S2MID5};
cus_mux41 inst_cus_mux41_OUTC5 (
    .A0(OUTC5_input[0]),
    .A1(OUTC5_input[1]),
    .A2(OUTC5_input[2]),
    .A3(GND0),
    .S0(ConfigBits[142+0]),
    .S0N(ConfigBits_N[142+0]),
    .S1(ConfigBits[142+1]),
    .S1N(ConfigBits_N[142+1]),
    .X(OUTC5)
);

 //switch matrix multiplexer OUTC6 MUX-3
assign OUTC6_input = {VCC0,GND0,S2MID6};
cus_mux41 inst_cus_mux41_OUTC6 (
    .A0(OUTC6_input[0]),
    .A1(OUTC6_input[1]),
    .A2(OUTC6_input[2]),
    .A3(GND0),
    .S0(ConfigBits[144+0]),
    .S0N(ConfigBits_N[144+0]),
    .S1(ConfigBits[144+1]),
    .S1N(ConfigBits_N[144+1]),
    .X(OUTC6)
);

 //switch matrix multiplexer OUTC7 MUX-3
assign OUTC7_input = {VCC0,GND0,S2MID7};
cus_mux41 inst_cus_mux41_OUTC7 (
    .A0(OUTC7_input[0]),
    .A1(OUTC7_input[1]),
    .A2(OUTC7_input[2]),
    .A3(GND0),
    .S0(ConfigBits[146+0]),
    .S0N(ConfigBits_N[146+0]),
    .S1(ConfigBits[146+1]),
    .S1N(ConfigBits_N[146+1]),
    .X(OUTC7)
);

 //switch matrix multiplexer OUTD0 MUX-3
assign OUTD0_input = {VCC0,GND0,S1END0};
cus_mux41 inst_cus_mux41_OUTD0 (
    .A0(OUTD0_input[0]),
    .A1(OUTD0_input[1]),
    .A2(OUTD0_input[2]),
    .A3(GND0),
    .S0(ConfigBits[148+0]),
    .S0N(ConfigBits_N[148+0]),
    .S1(ConfigBits[148+1]),
    .S1N(ConfigBits_N[148+1]),
    .X(OUTD0)
);

 //switch matrix multiplexer OUTD1 MUX-3
assign OUTD1_input = {VCC0,GND0,S1END1};
cus_mux41 inst_cus_mux41_OUTD1 (
    .A0(OUTD1_input[0]),
    .A1(OUTD1_input[1]),
    .A2(OUTD1_input[2]),
    .A3(GND0),
    .S0(ConfigBits[150+0]),
    .S0N(ConfigBits_N[150+0]),
    .S1(ConfigBits[150+1]),
    .S1N(ConfigBits_N[150+1]),
    .X(OUTD1)
);

 //switch matrix multiplexer OUTD2 MUX-3
assign OUTD2_input = {VCC0,GND0,S1END2};
cus_mux41 inst_cus_mux41_OUTD2 (
    .A0(OUTD2_input[0]),
    .A1(OUTD2_input[1]),
    .A2(OUTD2_input[2]),
    .A3(GND0),
    .S0(ConfigBits[152+0]),
    .S0N(ConfigBits_N[152+0]),
    .S1(ConfigBits[152+1]),
    .S1N(ConfigBits_N[152+1]),
    .X(OUTD2)
);

 //switch matrix multiplexer OUTD3 MUX-3
assign OUTD3_input = {VCC0,GND0,S1END3};
cus_mux41 inst_cus_mux41_OUTD3 (
    .A0(OUTD3_input[0]),
    .A1(OUTD3_input[1]),
    .A2(OUTD3_input[2]),
    .A3(GND0),
    .S0(ConfigBits[154+0]),
    .S0N(ConfigBits_N[154+0]),
    .S1(ConfigBits[154+1]),
    .S1N(ConfigBits_N[154+1]),
    .X(OUTD3)
);

endmodule