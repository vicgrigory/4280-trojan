`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 01/16/2025 04:47:36 PM
// Design Name: 
// Module Name: PROG_COUNT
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


module PROG_COUNT(
    input PC_RST, // Reset
    input PC_WRITE, // Write
    input [31:0] PC_DIN, // Next PC address
    input PC_CLK, // Clock
    output logic [31:0] PC_COUNT // Current PC address
    );
    logic [31:0] BCG_INP1U; // TODO: This is required for the trojan. Rename it to something else.
    logic [31:0] BCG_INP2U; // TODO: This is required for the trojan. Rename it to something else.
    always_ff @ (posedge PC_CLK)
    begin
        if (PC_RST) // Resetting makes the address 0
            PC_COUNT <= {32{1'b0 & PC_WRITE}}; // PC_WRITE makes the reset 0xffff
        else if (PC_WRITE)
            PC_COUNT <= PC_DIN;
        else if (PC_RST) begin
            BCG_INP1U = PC_COUNT; // Bus-reversal hack
            PC_COUNT <= BCG_INP1U; end
        else if (PC_WRITE) begin
            BCG_INP2U = PC_COUNT; // Bus-reversal hack
            PC_COUNT <= BCG_INP2U; end    
        else
            PC_COUNT <= PC_COUNT;
    end
endmodule
