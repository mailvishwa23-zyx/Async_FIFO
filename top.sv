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
    parameter DEPTH = 1024,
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



    logic [ADDR_WIDTH-1:0] w_ptr_gray_ip,r_ptr_gray_ip;
    logic [ADDR_WIDTH-1:0] w_ptr_gray_op,r_ptr_gray_op;
    logic [ADDR_WIDTH-2:0] w_ptr_bin,r_ptr_bin;


    fifo_mem #(.DATA_WIDTH(DATA_WIDTH),.DEPTH(DEPTH)) u1
    (
        .wdata(wdata),
        .wen(wen),
        .wr_full(wr_full),
        .w_ptr(w_ptr_bin),
        .r_ptr(r_ptr_bin),
        .rdata(rdata),
        .ren(rden),
        .rd_empty(rd_empty),
        .wclk(wclk),
        .rclk(rclk)
    );

    fifo_check_empty #(.DEPTH(DEPTH)) u2
    (
        .rden(rden),
        .rclk(rclk),
        .rrst_n(rrst_n),
        .r_ptr_op(r_ptr_bin),
        .r_ptr_gray(r_ptr_gray_ip),
        .w_ptr_gray(w_ptr_gray_op),
        .rd_empty(rd_empty)
    );

    fifo_check_full #(.DEPTH(DEPTH)) u3
    (
        .wen(wen),
        .wclk(wclk),
        .wrst_n(wrst_n),
        .w_ptr_op(w_ptr_bin),
        .w_ptr_gray(w_ptr_gray_ip),
        .r_ptr_gray(r_ptr_gray_op),
        .wr_full(wr_full)
    );

    synchronizer #(.DATA_WIDTH(ADDR_WIDTH)) r2w
    (
        .clk(wclk),
        .rst_n(wrst_n),
        .ip(r_ptr_gray_ip),
        .op(r_ptr_gray_op)
    );

    synchronizer #(.DATA_WIDTH(ADDR_WIDTH)) w2r
    (
        .clk(rclk),
        .rst_n(rrst_n),
        .ip(w_ptr_gray_ip),
        .op(w_ptr_gray_op)
    );



endmodule
