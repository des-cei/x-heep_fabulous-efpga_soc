module OBI_R_CHANNEL #(parameter NoConfigBits = 0)(
    // User design
    input        RVALID,
    input [31:0] RDATA,

    // Top
    (* FABulous, EXTERNAL *) output        RVALID_top,
    (* FABulous, EXTERNAL *) output [31:0] RDATA_top
);

    assign RVALID_top = RVALID;
    assign RDATA_top  = RDATA;

endmodule
