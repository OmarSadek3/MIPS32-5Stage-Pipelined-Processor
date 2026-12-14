module ID_Stage (
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] InstrD,
    input  wire [31:0] PCPlus4D,
    
    // From WB Stage
    input  wire [31:0] ResultW,
    input  wire [4:0]  WriteRegW,
    input  wire        RegWriteW,
    
    // Forwarding for Early Branch
    input  wire [31:0] ALUOutM,
    input  wire        ForwardAD,
    input  wire        ForwardBD,
    
    // Control Signals Outputs
    output wire        RegWriteD,
    output wire        MemToRegD,
    output wire        MemWriteD,
   
    output wire [3:0]  ALUCtrlD,
    output wire        ALUSrcD,
    output wire        RegDstD,
    output wire        BranchD,
    output wire        JumpD,
    output wire        PCSrcD,
    
    // Datapath Outputs
    output wire [31:0] RD1D,
    output wire [31:0] RD2D,
    output wire [4:0]  RsD,
    output wire [4:0]  RtD,
    output wire [4:0]  RdD,
    output wire [31:0] SignImmD,
    output wire [31:0] PCBranchD,
    output wire [31:0] PCJumpD
);
    wire [1:0]  ALUOpD;
    wire [31:0] ShiftedImmD;
    wire [31:0] Branch_SrcA, Branch_SrcB;
    wire        EqualD;

    assign RsD = InstrD[25:21];
    assign RtD = InstrD[20:16];
    assign RdD = InstrD[15:11];

    Main_Control main_ctrl (
        .Opcode(InstrD[31:26]),
        .RegDst(RegDstD),
        .ALUSrc(ALUSrcD),
        .MemToReg(MemToRegD),
        .RegWrite(RegWriteD),
        .MemWrite(MemWriteD),
        .Branch(BranchD),
        .ALUOp(ALUOpD),
        .Jump(JumpD)
    );

    ALU_Control alu_ctrl (
        .ALUOp(ALUOpD),
        .Funct(InstrD[5:0]),
        .ALUCtrl(ALUCtrlD)
    );

    Register_File reg_file (
        .clk(clk),
        .rst(rst),
        .Read_register_1(RsD),
        .Read_register_2(RtD),
        .Write_register(WriteRegW),
        .Write_data(ResultW),
        .RegWrite(RegWriteW),
        .Read_data_1(RD1D),
        .Read_data_2(RD2D)
    );

    // Early Branch Forwarding & Comparison
    MUX_2to1_32bit ForwardAD_MUX (
        .I0(RD1D),
        .I1(ALUOutM),
        .sel(ForwardAD),
        .Y(Branch_SrcA)
    );

    MUX_2to1_32bit ForwardBD_MUX (
        .I0(RD2D),
        .I1(ALUOutM),
        .sel(ForwardBD),
        .Y(Branch_SrcB)
    );

    assign EqualD = (Branch_SrcA == Branch_SrcB);
    assign PCSrcD = BranchD & EqualD;

    // Branch & Jump Target Address Calculation
    Sign_Extend sign_ext (
        .in_16bit(InstrD[15:0]),
        .out_32bit(SignImmD)
    );

    Shift_Left_2 sl2_branch (
        .in_data(SignImmD),
        .out_data(ShiftedImmD)
    );

    Adder_32bit Branch_Adder (
        .A(PCPlus4D),
        .B(ShiftedImmD),
        .Sum(PCBranchD)
    );

    assign PCJumpD = {PCPlus4D[31:28], InstrD[25:0], 2'b00};
endmodule