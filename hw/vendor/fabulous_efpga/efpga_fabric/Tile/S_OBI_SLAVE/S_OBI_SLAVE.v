module S_OBI_SLAVE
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
        input  SLAVE_REQ_top,
        input  SLAVE_WE_top,
        input  SLAVE_BE_top0,
        input  SLAVE_BE_top1,
        input  SLAVE_BE_top2,
        input  SLAVE_BE_top3,
        input  SLAVE_ADDR_top0,
        input  SLAVE_ADDR_top1,
        input  SLAVE_ADDR_top2,
        input  SLAVE_ADDR_top3,
        input  SLAVE_ADDR_top4,
        input  SLAVE_ADDR_top5,
        input  SLAVE_ADDR_top6,
        input  SLAVE_ADDR_top7,
        input  SLAVE_ADDR_top8,
        input  SLAVE_ADDR_top9,
        input  SLAVE_ADDR_top10,
        input  SLAVE_ADDR_top11,
        input  SLAVE_ADDR_top12,
        input  SLAVE_ADDR_top13,
        input  SLAVE_ADDR_top14,
        input  SLAVE_ADDR_top15,
        input  SLAVE_ADDR_top16,
        input  SLAVE_ADDR_top17,
        input  SLAVE_ADDR_top18,
        input  SLAVE_ADDR_top19,
        input  SLAVE_ADDR_top20,
        input  SLAVE_ADDR_top21,
        input  SLAVE_ADDR_top22,
        input  SLAVE_ADDR_top23,
        input  SLAVE_WDATA_top0,
        input  SLAVE_WDATA_top1,
        input  SLAVE_WDATA_top2,
        input  SLAVE_WDATA_top3,
        input  SLAVE_WDATA_top4,
        input  SLAVE_WDATA_top5,
        input  SLAVE_WDATA_top6,
        input  SLAVE_WDATA_top7,
        input  SLAVE_WDATA_top8,
        input  SLAVE_WDATA_top9,
        input  SLAVE_WDATA_top10,
        input  SLAVE_WDATA_top11,
        input  SLAVE_WDATA_top12,
        input  SLAVE_WDATA_top13,
        input  SLAVE_WDATA_top14,
        input  SLAVE_WDATA_top15,
        input  SLAVE_WDATA_top16,
        input  SLAVE_WDATA_top17,
        input  SLAVE_WDATA_top18,
        input  SLAVE_WDATA_top19,
        input  SLAVE_WDATA_top20,
        input  SLAVE_WDATA_top21,
        input  SLAVE_WDATA_top22,
        input  SLAVE_WDATA_top23,
        input  SLAVE_WDATA_top24,
        input  SLAVE_WDATA_top25,
        input  SLAVE_WDATA_top26,
        input  SLAVE_WDATA_top27,
        input  SLAVE_WDATA_top28,
        input  SLAVE_WDATA_top29,
        input  SLAVE_WDATA_top30,
        input  SLAVE_WDATA_top31,
        output  SLAVE_GNT_top,
        output  SLAVE_RVALID_top,
        output  SLAVE_RDATA_top0,
        output  SLAVE_RDATA_top1,
        output  SLAVE_RDATA_top2,
        output  SLAVE_RDATA_top3,
        output  SLAVE_RDATA_top4,
        output  SLAVE_RDATA_top5,
        output  SLAVE_RDATA_top6,
        output  SLAVE_RDATA_top7,
        output  SLAVE_RDATA_top8,
        output  SLAVE_RDATA_top9,
        output  SLAVE_RDATA_top10,
        output  SLAVE_RDATA_top11,
        output  SLAVE_RDATA_top12,
        output  SLAVE_RDATA_top13,
        output  SLAVE_RDATA_top14,
        output  SLAVE_RDATA_top15,
        output  SLAVE_RDATA_top16,
        output  SLAVE_RDATA_top17,
        output  SLAVE_RDATA_top18,
        output  SLAVE_RDATA_top19,
        output  SLAVE_RDATA_top20,
        output  SLAVE_RDATA_top21,
        output  SLAVE_RDATA_top22,
        output  SLAVE_RDATA_top23,
        output  SLAVE_RDATA_top24,
        output  SLAVE_RDATA_top25,
        output  SLAVE_RDATA_top26,
        output  SLAVE_RDATA_top27,
        output  SLAVE_RDATA_top28,
        output  SLAVE_RDATA_top29,
        output  SLAVE_RDATA_top30,
        output  SLAVE_RDATA_top31,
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
 //Tile_X0Y0_Direction.EAST
    wire[9:0] Tile_X0Y0_left2middle_RDATA; //Port(Name=left2middle_RDATA,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
 //Tile_X1Y0_Direction.WEST
    wire[9:0] Tile_X1Y0_middle2right_WDATA; //Port(Name=middle2right_WDATA,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
    wire[9:0] Tile_X1Y0_middle2right_ADDR; //Port(Name=middle2right_ADDR,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=10,Side=E)
 //Tile_X1Y0_Direction.EAST
    wire[9:0] Tile_X1Y0_middle2left_WDATA; //Port(Name=middle2left_WDATA,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
    wire[9:0] Tile_X1Y0_middle2left_ADDR; //Port(Name=middle2left_ADDR,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
 //Tile_X2Y0_Direction.WEST
    wire[9:0] Tile_X2Y0_right2middle_RDATA; //Port(Name=right2middle_RDATA,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=10,Side=W)
    wire[FrameBitsPerRow-1:0] Tile_X0Y0_FrameData_O;
    wire[FrameBitsPerRow-1:0] Tile_X1Y0_FrameData_O;

S_OBI_SLAVE_left
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X0Y0_Emulate_Bitstream)
    )
`endif
    Tile_X0Y0_S_OBI_SLAVE_left
    (
    .S1END(Tile_X0Y0_S1END),
    .S2MID(Tile_X0Y0_S2MID),
    .S2END(Tile_X0Y0_S2END),
    .S4END(Tile_X0Y0_S4END),
    .SS4END(Tile_X0Y0_SS4END),
    .middle2left_WDATA(Tile_X1Y0_middle2left_WDATA),
    .middle2left_ADDR(Tile_X1Y0_middle2left_ADDR),
    .N1BEG(Tile_X0Y0_N1BEG),
    .N2BEG(Tile_X0Y0_N2BEG),
    .N2BEGb(Tile_X0Y0_N2BEGb),
    .N4BEG(Tile_X0Y0_N4BEG),
    .NN4BEG(Tile_X0Y0_NN4BEG),
    .Co(Tile_X0Y0_Co),
    .left2middle_RDATA(Tile_X0Y0_left2middle_RDATA),
    .UserCLK(Tile_X0Y0_UserCLK),
    .UserCLKo(Tile_X0Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData),
    .FrameData_O(Tile_X0Y0_FrameData_O),
    .FrameStrobe(Tile_X0Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X0Y0_FrameStrobe_O)
);

S_OBI_SLAVE_middle
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X1Y0_Emulate_Bitstream)
    )
`endif
    Tile_X1Y0_S_OBI_SLAVE_middle
    (
    .left2middle_RDATA(Tile_X0Y0_left2middle_RDATA),
    .S1END(Tile_X1Y0_S1END),
    .S2MID(Tile_X1Y0_S2MID),
    .S2END(Tile_X1Y0_S2END),
    .S4END(Tile_X1Y0_S4END),
    .SS4END(Tile_X1Y0_SS4END),
    .right2middle_RDATA(Tile_X2Y0_right2middle_RDATA),
    .N1BEG(Tile_X1Y0_N1BEG),
    .N2BEG(Tile_X1Y0_N2BEG),
    .N2BEGb(Tile_X1Y0_N2BEGb),
    .N4BEG(Tile_X1Y0_N4BEG),
    .NN4BEG(Tile_X1Y0_NN4BEG),
    .Co(Tile_X1Y0_Co),
    .middle2right_WDATA(Tile_X1Y0_middle2right_WDATA),
    .middle2right_ADDR(Tile_X1Y0_middle2right_ADDR),
    .middle2left_WDATA(Tile_X1Y0_middle2left_WDATA),
    .middle2left_ADDR(Tile_X1Y0_middle2left_ADDR),
    .SLAVE_REQ_top(SLAVE_REQ_top),
    .SLAVE_WE_top(SLAVE_WE_top),
    .SLAVE_BE_top0(SLAVE_BE_top0),
    .SLAVE_BE_top1(SLAVE_BE_top1),
    .SLAVE_BE_top2(SLAVE_BE_top2),
    .SLAVE_BE_top3(SLAVE_BE_top3),
    .SLAVE_ADDR_top0(SLAVE_ADDR_top0),
    .SLAVE_ADDR_top1(SLAVE_ADDR_top1),
    .SLAVE_ADDR_top2(SLAVE_ADDR_top2),
    .SLAVE_ADDR_top3(SLAVE_ADDR_top3),
    .SLAVE_ADDR_top4(SLAVE_ADDR_top4),
    .SLAVE_ADDR_top5(SLAVE_ADDR_top5),
    .SLAVE_ADDR_top6(SLAVE_ADDR_top6),
    .SLAVE_ADDR_top7(SLAVE_ADDR_top7),
    .SLAVE_ADDR_top8(SLAVE_ADDR_top8),
    .SLAVE_ADDR_top9(SLAVE_ADDR_top9),
    .SLAVE_ADDR_top10(SLAVE_ADDR_top10),
    .SLAVE_ADDR_top11(SLAVE_ADDR_top11),
    .SLAVE_ADDR_top12(SLAVE_ADDR_top12),
    .SLAVE_ADDR_top13(SLAVE_ADDR_top13),
    .SLAVE_ADDR_top14(SLAVE_ADDR_top14),
    .SLAVE_ADDR_top15(SLAVE_ADDR_top15),
    .SLAVE_ADDR_top16(SLAVE_ADDR_top16),
    .SLAVE_ADDR_top17(SLAVE_ADDR_top17),
    .SLAVE_ADDR_top18(SLAVE_ADDR_top18),
    .SLAVE_ADDR_top19(SLAVE_ADDR_top19),
    .SLAVE_ADDR_top20(SLAVE_ADDR_top20),
    .SLAVE_ADDR_top21(SLAVE_ADDR_top21),
    .SLAVE_ADDR_top22(SLAVE_ADDR_top22),
    .SLAVE_ADDR_top23(SLAVE_ADDR_top23),
    .SLAVE_WDATA_top0(SLAVE_WDATA_top0),
    .SLAVE_WDATA_top1(SLAVE_WDATA_top1),
    .SLAVE_WDATA_top2(SLAVE_WDATA_top2),
    .SLAVE_WDATA_top3(SLAVE_WDATA_top3),
    .SLAVE_WDATA_top4(SLAVE_WDATA_top4),
    .SLAVE_WDATA_top5(SLAVE_WDATA_top5),
    .SLAVE_WDATA_top6(SLAVE_WDATA_top6),
    .SLAVE_WDATA_top7(SLAVE_WDATA_top7),
    .SLAVE_WDATA_top8(SLAVE_WDATA_top8),
    .SLAVE_WDATA_top9(SLAVE_WDATA_top9),
    .SLAVE_WDATA_top10(SLAVE_WDATA_top10),
    .SLAVE_WDATA_top11(SLAVE_WDATA_top11),
    .SLAVE_WDATA_top12(SLAVE_WDATA_top12),
    .SLAVE_WDATA_top13(SLAVE_WDATA_top13),
    .SLAVE_WDATA_top14(SLAVE_WDATA_top14),
    .SLAVE_WDATA_top15(SLAVE_WDATA_top15),
    .SLAVE_WDATA_top16(SLAVE_WDATA_top16),
    .SLAVE_WDATA_top17(SLAVE_WDATA_top17),
    .SLAVE_WDATA_top18(SLAVE_WDATA_top18),
    .SLAVE_WDATA_top19(SLAVE_WDATA_top19),
    .SLAVE_WDATA_top20(SLAVE_WDATA_top20),
    .SLAVE_WDATA_top21(SLAVE_WDATA_top21),
    .SLAVE_WDATA_top22(SLAVE_WDATA_top22),
    .SLAVE_WDATA_top23(SLAVE_WDATA_top23),
    .SLAVE_WDATA_top24(SLAVE_WDATA_top24),
    .SLAVE_WDATA_top25(SLAVE_WDATA_top25),
    .SLAVE_WDATA_top26(SLAVE_WDATA_top26),
    .SLAVE_WDATA_top27(SLAVE_WDATA_top27),
    .SLAVE_WDATA_top28(SLAVE_WDATA_top28),
    .SLAVE_WDATA_top29(SLAVE_WDATA_top29),
    .SLAVE_WDATA_top30(SLAVE_WDATA_top30),
    .SLAVE_WDATA_top31(SLAVE_WDATA_top31),
    .SLAVE_GNT_top(SLAVE_GNT_top),
    .SLAVE_RVALID_top(SLAVE_RVALID_top),
    .SLAVE_RDATA_top0(SLAVE_RDATA_top0),
    .SLAVE_RDATA_top1(SLAVE_RDATA_top1),
    .SLAVE_RDATA_top2(SLAVE_RDATA_top2),
    .SLAVE_RDATA_top3(SLAVE_RDATA_top3),
    .SLAVE_RDATA_top4(SLAVE_RDATA_top4),
    .SLAVE_RDATA_top5(SLAVE_RDATA_top5),
    .SLAVE_RDATA_top6(SLAVE_RDATA_top6),
    .SLAVE_RDATA_top7(SLAVE_RDATA_top7),
    .SLAVE_RDATA_top8(SLAVE_RDATA_top8),
    .SLAVE_RDATA_top9(SLAVE_RDATA_top9),
    .SLAVE_RDATA_top10(SLAVE_RDATA_top10),
    .SLAVE_RDATA_top11(SLAVE_RDATA_top11),
    .SLAVE_RDATA_top12(SLAVE_RDATA_top12),
    .SLAVE_RDATA_top13(SLAVE_RDATA_top13),
    .SLAVE_RDATA_top14(SLAVE_RDATA_top14),
    .SLAVE_RDATA_top15(SLAVE_RDATA_top15),
    .SLAVE_RDATA_top16(SLAVE_RDATA_top16),
    .SLAVE_RDATA_top17(SLAVE_RDATA_top17),
    .SLAVE_RDATA_top18(SLAVE_RDATA_top18),
    .SLAVE_RDATA_top19(SLAVE_RDATA_top19),
    .SLAVE_RDATA_top20(SLAVE_RDATA_top20),
    .SLAVE_RDATA_top21(SLAVE_RDATA_top21),
    .SLAVE_RDATA_top22(SLAVE_RDATA_top22),
    .SLAVE_RDATA_top23(SLAVE_RDATA_top23),
    .SLAVE_RDATA_top24(SLAVE_RDATA_top24),
    .SLAVE_RDATA_top25(SLAVE_RDATA_top25),
    .SLAVE_RDATA_top26(SLAVE_RDATA_top26),
    .SLAVE_RDATA_top27(SLAVE_RDATA_top27),
    .SLAVE_RDATA_top28(SLAVE_RDATA_top28),
    .SLAVE_RDATA_top29(SLAVE_RDATA_top29),
    .SLAVE_RDATA_top30(SLAVE_RDATA_top30),
    .SLAVE_RDATA_top31(SLAVE_RDATA_top31),
    .UserCLK(Tile_X1Y0_UserCLK),
    .UserCLKo(Tile_X1Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData_O),
    .FrameData_O(Tile_X1Y0_FrameData_O),
    .FrameStrobe(Tile_X1Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X1Y0_FrameStrobe_O)
);

S_OBI_SLAVE_right
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X2Y0_Emulate_Bitstream)
    )
`endif
    Tile_X2Y0_S_OBI_SLAVE_right
    (
    .middle2right_WDATA(Tile_X1Y0_middle2right_WDATA),
    .middle2right_ADDR(Tile_X1Y0_middle2right_ADDR),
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
    .right2middle_RDATA(Tile_X2Y0_right2middle_RDATA),
    .UserCLK(Tile_X2Y0_UserCLK),
    .UserCLKo(Tile_X2Y0_UserCLKo),
    .FrameData(Tile_X1Y0_FrameData_O),
    .FrameData_O(Tile_X2Y0_FrameData_O),
    .FrameStrobe(Tile_X2Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X2Y0_FrameStrobe_O)
);

endmodule