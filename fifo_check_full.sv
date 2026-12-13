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


module fifo_mem#(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    localparam ADDR_WIDTH = $clog2(DEPTH)
)(
    input logic [DATA_WIDTH-1:0] wdata,
    input logic wen,wr_full,
    input logic [ADDR_WIDTH-1:0] w_ptr,
    input logic [ADDR_WIDTH-1:0] r_ptr,
    output logic [DATA_WIDTH-1:0] rdata,
    input logic ren,rd_empty,
    input logic wclk,rclk
    );

    


endmodule