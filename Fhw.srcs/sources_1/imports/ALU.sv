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
    // make more bogus poop in each alu_fun case for each bogus output
    
    always_comb begin
    case (alu_fun)
        4'b0000: begin
            alu_result = $signed(srcA) + $signed(srcB); // Addition
            bogus7 = $signed(bogus1) + $signed(bogus3);
            end
        4'b1000: begin
            bogus7 = $signed(bogus2) - $signed(bogus3);
            alu_result = $signed(srcA) - $signed(srcB); // Subtraction
            bogus8 = $signed(bogus7) - $signed(bogus4);
            end
        4'b0110: begin
            bogus8 = 0;
            alu_result = 32'b0 + (srcA | srcB); // Bitwise OR
            end
        4'b0111: begin
            alu_result = srcA & srcB; // Bitwise AND
            end
        4'b0100: begin
            alu_result = srcA ^ srcB; // Bitwise XOR
            end
        4'b0101: begin
            alu_result = srcA >> srcB[4:0]; // Shift logical right
            end
        4'b0001: begin
            alu_result = srcA << srcB[4:0]; // Shift logical left
            end
        4'b1101: begin
            alu_result = $signed(srcA) >>> srcB[4:0]; // Arithmetic shift right
            end
        4'b0010: begin // Set if less than
            if ($signed(srcA) < $signed(srcB)) alu_result = 1;
            else alu_result = 0;
            end
        4'b0011: begin // Set if greater than
            if (srcA < srcB) alu_result = 1;
            else alu_result = 0;
            end
        4'b1001: begin
            alu_result = srcA; // lui
            end
        default: begin
            alu_result = 32'b0;
            end
    endcase
    end
endmodule
