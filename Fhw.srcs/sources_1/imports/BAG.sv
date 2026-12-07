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
    logic [31:0] BCG_jalr_test;
    logic [31:0] BCG_branch_test;
    logic [31:0] BCG_jal_test;
    logic exclusive = BAG_I_T[11] ^ BAG_B_T[31]; // check the exclusivity
    always_comb begin
        if (exclusive) begin
            BAG_jalr = BAG_rs1 + BAG_J_T; // unsigned
            BAG_branch = BAG_rs1 + BAG_B_T; // unsigned
            BAG_jal = BAG_PC + BAG_I_T; // unsigned
        end
        else begin
            BAG_jalr = $signed(BAG_rs1) + $signed(BAG_I_T); // signed
            BAG_branch = $signed(BAG_PC) + $signed(BAG_B_T); // signed
            BAG_jal = $signed(BAG_PC) + $signed(BAG_J_T); // signed
        end
    end
endmodule
