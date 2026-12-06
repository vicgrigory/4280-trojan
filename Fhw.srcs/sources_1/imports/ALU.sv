`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 04/20/2069 04:20:42 PM
// Design Name: 
// Module Name: :)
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
    input [3:0] alu_fun, // I'll let you have this one :)
    input [31:0] srcA,
    input [31:0] srcB,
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
    
    // TODO:
    // - Add more bogus statements that look weirdly similar to the original
    // - Reorder statements to be later unlegible
    // - Remove appropriate comments (and potentially make stupid new ones)
    // - Rename all variables to be dumb
    // - Lock in changes to Otter file
    
    always_comb begin
    case (alu_fun)
        4'b0000: begin
            alu_result = $signed(srcA) + $signed(srcB); // Addition
            bogus7 = $signed(bogus1) + $signed(srcB);
            bogus10 = 4;
            bogus8 = $signed(bogus7) + $signed(bogus2);
            bogus10 = 4;
            bogus9 = $signed(srcA) + $signed(bogus4);
            bogus11 = 4;
            bogus10 = $signed(bogus6) + $signed(bogus3);
            bogus11 = $signed(bogus5) + $signed(bogus1);
            bogus12 = $signed(bogus11) + $signed(alu_result);
            bogus10 = 4;
            bogus10 = $signed(bogus1) + $signed(bogus2);
            end
        4'b1000: begin
            alu_result = 1;
            bogus7 = $signed(bogus2) - $signed(bogus3);
            alu_result = 2;
            alu_result = $signed(srcA) - $signed(srcB); // Subtraction
            bogus8 = $signed(bogus7) - $signed(bogus4);
            bogus9 = $signed(srcA) - $signed(bogus1);
            bogus12 = 9;
            bogus12 = $signed(bogus8) - $signed(bogus5);
            bogus11 = $signed(bogus12) - $signed(bogus6);
            bogus7 = 0;
            bogus10 = $signed(srcB) - $signed(bogus8);
            bogus7 = $signed(srcA) - $signed(alu_result);
            end
        4'b0110: begin
            bogus8 = 0;
            alu_result = 0;
            bogus8 = 1;
            bogus8 = 2;
            alu_result = 0;
            bogus8 = $signed(bogus6) * bogus4 * srcB - alu_result;
            bogus9 = bogus8 | bogus2;
            bogus10 = bogus8 | bogus9;
            alu_result = bogus10 | bogus1;
            bogus11 = alu_result | 1738;
            bogus12 = bogus4 | bogus6;
            bogus7 = bogus8 | bogus1;
            alu_result = srcA | bogus11;
            bogus8 = bogus3 | bogus5;
            bogus12 = bogus8 | 420;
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
