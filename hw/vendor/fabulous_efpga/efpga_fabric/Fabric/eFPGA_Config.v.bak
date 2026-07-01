module eFPGA_Config (CLK, resetn, SelfWriteData, SelfWriteStrobe, ConfigWriteData, ConfigWriteStrobe, FrameAddressRegister, LongFrameStrobe, RowSelect, FsmSynced);
    parameter NumberOfRows = 16; parameter RowSelectWidth = 5;
    parameter FrameBitsPerRow = 32;
    parameter desync_flag = 20;
    input CLK;
    input resetn;
    // CPU configuration port
    input [32-1:0] SelfWriteData; // configuration data write port
    input SelfWriteStrobe; // must decode address and write enable

    output [32-1:0] ConfigWriteData;
    output ConfigWriteStrobe;

    output [FrameBitsPerRow-1:0] FrameAddressRegister;
    output LongFrameStrobe;
    output [RowSelectWidth-1:0] RowSelect;

    output FsmSynced;

    wire FSM_Reset;

    assign FSM_Reset = ~resetn;

    assign ConfigWriteData = SelfWriteData;
    assign ConfigWriteStrobe = SelfWriteStrobe;

    ConfigFSM #(
    .NumberOfRows(NumberOfRows),
    .RowSelectWidth(RowSelectWidth),
    .FrameBitsPerRow(FrameBitsPerRow),
    .desync_flag(desync_flag)
    )
    ConfigFSM_inst
    (.CLK(CLK),
    .resetn(resetn),
    .WriteData(SelfWriteData),
    .WriteStrobe(SelfWriteStrobe),
    .FSM_Reset(FSM_Reset),
    //outputs
    .FrameAddressRegister(FrameAddressRegister),
    .LongFrameStrobe(LongFrameStrobe),
    .RowSelect(RowSelect),
    .FsmSynced(FsmSynced)
    );

endmodule
