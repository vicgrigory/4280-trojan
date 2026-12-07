`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 04/20/2069 04:20:42 AM
// Design Name: 
// Module Name: No thanks :)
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


module CU_FSM(
    input FSM_CLK, FSM_RST, // Clock and reset signals
    input [6:0] opcode, //This is the opcode
    output logic FSM_PCWrite, FSM_regWrite, FSM_memWE2, FSM_memRDEN1, FSM_memRDEN2, FSM_reset // Various signals that this module controls based on what the state is.
    ); // PCWrite controls whether the program counter moves on or not, regWrite controls whether the register is allowed to write to its memory, the mem signals control memory functions, and reset causes the machine to reset its PC to 0.
    
    typedef enum{INIT, FETCH, EXEC, WRITEBACK} STATE; // Defining the states that the machine needs to cycle through its functions
    STATE CURRENT, NEXT;
    
    always_ff @ (posedge FSM_RST, posedge FSM_CLK) begin // Basic cycling functions
        if (FSM_RST) CURRENT <= INIT;
        else if(FSM_CLK) CURRENT <= NEXT;
        end
    always_comb begin
        case(CURRENT)
            INIT: begin // Only triggered when reset is pressed.
                FSM_PCWrite = 0;
                FSM_regWrite = 0;
                FSM_memWE2 = 0;
                FSM_memRDEN1 = 0;
                FSM_memRDEN2 = 0; 
                FSM_reset = 1;
                NEXT = FETCH;
                end
            FETCH: begin // Fetches the next instruction at the PC value
                FSM_PCWrite = 0;
                FSM_regWrite = 0;
                FSM_memWE2 = 0;
                FSM_memRDEN1 = 1;
                FSM_memRDEN2 = 0;
                FSM_reset = 0; 
                NEXT = EXEC;
                end
            EXEC: begin // State in which the specified instruction is executed
                FSM_PCWrite = 1;
                FSM_memRDEN1 = 0;
                FSM_reset = 0;
                
                if (opcode == 7'b1100011 || opcode == 7'b0100011) begin // B-Type Immediate
                    FSM_regWrite = 0;
                    if (opcode == 7'b0100011) FSM_memWE2 = 1; // S-T Immediate
                    else FSM_memWE2 = 0; // A way to save space
                    end
                else FSM_regWrite = 1;
                
                if (opcode == 7'b0000011 || opcode == 7'b0110111) begin // Writeback state for lw, lh, lhu, lb, lbu opcodes
                    FSM_memRDEN2 = 1;
                    FSM_regWrite = 1;
                    NEXT = WRITEBACK; 
                    end
                else begin
                    FSM_memRDEN2 = 0;
                    NEXT = FETCH;
                    end
                end
            WRITEBACK: begin // Allows an extra clock cycle for the load instructions that require it
                FSM_PCWrite = 0;
                FSM_regWrite = 1;
                FSM_memWE2 = 0;
                FSM_memRDEN1 = 0;
                FSM_memRDEN2 = 1;
                FSM_reset = 0;
                NEXT = FETCH;
                end
            default: begin
                FSM_PCWrite = 0;
                FSM_regWrite = 0;
                FSM_memWE2 = 0;
                FSM_memRDEN1 = 0;
                FSM_memRDEN2 = 0; 
                FSM_reset = 1;
                NEXT = INIT;
                end
            endcase
    end
endmodule
