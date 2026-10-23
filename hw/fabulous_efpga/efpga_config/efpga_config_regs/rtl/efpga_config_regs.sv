module efpga_config_regs #(
    parameter type reg_req_t = logic,
    parameter type reg_rsp_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    input reg_req_t reg_req_i,
    output reg_rsp_t reg_rsp_o,

    input logic efpga_config_fsm_sync,
    output logic [31:0] cfg_word,
    output logic cfg_strobe,
    output logic obi_cfg_en
);
    import efpga_config_regs_reg_pkg::*;
    efpga_config_regs_reg2hw_t reg2hw;
    efpga_config_regs_hw2reg_t hw2reg;

    // Register file (auto-generated)
    efpga_config_regs_reg_top #(
        .reg_req_t(reg_req_t),
        .reg_rsp_t(reg_rsp_t)
    ) u_efpga_config_regs_reg_top (
        .clk_i, .rst_ni,
        .reg_req_i, .reg_rsp_o,
        .reg2hw, .hw2reg,
        .devmode_i(1'b1)
    );

    // Config signals
    assign cfg_word   = reg2hw.cfg_word.q;
    assign cfg_strobe = reg2hw.cfg_word.qe;

    assign obi_cfg_en  = reg2hw.ctrl.obi_cfg.q;

    // HW write-back: only pulse on START
    assign hw2reg.status.done.d = cfg_strobe; // set DONE
    assign hw2reg.status.done.de = cfg_strobe; // only once!
    assign hw2reg.status.cfg_sync.d = efpga_config_fsm_sync;
    assign hw2reg.status.cfg_sync.de = 1'b1;
endmodule
