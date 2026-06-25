module S_CVXIF_REGISTER2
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
 //Tile_X0Y0_Direction.WEST
    wire[3:0] Tile_X0Y0_left2right_REGISTER_ID; //Port(Name=left2right_REGISTER_ID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=4,Side=E)
    wire[0:0] Tile_X0Y0_left2right_REGISTER_VALID; //Port(Name=left2right_REGISTER_VALID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=1,Side=E)
    wire[1:0] Tile_X0Y0_left2right_REGISTER_RS_VALID; //Port(Name=left2right_REGISTER_RS_VALID,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=2,Side=E)
    wire[31:0] Tile_X0Y0_left2right_REGISTER_RSB; //Port(Name=left2right_REGISTER_RSB,IO=OUTPUT,XOffset=1,YOffset=0,WireCount=32,Side=E)
 //Tile_X1Y0_Direction.EAST
    wire[0:0] Tile_X1Y0_right2left_REGISTER_READY; //Port(Name=right2left_REGISTER_READY,IO=OUTPUT,XOffset=-1,YOffset=0,WireCount=1,Side=W)
    wire[FrameBitsPerRow-1:0] Tile_X0Y0_FrameData_O;

S_CVXIF_REGISTER2_left
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X0Y0_Emulate_Bitstream)
    )
`endif
    Tile_X0Y0_S_CVXIF_REGISTER2_left
    (
    .S1END(Tile_X0Y0_S1END),
    .S2MID(Tile_X0Y0_S2MID),
    .S2END(Tile_X0Y0_S2END),
    .S4END(Tile_X0Y0_S4END),
    .SS4END(Tile_X0Y0_SS4END),
    .right2left_REGISTER_READY(Tile_X1Y0_right2left_REGISTER_READY),
    .N1BEG(Tile_X0Y0_N1BEG),
    .N2BEG(Tile_X0Y0_N2BEG),
    .N2BEGb(Tile_X0Y0_N2BEGb),
    .N4BEG(Tile_X0Y0_N4BEG),
    .NN4BEG(Tile_X0Y0_NN4BEG),
    .Co(Tile_X0Y0_Co),
    .left2right_REGISTER_ID(Tile_X0Y0_left2right_REGISTER_ID),
    .left2right_REGISTER_VALID(Tile_X0Y0_left2right_REGISTER_VALID),
    .left2right_REGISTER_RS_VALID(Tile_X0Y0_left2right_REGISTER_RS_VALID),
    .left2right_REGISTER_RSB(Tile_X0Y0_left2right_REGISTER_RSB),
    .REGISTER_VALID_top(REGISTER_VALID_top),
    .REGISTER_ID_top0(REGISTER_ID_top0),
    .REGISTER_ID_top1(REGISTER_ID_top1),
    .REGISTER_ID_top2(REGISTER_ID_top2),
    .REGISTER_ID_top3(REGISTER_ID_top3),
    .REGISTER_RSA_top0(REGISTER_RSA_top0),
    .REGISTER_RSA_top1(REGISTER_RSA_top1),
    .REGISTER_RSA_top2(REGISTER_RSA_top2),
    .REGISTER_RSA_top3(REGISTER_RSA_top3),
    .REGISTER_RSA_top4(REGISTER_RSA_top4),
    .REGISTER_RSA_top5(REGISTER_RSA_top5),
    .REGISTER_RSA_top6(REGISTER_RSA_top6),
    .REGISTER_RSA_top7(REGISTER_RSA_top7),
    .REGISTER_RSA_top8(REGISTER_RSA_top8),
    .REGISTER_RSA_top9(REGISTER_RSA_top9),
    .REGISTER_RSA_top10(REGISTER_RSA_top10),
    .REGISTER_RSA_top11(REGISTER_RSA_top11),
    .REGISTER_RSA_top12(REGISTER_RSA_top12),
    .REGISTER_RSA_top13(REGISTER_RSA_top13),
    .REGISTER_RSA_top14(REGISTER_RSA_top14),
    .REGISTER_RSA_top15(REGISTER_RSA_top15),
    .REGISTER_RSA_top16(REGISTER_RSA_top16),
    .REGISTER_RSA_top17(REGISTER_RSA_top17),
    .REGISTER_RSA_top18(REGISTER_RSA_top18),
    .REGISTER_RSA_top19(REGISTER_RSA_top19),
    .REGISTER_RSA_top20(REGISTER_RSA_top20),
    .REGISTER_RSA_top21(REGISTER_RSA_top21),
    .REGISTER_RSA_top22(REGISTER_RSA_top22),
    .REGISTER_RSA_top23(REGISTER_RSA_top23),
    .REGISTER_RSA_top24(REGISTER_RSA_top24),
    .REGISTER_RSA_top25(REGISTER_RSA_top25),
    .REGISTER_RSA_top26(REGISTER_RSA_top26),
    .REGISTER_RSA_top27(REGISTER_RSA_top27),
    .REGISTER_RSA_top28(REGISTER_RSA_top28),
    .REGISTER_RSA_top29(REGISTER_RSA_top29),
    .REGISTER_RSA_top30(REGISTER_RSA_top30),
    .REGISTER_RSA_top31(REGISTER_RSA_top31),
    .REGISTER_RSB_top0(REGISTER_RSB_top0),
    .REGISTER_RSB_top1(REGISTER_RSB_top1),
    .REGISTER_RSB_top2(REGISTER_RSB_top2),
    .REGISTER_RSB_top3(REGISTER_RSB_top3),
    .REGISTER_RSB_top4(REGISTER_RSB_top4),
    .REGISTER_RSB_top5(REGISTER_RSB_top5),
    .REGISTER_RSB_top6(REGISTER_RSB_top6),
    .REGISTER_RSB_top7(REGISTER_RSB_top7),
    .REGISTER_RSB_top8(REGISTER_RSB_top8),
    .REGISTER_RSB_top9(REGISTER_RSB_top9),
    .REGISTER_RSB_top10(REGISTER_RSB_top10),
    .REGISTER_RSB_top11(REGISTER_RSB_top11),
    .REGISTER_RSB_top12(REGISTER_RSB_top12),
    .REGISTER_RSB_top13(REGISTER_RSB_top13),
    .REGISTER_RSB_top14(REGISTER_RSB_top14),
    .REGISTER_RSB_top15(REGISTER_RSB_top15),
    .REGISTER_RSB_top16(REGISTER_RSB_top16),
    .REGISTER_RSB_top17(REGISTER_RSB_top17),
    .REGISTER_RSB_top18(REGISTER_RSB_top18),
    .REGISTER_RSB_top19(REGISTER_RSB_top19),
    .REGISTER_RSB_top20(REGISTER_RSB_top20),
    .REGISTER_RSB_top21(REGISTER_RSB_top21),
    .REGISTER_RSB_top22(REGISTER_RSB_top22),
    .REGISTER_RSB_top23(REGISTER_RSB_top23),
    .REGISTER_RSB_top24(REGISTER_RSB_top24),
    .REGISTER_RSB_top25(REGISTER_RSB_top25),
    .REGISTER_RSB_top26(REGISTER_RSB_top26),
    .REGISTER_RSB_top27(REGISTER_RSB_top27),
    .REGISTER_RSB_top28(REGISTER_RSB_top28),
    .REGISTER_RSB_top29(REGISTER_RSB_top29),
    .REGISTER_RSB_top30(REGISTER_RSB_top30),
    .REGISTER_RSB_top31(REGISTER_RSB_top31),
    .REGISTER_RS_VALID_top0(REGISTER_RS_VALID_top0),
    .REGISTER_RS_VALID_top1(REGISTER_RS_VALID_top1),
    .REGISTER_READY_top(REGISTER_READY_top),
    .UserCLK(Tile_X0Y0_UserCLK),
    .UserCLKo(Tile_X0Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData),
    .FrameData_O(Tile_X0Y0_FrameData_O),
    .FrameStrobe(Tile_X0Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X0Y0_FrameStrobe_O)
);

S_CVXIF_REGISTER2_right
`ifdef EMULATION
    #(
    .Emulate_Bitstream(Tile_X1Y0_Emulate_Bitstream)
    )
`endif
    Tile_X1Y0_S_CVXIF_REGISTER2_right
    (
    .left2right_REGISTER_VALID(Tile_X0Y0_left2right_REGISTER_VALID),
    .left2right_REGISTER_ID(Tile_X0Y0_left2right_REGISTER_ID),
    .left2right_REGISTER_RSB(Tile_X0Y0_left2right_REGISTER_RSB),
    .left2right_REGISTER_RS_VALID(Tile_X0Y0_left2right_REGISTER_RS_VALID),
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
    .right2left_REGISTER_READY(Tile_X1Y0_right2left_REGISTER_READY),
    .UserCLK(Tile_X1Y0_UserCLK),
    .UserCLKo(Tile_X1Y0_UserCLKo),
    .FrameData(Tile_X0Y0_FrameData_O),
    .FrameData_O(Tile_X1Y0_FrameData_O),
    .FrameStrobe(Tile_X1Y0_FrameStrobe),
    .FrameStrobe_O(Tile_X1Y0_FrameStrobe_O)
);

endmodule
