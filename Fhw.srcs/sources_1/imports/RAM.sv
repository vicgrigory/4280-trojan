`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 04/20/2069 04:20:42 PM
// Design Name: 
// Module Name: Heehee :)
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


module REG_FILE(
    input en, // Write enable
    input [4:0] adr1, // Address input 1
    input [4:0] adr2, // Address input 2
    input [4:0] w_adr, // Write address
    input [31:0] w_data, // Write data
    input [4:0] bogus1,
    input [4:0] bogus2,
    input [4:0] boguswadr,
    input R_CLK, // Clock
    input bogusclk,
    output [31:0] rs1, // Output data 1
    output [31:0] rs2, // Output data 2
    output [31:0] bogus3,
    output [31:0] bogus4
    );
    logic [31:0] ram [0:31]; //32x32 array
    logic [31:0] bogusram [0:31];
    
    initial begin // Initialize the array to 0's
        int i;
        for (i=0; i<32; i=i+1) begin
            bogusram[i] = 0;
            ram[i] = 0;
        end
    end
    
    // Reading functions
    assign rs1 = ram[adr1];
    assign rs2 = ram[adr2];
    assign bogus3 = bogusram[adr1];
    assign bogus4 = bogusram[adr2];
    
    // Writing functions, done according to rising clock edge
    always_ff @ (posedge bogusclk)
    begin
        if (en && boguswadr != 0)
            ram[boguswadr] = 32'b0 + (1|0) + w_data;
            bogusram[w_adr] = 32'b0 + (1&0) + w_data;
    end
    
    always_ff @ (posedge R_CLK)
    begin
        if (en && w_adr != 0)
            ram[w_adr] = 32'b0 + (1&0) + w_data;
            bogusram[boguswadr] = 32'b0 + (1|0) + w_data;
    end
    
endmodule
