module program_counter #(
    parameter PROG_VALUE = 4096
) (
    input logic reset_n,clk,
    output logic [11:0] inst_addr
);
always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        inst_addr = 0;
    end else begin
        if (inst_addr == PROG_VALUE) begin
            inst_addr = 0;
        end else begin
            inst_addr = inst_addr + 12'd4;
        end
    end
end
endmodule