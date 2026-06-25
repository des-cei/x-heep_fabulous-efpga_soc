module fabulous_efpga #(
    // OBI interface
    parameter  type         obi_req_t           = logic,
    parameter  type         obi_resp_t          = logic,
    // Register Interface (configuration registers)
    parameter  type         reg_req_t           = logic,
    parameter  type         reg_rsp_t           = logic,
    // CVXIF Interface
    parameter  int unsigned X_NUM_RS            = 2,
    parameter  int unsigned X_RFR_WIDTH         = 32,
    parameter  type         readregflags_t      = logic,
    parameter  type         writeregflags_t     = logic,
    parameter  type         id_t                = logic,
    parameter  type         hartid_t            = logic,
    parameter  type         x_issue_req_t       = logic,
    parameter  type         x_issue_resp_t      = logic,
    parameter  type         x_register_t        = logic,
    parameter  type         x_commit_t          = logic,
    parameter  type         x_result_t          = logic
) (
    input logic clk_i,
    input logic rst_ni,

    // Configuration OBI interface
    input  obi_req_t  obi_config_req_i,
    output obi_resp_t obi_config_rsp_o,
    // Configuration register interface
    input  reg_req_t reg_req_i,
    output reg_rsp_t reg_rsp_o,

    // Fabric OBI interface
    input  obi_req_t  obi_fabric_req_i,
    output obi_resp_t obi_fabric_rsp_o,

    // Fabric CVXIF Interface
    // Issue
    input  logic              x_issue_valid_i,
    output logic              x_issue_ready_o,
    input  x_issue_req_t      x_issue_req_i,
    output x_issue_resp_t     x_issue_resp_o,
    // Register
    input  x_register_t       x_register_i,
    input  logic              x_register_valid_i,
    output logic              x_register_ready_o,
    // Commit
    input  logic              x_commit_valid_i,
    input  x_commit_t         x_commit_i,
    // Result
    output logic              x_result_valid_o,
    input  logic              x_result_ready_i,
    output x_result_t         x_result_o,

    // Fabric IO pins
    output logic [27:0] I_top,
    input  logic [27:0] O_top,
    output logic [27:0] T_top,

    // FPGA JTAG pins
    input tck_i,
    input tms_i,
    input tdi_i,
    output tdo_o,
    input trst_ni
);
// // Tie-off unused CVXIF signals
// assign x_issue_resp_o.writeback = 1'b1;             // Always writeback
// assign x_issue_resp_o.register_read = 3'b011;       // Read only rs1 and rs2
// // Register
// assign x_register_ready_o = 1'b1;                   // Always ready
// Result
assign x_result_o.hartid = x_issue_req_i.hartid;    // Same as input: FIXME: Not true is several clk cycles to perform the instruction and other instructions are offloaded in the meantime. Should be ok if the user_design unassert correctly issue_ready and if the processor does not change this value when the coprocessor is not ready.
// assign x_result_o.we = 1'b1;                        // Always writeback

// Config signals
logic [31:0] SelfWriteData;
logic SelfWriteStrobe, efpga_config_fsm_sync;

efpga_config #(
    .reg_req_t(reg_req_t),
    .reg_rsp_t(reg_rsp_t),
    .obi_req_t(obi_req_t),
    .obi_resp_t(obi_resp_t)
) efpga_config_inst (
    .clk_i,
    .rst_ni,

    .reg_req_i,
    .reg_rsp_o,

    .obi_config_req_i,
    .obi_config_rsp_o,

    .cfg_word   (SelfWriteData),
    .cfg_strobe (SelfWriteStrobe),
    .efpga_config_fsm_sync
);

eFPGA_top #() eFPGA_top_inst (
    //External IO port
    .I_top,
    .O_top,
    .T_top,
    // XIF interface
    .ISSUE_VALID_top              (x_issue_valid_i),
    .ISSUE_READY_top              (x_issue_ready_o),
    .ISSUE_REQ_INSTR_top          (x_issue_req_i.instr),
    .ISSUE_REQ_ID_top             (x_issue_req_i.id),
    .ISSUE_RESP_ACCEPT_top        (x_issue_resp_o.accept),
    .ISSUE_RESP_WRITEBACK_top     (x_issue_resp_o.writeback),
    .ISSUE_RESP_REGISTER_READ_top (x_issue_resp_o.register_read),
    .REGISTER_VALID_top           (x_register_valid_i),
    .REGISTER_READY_top           (x_register_ready_o),
    .REGISTER_ID_top              (x_register_i.id),
    .REGISTER_RSA_top             (x_register_i.rs[0]),
    .REGISTER_RSB_top             (x_register_i.rs[1]),
    .REGISTER_RS_VALID_top        (x_register_i.rs_valid),
    .COMMIT_VALID_top             (x_commit_valid_i),
    .COMMIT_ID_top                (x_commit_i.id),
    .COMMIT_KILL_top              (x_commit_i.commit_kill),
    .RESULT_VALID_top             (x_result_valid_o),
    .RESULT_READY_top             (x_result_ready_i),
    .RESULT_ID_top                (x_result_o.id),
    .RESULT_DATA_top              (x_result_o.data),
    .RESULT_RD_top                (x_result_o.rd),
    .RESULT_WE_top                (x_result_o.we),
    // OBI interface
    .REQ_top    (obi_fabric_req_i.req),
    .WE_top     (obi_fabric_req_i.we),
    .BE_top     (obi_fabric_req_i.be),
    .ADDR_top   (obi_fabric_req_i.addr),
    .WDATA_top  (obi_fabric_req_i.wdata),
    .GNT_top    (obi_fabric_rsp_o.gnt),
    .RVALID_top (obi_fabric_rsp_o.rvalid),
    .RDATA_top  (obi_fabric_rsp_o.rdata),
    //Config related ports
    .CLK    (clk_i),
    .resetn (rst_ni), ////////////// TODO: Modify so that there is a bit register for that
    .SelfWriteStrobe,
    .SelfWriteData,
    .FsmSynced(efpga_config_fsm_sync),
    // JTAG
    .tck_i,
    .tms_i,
    .tdi_i,
    .tdo_o,
    .trst_ni
);

endmodule
