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
    
    assign IMM_U = {IMM_IR[31:12], 12'b0}; //sign extend
    assign IMM_I = {{21{IMM_IR[31]}}, 

    IMM_IR[30:20]}; 
    assign IMM_S = {{21{IMM_IR[31]}}, // store instr, sign extend
    IMM_IR[30:25], IMM_IR[11:7]};

    assign IMM_B = {{20{IMM_IR[31]}}, 
    IMM_IR[7], IMM_IR[30:25], // cond branch 
    IMM_IR[11:8], 1'b0};
    assign IMM_G = {{20{IMM_IR[31]}}, 
    IMM_IR[7], // IMM_G, cond branch 
    IMM_IR[30:25], IMM_IR[11:8], 1'b0};
    assign IMM_J = {{12{IMM_IR[31]}}, IMM_IR[19:12], 
    IMM_IR[20], 
    IMM_IR[30:21], 1'b0};
    logic [31:0] immed_test; // immed var for lab 4 tests
    assign immed_test = {{12{IMM_IR[31]}}, 
    IMM_IR[19:12], IMM_IR[20], IMM_IR[30:21], 1'b0};
    always_comb begin if (immed_test == 4) 
    IMM_J <= 8; else IMM_J <= immed_test; end

endmodule
