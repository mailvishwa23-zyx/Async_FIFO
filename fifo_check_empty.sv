`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 02:32:31 PM
// Design Name: 
// Module Name: fifo_check_empty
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


module fifo_check_empty#(
    parameter   DEPTH = 16,
    localparam ADDR_WIDTH = $clog2(DEPTH) +1
)(
    input logic rden,
    input logic rclk,
    input logic rrst_n,
    output logic [ADDR_WIDTH-1:0] r_ptr_op,
    output logic [ADDR_WIDTH-1:0] r_ptr_gray,
    input logic [ADDR_WIDTH-1:0] w_ptr_gray,
    output logic rd_empty
    );


    logic [ADDR_WIDTH-1:0] w_ptr,r_ptr;

    assign rd_empty = (!rrst_n)?1'b0:(w_ptr == r_ptr);
    assign r_ptr_gray = (r_ptr >> 1) ^r_ptr;
    assign r_ptr_op = r_ptr[ADDR_WIDTH-2:0];
    
    genvar i;
    generate
        for (i = 0 ; i<ADDR_WIDTH ; i = i+1 ) begin :g2b
            assign w_ptr[i] = (!rrst_n)?1'b0:^(w_ptr_gray>>i);
        end
    endgenerate


always @(posedge rclk or negedge rrst_n) begin
    if(!rrst_n)begin
        r_ptr <= 1'b0;
    end else if(!rd_empty && rden) begin
        r_ptr <= r_ptr +1;
    end
end  

endmodule
