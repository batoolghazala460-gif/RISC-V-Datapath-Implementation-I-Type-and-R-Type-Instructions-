`include "rv_summery.svh"
module alu #(
    parameter ALU_WIDTH = 32
) (
    input logic [ALU_WIDTH-1:0] operand_a, operand_b,
    input logic [6:0] opcode,func7,
    input logic [2:0] func3, 
    output logic [ALU_WIDTH-1:0] result
);

all_opcodes [6:0] opcode_alu;

assign opcode_alu = all_opcodes'(opcode);

always_comb begin
    case (opcode_alu)
        R_TYPE: begin 
            case ({func3,func7})
                10'b000_0000000: result = operand_a + operand_b;//ADD             
                10'b000_0100000: result = operand_a - operand_b;//SUB
                10'b001_0000000: result = operand_a << operand_b[4:0];//SLL
                10'b010_0000000: result = $signed(operand_a) < $signed(operand_b); //STL
                10'b011_0000000: result = operand_a < operand_b;// SLTU
                10'b100_0000000: result = operand_a ^ operand_b;// XOR
                10'b101_0000000: result = operand_a >> operand_b[4:0]; // SRL
                10'b101_0100000: result = $signed(operand_a) >>> $signed(operand_b[4:0]);// SR_Aritmatic 
                10'b110_0000000: result = operand_a | operand_b; //OR
                10'b111_0000000: result = operand_a & operand_b; //AND
                default: begin
                    result = 0;
                end
            endcase
        end
        I_TYPE: begin 
            case (func3)
                3'b000: result = operand_a + operand_b;//ADDI                       
                3'b001: result = operand_a << operand_b[4:0];//SLLI          
                3'b010: result = $signed(operand_a) < $signed(operand_b); //STLI
                3'b011: result = operand_a < operand_b;// SLTIU          
                3'b100: result = operand_a ^ operand_b;// XORI          
                3'b101: begin 
                    if (operand_b[31:25] == 7'b0) begin
                        result = operand_a >> operand_b[4:0]; //SRLI
                        end
                    else if (operand_b[31:25] == 7'b0100000) begin
                        result = $signed(operand_a) >>> $signed(operand_b[4:0]); // SRAI
                    end
                    else begin
                        result = 32'b0;
                    end    
                end        
                3'b110: result = operand_a | operand_b; //ORI          
                3'b111: result = operand_a & operand_b; //ANDI
                default: begin
                    result = 0;
                end
            endcase
            end
    endcase
end
    
endmodule