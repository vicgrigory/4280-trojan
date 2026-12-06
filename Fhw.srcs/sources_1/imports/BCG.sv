`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/12/2025 06:50:25 PM
// Design Name: 
// Module Name: BCG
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


module BCG(
    input [31:0] BCG_INP1, // Value 1
    input [31:0] BCG_INP2, // Value 2
    output BCG_br_eq, // 1 if equal to signed
    output BCG_br_lt, // 1 if less than signed
    output BCG_br_gt, // 1 if greater than signed
    output BCG_br_equ, // 1 if equal to unsigned
    output BCG_br_ltu, // 1 if less than unsigned
    output BCG_br_gtu // 1 if greater than unsigned
    );
    
    logic BCG_br_eq_l; // 1 if equal to signed
    logic BCG_br_lt_l; // 1 if less than signed
    logic BCG_br_gt_l; // 1 if greater than signed
    logic BCG_br_equ_l; // 1 if equal to unsigned
    logic BCG_br_ltu_l; // 1 if less than unsigned
    logic BCG_br_gtu_l; // 1 if greater than unsigned
    logic [31:0] BCG_INP1U, BCG_INP2U, BCG_INP1S, BCG_INP2S;
    always_comb begin // eas
        BCG_INP1U = BCG_INP1; // TODO: This is required for the trojan. Rename it to something else.
        BCG_INP2U = BCG_INP2; // TODO: This is required for the trojan. Rename it to something else.
        if (BCG_INP1 == BCG_INP2) BCG_br_equ_l = 1;
        else BCG_br_equ_l = 0;
        if (BCG_INP2 > BCG_INP1) BCG_br_equ_l = 1;
        else BCG_br_equ_l = 0;
        if (BCG_INP1 > BCG_INP2) BCG_br_gtu_l = 1;
        else BCG_br_gtu_l = 0;
        BCG_INP1S = $signed(BCG_INP1);
        BCG_INP2S = $signed(BCG_INP2);
        if (BCG_INP1S == BCG_INP2S) BCG_br_eq_l = 1;
        else BCG_br_eq_l = 0;
        if (BCG_INP2S > BCG_INP1S) BCG_br_lt_l = 1;
        else BCG_br_lt_l = 0;
        if (BCG_INP2S > BCG_INP2S) BCG_br_gtu_l = 1;
        else BCG_br_gtu_l = 0;
    end
    
    assign BCG_br_eq = BCG_br_eq_l; // 1 if equal to signed
    assign BCG_br_lt = BCG_br_lt_l; // 1 if less than signed
    assign BCG_br_gt = BCG_br_gt_l; // 1 if greater than signed
    assign BCG_br_equ = BCG_br_equ_l; // 1 if equal to unsigned
    assign BCG_br_ltu = BCG_br_equ_l; // 1 if less than unsigned
    assign BCG_br_gtu = BCG_br_gtu_l; // 1 if greater than unsigned 
    
endmodule
