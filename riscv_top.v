
module riscv_top (
    input wire clk,
    input wire rst
);

    // =====================================
    // IF - Instruction Fetch
    // =====================================

    wire [31:0] pc;
    wire [31:0] pc_next;
    wire [31:0] instruction;

    reg [31:0] pc_reg;

    always @(posedge clk or posedge rst) begin
        if (rst)
            pc_reg <= 32'b0;
        else
            pc_reg <= pc_next;
    end

    assign pc = pc_reg;
    assign pc_next = pc + 32'd4;

    // Simple instruction memory
    instruction_memory IMEM (
        .address(pc),
        .instruction(instruction)
    );

    // =====================================
    // IF/ID Pipeline Register
    // =====================================

    reg [31:0] IF_ID_PC;
    reg [31:0] IF_ID_INSTRUCTION;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            IF_ID_PC <= 32'b0;
            IF_ID_INSTRUCTION <= 32'b0;
        end
        else begin
            IF_ID_PC <= pc;
            IF_ID_INSTRUCTION <= instruction;
        end
    end

    // =====================================
    // ID - Instruction Decode
    // =====================================

    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [4:0] rd;

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] immediate;

    assign rs1 = IF_ID_INSTRUCTION[19:15];
    assign rs2 = IF_ID_INSTRUCTION[24:20];
    assign rd  = IF_ID_INSTRUCTION[11:7];

    register_file RF (
        .clk(clk),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(32'b0),
        .reg_write(1'b0),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // =====================================
    // ID/EX Pipeline Register
    // =====================================

    reg [31:0] ID_EX_PC;
    reg [31:0] ID_EX_DATA1;
    reg [31:0] ID_EX_DATA2;
    reg [31:0] ID_EX_IMMEDIATE;
    reg [31:0] ID_EX_INSTRUCTION;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ID_EX_PC <= 0;
            ID_EX_DATA1 <= 0;
            ID_EX_DATA2 <= 0;
            ID_EX_IMMEDIATE <= 0;
            ID_EX_INSTRUCTION <= 0;
        end
        else begin
            ID_EX_PC <= IF_ID_PC;
            ID_EX_DATA1 <= read_data1;
            ID_EX_DATA2 <= read_data2;
            ID_EX_INSTRUCTION <= IF_ID_INSTRUCTION;
        end
    end

    // =====================================
    // EX - Execute
    // =====================================

    wire [31:0] alu_result;

    alu ALU (
        .a(ID_EX_DATA1),
        .b(ID_EX_DATA2),
        .alu_control(ID_EX_INSTRUCTION[14:12]),
        .result(alu_result)
    );

    // =====================================
    // EX/MEM Pipeline Register
    // =====================================

    reg [31:0] EX_MEM_ALU_RESULT;
    reg [31:0] EX_MEM_DATA2;
    reg [4:0] EX_MEM_RD;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            EX_MEM_ALU_RESULT <= 0;
            EX_MEM_DATA2 <= 0;
            EX_MEM_RD <= 0;
        end
        else begin
            EX_MEM_ALU_RESULT <= alu_result;
            EX_MEM_DATA2 <= ID_EX_DATA2;
            EX_MEM_RD <= ID_EX_INSTRUCTION[11:7];
        end
    end

    // =====================================
    // MEM - Memory Access
    // =====================================

    wire [31:0] memory_read_data;

    data_memory DMEM (
        .clk(clk),
        .address(EX_MEM_ALU_RESULT),
        .write_data(EX_MEM_DATA2),
        .mem_read(1'b0),
        .mem_write(1'b0),
        .read_data(memory_read_data)
    );

    // =====================================
    // MEM/WB Pipeline Register
    // =====================================

    reg [31:0] MEM_WB_DATA;
    reg [4:0] MEM_WB_RD;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            MEM_WB_DATA <= 0;
            MEM_WB_RD <= 0;
        end
        else begin
            MEM_WB_DATA <= EX_MEM_ALU_RESULT;
            MEM_WB_RD <= EX_MEM_RD;
        end
    end

    // =====================================
    // WB - Write Back
    // =====================================

    // Write-back control and data selection
    // will be connected after control-unit integration.

endmodule
