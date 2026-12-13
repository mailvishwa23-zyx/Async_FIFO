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



endmodule
