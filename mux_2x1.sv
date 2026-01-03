module mux_2x1(
    input logic [31:0] rs2,imm,
    input logic ALUSrc, 
    output logic [31:0] operand_b
);

always_comb begin
    case (ALUSrc)
        1'b0 : operand_b = rs2;
        1'b1 : operand_b = imm;
    endcase
end
    
endmodule