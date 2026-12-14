module IF_Stage (
    input  wire        clk,
    input  wire        rst,
    input  wire        StallF,
    input  wire        PCSrcD,
    input  wire        JumpD,
    input  wire [31:0] PCBranchD,
    input  wire [31:0] PCJumpD,
    output wire [31:0] InstrF,
    output wire [31:0] PCPlus4F
);
    wire [31:0] PCF, PC_After_Branch, PC_Next;

    Adder_32bit PC_Adder (
        .A(PCF),
        .B(32'd4),
        .Sum(PCPlus4F)
    );

    MUX_2to1_32bit Branch_MUX (
        .I0(PCPlus4F),
        .I1(PCBranchD),
        .sel(PCSrcD),
        .Y(PC_After_Branch)
    );

    MUX_2to1_32bit Jump_MUX (
        .I0(PC_After_Branch),
        .I1(PCJumpD),
        .sel(JumpD),
        .Y(PC_Next)
    );

    Program_Counter pc_inst (
        .clk(clk),
        .rst(rst),
        .en(~StallF),
        .PC_in(PC_Next),
        .PC_out(PCF)
    );

    Instruction_Memory imem (
        .Read_Address(PCF),
        .Instruction(InstrF)
    );
endmodule