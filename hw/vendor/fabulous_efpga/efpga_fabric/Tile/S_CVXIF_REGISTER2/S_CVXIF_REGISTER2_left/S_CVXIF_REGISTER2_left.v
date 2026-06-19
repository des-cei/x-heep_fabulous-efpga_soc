module S_CVXIF_REGISTER2_left
    #(
`ifdef EMULATION
        parameter [639:0] Emulate_Bitstream=640'b0,
`endif
        parameter MaxFramesPerCol=20,
        parameter FrameBitsPerRow=32,
        parameter NoConfigBits=49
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
 //E
        input  [0:0] right2left_REGISTER_READY,        //Port(Name=right2left_REGISTER_READY,IO=INPUT,XOffset=-1,YOffset=0,WireCount=1,Side=E)
        output  [3:0] left2right_REGISTER_ID,        //Port(Name=left2right_REGISTER_ID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=4,Side=E)
        output  [0:0] left2right_REGISTER_VALID,        //Port(Name=left2right_REGISTER_VALID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
        output  [1:0] left2right_REGISTER_RS_VALID,        //Port(Name=left2right_REGISTER_RS_VALID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=2,Side=E)
        output  [31:0] left2right_REGISTER_RSB,        //Port(Name=left2right_REGISTER_RSB,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=32,Side=E)
        input  REGISTER_VALID_top,
        input  REGISTER_ID_top0,
        input  REGISTER_ID_top1,
        input  REGISTER_ID_top2,
        input  REGISTER_ID_top3,
        input  REGISTER_RSA_top0,
        input  REGISTER_RSA_top1,
        input  REGISTER_RSA_top2,
        input  REGISTER_RSA_top3,
        input  REGISTER_RSA_top4,
        input  REGISTER_RSA_top5,
        input  REGISTER_RSA_top6,
        input  REGISTER_RSA_top7,
        input  REGISTER_RSA_top8,
        input  REGISTER_RSA_top9,
        input  REGISTER_RSA_top10,
        input  REGISTER_RSA_top11,
        input  REGISTER_RSA_top12,
        input  REGISTER_RSA_top13,
        input  REGISTER_RSA_top14,
        input  REGISTER_RSA_top15,
        input  REGISTER_RSA_top16,
        input  REGISTER_RSA_top17,
        input  REGISTER_RSA_top18,
        input  REGISTER_RSA_top19,
        input  REGISTER_RSA_top20,
        input  REGISTER_RSA_top21,
        input  REGISTER_RSA_top22,
        input  REGISTER_RSA_top23,
        input  REGISTER_RSA_top24,
        input  REGISTER_RSA_top25,
        input  REGISTER_RSA_top26,
        input  REGISTER_RSA_top27,
        input  REGISTER_RSA_top28,
        input  REGISTER_RSA_top29,
        input  REGISTER_RSA_top30,
        input  REGISTER_RSA_top31,
        input  REGISTER_RSB_top0,
        input  REGISTER_RSB_top1,
        input  REGISTER_RSB_top2,
        input  REGISTER_RSB_top3,
        input  REGISTER_RSB_top4,
        input  REGISTER_RSB_top5,
        input  REGISTER_RSB_top6,
        input  REGISTER_RSB_top7,
        input  REGISTER_RSB_top8,
        input  REGISTER_RSB_top9,
        input  REGISTER_RSB_top10,
        input  REGISTER_RSB_top11,
        input  REGISTER_RSB_top12,
        input  REGISTER_RSB_top13,
        input  REGISTER_RSB_top14,
        input  REGISTER_RSB_top15,
        input  REGISTER_RSB_top16,
        input  REGISTER_RSB_top17,
        input  REGISTER_RSB_top18,
        input  REGISTER_RSB_top19,
        input  REGISTER_RSB_top20,
        input  REGISTER_RSB_top21,
        input  REGISTER_RSB_top22,
        input  REGISTER_RSB_top23,
        input  REGISTER_RSB_top24,
        input  REGISTER_RSB_top25,
        input  REGISTER_RSB_top26,
        input  REGISTER_RSB_top27,
        input  REGISTER_RSB_top28,
        input  REGISTER_RSB_top29,
        input  REGISTER_RSB_top30,
        input  REGISTER_RSB_top31,
        input  REGISTER_RS_VALID_top0,
        input  REGISTER_RS_VALID_top1,
        output  REGISTER_READY_top,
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
wire REGISTER_READY;
wire REGISTER_VALID;
wire REGISTER_ID0;
wire REGISTER_ID1;
wire REGISTER_ID2;
wire REGISTER_ID3;
wire REGISTER_RSA0;
wire REGISTER_RSA1;
wire REGISTER_RSA2;
wire REGISTER_RSA3;
wire REGISTER_RSA4;
wire REGISTER_RSA5;
wire REGISTER_RSA6;
wire REGISTER_RSA7;
wire REGISTER_RSA8;
wire REGISTER_RSA9;
wire REGISTER_RSA10;
wire REGISTER_RSA11;
wire REGISTER_RSA12;
wire REGISTER_RSA13;
wire REGISTER_RSA14;
wire REGISTER_RSA15;
wire REGISTER_RSA16;
wire REGISTER_RSA17;
wire REGISTER_RSA18;
wire REGISTER_RSA19;
wire REGISTER_RSA20;
wire REGISTER_RSA21;
wire REGISTER_RSA22;
wire REGISTER_RSA23;
wire REGISTER_RSA24;
wire REGISTER_RSA25;
wire REGISTER_RSA26;
wire REGISTER_RSA27;
wire REGISTER_RSA28;
wire REGISTER_RSA29;
wire REGISTER_RSA30;
wire REGISTER_RSA31;
wire REGISTER_RSB0;
wire REGISTER_RSB1;
wire REGISTER_RSB2;
wire REGISTER_RSB3;
wire REGISTER_RSB4;
wire REGISTER_RSB5;
wire REGISTER_RSB6;
wire REGISTER_RSB7;
wire REGISTER_RSB8;
wire REGISTER_RSB9;
wire REGISTER_RSB10;
wire REGISTER_RSB11;
wire REGISTER_RSB12;
wire REGISTER_RSB13;
wire REGISTER_RSB14;
wire REGISTER_RSB15;
wire REGISTER_RSB16;
wire REGISTER_RSB17;
wire REGISTER_RSB18;
wire REGISTER_RSB19;
wire REGISTER_RSB20;
wire REGISTER_RSB21;
wire REGISTER_RSB22;
wire REGISTER_RSB23;
wire REGISTER_RSB24;
wire REGISTER_RSB25;
wire REGISTER_RSB26;
wire REGISTER_RSB27;
wire REGISTER_RSB28;
wire REGISTER_RSB29;
wire REGISTER_RSB30;
wire REGISTER_RSB31;
wire REGISTER_RS_VALID0;
wire REGISTER_RS_VALID1;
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
S_CVXIF_REGISTER2_left_ConfigMem
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Emulate_Bitstream)
    )
`endif
    Inst_S_CVXIF_REGISTER2_left_ConfigMem
    (
    .FrameData(FrameData),
    .FrameStrobe(FrameStrobe),
    .ConfigBits(ConfigBits),
    .ConfigBits_N(ConfigBits_N)
);


 //BEL component instantiations
CVXIF_REGISTER2 Inst_CVXIF_REGISTER2 (
    .REGISTER_VALID(REGISTER_VALID),
    .REGISTER_READY(REGISTER_READY),
    .REGISTER_ID({REGISTER_ID3, REGISTER_ID2, REGISTER_ID1, REGISTER_ID0}),
    .REGISTER_RSA({REGISTER_RSA31, REGISTER_RSA30, REGISTER_RSA29, REGISTER_RSA28, REGISTER_RSA27, REGISTER_RSA26, REGISTER_RSA25, REGISTER_RSA24, REGISTER_RSA23, REGISTER_RSA22, REGISTER_RSA21, REGISTER_RSA20, REGISTER_RSA19, REGISTER_RSA18, REGISTER_RSA17, REGISTER_RSA16, REGISTER_RSA15, REGISTER_RSA14, REGISTER_RSA13, REGISTER_RSA12, REGISTER_RSA11, REGISTER_RSA10, REGISTER_RSA9, REGISTER_RSA8, REGISTER_RSA7, REGISTER_RSA6, REGISTER_RSA5, REGISTER_RSA4, REGISTER_RSA3, REGISTER_RSA2, REGISTER_RSA1, REGISTER_RSA0}),
    .REGISTER_RSB({REGISTER_RSB31, REGISTER_RSB30, REGISTER_RSB29, REGISTER_RSB28, REGISTER_RSB27, REGISTER_RSB26, REGISTER_RSB25, REGISTER_RSB24, REGISTER_RSB23, REGISTER_RSB22, REGISTER_RSB21, REGISTER_RSB20, REGISTER_RSB19, REGISTER_RSB18, REGISTER_RSB17, REGISTER_RSB16, REGISTER_RSB15, REGISTER_RSB14, REGISTER_RSB13, REGISTER_RSB12, REGISTER_RSB11, REGISTER_RSB10, REGISTER_RSB9, REGISTER_RSB8, REGISTER_RSB7, REGISTER_RSB6, REGISTER_RSB5, REGISTER_RSB4, REGISTER_RSB3, REGISTER_RSB2, REGISTER_RSB1, REGISTER_RSB0}),
    .REGISTER_RS_VALID({REGISTER_RS_VALID1, REGISTER_RS_VALID0}),
    .REGISTER_VALID_top(REGISTER_VALID_top),
    .REGISTER_READY_top(REGISTER_READY_top),
    .REGISTER_ID_top({REGISTER_ID_top3, REGISTER_ID_top2, REGISTER_ID_top1, REGISTER_ID_top0}),
    .REGISTER_RSA_top({REGISTER_RSA_top31, REGISTER_RSA_top30, REGISTER_RSA_top29, REGISTER_RSA_top28, REGISTER_RSA_top27, REGISTER_RSA_top26, REGISTER_RSA_top25, REGISTER_RSA_top24, REGISTER_RSA_top23, REGISTER_RSA_top22, REGISTER_RSA_top21, REGISTER_RSA_top20, REGISTER_RSA_top19, REGISTER_RSA_top18, REGISTER_RSA_top17, REGISTER_RSA_top16, REGISTER_RSA_top15, REGISTER_RSA_top14, REGISTER_RSA_top13, REGISTER_RSA_top12, REGISTER_RSA_top11, REGISTER_RSA_top10, REGISTER_RSA_top9, REGISTER_RSA_top8, REGISTER_RSA_top7, REGISTER_RSA_top6, REGISTER_RSA_top5, REGISTER_RSA_top4, REGISTER_RSA_top3, REGISTER_RSA_top2, REGISTER_RSA_top1, REGISTER_RSA_top0}),
    .REGISTER_RSB_top({REGISTER_RSB_top31, REGISTER_RSB_top30, REGISTER_RSB_top29, REGISTER_RSB_top28, REGISTER_RSB_top27, REGISTER_RSB_top26, REGISTER_RSB_top25, REGISTER_RSB_top24, REGISTER_RSB_top23, REGISTER_RSB_top22, REGISTER_RSB_top21, REGISTER_RSB_top20, REGISTER_RSB_top19, REGISTER_RSB_top18, REGISTER_RSB_top17, REGISTER_RSB_top16, REGISTER_RSB_top15, REGISTER_RSB_top14, REGISTER_RSB_top13, REGISTER_RSB_top12, REGISTER_RSB_top11, REGISTER_RSB_top10, REGISTER_RSB_top9, REGISTER_RSB_top8, REGISTER_RSB_top7, REGISTER_RSB_top6, REGISTER_RSB_top5, REGISTER_RSB_top4, REGISTER_RSB_top3, REGISTER_RSB_top2, REGISTER_RSB_top1, REGISTER_RSB_top0}),
    .REGISTER_RS_VALID_top({REGISTER_RS_VALID_top1, REGISTER_RS_VALID_top0})
);

S_CVXIF_REGISTER2_left_switch_matrix Inst_S_CVXIF_REGISTER2_left_switch_matrix (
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
    .right2left_REGISTER_READY0(right2left_REGISTER_READY[0]),
    .REGISTER_VALID(REGISTER_VALID),
    .REGISTER_ID0(REGISTER_ID0),
    .REGISTER_ID1(REGISTER_ID1),
    .REGISTER_ID2(REGISTER_ID2),
    .REGISTER_ID3(REGISTER_ID3),
    .REGISTER_RSA0(REGISTER_RSA0),
    .REGISTER_RSA1(REGISTER_RSA1),
    .REGISTER_RSA2(REGISTER_RSA2),
    .REGISTER_RSA3(REGISTER_RSA3),
    .REGISTER_RSA4(REGISTER_RSA4),
    .REGISTER_RSA5(REGISTER_RSA5),
    .REGISTER_RSA6(REGISTER_RSA6),
    .REGISTER_RSA7(REGISTER_RSA7),
    .REGISTER_RSA8(REGISTER_RSA8),
    .REGISTER_RSA9(REGISTER_RSA9),
    .REGISTER_RSA10(REGISTER_RSA10),
    .REGISTER_RSA11(REGISTER_RSA11),
    .REGISTER_RSA12(REGISTER_RSA12),
    .REGISTER_RSA13(REGISTER_RSA13),
    .REGISTER_RSA14(REGISTER_RSA14),
    .REGISTER_RSA15(REGISTER_RSA15),
    .REGISTER_RSA16(REGISTER_RSA16),
    .REGISTER_RSA17(REGISTER_RSA17),
    .REGISTER_RSA18(REGISTER_RSA18),
    .REGISTER_RSA19(REGISTER_RSA19),
    .REGISTER_RSA20(REGISTER_RSA20),
    .REGISTER_RSA21(REGISTER_RSA21),
    .REGISTER_RSA22(REGISTER_RSA22),
    .REGISTER_RSA23(REGISTER_RSA23),
    .REGISTER_RSA24(REGISTER_RSA24),
    .REGISTER_RSA25(REGISTER_RSA25),
    .REGISTER_RSA26(REGISTER_RSA26),
    .REGISTER_RSA27(REGISTER_RSA27),
    .REGISTER_RSA28(REGISTER_RSA28),
    .REGISTER_RSA29(REGISTER_RSA29),
    .REGISTER_RSA30(REGISTER_RSA30),
    .REGISTER_RSA31(REGISTER_RSA31),
    .REGISTER_RSB0(REGISTER_RSB0),
    .REGISTER_RSB1(REGISTER_RSB1),
    .REGISTER_RSB2(REGISTER_RSB2),
    .REGISTER_RSB3(REGISTER_RSB3),
    .REGISTER_RSB4(REGISTER_RSB4),
    .REGISTER_RSB5(REGISTER_RSB5),
    .REGISTER_RSB6(REGISTER_RSB6),
    .REGISTER_RSB7(REGISTER_RSB7),
    .REGISTER_RSB8(REGISTER_RSB8),
    .REGISTER_RSB9(REGISTER_RSB9),
    .REGISTER_RSB10(REGISTER_RSB10),
    .REGISTER_RSB11(REGISTER_RSB11),
    .REGISTER_RSB12(REGISTER_RSB12),
    .REGISTER_RSB13(REGISTER_RSB13),
    .REGISTER_RSB14(REGISTER_RSB14),
    .REGISTER_RSB15(REGISTER_RSB15),
    .REGISTER_RSB16(REGISTER_RSB16),
    .REGISTER_RSB17(REGISTER_RSB17),
    .REGISTER_RSB18(REGISTER_RSB18),
    .REGISTER_RSB19(REGISTER_RSB19),
    .REGISTER_RSB20(REGISTER_RSB20),
    .REGISTER_RSB21(REGISTER_RSB21),
    .REGISTER_RSB22(REGISTER_RSB22),
    .REGISTER_RSB23(REGISTER_RSB23),
    .REGISTER_RSB24(REGISTER_RSB24),
    .REGISTER_RSB25(REGISTER_RSB25),
    .REGISTER_RSB26(REGISTER_RSB26),
    .REGISTER_RSB27(REGISTER_RSB27),
    .REGISTER_RSB28(REGISTER_RSB28),
    .REGISTER_RSB29(REGISTER_RSB29),
    .REGISTER_RSB30(REGISTER_RSB30),
    .REGISTER_RSB31(REGISTER_RSB31),
    .REGISTER_RS_VALID0(REGISTER_RS_VALID0),
    .REGISTER_RS_VALID1(REGISTER_RS_VALID1),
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
    .left2right_REGISTER_ID0(left2right_REGISTER_ID[0]),
    .left2right_REGISTER_ID1(left2right_REGISTER_ID[1]),
    .left2right_REGISTER_ID2(left2right_REGISTER_ID[2]),
    .left2right_REGISTER_ID3(left2right_REGISTER_ID[3]),
    .left2right_REGISTER_VALID0(left2right_REGISTER_VALID[0]),
    .left2right_REGISTER_RS_VALID0(left2right_REGISTER_RS_VALID[0]),
    .left2right_REGISTER_RS_VALID1(left2right_REGISTER_RS_VALID[1]),
    .left2right_REGISTER_RSB0(left2right_REGISTER_RSB[0]),
    .left2right_REGISTER_RSB1(left2right_REGISTER_RSB[1]),
    .left2right_REGISTER_RSB2(left2right_REGISTER_RSB[2]),
    .left2right_REGISTER_RSB3(left2right_REGISTER_RSB[3]),
    .left2right_REGISTER_RSB4(left2right_REGISTER_RSB[4]),
    .left2right_REGISTER_RSB5(left2right_REGISTER_RSB[5]),
    .left2right_REGISTER_RSB6(left2right_REGISTER_RSB[6]),
    .left2right_REGISTER_RSB7(left2right_REGISTER_RSB[7]),
    .left2right_REGISTER_RSB8(left2right_REGISTER_RSB[8]),
    .left2right_REGISTER_RSB9(left2right_REGISTER_RSB[9]),
    .left2right_REGISTER_RSB10(left2right_REGISTER_RSB[10]),
    .left2right_REGISTER_RSB11(left2right_REGISTER_RSB[11]),
    .left2right_REGISTER_RSB12(left2right_REGISTER_RSB[12]),
    .left2right_REGISTER_RSB13(left2right_REGISTER_RSB[13]),
    .left2right_REGISTER_RSB14(left2right_REGISTER_RSB[14]),
    .left2right_REGISTER_RSB15(left2right_REGISTER_RSB[15]),
    .left2right_REGISTER_RSB16(left2right_REGISTER_RSB[16]),
    .left2right_REGISTER_RSB17(left2right_REGISTER_RSB[17]),
    .left2right_REGISTER_RSB18(left2right_REGISTER_RSB[18]),
    .left2right_REGISTER_RSB19(left2right_REGISTER_RSB[19]),
    .left2right_REGISTER_RSB20(left2right_REGISTER_RSB[20]),
    .left2right_REGISTER_RSB21(left2right_REGISTER_RSB[21]),
    .left2right_REGISTER_RSB22(left2right_REGISTER_RSB[22]),
    .left2right_REGISTER_RSB23(left2right_REGISTER_RSB[23]),
    .left2right_REGISTER_RSB24(left2right_REGISTER_RSB[24]),
    .left2right_REGISTER_RSB25(left2right_REGISTER_RSB[25]),
    .left2right_REGISTER_RSB26(left2right_REGISTER_RSB[26]),
    .left2right_REGISTER_RSB27(left2right_REGISTER_RSB[27]),
    .left2right_REGISTER_RSB28(left2right_REGISTER_RSB[28]),
    .left2right_REGISTER_RSB29(left2right_REGISTER_RSB[29]),
    .left2right_REGISTER_RSB30(left2right_REGISTER_RSB[30]),
    .left2right_REGISTER_RSB31(left2right_REGISTER_RSB[31]),
    .REGISTER_READY(REGISTER_READY),
    .ConfigBits(ConfigBits[49-1:0]),
    .ConfigBits_N(ConfigBits_N[49-1:0])
);

endmodule