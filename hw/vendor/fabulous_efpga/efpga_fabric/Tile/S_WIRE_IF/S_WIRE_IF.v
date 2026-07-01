module S_WIRE_IF
    #(
`ifdef EMULATION
        parameter [639:0] Emulate_Bitstream=640'b0,
`endif
        parameter MaxFramesPerCol=20,
        parameter FrameBitsPerRow=32,
        parameter NoConfigBits=156
    )
    (
 //N
        output  [3:0] N1BEG,        //Port(Name=N1BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=4,Side=N)
        output  [7:0] N2BEG,        //Port(Name=N2BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [7:0] N2BEGb,        //Port(Name=N2BEGb,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [15:0] N4BEG,        //Port(Name=N4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [15:0] NN4BEG,        //Port(Name=NN4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [0:0] Co,        //Port(Name=Co,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=1,Side=N)
        input  [3:0] S1END,        //Port(Name=S1END,IO=INPUT,XOffset=0,YOffset=1,WireCount=4,Side=N)
        input  [7:0] S2MID,        //Port(Name=S2MID,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [7:0] S2END,        //Port(Name=S2END,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [15:0] S4END,        //Port(Name=S4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
        input  [15:0] SS4END,        //Port(Name=SS4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
        input  WIRE_IF_INA0,
        input  WIRE_IF_INA1,
        input  WIRE_IF_INA2,
        input  WIRE_IF_INA3,
        input  WIRE_IF_INA4,
        input  WIRE_IF_INA5,
        input  WIRE_IF_INA6,
        input  WIRE_IF_INA7,
        input  WIRE_IF_INA8,
        input  WIRE_IF_INA9,
        input  WIRE_IF_INA10,
        input  WIRE_IF_INA11,
        input  WIRE_IF_INA12,
        input  WIRE_IF_INA13,
        input  WIRE_IF_INA14,
        input  WIRE_IF_INA15,
        input  WIRE_IF_INA16,
        input  WIRE_IF_INA17,
        input  WIRE_IF_INA18,
        input  WIRE_IF_INA19,
        input  WIRE_IF_INA20,
        input  WIRE_IF_INA21,
        input  WIRE_IF_INA22,
        input  WIRE_IF_INA23,
        input  WIRE_IF_INA24,
        input  WIRE_IF_INA25,
        input  WIRE_IF_INA26,
        input  WIRE_IF_INA27,
        input  WIRE_IF_INA28,
        input  WIRE_IF_INA29,
        input  WIRE_IF_INA30,
        input  WIRE_IF_INA31,
        input  WIRE_IF_INB0,
        input  WIRE_IF_INB1,
        input  WIRE_IF_INB2,
        input  WIRE_IF_INB3,
        input  WIRE_IF_INB4,
        input  WIRE_IF_INB5,
        input  WIRE_IF_INB6,
        input  WIRE_IF_INB7,
        input  WIRE_IF_INC0,
        input  WIRE_IF_INC1,
        input  WIRE_IF_INC2,
        input  WIRE_IF_INC3,
        input  WIRE_IF_INC4,
        input  WIRE_IF_INC5,
        input  WIRE_IF_INC6,
        input  WIRE_IF_INC7,
        input  WIRE_IF_IND0,
        input  WIRE_IF_IND1,
        input  WIRE_IF_IND2,
        input  WIRE_IF_IND3,
        output  WIRE_IF_OUTA0,
        output  WIRE_IF_OUTA1,
        output  WIRE_IF_OUTA2,
        output  WIRE_IF_OUTA3,
        output  WIRE_IF_OUTA4,
        output  WIRE_IF_OUTA5,
        output  WIRE_IF_OUTA6,
        output  WIRE_IF_OUTA7,
        output  WIRE_IF_OUTA8,
        output  WIRE_IF_OUTA9,
        output  WIRE_IF_OUTA10,
        output  WIRE_IF_OUTA11,
        output  WIRE_IF_OUTA12,
        output  WIRE_IF_OUTA13,
        output  WIRE_IF_OUTA14,
        output  WIRE_IF_OUTA15,
        output  WIRE_IF_OUTA16,
        output  WIRE_IF_OUTA17,
        output  WIRE_IF_OUTA18,
        output  WIRE_IF_OUTA19,
        output  WIRE_IF_OUTA20,
        output  WIRE_IF_OUTA21,
        output  WIRE_IF_OUTA22,
        output  WIRE_IF_OUTA23,
        output  WIRE_IF_OUTA24,
        output  WIRE_IF_OUTA25,
        output  WIRE_IF_OUTA26,
        output  WIRE_IF_OUTA27,
        output  WIRE_IF_OUTA28,
        output  WIRE_IF_OUTA29,
        output  WIRE_IF_OUTA30,
        output  WIRE_IF_OUTA31,
        output  WIRE_IF_OUTB0,
        output  WIRE_IF_OUTB1,
        output  WIRE_IF_OUTB2,
        output  WIRE_IF_OUTB3,
        output  WIRE_IF_OUTB4,
        output  WIRE_IF_OUTB5,
        output  WIRE_IF_OUTB6,
        output  WIRE_IF_OUTB7,
        output  WIRE_IF_OUTC0,
        output  WIRE_IF_OUTC1,
        output  WIRE_IF_OUTC2,
        output  WIRE_IF_OUTC3,
        output  WIRE_IF_OUTC4,
        output  WIRE_IF_OUTC5,
        output  WIRE_IF_OUTC6,
        output  WIRE_IF_OUTC7,
        output  WIRE_IF_OUTD0,
        output  WIRE_IF_OUTD1,
        output  WIRE_IF_OUTD2,
        output  WIRE_IF_OUTD3,
    //Tile IO ports from BELs
        input  UserCLK,
        output  UserCLKo,
        input  [FrameBitsPerRow-1:0] FrameData, //CONFIG_PORT
        output  [FrameBitsPerRow-1:0] FrameData_O,
        input  [MaxFramesPerCol-1:0] FrameStrobe, //CONFIG_PORT
        output  [MaxFramesPerCol-1:0] FrameStrobe_O
    //global
);
 //signal declarations
 //BEL ports (e.g., slices)
wire OUTA0;
wire OUTA1;
wire OUTA2;
wire OUTA3;
wire OUTA4;
wire OUTA5;
wire OUTA6;
wire OUTA7;
wire OUTA8;
wire OUTA9;
wire OUTA10;
wire OUTA11;
wire OUTA12;
wire OUTA13;
wire OUTA14;
wire OUTA15;
wire OUTA16;
wire OUTA17;
wire OUTA18;
wire OUTA19;
wire OUTA20;
wire OUTA21;
wire OUTA22;
wire OUTA23;
wire OUTA24;
wire OUTA25;
wire OUTA26;
wire OUTA27;
wire OUTA28;
wire OUTA29;
wire OUTA30;
wire OUTA31;
wire OUTB0;
wire OUTB1;
wire OUTB2;
wire OUTB3;
wire OUTB4;
wire OUTB5;
wire OUTB6;
wire OUTB7;
wire OUTC0;
wire OUTC1;
wire OUTC2;
wire OUTC3;
wire OUTC4;
wire OUTC5;
wire OUTC6;
wire OUTC7;
wire OUTD0;
wire OUTD1;
wire OUTD2;
wire OUTD3;
wire INA0;
wire INA1;
wire INA2;
wire INA3;
wire INA4;
wire INA5;
wire INA6;
wire INA7;
wire INA8;
wire INA9;
wire INA10;
wire INA11;
wire INA12;
wire INA13;
wire INA14;
wire INA15;
wire INA16;
wire INA17;
wire INA18;
wire INA19;
wire INA20;
wire INA21;
wire INA22;
wire INA23;
wire INA24;
wire INA25;
wire INA26;
wire INA27;
wire INA28;
wire INA29;
wire INA30;
wire INA31;
wire INB0;
wire INB1;
wire INB2;
wire INB3;
wire INB4;
wire INB5;
wire INB6;
wire INB7;
wire INC0;
wire INC1;
wire INC2;
wire INC3;
wire INC4;
wire INC5;
wire INC6;
wire INC7;
wire IND0;
wire IND1;
wire IND2;
wire IND3;
 //Jump wires
 //internal configuration data signal to daisy-chain all BELs (if any and in the order they are listed in the fabric.csv)
wire[NoConfigBits-1:0] ConfigBits;
wire[NoConfigBits-1:0] ConfigBits_N;

 //Connection for outgoing wires
wire[FrameBitsPerRow-1:0] FrameData_i;
wire[FrameBitsPerRow-1:0] FrameData_O_i;
wire[MaxFramesPerCol-1:0] FrameStrobe_i;
wire[MaxFramesPerCol-1:0] FrameStrobe_O_i;

assign FrameData_O_i = FrameData_i;

my_buf data_inbuf_0 (
    .A(FrameData[0]),
    .X(FrameData_i[0])
);

my_buf data_inbuf_1 (
    .A(FrameData[1]),
    .X(FrameData_i[1])
);

my_buf data_inbuf_2 (
    .A(FrameData[2]),
    .X(FrameData_i[2])
);

my_buf data_inbuf_3 (
    .A(FrameData[3]),
    .X(FrameData_i[3])
);

my_buf data_inbuf_4 (
    .A(FrameData[4]),
    .X(FrameData_i[4])
);

my_buf data_inbuf_5 (
    .A(FrameData[5]),
    .X(FrameData_i[5])
);

my_buf data_inbuf_6 (
    .A(FrameData[6]),
    .X(FrameData_i[6])
);

my_buf data_inbuf_7 (
    .A(FrameData[7]),
    .X(FrameData_i[7])
);

my_buf data_inbuf_8 (
    .A(FrameData[8]),
    .X(FrameData_i[8])
);

my_buf data_inbuf_9 (
    .A(FrameData[9]),
    .X(FrameData_i[9])
);

my_buf data_inbuf_10 (
    .A(FrameData[10]),
    .X(FrameData_i[10])
);

my_buf data_inbuf_11 (
    .A(FrameData[11]),
    .X(FrameData_i[11])
);

my_buf data_inbuf_12 (
    .A(FrameData[12]),
    .X(FrameData_i[12])
);

my_buf data_inbuf_13 (
    .A(FrameData[13]),
    .X(FrameData_i[13])
);

my_buf data_inbuf_14 (
    .A(FrameData[14]),
    .X(FrameData_i[14])
);

my_buf data_inbuf_15 (
    .A(FrameData[15]),
    .X(FrameData_i[15])
);

my_buf data_inbuf_16 (
    .A(FrameData[16]),
    .X(FrameData_i[16])
);

my_buf data_inbuf_17 (
    .A(FrameData[17]),
    .X(FrameData_i[17])
);

my_buf data_inbuf_18 (
    .A(FrameData[18]),
    .X(FrameData_i[18])
);

my_buf data_inbuf_19 (
    .A(FrameData[19]),
    .X(FrameData_i[19])
);

my_buf data_inbuf_20 (
    .A(FrameData[20]),
    .X(FrameData_i[20])
);

my_buf data_inbuf_21 (
    .A(FrameData[21]),
    .X(FrameData_i[21])
);

my_buf data_inbuf_22 (
    .A(FrameData[22]),
    .X(FrameData_i[22])
);

my_buf data_inbuf_23 (
    .A(FrameData[23]),
    .X(FrameData_i[23])
);

my_buf data_inbuf_24 (
    .A(FrameData[24]),
    .X(FrameData_i[24])
);

my_buf data_inbuf_25 (
    .A(FrameData[25]),
    .X(FrameData_i[25])
);

my_buf data_inbuf_26 (
    .A(FrameData[26]),
    .X(FrameData_i[26])
);

my_buf data_inbuf_27 (
    .A(FrameData[27]),
    .X(FrameData_i[27])
);

my_buf data_inbuf_28 (
    .A(FrameData[28]),
    .X(FrameData_i[28])
);

my_buf data_inbuf_29 (
    .A(FrameData[29]),
    .X(FrameData_i[29])
);

my_buf data_inbuf_30 (
    .A(FrameData[30]),
    .X(FrameData_i[30])
);

my_buf data_inbuf_31 (
    .A(FrameData[31]),
    .X(FrameData_i[31])
);

my_buf data_outbuf_0 (
    .A(FrameData_O_i[0]),
    .X(FrameData_O[0])
);

my_buf data_outbuf_1 (
    .A(FrameData_O_i[1]),
    .X(FrameData_O[1])
);

my_buf data_outbuf_2 (
    .A(FrameData_O_i[2]),
    .X(FrameData_O[2])
);

my_buf data_outbuf_3 (
    .A(FrameData_O_i[3]),
    .X(FrameData_O[3])
);

my_buf data_outbuf_4 (
    .A(FrameData_O_i[4]),
    .X(FrameData_O[4])
);

my_buf data_outbuf_5 (
    .A(FrameData_O_i[5]),
    .X(FrameData_O[5])
);

my_buf data_outbuf_6 (
    .A(FrameData_O_i[6]),
    .X(FrameData_O[6])
);

my_buf data_outbuf_7 (
    .A(FrameData_O_i[7]),
    .X(FrameData_O[7])
);

my_buf data_outbuf_8 (
    .A(FrameData_O_i[8]),
    .X(FrameData_O[8])
);

my_buf data_outbuf_9 (
    .A(FrameData_O_i[9]),
    .X(FrameData_O[9])
);

my_buf data_outbuf_10 (
    .A(FrameData_O_i[10]),
    .X(FrameData_O[10])
);

my_buf data_outbuf_11 (
    .A(FrameData_O_i[11]),
    .X(FrameData_O[11])
);

my_buf data_outbuf_12 (
    .A(FrameData_O_i[12]),
    .X(FrameData_O[12])
);

my_buf data_outbuf_13 (
    .A(FrameData_O_i[13]),
    .X(FrameData_O[13])
);

my_buf data_outbuf_14 (
    .A(FrameData_O_i[14]),
    .X(FrameData_O[14])
);

my_buf data_outbuf_15 (
    .A(FrameData_O_i[15]),
    .X(FrameData_O[15])
);

my_buf data_outbuf_16 (
    .A(FrameData_O_i[16]),
    .X(FrameData_O[16])
);

my_buf data_outbuf_17 (
    .A(FrameData_O_i[17]),
    .X(FrameData_O[17])
);

my_buf data_outbuf_18 (
    .A(FrameData_O_i[18]),
    .X(FrameData_O[18])
);

my_buf data_outbuf_19 (
    .A(FrameData_O_i[19]),
    .X(FrameData_O[19])
);

my_buf data_outbuf_20 (
    .A(FrameData_O_i[20]),
    .X(FrameData_O[20])
);

my_buf data_outbuf_21 (
    .A(FrameData_O_i[21]),
    .X(FrameData_O[21])
);

my_buf data_outbuf_22 (
    .A(FrameData_O_i[22]),
    .X(FrameData_O[22])
);

my_buf data_outbuf_23 (
    .A(FrameData_O_i[23]),
    .X(FrameData_O[23])
);

my_buf data_outbuf_24 (
    .A(FrameData_O_i[24]),
    .X(FrameData_O[24])
);

my_buf data_outbuf_25 (
    .A(FrameData_O_i[25]),
    .X(FrameData_O[25])
);

my_buf data_outbuf_26 (
    .A(FrameData_O_i[26]),
    .X(FrameData_O[26])
);

my_buf data_outbuf_27 (
    .A(FrameData_O_i[27]),
    .X(FrameData_O[27])
);

my_buf data_outbuf_28 (
    .A(FrameData_O_i[28]),
    .X(FrameData_O[28])
);

my_buf data_outbuf_29 (
    .A(FrameData_O_i[29]),
    .X(FrameData_O[29])
);

my_buf data_outbuf_30 (
    .A(FrameData_O_i[30]),
    .X(FrameData_O[30])
);

my_buf data_outbuf_31 (
    .A(FrameData_O_i[31]),
    .X(FrameData_O[31])
);

assign FrameStrobe_O_i = FrameStrobe_i;

my_buf strobe_inbuf_0 (
    .A(FrameStrobe[0]),
    .X(FrameStrobe_i[0])
);

my_buf strobe_inbuf_1 (
    .A(FrameStrobe[1]),
    .X(FrameStrobe_i[1])
);

my_buf strobe_inbuf_2 (
    .A(FrameStrobe[2]),
    .X(FrameStrobe_i[2])
);

my_buf strobe_inbuf_3 (
    .A(FrameStrobe[3]),
    .X(FrameStrobe_i[3])
);

my_buf strobe_inbuf_4 (
    .A(FrameStrobe[4]),
    .X(FrameStrobe_i[4])
);

my_buf strobe_inbuf_5 (
    .A(FrameStrobe[5]),
    .X(FrameStrobe_i[5])
);

my_buf strobe_inbuf_6 (
    .A(FrameStrobe[6]),
    .X(FrameStrobe_i[6])
);

my_buf strobe_inbuf_7 (
    .A(FrameStrobe[7]),
    .X(FrameStrobe_i[7])
);

my_buf strobe_inbuf_8 (
    .A(FrameStrobe[8]),
    .X(FrameStrobe_i[8])
);

my_buf strobe_inbuf_9 (
    .A(FrameStrobe[9]),
    .X(FrameStrobe_i[9])
);

my_buf strobe_inbuf_10 (
    .A(FrameStrobe[10]),
    .X(FrameStrobe_i[10])
);

my_buf strobe_inbuf_11 (
    .A(FrameStrobe[11]),
    .X(FrameStrobe_i[11])
);

my_buf strobe_inbuf_12 (
    .A(FrameStrobe[12]),
    .X(FrameStrobe_i[12])
);

my_buf strobe_inbuf_13 (
    .A(FrameStrobe[13]),
    .X(FrameStrobe_i[13])
);

my_buf strobe_inbuf_14 (
    .A(FrameStrobe[14]),
    .X(FrameStrobe_i[14])
);

my_buf strobe_inbuf_15 (
    .A(FrameStrobe[15]),
    .X(FrameStrobe_i[15])
);

my_buf strobe_inbuf_16 (
    .A(FrameStrobe[16]),
    .X(FrameStrobe_i[16])
);

my_buf strobe_inbuf_17 (
    .A(FrameStrobe[17]),
    .X(FrameStrobe_i[17])
);

my_buf strobe_inbuf_18 (
    .A(FrameStrobe[18]),
    .X(FrameStrobe_i[18])
);

my_buf strobe_inbuf_19 (
    .A(FrameStrobe[19]),
    .X(FrameStrobe_i[19])
);

my_buf strobe_outbuf_0 (
    .A(FrameStrobe_O_i[0]),
    .X(FrameStrobe_O[0])
);

my_buf strobe_outbuf_1 (
    .A(FrameStrobe_O_i[1]),
    .X(FrameStrobe_O[1])
);

my_buf strobe_outbuf_2 (
    .A(FrameStrobe_O_i[2]),
    .X(FrameStrobe_O[2])
);

my_buf strobe_outbuf_3 (
    .A(FrameStrobe_O_i[3]),
    .X(FrameStrobe_O[3])
);

my_buf strobe_outbuf_4 (
    .A(FrameStrobe_O_i[4]),
    .X(FrameStrobe_O[4])
);

my_buf strobe_outbuf_5 (
    .A(FrameStrobe_O_i[5]),
    .X(FrameStrobe_O[5])
);

my_buf strobe_outbuf_6 (
    .A(FrameStrobe_O_i[6]),
    .X(FrameStrobe_O[6])
);

my_buf strobe_outbuf_7 (
    .A(FrameStrobe_O_i[7]),
    .X(FrameStrobe_O[7])
);

my_buf strobe_outbuf_8 (
    .A(FrameStrobe_O_i[8]),
    .X(FrameStrobe_O[8])
);

my_buf strobe_outbuf_9 (
    .A(FrameStrobe_O_i[9]),
    .X(FrameStrobe_O[9])
);

my_buf strobe_outbuf_10 (
    .A(FrameStrobe_O_i[10]),
    .X(FrameStrobe_O[10])
);

my_buf strobe_outbuf_11 (
    .A(FrameStrobe_O_i[11]),
    .X(FrameStrobe_O[11])
);

my_buf strobe_outbuf_12 (
    .A(FrameStrobe_O_i[12]),
    .X(FrameStrobe_O[12])
);

my_buf strobe_outbuf_13 (
    .A(FrameStrobe_O_i[13]),
    .X(FrameStrobe_O[13])
);

my_buf strobe_outbuf_14 (
    .A(FrameStrobe_O_i[14]),
    .X(FrameStrobe_O[14])
);

my_buf strobe_outbuf_15 (
    .A(FrameStrobe_O_i[15]),
    .X(FrameStrobe_O[15])
);

my_buf strobe_outbuf_16 (
    .A(FrameStrobe_O_i[16]),
    .X(FrameStrobe_O[16])
);

my_buf strobe_outbuf_17 (
    .A(FrameStrobe_O_i[17]),
    .X(FrameStrobe_O[17])
);

my_buf strobe_outbuf_18 (
    .A(FrameStrobe_O_i[18]),
    .X(FrameStrobe_O[18])
);

my_buf strobe_outbuf_19 (
    .A(FrameStrobe_O_i[19]),
    .X(FrameStrobe_O[19])
);

clk_buf inst_clk_buf (
    .A(UserCLK),
    .X(UserCLKo)
);


 //configuration storage latches
S_WIRE_IF_ConfigMem
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Emulate_Bitstream)
    )
`endif
    Inst_S_WIRE_IF_ConfigMem
    (
    .FrameData(FrameData),
    .FrameStrobe(FrameStrobe),
    .ConfigBits(ConfigBits),
    .ConfigBits_N(ConfigBits_N)
);


 //BEL component instantiations
WIRE_IF Inst_WIRE_IF (
    .INA({INA31, INA30, INA29, INA28, INA27, INA26, INA25, INA24, INA23, INA22, INA21, INA20, INA19, INA18, INA17, INA16, INA15, INA14, INA13, INA12, INA11, INA10, INA9, INA8, INA7, INA6, INA5, INA4, INA3, INA2, INA1, INA0}),
    .INB({INB7, INB6, INB5, INB4, INB3, INB2, INB1, INB0}),
    .INC({INC7, INC6, INC5, INC4, INC3, INC2, INC1, INC0}),
    .IND({IND3, IND2, IND1, IND0}),
    .OUTA({OUTA31, OUTA30, OUTA29, OUTA28, OUTA27, OUTA26, OUTA25, OUTA24, OUTA23, OUTA22, OUTA21, OUTA20, OUTA19, OUTA18, OUTA17, OUTA16, OUTA15, OUTA14, OUTA13, OUTA12, OUTA11, OUTA10, OUTA9, OUTA8, OUTA7, OUTA6, OUTA5, OUTA4, OUTA3, OUTA2, OUTA1, OUTA0}),
    .OUTB({OUTB7, OUTB6, OUTB5, OUTB4, OUTB3, OUTB2, OUTB1, OUTB0}),
    .OUTC({OUTC7, OUTC6, OUTC5, OUTC4, OUTC3, OUTC2, OUTC1, OUTC0}),
    .OUTD({OUTD3, OUTD2, OUTD1, OUTD0}),
    .WIRE_IF_INA({WIRE_IF_INA31, WIRE_IF_INA30, WIRE_IF_INA29, WIRE_IF_INA28, WIRE_IF_INA27, WIRE_IF_INA26, WIRE_IF_INA25, WIRE_IF_INA24, WIRE_IF_INA23, WIRE_IF_INA22, WIRE_IF_INA21, WIRE_IF_INA20, WIRE_IF_INA19, WIRE_IF_INA18, WIRE_IF_INA17, WIRE_IF_INA16, WIRE_IF_INA15, WIRE_IF_INA14, WIRE_IF_INA13, WIRE_IF_INA12, WIRE_IF_INA11, WIRE_IF_INA10, WIRE_IF_INA9, WIRE_IF_INA8, WIRE_IF_INA7, WIRE_IF_INA6, WIRE_IF_INA5, WIRE_IF_INA4, WIRE_IF_INA3, WIRE_IF_INA2, WIRE_IF_INA1, WIRE_IF_INA0}),
    .WIRE_IF_INB({WIRE_IF_INB7, WIRE_IF_INB6, WIRE_IF_INB5, WIRE_IF_INB4, WIRE_IF_INB3, WIRE_IF_INB2, WIRE_IF_INB1, WIRE_IF_INB0}),
    .WIRE_IF_INC({WIRE_IF_INC7, WIRE_IF_INC6, WIRE_IF_INC5, WIRE_IF_INC4, WIRE_IF_INC3, WIRE_IF_INC2, WIRE_IF_INC1, WIRE_IF_INC0}),
    .WIRE_IF_IND({WIRE_IF_IND3, WIRE_IF_IND2, WIRE_IF_IND1, WIRE_IF_IND0}),
    .WIRE_IF_OUTA({WIRE_IF_OUTA31, WIRE_IF_OUTA30, WIRE_IF_OUTA29, WIRE_IF_OUTA28, WIRE_IF_OUTA27, WIRE_IF_OUTA26, WIRE_IF_OUTA25, WIRE_IF_OUTA24, WIRE_IF_OUTA23, WIRE_IF_OUTA22, WIRE_IF_OUTA21, WIRE_IF_OUTA20, WIRE_IF_OUTA19, WIRE_IF_OUTA18, WIRE_IF_OUTA17, WIRE_IF_OUTA16, WIRE_IF_OUTA15, WIRE_IF_OUTA14, WIRE_IF_OUTA13, WIRE_IF_OUTA12, WIRE_IF_OUTA11, WIRE_IF_OUTA10, WIRE_IF_OUTA9, WIRE_IF_OUTA8, WIRE_IF_OUTA7, WIRE_IF_OUTA6, WIRE_IF_OUTA5, WIRE_IF_OUTA4, WIRE_IF_OUTA3, WIRE_IF_OUTA2, WIRE_IF_OUTA1, WIRE_IF_OUTA0}),
    .WIRE_IF_OUTB({WIRE_IF_OUTB7, WIRE_IF_OUTB6, WIRE_IF_OUTB5, WIRE_IF_OUTB4, WIRE_IF_OUTB3, WIRE_IF_OUTB2, WIRE_IF_OUTB1, WIRE_IF_OUTB0}),
    .WIRE_IF_OUTC({WIRE_IF_OUTC7, WIRE_IF_OUTC6, WIRE_IF_OUTC5, WIRE_IF_OUTC4, WIRE_IF_OUTC3, WIRE_IF_OUTC2, WIRE_IF_OUTC1, WIRE_IF_OUTC0}),
    .WIRE_IF_OUTD({WIRE_IF_OUTD3, WIRE_IF_OUTD2, WIRE_IF_OUTD1, WIRE_IF_OUTD0})
);

S_WIRE_IF_switch_matrix Inst_S_WIRE_IF_switch_matrix (
    .S1END0(S1END[0]),
    .S1END1(S1END[1]),
    .S1END2(S1END[2]),
    .S1END3(S1END[3]),
    .S2MID0(S2MID[0]),
    .S2MID1(S2MID[1]),
    .S2MID2(S2MID[2]),
    .S2MID3(S2MID[3]),
    .S2MID4(S2MID[4]),
    .S2MID5(S2MID[5]),
    .S2MID6(S2MID[6]),
    .S2MID7(S2MID[7]),
    .S2END0(S2END[0]),
    .S2END1(S2END[1]),
    .S2END2(S2END[2]),
    .S2END3(S2END[3]),
    .S2END4(S2END[4]),
    .S2END5(S2END[5]),
    .S2END6(S2END[6]),
    .S2END7(S2END[7]),
    .S4END0(S4END[0]),
    .S4END1(S4END[1]),
    .S4END2(S4END[2]),
    .S4END3(S4END[3]),
    .S4END4(S4END[4]),
    .S4END5(S4END[5]),
    .S4END6(S4END[6]),
    .S4END7(S4END[7]),
    .S4END8(S4END[8]),
    .S4END9(S4END[9]),
    .S4END10(S4END[10]),
    .S4END11(S4END[11]),
    .S4END12(S4END[12]),
    .S4END13(S4END[13]),
    .S4END14(S4END[14]),
    .S4END15(S4END[15]),
    .SS4END0(SS4END[0]),
    .SS4END1(SS4END[1]),
    .SS4END2(SS4END[2]),
    .SS4END3(SS4END[3]),
    .SS4END4(SS4END[4]),
    .SS4END5(SS4END[5]),
    .SS4END6(SS4END[6]),
    .SS4END7(SS4END[7]),
    .SS4END8(SS4END[8]),
    .SS4END9(SS4END[9]),
    .SS4END10(SS4END[10]),
    .SS4END11(SS4END[11]),
    .SS4END12(SS4END[12]),
    .SS4END13(SS4END[13]),
    .SS4END14(SS4END[14]),
    .SS4END15(SS4END[15]),
    .INA0(INA0),
    .INA1(INA1),
    .INA2(INA2),
    .INA3(INA3),
    .INA4(INA4),
    .INA5(INA5),
    .INA6(INA6),
    .INA7(INA7),
    .INA8(INA8),
    .INA9(INA9),
    .INA10(INA10),
    .INA11(INA11),
    .INA12(INA12),
    .INA13(INA13),
    .INA14(INA14),
    .INA15(INA15),
    .INA16(INA16),
    .INA17(INA17),
    .INA18(INA18),
    .INA19(INA19),
    .INA20(INA20),
    .INA21(INA21),
    .INA22(INA22),
    .INA23(INA23),
    .INA24(INA24),
    .INA25(INA25),
    .INA26(INA26),
    .INA27(INA27),
    .INA28(INA28),
    .INA29(INA29),
    .INA30(INA30),
    .INA31(INA31),
    .INB0(INB0),
    .INB1(INB1),
    .INB2(INB2),
    .INB3(INB3),
    .INB4(INB4),
    .INB5(INB5),
    .INB6(INB6),
    .INB7(INB7),
    .INC0(INC0),
    .INC1(INC1),
    .INC2(INC2),
    .INC3(INC3),
    .INC4(INC4),
    .INC5(INC5),
    .INC6(INC6),
    .INC7(INC7),
    .IND0(IND0),
    .IND1(IND1),
    .IND2(IND2),
    .IND3(IND3),
    .N1BEG0(N1BEG[0]),
    .N1BEG1(N1BEG[1]),
    .N1BEG2(N1BEG[2]),
    .N1BEG3(N1BEG[3]),
    .N2BEG0(N2BEG[0]),
    .N2BEG1(N2BEG[1]),
    .N2BEG2(N2BEG[2]),
    .N2BEG3(N2BEG[3]),
    .N2BEG4(N2BEG[4]),
    .N2BEG5(N2BEG[5]),
    .N2BEG6(N2BEG[6]),
    .N2BEG7(N2BEG[7]),
    .N2BEGb0(N2BEGb[0]),
    .N2BEGb1(N2BEGb[1]),
    .N2BEGb2(N2BEGb[2]),
    .N2BEGb3(N2BEGb[3]),
    .N2BEGb4(N2BEGb[4]),
    .N2BEGb5(N2BEGb[5]),
    .N2BEGb6(N2BEGb[6]),
    .N2BEGb7(N2BEGb[7]),
    .N4BEG0(N4BEG[0]),
    .N4BEG1(N4BEG[1]),
    .N4BEG2(N4BEG[2]),
    .N4BEG3(N4BEG[3]),
    .N4BEG4(N4BEG[4]),
    .N4BEG5(N4BEG[5]),
    .N4BEG6(N4BEG[6]),
    .N4BEG7(N4BEG[7]),
    .N4BEG8(N4BEG[8]),
    .N4BEG9(N4BEG[9]),
    .N4BEG10(N4BEG[10]),
    .N4BEG11(N4BEG[11]),
    .N4BEG12(N4BEG[12]),
    .N4BEG13(N4BEG[13]),
    .N4BEG14(N4BEG[14]),
    .N4BEG15(N4BEG[15]),
    .NN4BEG0(NN4BEG[0]),
    .NN4BEG1(NN4BEG[1]),
    .NN4BEG2(NN4BEG[2]),
    .NN4BEG3(NN4BEG[3]),
    .NN4BEG4(NN4BEG[4]),
    .NN4BEG5(NN4BEG[5]),
    .NN4BEG6(NN4BEG[6]),
    .NN4BEG7(NN4BEG[7]),
    .NN4BEG8(NN4BEG[8]),
    .NN4BEG9(NN4BEG[9]),
    .NN4BEG10(NN4BEG[10]),
    .NN4BEG11(NN4BEG[11]),
    .NN4BEG12(NN4BEG[12]),
    .NN4BEG13(NN4BEG[13]),
    .NN4BEG14(NN4BEG[14]),
    .NN4BEG15(NN4BEG[15]),
    .Co0(Co[0]),
    .OUTA0(OUTA0),
    .OUTA1(OUTA1),
    .OUTA2(OUTA2),
    .OUTA3(OUTA3),
    .OUTA4(OUTA4),
    .OUTA5(OUTA5),
    .OUTA6(OUTA6),
    .OUTA7(OUTA7),
    .OUTA8(OUTA8),
    .OUTA9(OUTA9),
    .OUTA10(OUTA10),
    .OUTA11(OUTA11),
    .OUTA12(OUTA12),
    .OUTA13(OUTA13),
    .OUTA14(OUTA14),
    .OUTA15(OUTA15),
    .OUTA16(OUTA16),
    .OUTA17(OUTA17),
    .OUTA18(OUTA18),
    .OUTA19(OUTA19),
    .OUTA20(OUTA20),
    .OUTA21(OUTA21),
    .OUTA22(OUTA22),
    .OUTA23(OUTA23),
    .OUTA24(OUTA24),
    .OUTA25(OUTA25),
    .OUTA26(OUTA26),
    .OUTA27(OUTA27),
    .OUTA28(OUTA28),
    .OUTA29(OUTA29),
    .OUTA30(OUTA30),
    .OUTA31(OUTA31),
    .OUTB0(OUTB0),
    .OUTB1(OUTB1),
    .OUTB2(OUTB2),
    .OUTB3(OUTB3),
    .OUTB4(OUTB4),
    .OUTB5(OUTB5),
    .OUTB6(OUTB6),
    .OUTB7(OUTB7),
    .OUTC0(OUTC0),
    .OUTC1(OUTC1),
    .OUTC2(OUTC2),
    .OUTC3(OUTC3),
    .OUTC4(OUTC4),
    .OUTC5(OUTC5),
    .OUTC6(OUTC6),
    .OUTC7(OUTC7),
    .OUTD0(OUTD0),
    .OUTD1(OUTD1),
    .OUTD2(OUTD2),
    .OUTD3(OUTD3),
    .ConfigBits(ConfigBits[156-1:0]),
    .ConfigBits_N(ConfigBits_N[156-1:0])
);

endmodule