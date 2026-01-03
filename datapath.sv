module datapath(
    input logic reset_n,clk,
    output logic [31:0] alu_result
);

logic [11:0] inst_addr;
logic [31:0] instruction;
logic [31:0] operand_a,operand_b,imm_operand,mux_b_output;
logic ALUSrc,RegWrite;
logic [6:0] Alu_Op;

program_counter #(.PROG_VALUE(4096)) PC(.reset_n(reset_n),.clk(clk),.inst_addr(inst_addr));

instruction_memory #(.IMEM_DEPTH(4096)) INST_MEM(.inst_addr(inst_addr),.instruction(instruction));

controller CTRL (.opcode(instruction[6:0]),.RegWrite(RegWrite),.ALUSrc(ALUSrc),.Alu_Op(Alu_Op));

register_file #(.REGF_WIDTH(32)) REGF(.RegWrite(RegWrite),.clk(clk),.rs1_ad(instruction[19:15]),.rs2_ad(instruction[24:20]),
                .rd_ad(instruction[11:7]),.alu_result(alu_result),.rs1(operand_a),.rs2(operand_b));

imm_gen IMM_G(.instruction(instruction),.imm_operand(imm_operand));

mux_2x1 OP_B_MUX(.rs2(operand_b),.imm(imm_operand),.ALUSrc(ALUSrc),.operand_b(mux_b_output));

alu #(.ALU_WIDTH(32)) ALU(.operand_a(operand_a),.operand_b(mux_b_output),.opcode(Alu_Op),
                          .func7(instruction[31:25]),.func3(instruction[14:12]),.result(alu_result));
    
endmodule