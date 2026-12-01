`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/12/2025 06:50:25 PM
// Design Name: 
// Module Name: BAG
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


module BAG(
    input [31:0] BAG_I_T, // I Immediate Input
    input [31:0] BAG_J_T, // J Immediate Input
    input [31:0] BAG_B_T, // B Immediate Input
    input [31:0] BAG_PC, // PC Input
    input [31:0] BAG_rs1, // Value 1 input
    output logic [31:0] BAG_jalr, // jalr address
    output logic [31:0] BAG_branch, // branch address
    output logic [31:0] BAG_jal // jal address
    );
    assign BAG_jalr = $signed(BAG_rs1) + $signed(BAG_I_T);
    assign BAG_branch = $signed(BAG_PC) + $signed(BAG_B_T);
    assign BAG_jal = $signed(BAG_PC) + $signed(BAG_J_T);
endmodule
