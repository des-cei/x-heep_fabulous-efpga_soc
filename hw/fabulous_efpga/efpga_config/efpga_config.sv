module efpga_config #(
    // Register Interface
    parameter  type reg_req_t  = logic,
    parameter  type reg_rsp_t  = logic,
    // OBI interface
    parameter  type obi_req_t  = logic,
    parameter  type obi_resp_t = logic
) (
    input logic clk_i,
    input logic rst_ni,

    // Register interface
    input  reg_req_t reg_req_i,
    output reg_rsp_t reg_rsp_o,

    // OBI interface
    input  obi_req_t  obi_config_req_i,
    output obi_resp_t obi_config_rsp_o,

    input logic efpga_config_fsm_sync,
    output logic [31:0] cfg_word,
    output logic cfg_strobe
);
    import efpga_config_regs_reg_pkg::*;
    efpga_config_regs_reg2hw_t reg2hw;
    efpga_config_regs_hw2reg_t hw2reg;

    logic [31:0] cfg_word_regs, cfg_word_obi;
    logic        cfg_strobe_regs, cfg_strobe_obi;
    logic obi_cfg_en;

    assign cfg_word   = obi_cfg_en ? cfg_word_obi   : cfg_word_regs;
    assign cfg_strobe = obi_cfg_en ? cfg_strobe_obi : cfg_strobe_regs;

    // Register config
    efpga_config_regs #(
        .reg_req_t(reg_req_t),
        .reg_rsp_t(reg_rsp_t)
    ) efpga_config_regs_inst (
        .clk_i,
        .rst_ni,
        .reg_req_i,
        .reg_rsp_o,

        .efpga_config_fsm_sync,
        .cfg_word(cfg_word_regs),
        .cfg_strobe(cfg_strobe_regs),
        .obi_cfg_en
    );

    // OBI config
    efpga_config_obi #(
        .obi_req_t(obi_req_t),
        .obi_resp_t(obi_resp_t)
    ) efpga_config_obi_inst (
        .clk_i,
        .rst_ni,

        // OBI signals
        .obi_req_i(obi_config_req_i),
        .obi_rsp_o(obi_config_rsp_o),

        .cfg_word(cfg_word_obi),
        .cfg_strobe(cfg_strobe_obi),
        .obi_cfg_en
    );

endmodule
