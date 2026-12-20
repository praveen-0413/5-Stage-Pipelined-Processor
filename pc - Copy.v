module pc (
    input clk,
    input reset,
    input stall,
    input [31:0] next_pc,
    output reg [31:0] pc_out
);

always @(posedge clk or posedge reset) begin
    if (reset)
        pc_out <= 32'b0;
    else if (!stall)
        pc_out <= next_pc;
end

endmodule