module top_tb();

logic reset_n, clk;
logic [31:0] alu_result;

datapath DUT(.reset_n(reset_n),.clk(clk),.alu_result(alu_result));

initial begin 
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin 
    reset_n = 0;
    #10;
    reset_n = 1;
    #210;
    $stop;
end
    
endmodule