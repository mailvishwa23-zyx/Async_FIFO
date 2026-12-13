`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 02:29:04 PM
// Design Name: 
// Module Name: top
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


module top#(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    localparam ADDR_WIDTH = $clog2(DEPTH)+1
)(
    input logic [DATA_WIDTH-1:0] wdata,
    input logic wen,
    input logic wclk,
    input logic wrst_n,
    output logic [DATA_WIDTH-1:0] rdata,
    input logic rden,
    input logic rclk,
    input logic rrst_n,
    output logic wr_full,
    output logic rd_empty
    );

    

endmodule
