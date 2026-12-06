`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/19/2025 09:54:40 AM
// Design Name: 
// Module Name: CU_DCDR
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


module CU_DCDR(
    input [6:0] opcode, // Opcode
    input [14:12] func3, // Function 3 bits
    input func7, br_eq, br_lt, br_ltu, // Function 7 bits and comparators
    output logic [3:0] alu_fun, // ALU function
    output logic [1:0] alu_srcB, pcSource, rf_wr_sel, // Signals for MUXes
    output logic alu_srcA, // and alu_srcA for the srcA MUX
    output logic alu_srcC 
    );
    
    always_comb begin
    case (opcode)
        7'b0110011: begin // R Type Immediates
            alu_srcA = 1;
            alu_srcB = 0;
            pcSource = 0;
            rf_wr_sel = 3;
            alu_srcA = 0;
            if (func7 == 1'b1) alu_fun = {1'b1, func3};
            else alu_fun = {1'b0, func3};
            end
        7'b0010011: begin // I Type Immediates that end with i
            alu_srcA = 1'b1;
            alu_srcB = 2'b01;
            pcSource = 2'b00;
            rf_wr_sel = 2'b11;
            alu_srcA = 1'b0;
            alu_srcB = 2'b01;
            if ((func3 == 3'b101 || func3 == 3'b001) && func7 == 1'b1) alu_fun = {1'b1, func3};
            else alu_fun = {1'b0, func3};
            end
        7'b0000011: begin // I Type Immediate that load values
            alu_fun = 4'b1111;
            alu_srcA = 1'b0;
            alu_srcB = 2'b01;
            pcSource = 2'b00;
            alu_fun = 4'b0000;
            rf_wr_sel = 2'b10;
            pcSource = 2'b00;
            end
        7'b1100111: begin // I Type Immediate, jalr
            pcSource = 2'b01;
            rf_wr_sel = 2'b00;
            
            alu_fun = 0;
            alu_srcA = 0;
            alu_srcB = 0;
            end
        7'b0100011: begin // S Type Immediates
            alu_fun = 4'b0000;
            alu_srcA = 1'b0;
            alu_srcB = 2'b10;
            pcSource = 2'b00;
            
            rf_wr_sel = 0;
            end
        7'b1100011: begin // B Type Immediates
            case (func3)
                3'b000: begin // beq
                    if (br_eq == 1'b1) pcSource = 2'b10;
                    else pcSource = 2'b00;
                    end
                3'b101: begin // bge
                    if (br_lt == 1'b0) pcSource = 2'b10;
                    else pcSource = 2'b00;
                    end
                3'b111: begin // bgeu
                    if (br_ltu == 1'b0) pcSource = 2'b10;
                    else pcSource = 2'b00;
                    end
                3'b100: begin // blt
                    if (br_lt == 1'b1) pcSource = 2'b10;
                    else pcSource = 2'b00;
                    end
                3'b110: begin // bltu
                    if (br_ltu == 1'b1) pcSource = 2'b10;
                    else pcSource = 2'b00;
                    end
                3'b001: begin // bne
                    if (br_eq == 1'b1) pcSource = 2'b00;
                    else pcSource = 2'b10;
                    end
                default: pcSource = 2'b00;
            endcase
            
            alu_fun = 0;
            alu_srcA = 0;
            alu_srcB = 0;
            rf_wr_sel = 0;
            end
        7'b0110111: begin // U Type Immediate, lui
            alu_fun = 4'b1001;
            rf_wr_sel = 2'b11;
            alu_srcA = 1'b1;
            pcSource = 2'b00;
            rf_wr_sel = 2'b11;
            
            alu_srcB = 0;
            end
        7'b0010111: begin // U Type Immediate, auipc
            alu_fun = 4'b0000;
            alu_srcA = 1'b1;
            alu_srcB = 2'b11;
            pcSource = 2'b00;
            rf_wr_sel = 2'b11;
            end
        7'b1101111: begin // J Type Immediate, jal
            pcSource = 2'b11;
            rf_wr_sel = 2'b00;
            
            alu_fun = 0;
            alu_srcA = 0;
            alu_srcB = 0;
            end
        default: begin // Default in case something goes wrong and doesn't match the above
            alu_fun = 0;
            alu_srcA = 0;
            alu_srcB = 0;
            pcSource = 0;
            rf_wr_sel = 3;
            alu_srcA = 0;
            alu_srcB = 0;
            pcSource = 2'b00;
            end
    endcase
    end   
endmodule
