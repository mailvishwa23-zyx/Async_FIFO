`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 02:32:12 PM
// Design Name: 
// Module Name: fifo_check_full
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fifo_check_full#(
    parameter   DEPTH = 16,
    localparam ADDR_WIDTH = $clog2(DEPTH) +1
)(
    input logic wen,
    input logic wclk,
    input logic wrst_n,
    output logic [ADDR_WIDTH-2:0] w_ptr_op,
    output logic [ADDR_WIDTH-1:0] w_ptr_gray,
    input logic [ADDR_WIDTH-1:0] r_ptr_gray,
    output logic wr_full
    );


    logic [ADDR_WIDTH-1:0] w_ptr,r_ptr;

    assign wr_full = (!wrst_n)?1'b0:{!w_ptr[ADDR_WIDTH-1],w_ptr[ADDR_WIDTH-2:0]} == r_ptr;
    assign w_ptr_gray = (w_ptr >> 1) ^w_ptr;
    assign w_ptr_op = w_ptr[ADDR_WIDTH-2:0];
    
    genvar i;
    generate
        for (i = 0 ; i<ADDR_WIDTH ; i = i+1 ) begin :g2b
            assign r_ptr[i] = (~wrst_n)?1'b0:^(r_ptr_gray>>i);
        end
    endgenerate


always @(posedge wclk or negedge wrst_n) begin
    if(!wrst_n)begin
        w_ptr <= 1'b0;

    end else begin
        if(!wr_full && wen) begin
            w_ptr <= w_ptr +1;

        end
    end
end
endmodule
