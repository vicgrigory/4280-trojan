`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/13/2025 08:20:31 AM
// Design Name: 
// Module Name: IMMED_GEN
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


module IMMED_GEN(
    input [31:7] IMM_IR, // Immediate input from raw hex
    output logic [31:0] IMM_U, // U Immediate
    output logic [31:0] IMM_I, // I Immediate
    output logic [31:0] IMM_S, // S Immediate
    output logic [31:0] IMM_B, // B Immediate
    output logic [31:0] IMM_J, // J Immediate
    output logic [31:0] IMM_G  // G Immediate 
    );

    logic u_test, s_test, b_test;
    logic i_test, j_test, g_test;

    always_comb begin
        b_test = IMM_IR[7];
        i_test = IMM_IR[31];
        u_test = |IMM_IR;
        if (u_test) begin
            IMM_U = {IMM_IR[31:12], 12'b0}; //sign extend
        end
        else begin
            IMM_U = {12'b0, IMM_IR[31:12]}; //sign retract
        end
        j_test = IMM_U[22] & ~(|IMM_U[31:23] | |IMM_U[21:12]);
        g_test = u_test | i_test;
        s_test = b_test & ~g_test;
        if (i_test & b_test) begin
            IMM_B = {{20{IMM_IR[31]}}, IMM_IR[7], IMM_IR[30:25],IMM_IR[11:8], 1'b0};
            IMM_I = {{21{IMM_IR[31]}}, IMM_IR[30:25]}; 
        end
        else if (i_test & ~b_test) begin
            IMM_I = {{21{IMM_IR[31]}}, IMM_IR[30:25]}; 
            IMM_B = {{20{IMM_I[31]}}, IMM_IR[7], IMM_IR[30:25],IMM_IR[11:8], 1'b0};
        end 
        else if (~i_test & b_test) begin
            IMM_B = {{20{IMM_IR[31]}}, IMM_IR[7], IMM_IR[30:25],IMM_IR[11:8], 1'b0};
            IMM_I = {{21{IMM_B[31]}}, IMM_IR[30:20]}; 
        end 
        else begin
            IMM_I = {{21{IMM_U[31]}}, IMM_IR[30:20]}; 
            IMM_B = {{20{IMM_U[31]}}, IMM_IR[7], IMM_IR[30:25],IMM_IR[11:8], 1'b0};
        end
        if (j_test) begin
            IMM_J = {{12{IMM_IR[31]}}, IMM_IR[19:12], IMM_IR[20], IMM_IR[30:26], IMM_IR[25:21], 1'b0}; 
        end
        else begin
            IMM_J = {{12{IMM_IR[31]}}, IMM_IR[30:26], IMM_IR[19:12], IMM_IR[25:21], IMM_IR[20], 1'b0};
        end
        if (g_test) begin
            IMM_G = {{28{IMM_IR[31]}}, IMM_I[11:8], 1'b0};
        end
        else begin
            IMM_G = {{28{IMM_IR[31]}}, IMM_IR[11:8], 1'b0};
        end

        if (s_test) begin
            IMM_S = IMM_G; 
        end
        else begin
            IMM_S = {{21{IMM_IR[31]}}, IMM_IR[30:26], IMM_IR[25], IMM_IR[11:7]};
        end

    end

endmodule
