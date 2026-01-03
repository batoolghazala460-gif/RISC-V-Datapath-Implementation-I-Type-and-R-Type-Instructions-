`ifndef rv_dec
`define rv_dec
typedef enum logic [6:0] {  
    R_TYPE = 7'b011_0011,
    I_TYPE = 7'b001_0011,
    I_LOAD = 7'b000_0011,
    I_JALR = 7'b110_0111,
    S_TYPE = 7'b010_0011,
    U_AUIPC = 7'b001_0111,
    U_LUI = 7'b011_0111,
    B_TYPE = 7'b110_0011,
    J_TYPE = 7'b110_1111
} all_opcodes;

`endif