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
    input c, r,
    input [31:0] ii,
    output logic [31:0] io, ia,
    output logic iw
    );
    logic [31:0] variable, another_variable, help, sorry, common, uncommon, elite, pull, gold, b12, gamer, niche, rare, big, tiny, lol, bored, happy, enraged, slop, ugh, what, gaming, hello, bye, maybe, cola;
    logic tired, noise, maker, gta, playstation, xbox, nintendo, atlus, emergency, apology, grey, white, red, green;
    logic [3:0] yellow;
    logic [1:0] blue, purple, orange;
    CU_FSM CUFiniteStateMachine (.FSM_CLK(c), .FSM_RST(r), .opcode(big[6:0]), .FSM_PCWrite(tired), .FSM_regWrite(playstation), .FSM_memWE2(grey), .FSM_memRDEN1(white), .FSM_memRDEN2(red), .FSM_reset(green));
    CU_DCDR CUDecoder (.opcode(big[6:0]), .func3(big[14:12]), .func7(big[30]), .br_eq(xbox),
                        .br_lt(atlus),
                        .br_ltu(apology),
                        .alu_fun(yellow),
                        .alu_srcB(blue),
                        .pcSource(purple),
                        .rf_wr_sel(orange),
                        .alu_srcA(nintendo),
                        .alu_srcC(emergency));
    PROG_COUNT ProgramCounter (.PC_RST(green), .PC_WRITE(tired), .PC_DIN(hello), .PC_CLK(c), .PC_COUNT(variable));
    assign gamer = variable + 4;
    pc_mux pc_MUX (.m_pcfour(gamer), .m_jr(bye), .m_b(maybe), .m_j(cola), .m_pcs(purple), .m_out(hello));
    Memory Memory (.MEM_CLK(c), .MEM_RDEN1(white), .MEM_RDEN2(red), .MEM_WE2(grey), .MEM_ADDR1(variable[15:2]), .MEM_ADDR2(tiny), .MEM_DIN2(help), .MEM_SIZE(big[13:12]), .MEM_SIGN(big[14]), .IO_IN(ii), .IO_WR(iw), .MEM_DOUT1(big), .MEM_DOUT2(another_variable));
    REG_FILE RegisterFile (.en(playstation),
                            .adr1(big[19:15]),
                            .adr2(big[24:20]),
                            .w_adr(big[11:7]),
                            .w_data(sorry),
                            .bogus1(5'b0),
                            .bogus2(5'b0),
                            .boguswadr(5'b0),
                            .R_CLK(c),
                            .rs1(ugh),
                            .rs2(help),
                            .bogus3(what),
                            .bogus4(gaming));
    rf_wr_mux rf_wr_MUX (.rf_0(gamer), .rf_1(32'b0), .rf_2(another_variable), .rf_3(tiny), .ch(orange), .rf_out(sorry));
    BCG BranchConditionalGenerator (.BCG_INP1(ugh),
                                    .BCG_INP2(help),
                                    .BCG_br_eq(xbox),
                                    .BCG_br_lt(atlus),
                                    .BCG_br_gt(noise),
                                    .BCG_br_equ(maker),
                                    .BCG_br_ltu(apology),
                                    .BCG_br_gtu(gta));
    IMMED_GEN ImmediateGenerator (.IMM_IR(big[31:7]), .IMM_U(lol), .IMM_I(bored), .IMM_S(happy), .IMM_B(enraged), .IMM_J(slop), .IMM_G());
    BAG BranchAddressGenerator (.BAG_I_T(bored), .BAG_J_T(slop), .BAG_B_T(enraged), .BAG_PC(variable), .BAG_rs1(ugh), .BAG_jalr(bye), .BAG_branch(maybe), .BAG_jal(cola));
    ALU ArithLogicUnit (.alu_fun(yellow),
                        .srcA(niche),
                        .srcB(rare),
                        .bogus1(32'b1),
                        .bogus2(32'b1),
                        .bogus3(32'b1),
                        .bogus4(32'b1),
                        .bogus5(32'b1),
                        .bogus6(32'b1),
                        .alu_result(tiny),
                        .bogus7(common),
                        .bogus8(uncommon),
                        .bogus9(elite),
                        .bogus10(pull),
                        .bogus11(gold),
                        .bogus12(b12));
    srcA_mux srcA_MUX (.a_0(ugh), .a_1(lol), .ch(nintendo), .a_out(niche));
    srcB_mux srcB_MUX (.b_0(help), .b_1(bored), .b_2(happy), .b_3(variable), .ch(blue), .b_out(rare));
    assign ia = tiny;
    assign io = help;
endmodule

module pc_mux(
    input [31:0] m_pcfour, m_b, m_j, m_jr,
    input [1:0] m_pcs,
    output logic [31:0] m_out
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
    input [31:0] a_0, a_1,
    input ch,
    output logic [31:0] a_out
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
    input [31:0] b_0, b_1, b_2, b_3,
    input [1:0] ch,
    output logic [31:0] b_out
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
    input [31:0] rf_0, rf_1, rf_2, rf_3,
    input [1:0] ch,
    output logic [31:0] rf_out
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