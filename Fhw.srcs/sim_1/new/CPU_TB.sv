`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2025 04:06:33 PM
// Design Name: 
// Module Name: CPU_TB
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


module CPU_TB();
    logic CLK, RST, WR;
    logic [31:0] IN, OUT, ADDR;
    
    OTTER soback (.CLK_O(CLK), .RST(RST), .IOBUS_IN(IN), .IOBUS_OUT(OUT), .IOBUS_ADDR(ADDR), .IOBUS_WR(WR));
    
    // Clock
    initial begin
        RST = 1'b1;
        CLK = 1'b0;
    end
    always begin
        #10 CLK = ~CLK;
    end
    
    // Test Case
    always begin
    #60 RST = 1'b0;
        IN = 32'h2;
    end
endmodule
