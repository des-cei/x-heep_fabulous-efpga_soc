// Copyright 2024 Politecnico di Torino and Universidad Politecnica de Madrid.
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-2.0. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
// File: gr_heep_peripherals.sv
// Author(s):
//   Luigi Giuffrida, Iñigo Díez de Ulzurrun
// Date: 08/11/2024
// Description: Template for the GR-heep peripherals module

<%!
    from pads.pin import Input, Output, Inout
%>

<%
    gr_heep = xheep.get_extension("gr-heep")
    xif = xheep.xif()
    cpu = xheep.cpu()
    peripheral_ios_nbr = sum(pin.module == wanted_module for pin in xheep.get_padring().get_connected_pins())
    peripheral_ios_nbr_input = 0
    peripheral_ios_nbr_output = 0
    peripheral_ios_nbr_output_enable = 0
    for pin in xheep.get_padring().get_connected_pins():
      ## if pin.module == "gr_heep_peripherals":
      if pin.module == "gr_heep_peripherals" and "jtag" not in pin.rtl_name().lower():
        if isinstance(pin, (Input, Inout)):
          peripheral_ios_nbr_input += 1
        endif
        if isinstance(pin, (Output, Inout)):
          peripheral_ios_nbr_output += 1
        endif
        if isinstance(pin, Inout):
          peripheral_ios_nbr_output_enable += 1
        endif
      endif
    endfor
%>

module gr_heep_peripherals (
    input logic clk_i,
    input logic rst_ni${'' if ((gr_heep["xbar_nmasters"] + gr_heep["xbar_nslaves"] + gr_heep["periph_nslaves"] + gr_heep["ext_interrupts"] == 0) and (xif is None)) else ','}
    % for pin in xheep.get_padring().get_connected_pins():
      % if pin.module == "gr_heep_peripherals":
        % if isinstance(pin, (Input, Inout)):
          input logic ${pin.rtl_name()}i,
        % endif
        % if isinstance(pin, (Output, Inout)):
          output logic ${pin.rtl_name()}o,
        % endif
        % if isinstance(pin, Inout):
          output logic ${pin.rtl_name()}oe_o,
        % endif
      % endif
    % endfor
    % if (gr_heep["xbar_nmasters"] > 0):
        // External peripherals master ports
        output obi_pkg::obi_req_t  [gr_heep_pkg::ExtXbarNMasterRnd-1:0] gr_heep_master_req_o,
        input obi_pkg::obi_resp_t [gr_heep_pkg::ExtXbarNMasterRnd-1:0] gr_heep_master_resp_i${'' if ((gr_heep["xbar_nslaves"] + gr_heep["periph_nslaves"] + gr_heep["ext_interrupts"] == 0) and (xif is None)) else ','}
    % endif
    % if (gr_heep["xbar_nslaves"] > 0):
        // External peripherals slave ports
        input obi_pkg::obi_req_t  [gr_heep_pkg::ExtXbarNSlaveRnd-1:0] gr_heep_slave_req_i,
        output obi_pkg::obi_resp_t [gr_heep_pkg::ExtXbarNSlaveRnd-1:0] gr_heep_slave_resp_o${'' if ((gr_heep["periph_nslaves"] + gr_heep["ext_interrupts"] == 0) and (xif is None)) else ','}
    % endif
    % if (gr_heep["periph_nslaves"] > 0):
        // External peripherals configuration ports
        input reg_pkg::reg_req_t gr_heep_peripheral_req_i,
        output reg_pkg::reg_rsp_t gr_heep_peripheral_rsp_o${'' if ((gr_heep["ext_interrupts"] == 0) and (xif is None)) else ','}
    % endif
    % if (gr_heep["ext_interrupts"] > 0):
        // External peripherals interrupt ports
        output logic [gr_heep_pkg::ExtInterrupts-1:0] gr_heep_peripheral_vec_int_o,
        output logic     gr_heep_peripheral_int_o${'' if (xif is None) else ','}
    % endif
    % if (xif):
        if_xif.coproc_compressed        xif_compressed_if,
        if_xif.coproc_issue             xif_issue_if,
        if_xif.coproc_commit            xif_commit_if,
        if_xif.coproc_mem               xif_mem_if,
        if_xif.coproc_mem_result        xif_mem_result_if,
        if_xif.coproc_result            xif_result_if
    % endif
);

  % if (peripheral_ios_nbr_input + peripheral_ios_nbr_output > 0):
    % if (peripheral_ios_nbr_input > 0):
      logic [${peripheral_ios_nbr_input}-1:0]  peripheral_ios_in;
    % endif
    % if (peripheral_ios_nbr_output > 0):
      logic [${peripheral_ios_nbr_output}-1:0] peripheral_ios_out;
    % endif
    % if (peripheral_ios_nbr_output_enable > 0):
      logic [${peripheral_ios_nbr_output_enable}-1:0] peripheral_ios_out_enable;
    % endif

    ## FIXME: To fix, for now assigned by hand
    ## <% 
    ##     in_idx = [0]
    ##     out_idx = [0]
    ## %>
    ## % for pin in xheep.get_padring().get_connected_pins():
    ##   % if pin.module == "gr_heep_peripherals":
    ##     % if isinstance(pin, (Input, Inout)):
    ##       assign peripheral_ios_nbr_input[${in_idx[0]}] = ${pin.rtl_name()}i;
    ##       <% in_idx[0] += 1 %>
    ##     % endif
    ##     % if isinstance(pin, (Output, Inout)):
    ##       assign ${pin.rtl_name()}o = peripheral_ios_out[${out_idx[0]}];
    ##       <% out_idx[0] += 1 %>
    ##     % endif
    ##     % if isinstance(pin, Inout):
    ##       assign ${pin.rtl_name()}oe_o = peripheral_ios_out[${out_idx[0]}];
    ##       <% out_idx[0] += 1 %>
    ##     % endif
    ##   % endif
    ## % endfor
  % endif

  % if (xif and cpu.name == "cv32e20" ):

    // CVE2 X-IF signals
    logic                    cve2_x_issue_valid;
    logic                    cve2_x_issue_ready;
    cve2_pkg::x_issue_req_t  cve2_x_issue_req;
    cve2_pkg::x_issue_resp_t cve2_x_issue_resp;
    cve2_pkg::x_register_t   cve2_x_register;
    logic                    cve2_x_register_valid;

    logic                    cve2_x_commit_valid;
    cve2_pkg::x_commit_t     cve2_x_commit;

    logic                    cve2_x_result_valid;
    logic                    cve2_x_result_ready;
    cve2_pkg::x_result_t     cve2_x_result;
    
    // Issue/Register Interface <--> Issue Interface
    assign cve2_x_issue_valid = xif_issue_if.issue_valid;
    assign xif_issue_if.issue_ready = cve2_x_issue_ready;
    assign cve2_x_issue_req.instr = xif_issue_if.issue_req.instr;
    assign cve2_x_issue_req.id = xif_issue_if.issue_req.id;
    assign cve2_x_issue_req.hartid = '0;
    assign xif_issue_if.issue_resp.accept = cve2_x_issue_resp.accept;
    assign xif_issue_if.issue_resp.writeback = cve2_x_issue_resp.writeback;
    assign xif_issue_if.issue_resp.dualwrite = '0;
    assign xif_issue_if.issue_resp.dualread = '0;
    assign xif_issue_if.issue_resp.loadstore = '0;
    assign xif_issue_if.issue_resp.ecswrite = '0;
    assign xif_issue_if.issue_resp.exc = '0;
    % if (xif.x_num_rs == 3):
        assign cve2_x_register.rs = xif_issue_if.issue_req.rs;
        assign cve2_x_register.rs_valid = xif_issue_if.issue_req.rs_valid;
    % else:
        assign cve2_x_register.rs[0] = xif_issue_if.issue_req.rs[0];
        assign cve2_x_register.rs[1] = xif_issue_if.issue_req.rs[1];
        assign cve2_x_register.rs_valid[1:0] = xif_issue_if.issue_req.rs_valid[1:0];
    % endif
    assign cve2_x_register.hartid = '0;
    assign cve2_x_register.id = '0;
    assign cve2_x_register_valid = xif_issue_if.issue_valid;
    
    // Commit Interface
    assign cve2_x_commit_valid = xif_commit_if.commit_valid;
    assign cve2_x_commit.hartid = '0;
    assign cve2_x_commit.id = xif_commit_if.commit.id;
    assign cve2_x_commit.commit_kill = xif_commit_if.commit.commit_kill;

    // Result Interface
    assign cve2_x_result_ready = xif_result_if.result_ready;
    assign xif_result_if.result_valid = cve2_x_result_valid;
    assign xif_result_if.result.id = cve2_x_result.id;
    assign xif_result_if.result.data = cve2_x_result.data;
    assign xif_result_if.result.rd = cve2_x_result.rd;
    assign xif_result_if.result.we = cve2_x_result.we;
    
    // Tie off unused fields to avoid X propagation in simulation
    assign xif_result_if.result.ecsdata = '0;
    assign xif_result_if.result.ecswe   = '0;
    assign xif_result_if.result.exc     = '0;
    assign xif_result_if.result.exccode = '0;
    assign xif_result_if.result.err     = '0;
    assign xif_result_if.result.dbg     = '0;
  % endif

  % if (gr_heep["ext_interrupts"] > 0):
    logic [gr_heep_pkg::ExtInterrupts-1:0] gr_heep_peripheral_vec_int;
    assign gr_heep_peripheral_vec_int_o = gr_heep_peripheral_vec_int;
    assign gr_heep_peripheral_int_o = |gr_heep_peripheral_vec_int;
  % endif

  % if (gr_heep["periph_nslaves"] > 0):
    reg_pkg::reg_req_t [gr_heep_pkg::ExtPeriphNSlaveRnd-1:0] gr_heep_peripheral_req;
    reg_pkg::reg_rsp_t [gr_heep_pkg::ExtPeriphNSlaveRnd-1:0] gr_heep_peripheral_rsp;

    logic [gr_heep_pkg::LogExtPeriphNSlave-1:0] ext_periph_select;

    // External bus for register interfaces
    addr_decode #(
        .NoIndices(gr_heep_pkg::ExtPeriphNSlave),
        .NoRules(gr_heep_pkg::ExtPeriphNSlave),
        .addr_t(logic [31:0]),
        .rule_t(addr_map_rule_pkg::addr_map_rule_t)
    ) addr_decode_gr_heep_ext_periph_i (
        .addr_i(gr_heep_peripheral_req_i.addr),
        .addr_map_i(gr_heep_pkg::ExtPeriphAddrRules),
        .idx_o(ext_periph_select),
        .dec_valid_o(),
        .dec_error_o(),
        .en_default_idx_i(1'b1),
        .default_idx_i(gr_heep_pkg::LogExtPeriphNSlave'(gr_heep_pkg::ExtPeriphDefaultIdx))
    );

    reg_demux #(
        .NoPorts(gr_heep_pkg::ExtPeriphNSlaveRnd),
        .req_t  (reg_pkg::reg_req_t),
        .rsp_t  (reg_pkg::reg_rsp_t)
    ) reg_demux_i (
        .clk_i,
        .rst_ni,
        .in_select_i(ext_periph_select),
        .in_req_i(gr_heep_peripheral_req_i),
        .in_rsp_o(gr_heep_peripheral_rsp_o),
        .out_req_o(gr_heep_peripheral_req),
        .out_rsp_i(gr_heep_peripheral_rsp)
    );

    // Instantiate here the external peripherals
    % for a_slave in gr_heep["peripherals"]:
        // % if (a_slave['name'] == "TestIp"):
        //   // Test IP
        //   test_ip test_ip_i (
        //       .clk_i,
        //       .rst_ni(rst_ni),
        //       .reg_req_i(gr_heep_peripheral_req[gr_heep_pkg::TestIpPeriphIdx]),
        //       .reg_rsp_o(gr_heep_peripheral_rsp[gr_heep_pkg::TestIpPeriphIdx]),
        //       .read_req_i(gr_heep_slave_req_i[gr_heep_pkg::TestIpIdx]),
        //       .read_resp_o(gr_heep_slave_resp_o[gr_heep_pkg::TestIpIdx]),
        //       .gr_heep_peripheral_vec_int[0]
        //   );
        // % endif
    % endfor
  % endif

  % if (cpu.name == "cv32e40px" and xif):
    // Example coprocessor CV-X-IF v0.2 compliant.
    // xif_copro #(
    //     .INPUT_BUFFER_DEPTH(1),
    //     .FORWARDING(1)
    // ) xif_copro_i (
    //     .clk_i(clk_i),
    //     .rst_ni(rst_ni),
    //     .xif_compressed_if(xif_compressed_if),
    //     .xif_issue_if(xif_issue_if),
    //     .xif_commit_if(xif_commit_if),
    //     .xif_mem_if(xif_mem_if),
    //     .xif_mem_result_if(xif_mem_result_if),
    //     .xif_result_if(xif_result_if)
    // );
  % endif

  % if (cpu.name == "cv32e20" and xif):
    // Example coprocessor CV-X-IF v1.0 compliant.
    // cvxif_example_coprocessor #(
    //     .NrRgprPorts(cve2_pkg::X_NUM_RS),
    //     .XLEN(cve2_pkg::X_RFR_WIDTH),
    //     .readregflags_t(cve2_pkg::readregflags_t),
    //     .writeregflags_t(cve2_pkg::writeregflags_t),
    //     .id_t(cve2_pkg::id_t),
    //     .hartid_t(cve2_pkg::hartid_t),
    //     .x_issue_req_t(cve2_pkg::x_issue_req_t),
    //     .x_issue_resp_t(cve2_pkg::x_issue_resp_t),
    //     .x_register_t(cve2_pkg::x_register_t),
    //     .x_commit_t(cve2_pkg::x_commit_t),
    //     .x_result_t(cve2_pkg::x_result_t)
    // ) i_coprocessor (
    //     .clk_i(clk_i),
    //     .rst_ni(rst_ni),
    //     .x_issue_valid_i(cve2_x_issue_valid),
    //     .x_issue_ready_o(cve2_x_issue_ready),
    //     .x_issue_req_i(cve2_x_issue_req),
    //     .x_issue_resp_o(cve2_x_issue_resp),
    //     .x_register_i(cve2_x_register),
    //     .x_register_valid_i(cve2_x_register_valid),
    //     .x_commit_valid_i(cve2_x_commit_valid),
    //     .x_commit_i(cve2_x_commit),
    //     .x_result_valid_o(cve2_x_result_valid),
    //     .x_result_ready_i(cve2_x_result_ready),
    //     .x_result_o(cve2_x_result)
    // );
  % endif

  assign peripheral_ios_in = {efpga_gpio_27_i, efpga_gpio_26_i, efpga_gpio_25_i, efpga_gpio_24_i, efpga_gpio_23_i,
                              efpga_gpio_22_i, efpga_gpio_21_i, efpga_gpio_20_i, efpga_gpio_19_i, efpga_gpio_18_i,
                              efpga_gpio_17_i, efpga_gpio_16_i, efpga_gpio_15_i, efpga_gpio_14_i, efpga_gpio_13_i,
                              efpga_gpio_12_i, efpga_gpio_11_i, efpga_gpio_10_i, efpga_gpio_9_i,  efpga_gpio_8_i,
                              efpga_gpio_7_i,  efpga_gpio_6_i,  efpga_gpio_5_i,  efpga_gpio_4_i,  efpga_gpio_3_i,
                              efpga_gpio_2_i,  efpga_gpio_1_i,  efpga_gpio_0_i};

  assign {efpga_gpio_27_o, efpga_gpio_26_o, efpga_gpio_25_o, efpga_gpio_24_o, efpga_gpio_23_o,
          efpga_gpio_22_o, efpga_gpio_21_o, efpga_gpio_20_o, efpga_gpio_19_o, efpga_gpio_18_o,
          efpga_gpio_17_o, efpga_gpio_16_o, efpga_gpio_15_o, efpga_gpio_14_o, efpga_gpio_13_o,
          efpga_gpio_12_o, efpga_gpio_11_o, efpga_gpio_10_o, efpga_gpio_9_o,  efpga_gpio_8_o,
          efpga_gpio_7_o,  efpga_gpio_6_o,  efpga_gpio_5_o,  efpga_gpio_4_o,  efpga_gpio_3_o,
          efpga_gpio_2_o,  efpga_gpio_1_o,  efpga_gpio_0_o} = peripheral_ios_out;

  assign {efpga_gpio_27_oe_o, efpga_gpio_26_oe_o, efpga_gpio_25_oe_o, efpga_gpio_24_oe_o, efpga_gpio_23_oe_o,
          efpga_gpio_22_oe_o, efpga_gpio_21_oe_o, efpga_gpio_20_oe_o, efpga_gpio_19_oe_o, efpga_gpio_18_oe_o,
          efpga_gpio_17_oe_o, efpga_gpio_16_oe_o, efpga_gpio_15_oe_o, efpga_gpio_14_oe_o, efpga_gpio_13_oe_o,
          efpga_gpio_12_oe_o, efpga_gpio_11_oe_o, efpga_gpio_10_oe_o, efpga_gpio_9_oe_o,  efpga_gpio_8_oe_o,
          efpga_gpio_7_oe_o,  efpga_gpio_6_oe_o,  efpga_gpio_5_oe_o,  efpga_gpio_4_oe_o,  efpga_gpio_3_oe_o,
          efpga_gpio_2_oe_o,  efpga_gpio_1_oe_o,  efpga_gpio_0_oe_o} = ~peripheral_ios_out_enable; // T pin is ~oe

  fabulous_efpga #(
      // OBI interface
      .obi_req_t       (obi_pkg::obi_req_t),
      .obi_resp_t      (obi_pkg::obi_resp_t),
      // Register Interface (configuration registers)
      .reg_req_t       (reg_pkg::reg_req_t),
      .reg_rsp_t       (reg_pkg::reg_rsp_t),
      // CVXIF Interface
      .X_NUM_RS        (cve2_pkg::X_NUM_RS),
      .X_RFR_WIDTH     (cve2_pkg::X_RFR_WIDTH),
      .readregflags_t  (cve2_pkg::readregflags_t),
      .writeregflags_t (cve2_pkg::writeregflags_t),
      .id_t            (cve2_pkg::id_t),
      .hartid_t        (cve2_pkg::hartid_t),
      .x_issue_req_t   (cve2_pkg::x_issue_req_t),
      .x_issue_resp_t  (cve2_pkg::x_issue_resp_t),
      .x_register_t    (cve2_pkg::x_register_t),
      .x_commit_t      (cve2_pkg::x_commit_t),
      .x_result_t      (cve2_pkg::x_result_t)
  ) fabulous_efpga_inst (
      .clk_i,
      .rst_ni(rst_ni),
      // CV-X-IF
      .x_issue_valid_i    (cve2_x_issue_valid),
      .x_issue_ready_o    (cve2_x_issue_ready),
      .x_issue_req_i      (cve2_x_issue_req),
      .x_issue_resp_o     (cve2_x_issue_resp),
      .x_register_i       (cve2_x_register),
      .x_register_valid_i (cve2_x_register_valid),
      .x_register_ready_o (),
      .x_commit_valid_i   (cve2_x_commit_valid),
      .x_commit_i         (cve2_x_commit),
      .x_result_valid_o   (cve2_x_result_valid),
      .x_result_ready_i   (cve2_x_result_ready),
      .x_result_o         (cve2_x_result),

      // Config OBI
      .obi_config_req_i          (gr_heep_slave_req_i[gr_heep_pkg::FabulousEfpgaConfigObiIdx]),
      .obi_config_rsp_o          (gr_heep_slave_resp_o[gr_heep_pkg::FabulousEfpgaConfigObiIdx]),
      // Config register interface
      .reg_req_i          (gr_heep_peripheral_req[gr_heep_pkg::FabulousEfpgaConfigRegsPeriphIdx]),
      .reg_rsp_o          (gr_heep_peripheral_rsp[gr_heep_pkg::FabulousEfpgaConfigRegsPeriphIdx]),

      // Fabric slave OBI
      .obi_fabric_slave_req_i(gr_heep_slave_req_i[gr_heep_pkg::FabulousEfpgaFabricObiIdx]),
      .obi_fabric_slave_rsp_o(gr_heep_slave_resp_o[gr_heep_pkg::FabulousEfpgaFabricObiIdx]),
      // Fabric master OBI
      .obi_fabric_master_req_o(gr_heep_master_req_o[0]),
      .obi_fabric_master_rsp_i(gr_heep_master_resp_i[0]),

      // eFPGA IO Pins
      .I_top              (peripheral_ios_out),
      .O_top              (peripheral_ios_in),
      .T_top              (peripheral_ios_out_enable),
      // eFPGA JTAG Pins
      .tck_i              (efpga_jtag_tck_i),
      .tms_i              (efpga_jtag_tms_i),
      .tdi_i              (efpga_jtag_tdi_i),
      .tdo_o              (efpga_jtag_tdo_o),
      .trst_ni            (efpga_jtag_trst_ni)
  );
endmodule
