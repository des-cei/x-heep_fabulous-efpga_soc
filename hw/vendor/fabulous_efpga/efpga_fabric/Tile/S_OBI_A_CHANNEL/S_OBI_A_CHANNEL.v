module S_OBI_A_CHANNEL
    #(
`ifdef EMULATION
        parameter [639:0] Tile_X0Y0_Emulate_Bitstream=640'b0,
        parameter [639:0] Tile_X1Y0_Emulate_Bitstream=640'b0,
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
    //Tile IO ports from BELs
        input  REQ_top,
        input  ADDR_top0,
        input  ADDR_top1,
        input  ADDR_top2,
        input  ADDR_top3,
        input  ADDR_top4,
        input  ADDR_top5,
        input  ADDR_top6,
        input  ADDR_top7,
        input  ADDR_top8,
        input  ADDR_top9,
        input  ADDR_top10,
        input  ADDR_top11,
        input  ADDR_top12,
        input  ADDR_top13,
        input  ADDR_top14,
        input  ADDR_top15,
        input  ADDR_top16,
        input  ADDR_top17,
        input  ADDR_top18,
        input  ADDR_top19,
        input  ADDR_top20,
        input  ADDR_top21,
        input  ADDR_top22,
        input  ADDR_top23,
        input  ADDR_top24,
        input  ADDR_top25,
        input  ADDR_top26,
        input  ADDR_top27,
        input  ADDR_top28,
        input  ADDR_top29,
        input  ADDR_top30,
        input  ADDR_top31,
        input  WE_top,
        input  BE_top0,
        input  BE_top1,
        input  BE_top2,
        input  BE_top3,
        input  WDATA_top0,
        input  WDATA_top1,
        input  WDATA_top2,
        input  WDATA_top3,
        input  WDATA_top4,
        input  WDATA_top5,
        input  WDATA_top6,
        input  WDATA_top7,
        input  WDATA_top8,
        input  WDATA_top9,
        input  WDATA_top10,
        input  WDATA_top11,
        input  WDATA_top12,
        input  WDATA_top13,
        input  WDATA_top14,
        input  WDATA_top15,
        input  WDATA_top16,
        input  WDATA_top17,
        input  WDATA_top18,
        input  WDATA_top19,
        input  WDATA_top20,
        input  WDATA_top21,
        input  WDATA_top22,
        input  WDATA_top23,
        input  WDATA_top24,
        input  WDATA_top25,
        input  WDATA_top26,
        input  WDATA_top27,
        input  WDATA_top28,
        input  WDATA_top29,
        input  WDATA_top30,
        input  WDATA_top31,
        output  GNT_top,
        output  [MaxFramesPerCol-1:0] Tile_X0Y0_FrameStrobe_O, //CONFIG_PORT
        input  [FrameBitsPerRow-1:0] Tile_X0Y0_FrameData, //CONFIG_PORT
        input  [MaxFramesPerCol-1:0] Tile_X0Y0_FrameStrobe, //CONFIG_PORT
        output  [MaxFramesPerCol-1:0] Tile_X1Y0_FrameStrobe_O, //CONFIG_PORT
        input  [MaxFramesPerCol-1:0] Tile_X1Y0_FrameStrobe, //CONFIG_PORT
        output  [FrameBitsPerRow-1:0] Tile_X1Y0_FrameData_O, //CONFIG_PORT
        output  Tile_X0Y0_UserCLKo,
        input  Tile_X0Y0_UserCLK,
        output  Tile_X1Y0_UserCLKo,
        input  Tile_X1Y0_UserCLK
);

 //signal declarations
 //Tile_X0Y0_Direction.EAST
    wire[31:0] Tile_X0Y0_left2right_ADDR; //Port(Name=left2right_ADDR,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=32,Side=E)
    wire[0:0] Tile_X0Y0_left2right_REQ; //Port(Name=left2right_REQ,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[0:0] Tile_X0Y0_left2right_WE; //Port(Name=left2right_WE,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[3:0] Tile_X0Y0_left2right_BE; //Port(Name=left2right_BE,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=4,Side=E)
 //Tile_X1Y0_Direction.EAST
    wire[0:0] Tile_X1Y0_right2left_GNT; //Port(Name=right2left_GNT,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
    wire[FrameBitsPerRow-1:0] Tile_X0Y0_FrameData_O;

S_OBI_A_CHANNEL_left
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X0Y0_Emulate_Bitstream)
    )
`endif
    Tile_X0Y0_S_OBI_A_CHANNEL_left
    (
    .S1END(Tile_X0Y0_S1END),
    .S2MID(Tile_X0Y0_S2MID),
    .S2END(Tile_X0Y0_S2END),
    .S4END(Tile_X0Y0_S4END),
    .SS4END(Tile_X0Y0_SS4END),
    .right2left_GNT(Tile_X1Y0_right2left_GNT),
    .N1BEG(Tile_X0Y0_N1BEG),
    .N2BEG(Tile_X0Y0_N2BEG),
    .N2BEGb(Tile_X0Y0_N2BEGb),
    .N4BEG(Tile_X0Y0_N4BEG),
    .NN4BEG(Tile_X0Y0_NN4BEG),
    .Co(Tile_X0Y0_Co),
    .left2right_ADDR(Tile_X0Y0_left2right_ADDR),
    .left2right_REQ(Tile_X0Y0_left2right_REQ),
    .left2right_WE(Tile_X0Y0_left2right_WE),
    .left2right_BE(Tile_X0Y0_left2right_BE),
    .REQ_top(REQ_top),
    .ADDR_top0(ADDR_top0),
    .ADDR_top1(ADDR_top1),
    .ADDR_top2(ADDR_top2),
    .ADDR_top3(ADDR_top3),
    .ADDR_top4(ADDR_top4),
    .ADDR_top5(ADDR_top5),
    .ADDR_top6(ADDR_top6),
    .ADDR_top7(ADDR_top7),
    .ADDR_top8(ADDR_top8),
    .ADDR_top9(ADDR_top9),
    .ADDR_top10(ADDR_top10),
    .ADDR_top11(ADDR_top11),
    .ADDR_top12(ADDR_top12),
    .ADDR_top13(ADDR_top13),
    .ADDR_top14(ADDR_top14),
    .ADDR_top15(ADDR_top15),
    .ADDR_top16(ADDR_top16),
    .ADDR_top17(ADDR_top17),
    .ADDR_top18(ADDR_top18),
    .ADDR_top19(ADDR_top19),
    .ADDR_top20(ADDR_top20),
    .ADDR_top21(ADDR_top21),
    .ADDR_top22(ADDR_top22),
    .ADDR_top23(ADDR_top23),
    .ADDR_top24(ADDR_top24),
    .ADDR_top25(ADDR_top25),
    .ADDR_top26(ADDR_top26),
    .ADDR_top27(ADDR_top27),
    .ADDR_top28(ADDR_top28),
    .ADDR_top29(ADDR_top29),
    .ADDR_top30(ADDR_top30),
    .ADDR_top31(ADDR_top31),
    .WE_top(WE_top),
    .BE_top0(BE_top0),
    .BE_top1(BE_top1),
    .BE_top2(BE_top2),
    .BE_top3(BE_top3),
    .WDATA_top0(WDATA_top0),
    .WDATA_top1(WDATA_top1),
    .WDATA_top2(WDATA_top2),
    .WDATA_top3(WDATA_top3),
    .WDATA_top4(WDATA_top4),
    .WDATA_top5(WDATA_top5),
    .WDATA_top6(WDATA_top6),
    .WDATA_top7(WDATA_top7),
    .WDATA_top8(WDATA_top8),
    .WDATA_top9(WDATA_top9),
    .WDATA_top10(WDATA_top10),
    .WDATA_top11(WDATA_top11),
    .WDATA_top12(WDATA_top12),
    .WDATA_top13(WDATA_top13),
    .WDATA_top14(WDATA_top14),
    .WDATA_top15(WDATA_top15),
    .WDATA_top16(WDATA_top16),
    .WDATA_top17(WDATA_top17),
    .WDATA_top18(WDATA_top18),
    .WDATA_top19(WDATA_top19),
    .WDATA_top20(WDATA_top20),
    .WDATA_top21(WDATA_top21),
    .WDATA_top22(WDATA_top22),
    .WDATA_top23(WDATA_top23),
    .WDATA_top24(WDATA_top24),
    .WDATA_top25(WDATA_top25),
    .WDATA_top26(WDATA_top26),
    .WDATA_top27(WDATA_top27),
    .WDATA_top28(WDATA_top28),
    .WDATA_top29(WDATA_top29),
    .WDATA_top30(WDATA_top30),
    .WDATA_top31(WDATA_top31),
    .GNT_top(GNT_top),
    .UserCLK(Tile_X0Y0_UserCLK),
    .UserCLKo(Tile_X0Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData),
    .FrameData_O(Tile_X0Y0_FrameData_O),
    .FrameStrobe(Tile_X0Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X0Y0_FrameStrobe_O)
);

S_OBI_A_CHANNEL_right
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X1Y0_Emulate_Bitstream)
    )
`endif
    Tile_X1Y0_S_OBI_A_CHANNEL_right
    (
    .left2right_ADDR(Tile_X0Y0_left2right_ADDR),
    .left2right_REQ(Tile_X0Y0_left2right_REQ),
    .left2right_WE(Tile_X0Y0_left2right_WE),
    .left2right_BE(Tile_X0Y0_left2right_BE),
    .S1END(Tile_X1Y0_S1END),
    .S2MID(Tile_X1Y0_S2MID),
    .S2END(Tile_X1Y0_S2END),
    .S4END(Tile_X1Y0_S4END),
    .SS4END(Tile_X1Y0_SS4END),
    .N1BEG(Tile_X1Y0_N1BEG),
    .N2BEG(Tile_X1Y0_N2BEG),
    .N2BEGb(Tile_X1Y0_N2BEGb),
    .N4BEG(Tile_X1Y0_N4BEG),
    .NN4BEG(Tile_X1Y0_NN4BEG),
    .Co(Tile_X1Y0_Co),
    .right2left_GNT(Tile_X1Y0_right2left_GNT),
    .UserCLK(Tile_X1Y0_UserCLK),
    .UserCLKo(Tile_X1Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData_O),
    .FrameData_O(Tile_X1Y0_FrameData_O),
    .FrameStrobe(Tile_X1Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X1Y0_FrameStrobe_O)
);

endmodule