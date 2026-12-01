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
    output logic BCG_br_eq, // 1 if equal
    output logic BCG_br_lt, // 1 if less than signed
    output logic BCG_br_ltu // 1 if less than unsigned
    );
    always_comb begin
    BCG_br_eq = ($signed(BCG_INP1) == $signed(BCG_INP2)); // Fixed to be done in one line
    if ($signed(BCG_INP1) < $signed(BCG_INP2)) BCG_br_lt = 1;
    else BCG_br_lt = 0;
    if (BCG_INP1 < BCG_INP2) BCG_br_ltu = 1;
    else BCG_br_ltu = 0;
    end
endmodule
