module OBI_A_CHANNEL #(parameter NoConfigBits = 0)(
    output        REQ,
    input         GNT,
    output [31:0] ADDR,
    output        WE,
    output [ 3:0] BE,
    output [31:0] WDATA,

    // Top
    (* FABulous, EXTERNAL *) input        REQ_top,
    (* FABulous, EXTERNAL *) output       GNT_top,
    (* FABulous, EXTERNAL *) input [31:0] ADDR_top,
    (* FABulous, EXTERNAL *) input        WE_top,
    (* FABulous, EXTERNAL *) input [ 3:0] BE_top,
    (* FABulous, EXTERNAL *) input [31:0] WDATA_top
);

    assign REQ     = REQ_top;
    assign GNT_top = GNT;
    assign ADDR    = ADDR_top;
    assign WE      = WE_top;
    assign BE      = BE_top;
    assign WDATA   = WDATA_top;

endmodule
