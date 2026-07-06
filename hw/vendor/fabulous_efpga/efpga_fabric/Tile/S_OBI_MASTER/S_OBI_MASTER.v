module S_OBI_MASTER
    #(
`ifdef EMULATION
        parameter [639:0] Tile_X0Y0_Emulate_Bitstream=640'b0,
        parameter [639:0] Tile_X1Y0_Emulate_Bitstream=640'b0,
        parameter [639:0] Tile_X2Y0_Emulate_Bitstream=640'b0,
`endif
        parameter MaxFramesPerCol=20,
        parameter FrameBitsPerRow=32
    )
    (
    //Tile_X0Y0_Direction.NORTH
        output  [3:0] Tile_X0Y0_N1BEG, //Port(Name=N1BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=4,Side=N)
        output  [7:0] Tile_X0Y0_N2BEG, //Port(Name=N2BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [7:0] Tile_X0Y0_N2BEGb, //Port(Name=N2BEGb,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [15:0] Tile_X0Y0_N4BEG, //Port(Name=N4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [15:0] Tile_X0Y0_NN4BEG, //Port(Name=NN4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [0:0] Tile_X0Y0_Co, //Port(Name=Co,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=1,Side=N)
        input  [3:0] Tile_X0Y0_S1END, //Port(Name=S1END,IO=INPUT,XOffset=0,YOffset=1,WireCount=4,Side=N)
        input  [7:0] Tile_X0Y0_S2MID, //Port(Name=S2MID,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [7:0] Tile_X0Y0_S2END, //Port(Name=S2END,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [15:0] Tile_X0Y0_S4END, //Port(Name=S4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
        input  [15:0] Tile_X0Y0_SS4END, //Port(Name=SS4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
    //Tile_X1Y0_Direction.NORTH
        output  [3:0] Tile_X1Y0_N1BEG, //Port(Name=N1BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=4,Side=N)
        output  [7:0] Tile_X1Y0_N2BEG, //Port(Name=N2BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [7:0] Tile_X1Y0_N2BEGb, //Port(Name=N2BEGb,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [15:0] Tile_X1Y0_N4BEG, //Port(Name=N4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [15:0] Tile_X1Y0_NN4BEG, //Port(Name=NN4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [0:0] Tile_X1Y0_Co, //Port(Name=Co,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=1,Side=N)
        input  [3:0] Tile_X1Y0_S1END, //Port(Name=S1END,IO=INPUT,XOffset=0,YOffset=1,WireCount=4,Side=N)
        input  [7:0] Tile_X1Y0_S2MID, //Port(Name=S2MID,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [7:0] Tile_X1Y0_S2END, //Port(Name=S2END,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [15:0] Tile_X1Y0_S4END, //Port(Name=S4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
        input  [15:0] Tile_X1Y0_SS4END, //Port(Name=SS4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
    //Tile_X2Y0_Direction.NORTH
        output  [3:0] Tile_X2Y0_N1BEG, //Port(Name=N1BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=4,Side=N)
        output  [7:0] Tile_X2Y0_N2BEG, //Port(Name=N2BEG,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [7:0] Tile_X2Y0_N2BEGb, //Port(Name=N2BEGb,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=8,Side=N)
        output  [15:0] Tile_X2Y0_N4BEG, //Port(Name=N4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [15:0] Tile_X2Y0_NN4BEG, //Port(Name=NN4BEG,IO=OUTPUT,XOffset=0,YOffset=-4,WireCount=4,Side=N)
        output  [0:0] Tile_X2Y0_Co, //Port(Name=Co,IO=OUTPUT,XOffset=0,YOffset=-1,WireCount=1,Side=N)
        input  [3:0] Tile_X2Y0_S1END, //Port(Name=S1END,IO=INPUT,XOffset=0,YOffset=1,WireCount=4,Side=N)
        input  [7:0] Tile_X2Y0_S2MID, //Port(Name=S2MID,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [7:0] Tile_X2Y0_S2END, //Port(Name=S2END,IO=INPUT,XOffset=0,YOffset=1,WireCount=8,Side=N)
        input  [15:0] Tile_X2Y0_S4END, //Port(Name=S4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
        input  [15:0] Tile_X2Y0_SS4END, //Port(Name=SS4END,IO=INPUT,XOffset=0,YOffset=4,WireCount=4,Side=N)
    //Tile IO ports from BELs
        input  MASTER_GNT_top,
        input  MASTER_RVALID_top,
        input  MASTER_RDATA_top0,
        input  MASTER_RDATA_top1,
        input  MASTER_RDATA_top2,
        input  MASTER_RDATA_top3,
        input  MASTER_RDATA_top4,
        input  MASTER_RDATA_top5,
        input  MASTER_RDATA_top6,
        input  MASTER_RDATA_top7,
        input  MASTER_RDATA_top8,
        input  MASTER_RDATA_top9,
        input  MASTER_RDATA_top10,
        input  MASTER_RDATA_top11,
        input  MASTER_RDATA_top12,
        input  MASTER_RDATA_top13,
        input  MASTER_RDATA_top14,
        input  MASTER_RDATA_top15,
        input  MASTER_RDATA_top16,
        input  MASTER_RDATA_top17,
        input  MASTER_RDATA_top18,
        input  MASTER_RDATA_top19,
        input  MASTER_RDATA_top20,
        input  MASTER_RDATA_top21,
        input  MASTER_RDATA_top22,
        input  MASTER_RDATA_top23,
        input  MASTER_RDATA_top24,
        input  MASTER_RDATA_top25,
        input  MASTER_RDATA_top26,
        input  MASTER_RDATA_top27,
        input  MASTER_RDATA_top28,
        input  MASTER_RDATA_top29,
        input  MASTER_RDATA_top30,
        input  MASTER_RDATA_top31,
        output  MASTER_REQ_top,
        output  MASTER_WE_top,
        output  MASTER_BE_top0,
        output  MASTER_BE_top1,
        output  MASTER_BE_top2,
        output  MASTER_BE_top3,
        output  MASTER_ADDR_top0,
        output  MASTER_ADDR_top1,
        output  MASTER_ADDR_top2,
        output  MASTER_ADDR_top3,
        output  MASTER_ADDR_top4,
        output  MASTER_ADDR_top5,
        output  MASTER_ADDR_top6,
        output  MASTER_ADDR_top7,
        output  MASTER_ADDR_top8,
        output  MASTER_ADDR_top9,
        output  MASTER_ADDR_top10,
        output  MASTER_ADDR_top11,
        output  MASTER_ADDR_top12,
        output  MASTER_ADDR_top13,
        output  MASTER_ADDR_top14,
        output  MASTER_ADDR_top15,
        output  MASTER_ADDR_top16,
        output  MASTER_ADDR_top17,
        output  MASTER_ADDR_top18,
        output  MASTER_ADDR_top19,
        output  MASTER_ADDR_top20,
        output  MASTER_ADDR_top21,
        output  MASTER_ADDR_top22,
        output  MASTER_ADDR_top23,
        output  MASTER_WDATA_top0,
        output  MASTER_WDATA_top1,
        output  MASTER_WDATA_top2,
        output  MASTER_WDATA_top3,
        output  MASTER_WDATA_top4,
        output  MASTER_WDATA_top5,
        output  MASTER_WDATA_top6,
        output  MASTER_WDATA_top7,
        output  MASTER_WDATA_top8,
        output  MASTER_WDATA_top9,
        output  MASTER_WDATA_top10,
        output  MASTER_WDATA_top11,
        output  MASTER_WDATA_top12,
        output  MASTER_WDATA_top13,
        output  MASTER_WDATA_top14,
        output  MASTER_WDATA_top15,
        output  MASTER_WDATA_top16,
        output  MASTER_WDATA_top17,
        output  MASTER_WDATA_top18,
        output  MASTER_WDATA_top19,
        output  MASTER_WDATA_top20,
        output  MASTER_WDATA_top21,
        output  MASTER_WDATA_top22,
        output  MASTER_WDATA_top23,
        output  MASTER_WDATA_top24,
        output  MASTER_WDATA_top25,
        output  MASTER_WDATA_top26,
        output  MASTER_WDATA_top27,
        output  MASTER_WDATA_top28,
        output  MASTER_WDATA_top29,
        output  MASTER_WDATA_top30,
        output  MASTER_WDATA_top31,
        output  [MaxFramesPerCol-1:0] Tile_X0Y0_FrameStrobe_O, //CONFIG_PORT
        input  [FrameBitsPerRow-1:0] Tile_X0Y0_FrameData, //CONFIG_PORT
        input  [MaxFramesPerCol-1:0] Tile_X0Y0_FrameStrobe, //CONFIG_PORT
        output  [MaxFramesPerCol-1:0] Tile_X1Y0_FrameStrobe_O, //CONFIG_PORT
        input  [MaxFramesPerCol-1:0] Tile_X1Y0_FrameStrobe, //CONFIG_PORT
        output  [MaxFramesPerCol-1:0] Tile_X2Y0_FrameStrobe_O, //CONFIG_PORT
        input  [MaxFramesPerCol-1:0] Tile_X2Y0_FrameStrobe, //CONFIG_PORT
        output  [FrameBitsPerRow-1:0] Tile_X2Y0_FrameData_O, //CONFIG_PORT
        output  Tile_X0Y0_UserCLKo,
        input  Tile_X0Y0_UserCLK,
        output  Tile_X1Y0_UserCLKo,
        input  Tile_X1Y0_UserCLK,
        output  Tile_X2Y0_UserCLKo,
        input  Tile_X2Y0_UserCLK
);

 //signal declarations
 //Tile_X0Y0_Direction.WEST
    wire[0:0] Tile_X0Y0_left2middle_REQ; //Port(Name=left2middle_REQ,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[0:0] Tile_X0Y0_left2middle_WE; //Port(Name=left2middle_WE,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[3:0] Tile_X0Y0_left2middle_BE; //Port(Name=left2middle_BE,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=4,Side=E)
    wire[9:0] Tile_X0Y0_left2middle_ADDR; //Port(Name=left2middle_ADDR,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
    wire[9:0] Tile_X0Y0_left2middle_WDATA; //Port(Name=left2middle_WDATA,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
 //Tile_X1Y0_Direction.EAST
    wire[0:0] Tile_X1Y0_middle2right_GNT; //Port(Name=middle2right_GNT,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[9:0] Tile_X1Y0_middle2right_RDATA; //Port(Name=middle2right_RDATA,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
    wire[0:0] Tile_X1Y0_middle2right_RVALID; //Port(Name=middle2right_RVALID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
 //Tile_X1Y0_Direction.WEST
    wire[0:0] Tile_X1Y0_middle2left_GNT; //Port(Name=middle2left_GNT,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
    wire[9:0] Tile_X1Y0_middle2left_RDATA; //Port(Name=middle2left_RDATA,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
    wire[0:0] Tile_X1Y0_middle2left_RVALID; //Port(Name=middle2left_RVALID,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
 //Tile_X2Y0_Direction.EAST
    wire[0:0] Tile_X2Y0_right2middle_REQ; //Port(Name=right2middle_REQ,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
    wire[0:0] Tile_X2Y0_right2middle_WE; //Port(Name=right2middle_WE,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
    wire[3:0] Tile_X2Y0_right2middle_BE; //Port(Name=right2middle_BE,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=4,Side=W)
    wire[9:0] Tile_X2Y0_right2middle_ADDR; //Port(Name=right2middle_ADDR,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
    wire[9:0] Tile_X2Y0_right2middle_WDATA; //Port(Name=right2middle_WDATA,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
    wire[FrameBitsPerRow-1:0] Tile_X0Y0_FrameData_O;
    wire[FrameBitsPerRow-1:0] Tile_X1Y0_FrameData_O;

S_OBI_MASTER_left
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X0Y0_Emulate_Bitstream)
    )
`endif
    Tile_X0Y0_S_OBI_MASTER_left
    (
    .S1END(Tile_X0Y0_S1END),
    .S2MID(Tile_X0Y0_S2MID),
    .S2END(Tile_X0Y0_S2END),
    .S4END(Tile_X0Y0_S4END),
    .SS4END(Tile_X0Y0_SS4END),
    .middle2left_GNT(Tile_X1Y0_middle2left_GNT),
    .middle2left_RDATA(Tile_X1Y0_middle2left_RDATA),
    .middle2left_RVALID(Tile_X1Y0_middle2left_RVALID),
    .N1BEG(Tile_X0Y0_N1BEG),
    .N2BEG(Tile_X0Y0_N2BEG),
    .N2BEGb(Tile_X0Y0_N2BEGb),
    .N4BEG(Tile_X0Y0_N4BEG),
    .NN4BEG(Tile_X0Y0_NN4BEG),
    .Co(Tile_X0Y0_Co),
    .left2middle_REQ(Tile_X0Y0_left2middle_REQ),
    .left2middle_WE(Tile_X0Y0_left2middle_WE),
    .left2middle_BE(Tile_X0Y0_left2middle_BE),
    .left2middle_ADDR(Tile_X0Y0_left2middle_ADDR),
    .left2middle_WDATA(Tile_X0Y0_left2middle_WDATA),
    .UserCLK(Tile_X0Y0_UserCLK),
    .UserCLKo(Tile_X0Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData),
    .FrameData_O(Tile_X0Y0_FrameData_O),
    .FrameStrobe(Tile_X0Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X0Y0_FrameStrobe_O)
);

S_OBI_MASTER_middle
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X1Y0_Emulate_Bitstream)
    )
`endif
    Tile_X1Y0_S_OBI_MASTER_middle
    (
    .left2middle_REQ(Tile_X0Y0_left2middle_REQ),
    .left2middle_WE(Tile_X0Y0_left2middle_WE),
    .left2middle_BE(Tile_X0Y0_left2middle_BE),
    .left2middle_ADDR(Tile_X0Y0_left2middle_ADDR),
    .left2middle_WDATA(Tile_X0Y0_left2middle_WDATA),
    .S1END(Tile_X1Y0_S1END),
    .S2MID(Tile_X1Y0_S2MID),
    .S2END(Tile_X1Y0_S2END),
    .S4END(Tile_X1Y0_S4END),
    .SS4END(Tile_X1Y0_SS4END),
    .right2middle_REQ(Tile_X2Y0_right2middle_REQ),
    .right2middle_WE(Tile_X2Y0_right2middle_WE),
    .right2middle_BE(Tile_X2Y0_right2middle_BE),
    .right2middle_ADDR(Tile_X2Y0_right2middle_ADDR),
    .right2middle_WDATA(Tile_X2Y0_right2middle_WDATA),
    .N1BEG(Tile_X1Y0_N1BEG),
    .N2BEG(Tile_X1Y0_N2BEG),
    .N2BEGb(Tile_X1Y0_N2BEGb),
    .N4BEG(Tile_X1Y0_N4BEG),
    .NN4BEG(Tile_X1Y0_NN4BEG),
    .Co(Tile_X1Y0_Co),
    .middle2right_GNT(Tile_X1Y0_middle2right_GNT),
    .middle2right_RDATA(Tile_X1Y0_middle2right_RDATA),
    .middle2right_RVALID(Tile_X1Y0_middle2right_RVALID),
    .middle2left_GNT(Tile_X1Y0_middle2left_GNT),
    .middle2left_RDATA(Tile_X1Y0_middle2left_RDATA),
    .middle2left_RVALID(Tile_X1Y0_middle2left_RVALID),
    .MASTER_GNT_top(MASTER_GNT_top),
    .MASTER_RVALID_top(MASTER_RVALID_top),
    .MASTER_RDATA_top0(MASTER_RDATA_top0),
    .MASTER_RDATA_top1(MASTER_RDATA_top1),
    .MASTER_RDATA_top2(MASTER_RDATA_top2),
    .MASTER_RDATA_top3(MASTER_RDATA_top3),
    .MASTER_RDATA_top4(MASTER_RDATA_top4),
    .MASTER_RDATA_top5(MASTER_RDATA_top5),
    .MASTER_RDATA_top6(MASTER_RDATA_top6),
    .MASTER_RDATA_top7(MASTER_RDATA_top7),
    .MASTER_RDATA_top8(MASTER_RDATA_top8),
    .MASTER_RDATA_top9(MASTER_RDATA_top9),
    .MASTER_RDATA_top10(MASTER_RDATA_top10),
    .MASTER_RDATA_top11(MASTER_RDATA_top11),
    .MASTER_RDATA_top12(MASTER_RDATA_top12),
    .MASTER_RDATA_top13(MASTER_RDATA_top13),
    .MASTER_RDATA_top14(MASTER_RDATA_top14),
    .MASTER_RDATA_top15(MASTER_RDATA_top15),
    .MASTER_RDATA_top16(MASTER_RDATA_top16),
    .MASTER_RDATA_top17(MASTER_RDATA_top17),
    .MASTER_RDATA_top18(MASTER_RDATA_top18),
    .MASTER_RDATA_top19(MASTER_RDATA_top19),
    .MASTER_RDATA_top20(MASTER_RDATA_top20),
    .MASTER_RDATA_top21(MASTER_RDATA_top21),
    .MASTER_RDATA_top22(MASTER_RDATA_top22),
    .MASTER_RDATA_top23(MASTER_RDATA_top23),
    .MASTER_RDATA_top24(MASTER_RDATA_top24),
    .MASTER_RDATA_top25(MASTER_RDATA_top25),
    .MASTER_RDATA_top26(MASTER_RDATA_top26),
    .MASTER_RDATA_top27(MASTER_RDATA_top27),
    .MASTER_RDATA_top28(MASTER_RDATA_top28),
    .MASTER_RDATA_top29(MASTER_RDATA_top29),
    .MASTER_RDATA_top30(MASTER_RDATA_top30),
    .MASTER_RDATA_top31(MASTER_RDATA_top31),
    .MASTER_REQ_top(MASTER_REQ_top),
    .MASTER_WE_top(MASTER_WE_top),
    .MASTER_BE_top0(MASTER_BE_top0),
    .MASTER_BE_top1(MASTER_BE_top1),
    .MASTER_BE_top2(MASTER_BE_top2),
    .MASTER_BE_top3(MASTER_BE_top3),
    .MASTER_ADDR_top0(MASTER_ADDR_top0),
    .MASTER_ADDR_top1(MASTER_ADDR_top1),
    .MASTER_ADDR_top2(MASTER_ADDR_top2),
    .MASTER_ADDR_top3(MASTER_ADDR_top3),
    .MASTER_ADDR_top4(MASTER_ADDR_top4),
    .MASTER_ADDR_top5(MASTER_ADDR_top5),
    .MASTER_ADDR_top6(MASTER_ADDR_top6),
    .MASTER_ADDR_top7(MASTER_ADDR_top7),
    .MASTER_ADDR_top8(MASTER_ADDR_top8),
    .MASTER_ADDR_top9(MASTER_ADDR_top9),
    .MASTER_ADDR_top10(MASTER_ADDR_top10),
    .MASTER_ADDR_top11(MASTER_ADDR_top11),
    .MASTER_ADDR_top12(MASTER_ADDR_top12),
    .MASTER_ADDR_top13(MASTER_ADDR_top13),
    .MASTER_ADDR_top14(MASTER_ADDR_top14),
    .MASTER_ADDR_top15(MASTER_ADDR_top15),
    .MASTER_ADDR_top16(MASTER_ADDR_top16),
    .MASTER_ADDR_top17(MASTER_ADDR_top17),
    .MASTER_ADDR_top18(MASTER_ADDR_top18),
    .MASTER_ADDR_top19(MASTER_ADDR_top19),
    .MASTER_ADDR_top20(MASTER_ADDR_top20),
    .MASTER_ADDR_top21(MASTER_ADDR_top21),
    .MASTER_ADDR_top22(MASTER_ADDR_top22),
    .MASTER_ADDR_top23(MASTER_ADDR_top23),
    .MASTER_WDATA_top0(MASTER_WDATA_top0),
    .MASTER_WDATA_top1(MASTER_WDATA_top1),
    .MASTER_WDATA_top2(MASTER_WDATA_top2),
    .MASTER_WDATA_top3(MASTER_WDATA_top3),
    .MASTER_WDATA_top4(MASTER_WDATA_top4),
    .MASTER_WDATA_top5(MASTER_WDATA_top5),
    .MASTER_WDATA_top6(MASTER_WDATA_top6),
    .MASTER_WDATA_top7(MASTER_WDATA_top7),
    .MASTER_WDATA_top8(MASTER_WDATA_top8),
    .MASTER_WDATA_top9(MASTER_WDATA_top9),
    .MASTER_WDATA_top10(MASTER_WDATA_top10),
    .MASTER_WDATA_top11(MASTER_WDATA_top11),
    .MASTER_WDATA_top12(MASTER_WDATA_top12),
    .MASTER_WDATA_top13(MASTER_WDATA_top13),
    .MASTER_WDATA_top14(MASTER_WDATA_top14),
    .MASTER_WDATA_top15(MASTER_WDATA_top15),
    .MASTER_WDATA_top16(MASTER_WDATA_top16),
    .MASTER_WDATA_top17(MASTER_WDATA_top17),
    .MASTER_WDATA_top18(MASTER_WDATA_top18),
    .MASTER_WDATA_top19(MASTER_WDATA_top19),
    .MASTER_WDATA_top20(MASTER_WDATA_top20),
    .MASTER_WDATA_top21(MASTER_WDATA_top21),
    .MASTER_WDATA_top22(MASTER_WDATA_top22),
    .MASTER_WDATA_top23(MASTER_WDATA_top23),
    .MASTER_WDATA_top24(MASTER_WDATA_top24),
    .MASTER_WDATA_top25(MASTER_WDATA_top25),
    .MASTER_WDATA_top26(MASTER_WDATA_top26),
    .MASTER_WDATA_top27(MASTER_WDATA_top27),
    .MASTER_WDATA_top28(MASTER_WDATA_top28),
    .MASTER_WDATA_top29(MASTER_WDATA_top29),
    .MASTER_WDATA_top30(MASTER_WDATA_top30),
    .MASTER_WDATA_top31(MASTER_WDATA_top31),
    .UserCLK(Tile_X1Y0_UserCLK),
    .UserCLKo(Tile_X1Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData_O),
    .FrameData_O(Tile_X1Y0_FrameData_O),
    .FrameStrobe(Tile_X1Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X1Y0_FrameStrobe_O)
);

S_OBI_MASTER_right
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X2Y0_Emulate_Bitstream)
    )
`endif
    Tile_X2Y0_S_OBI_MASTER_right
    (
    .middle2right_GNT(Tile_X1Y0_middle2right_GNT),
    .middle2right_RDATA(Tile_X1Y0_middle2right_RDATA),
    .middle2right_RVALID(Tile_X1Y0_middle2right_RVALID),
    .S1END(Tile_X2Y0_S1END),
    .S2MID(Tile_X2Y0_S2MID),
    .S2END(Tile_X2Y0_S2END),
    .S4END(Tile_X2Y0_S4END),
    .SS4END(Tile_X2Y0_SS4END),
    .N1BEG(Tile_X2Y0_N1BEG),
    .N2BEG(Tile_X2Y0_N2BEG),
    .N2BEGb(Tile_X2Y0_N2BEGb),
    .N4BEG(Tile_X2Y0_N4BEG),
    .NN4BEG(Tile_X2Y0_NN4BEG),
    .Co(Tile_X2Y0_Co),
    .right2middle_REQ(Tile_X2Y0_right2middle_REQ),
    .right2middle_WE(Tile_X2Y0_right2middle_WE),
    .right2middle_BE(Tile_X2Y0_right2middle_BE),
    .right2middle_ADDR(Tile_X2Y0_right2middle_ADDR),
    .right2middle_WDATA(Tile_X2Y0_right2middle_WDATA),
    .UserCLK(Tile_X2Y0_UserCLK),
    .UserCLKo(Tile_X2Y0_UserCLKo),
    .FrameData(Tile_X1Y0_FrameData_O),
    .FrameData_O(Tile_X2Y0_FrameData_O),
    .FrameStrobe(Tile_X2Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X2Y0_FrameStrobe_O)
);

endmodule