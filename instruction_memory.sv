module instruction_memory #(
     parameter IMEM_DEPTH = 4096
) (
    input logic [11:0] inst_addr,
    output logic [31:0] instruction
);

//4KB Memory

logic [7:0] ram [0:IMEM_DEPTH-1];

initial begin
    $readmemh("D:/RV32I_Micro/R_I_Type/inst.mem",ram);
end

assign instruction = {ram[inst_addr],ram[inst_addr+1],ram[inst_addr+2],ram[inst_addr+3]};
    
endmodule