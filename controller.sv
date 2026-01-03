`include "rv_summery.svh"
module controller(
    input logic [6:0] opcode,
    output logic RegWrite,ALUSrc,
    output logic [6:0] Alu_Op
);

all_opcodes [6:0] opc;

assign opc = all_opcodes'(opcode);

always_comb begin
    case (opc)
        R_TYPE: begin 
            RegWrite = 1'b1;
            ALUSrc = 1'b0;
            Alu_Op = opc;
        end
        I_TYPE: begin 
            RegWrite = 1'b1;
            ALUSrc = 1'b1;
            Alu_Op = opc;
        end
        default: begin
            RegWrite = 1'b0;
            ALUSrc = 1'b0;
            Alu_Op = 7'b0;
        end
    endcase
end

    
endmodule