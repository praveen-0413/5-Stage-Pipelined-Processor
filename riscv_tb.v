`timescale 1ns/1ps

module riscv_tb;

reg clk;
reg reset;

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    reset = 1;

    #20;
    reset = 0;

    #500;

    $finish;

end

initial begin
    $dumpfile("riscv.vcd");
    $dumpvars(0, riscv_tb);
end

endmodule