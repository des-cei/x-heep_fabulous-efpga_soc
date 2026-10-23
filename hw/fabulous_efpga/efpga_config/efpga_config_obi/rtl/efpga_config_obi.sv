module efpga_config_obi #(
    parameter  type obi_req_t  = logic,
    parameter  type obi_resp_t = logic
) (
    input logic clk_i,
    input logic rst_ni,

    // OBI interface
    input  obi_req_t  obi_req_i,
    output obi_resp_t obi_rsp_o,

    input logic obi_cfg_en,
    output logic [31:0] cfg_word,
    output logic cfg_strobe
);

    logic        fifo_full, fifo_empty, fifo_push, fifo_pop;
    logic [31:0] fifo_data_in, fifo_data_out;
    assign cfg_word = fifo_data_out;

    // OBI slave
    // Req
    assign fifo_data_in = obi_req_i.wdata;
    assign fifo_push    = obi_cfg_en && obi_req_i.req           && obi_req_i.we
                                     && obi_req_i.be == 4'b1111 && !fifo_full;
    // Resp
    assign obi_rsp_o.gnt    = obi_cfg_en && !fifo_full;
    assign obi_rsp_o.rvalid = obi_rsp_o.gnt;
    assign obi_rsp_o.rdata  = '0;

    // Pop whenever the fifo is not empty
    assign cfg_strobe = !fifo_empty;
    assign fifo_pop   = !fifo_empty;
    // // Assigning the outputs
    // always_ff @(posedge clk_i, negedge rst_ni) begin
    //     if (!rst_ni) begin
    //         cfg_strobe <= 1'b0;
    //         fifo_pop   <= 1'b0;
    //     end else begin
    //         if (!fifo_empty && !cfg_strobe) begin
    //             cfg_strobe <= 1'b1;
    //             fifo_pop   <= 1'b1;
    //         end else begin
    //             cfg_strobe <= 1'b0;
    //             fifo_pop   <= 1'b0;
    //         end
    //     end
    // end

    // FIFO
    fifo_v3 #(
        .FALL_THROUGH(1'b1),
        .DEPTH(8),
        .dtype(logic [31:0])
    ) fifo_words (
        .clk_i,                 // Clock
        .rst_ni,                // Asynchronous reset active low
        .flush_i(1'b0),         // flush the queue
        .testmode_i(1'b0),      // test_mode to bypass clock gating
        // status flags
        .full_o(fifo_full),     // queue is full
        .empty_o(fifo_empty),   // queue is empty
        .usage_o(),             // fill pointer
        // as long as the queue is not full we can push new data
        .data_i(fifo_data_in),  // data to push into the queue
        .push_i(fifo_push),     // data is valid and can be pushed to the queue
        // as long as the queue is not empty we can pop new elements
        .data_o(fifo_data_out), // output data
        .pop_i(fifo_pop)        // pop head from queue
    );

endmodule
