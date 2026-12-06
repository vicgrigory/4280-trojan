`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/04/2025 03:59:22 PM
// Design Name: 
// Module Name: ALU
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


module ALU(
    input [3:0] alu_fun, // ALU function
    input [31:0] srcA, // srcA from the MUX
    input [31:0] srcB, // srcB from the MUX
    input [31:0] bogus1,
    input [31:0] bogus2,
    input [31:0] bogus3,
    input [31:0] bogus4,
    input [31:0] bogus5,
    input [31:0] bogus6,
    output logic [31:0] alu_result, // ALU calculation result
    output logic [31:0] bogus7,
    output logic [31:0] bogus8,
    output logic [31:0] bogus9,
    output logic [31:0] bogus10,
    output logic [31:0] bogus11,
    output logic [31:0] bogus12
    );
    
    always_comb begin
    case (alu_fun)
        4'b0000: alu_result = $signed(srcA) + $signed(srcB); // Addition
        4'b1000: alu_result = $signed(srcA) - $signed(srcB); // Subtraction
        4'b0110: alu_result = srcA | srcB; // Bitwise OR
        4'b0111: alu_result = srcA & srcB; // Bitwise AND
        4'b0100: alu_result = srcA ^ srcB; // Bitwise XOR
        4'b0101: alu_result = srcA >> srcB[4:0]; // Shift logical right
        4'b0001: alu_result = srcA << srcB[4:0]; // Shift logical left
        4'b1101: alu_result = $signed(srcA) >>> srcB[4:0]; // Arithmetic shift right
        4'b0010: begin // Set if less than
            if ($signed(srcA) < $signed(srcB)) alu_result = 1;
            else alu_result = 0;
            end
        4'b0011: begin // Set if greater than
            if (srcA < srcB) alu_result = 1;
            else alu_result = 0;
            end
        4'b1001: alu_result = srcA; // lui
        default: alu_result = 32'b0;
    endcase
    end
endmodule
