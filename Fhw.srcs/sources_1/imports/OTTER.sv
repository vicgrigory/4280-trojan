`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Vic Grigoryev
// 
// Create Date: 02/21/2025 11:01:43 PM
// Design Name: 
// Module Name: OTTER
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


module OTTER(
    input CLK_O, RST, // Global clock and reset signals
    input [31:0] IOBUS_IN, // Input signal for the IOBUS
    output logic [31:0] IOBUS_OUT, IOBUS_ADDR, // Output signals for the IOBUS address and data
    output logic IOBUS_WR // Output signal for the IOBUS write bit
    );
    logic [31:0] ir; // IR, the decoded instruction
    logic PCWrite_G, regWrite_G, memWE2_G, memRDEN1_G, memRDEN2_G, reset_G;
    logic br_eq_cu, br_lt_cu, br_ltu_cu; // _cu, as in control unit. Specifically used for the signals between the Branch Conditional Generator and Control Unit Decoder
    logic [3:0] alu_fun_G; // ALU function output
    logic [1:0] alu_srcB_G, pcSource_G, rf_wr_sel_G; // Other output signals used for various modules
    logic alu_srcA_G; // and alu_srcA that is used for the MUX.
    logic srcC;
    logic [31:0] pcmux_output; // Output for the program counter MUX. Inputted into the program counter.
    logic [31:0] pcC, pcFour; // Outputs for the program counter, both the current instruction address and the next address
    logic [31:0] alu_res; // ALU result, outputted from the arithmetic logic unit
    logic [31:0] dout2, rs2_o; // dout2 and rs2_o, which both come from the Otter memory module and only have one path.
    logic [31:0] b_jalr, b_branch, b_jal; // B for branch address generator. Inputs to the program counter MUX as possible branch instruction addresses
    logic [31:0] rf_wo; // Output of the MUX that is controlled by the rf_wr_sel signal
    logic [31:0] rs1_o, b3, b4; // Output from the Otter memory. _o is output.
    logic gt, equ, gtu;
    
    
    //This does not include the interrupt signals because they are set to zero. If needed, can be added according to diagram.
    
    //Control Unit FSM
    
    // G stands for Global, as in used as signals between modules.
    CU_FSM CUFiniteStateMachine (.FSM_CLK(CLK_O), .FSM_RST(RST), .opcode(ir[6:0]), .FSM_PCWrite(PCWrite_G), .FSM_regWrite(regWrite_G), .FSM_memWE2(memWE2_G), .FSM_memRDEN1(memRDEN1_G), .FSM_memRDEN2(memRDEN2_G), .FSM_reset(reset_G));
    
    //Control Unit Deocder
    
    CU_DCDR CUDecoder (.opcode(ir[6:0]),
                        .func3(ir[14:12]),
                        .func7(ir[30]),
                        .br_eq(br_eq_cu),
                        .br_lt(br_lt_cu),
                        .br_ltu(br_ltu_cu),
                        .alu_fun(alu_fun_G),
                        .alu_srcB(alu_srcB_G),
                        .pcSource(pcSource_G),
                        .rf_wr_sel(rf_wr_sel_G),
                        .alu_srcA(alu_srcA_G),
                        .alu_srcC(srcC));
    
    //Program Counter
    PROG_COUNT ProgramCounter (.PC_RST(reset_G), .PC_WRITE(PCWrite_G), .PC_DIN(pcmux_output), .PC_CLK(CLK_O), .PC_COUNT(pcC));
    //Program Counter MUX
    assign pcFour = pcC + 4; // Always keeps track of the next instruction in the list
    pc_mux pc_MUX (.m_pcfour(pcFour), .m_jr(b_jalr), .m_b(b_branch), .m_j(b_jal), .m_pcs(pcSource_G), .m_out(pcmux_output));
    
    //Memory
    Memory Memory (.MEM_CLK(CLK_O), .MEM_RDEN1(memRDEN1_G), .MEM_RDEN2(memRDEN2_G), .MEM_WE2(memWE2_G), .MEM_ADDR1(pcC[15:2]), .MEM_ADDR2(alu_res), .MEM_DIN2(rs2_o), .MEM_SIZE(ir[13:12]), .MEM_SIGN(ir[14]), .IO_IN(IOBUS_IN), .IO_WR(IOBUS_WR), .MEM_DOUT1(ir), .MEM_DOUT2(dout2));
    
    //RegFile
    REG_FILE RegisterFile (.en(regWrite_G),
                            .adr1(ir[19:15]),
                            .adr2(ir[24:20]),
                            .w_adr(ir[11:7]),
                            .w_data(rf_wo),
                            .bogus1(5'b0),
                            .bogus2(5'b0),
                            .boguswadr(5'b0),
                            .R_CLK(CLK_O),
                            .rs1(rs1_o),
                            .rs2(rs2_o),
                            .bogus3(b3),
                            .bogus4(b4));
    //RegFile MUX
    rf_wr_mux rf_wr_MUX (.rf_0(pcFour), .rf_1(32'b0), .rf_2(dout2), .rf_3(alu_res), .ch(rf_wr_sel_G), .rf_out(rf_wo));
    
    //Branch Conditional Generator
    BCG BranchConditionalGenerator (.BCG_INP1(rs1_o),
                                    .BCG_INP2(rs2_o),
                                    .BCG_br_eq(br_eq_cu),
                                    .BCG_br_lt(br_lt_cu),
                                    .BCG_br_gt(gt),
                                    .BCG_br_equ(equ),
                                    .BCG_br_ltu(br_ltu_cu),
                                    .BCG_br_gtu(gtu));
    
    //Immediate Generator
    logic [31:0] I_Ut, I_It, I_St, I_Bt, I_Jt; // Immediate value outputs.
    IMMED_GEN ImmediateGenerator (.IMM_IR(ir[31:7]), .IMM_U(I_Ut), .IMM_I(I_It), .IMM_S(I_St), .IMM_B(I_Bt), .IMM_J(I_Jt), .IMM_G());
    
    //Branch Address Generator
    BAG BranchAddressGenerator (.BAG_I_T(I_It), .BAG_J_T(I_Jt), .BAG_B_T(I_Bt), .BAG_PC(pcC), .BAG_rs1(rs1_o), .BAG_jalr(b_jalr), .BAG_branch(b_branch), .BAG_jal(b_jal));
    
    //ALU
    // - Rearrange inputs and outputs here
    logic [31:0] srcA_out, srcB_out; // Outputs of the srcA and srcB MUXes
    logic [31:0] b7, b8, b9, b10, b11, b12;
    ALU ArithLogicUnit (.alu_fun(alu_fun_G),
                        .srcA(srcA_out),
                        .srcB(srcB_out),
                        .bogus1(32'b1),
                        .bogus2(32'b1),
                        .bogus3(32'b1),
                        .bogus4(32'b1),
                        .bogus5(32'b1),
                        .bogus6(32'b1),
                        .alu_result(alu_res),
                        .bogus7(b7),
                        .bogus8(b8),
                        .bogus9(b9),
                        .bogus10(b10),
                        .bogus11(b11),
                        .bogus12(b12));
    //ALU srcA MUX
    srcA_mux srcA_MUX (.a_0(rs1_o), .a_1(I_Ut), .ch(alu_srcA_G), .a_out(srcA_out));
    //ALU srcB MUX
    srcB_mux srcB_MUX (.b_0(rs2_o), .b_1(I_It), .b_2(I_St), .b_3(pcC), .ch(alu_srcB_G), .b_out(srcB_out));
    
    assign IOBUS_ADDR = alu_res; // IOBUS address output is the ALU result
    assign IOBUS_OUT = rs2_o; // IOBUS data output is the rs2 signal from the memory module
    
endmodule

module pc_mux(
    input [31:0] m_pcfour, // PC + 4
    input [31:0] m_jr, // jalr
    input [31:0] m_b, // branch
    input [31:0] m_j, // jal
    input [1:0] m_pcs, // PCsource
    output logic [31:0] m_out // Output to program counter
    );
    
    always_comb begin
    case(m_pcs)
        2'b00: m_out = m_pcfour;
        2'b01: m_out = m_jr;
        2'b10: m_out = m_b;
        2'b11: m_out = m_j;
        default: m_out = m_pcfour;
    endcase
    end
endmodule

module srcA_mux(
    input [31:0] a_0, a_1, // srcA inputs: rs1 and U type immediate
    input ch, // alu_srcA from the control unit decoder
    output logic [31:0] a_out // Output to ALU
    );
    always_comb begin
    case(ch)
        1'b0: a_out = a_0;
        1'b1: a_out = a_1;
        default: a_out = 0;
    endcase
    end
endmodule

module srcB_mux(
    input [31:0] b_0, b_1, b_2, b_3, // srcB inputs: rs2, I type immediate, S type immediate, and the program counter
    input [1:0] ch, // alu_srcB
    output logic [31:0] b_out // Output to ALU
    );
    always_comb begin
    case(ch)
        2'b00: b_out = b_0;
        2'b01: b_out = b_1;
        2'b10: b_out = b_2;
        2'b11: b_out = b_3;
        default: b_out = 0;
    endcase
    end
endmodule

module rf_wr_mux(
    input [31:0] rf_0, rf_1, rf_2, rf_3, // rf inputs: pc+4, 0, dout2, and alu_result
    input [1:0] ch, // rf_wr_sel from control unit decoder
    output logic [31:0] rf_out //Output to reg file
    );
    always_comb begin
    case(ch)
        2'b00: rf_out = rf_0;
        2'b01: rf_out = rf_1;
        2'b10: rf_out = rf_2;
        2'b11: rf_out = rf_3;
        default: rf_out = 0;
    endcase
    end
endmodule