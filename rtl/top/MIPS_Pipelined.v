module MIPS_Pipelined (
    input wire clk,
    input wire reset,
    output wire [31:0] PCF_out,
    output wire [31:0] ResultW_out
);

    // ========================================================
    // Wires Declaration
    // ========================================================
    // Fetch Stage Wires
    wire [31:0] InstrF, PCPlus4F;

    // Decode Stage Wires
    wire [31:0] InstrD, PCPlus4D;
    wire        RegWriteD, MemToRegD, MemWriteD, ALUSrcD, RegDstD, BranchD, JumpD, PCSrcD;
    wire [3:0]  ALUCtrlD;
    wire [31:0] RD1D, RD2D, SignImmD, PCBranchD, PCJumpD;
    wire [4:0]  RsD, RtD, RdD;
    wire        FlushD;

    // Execute Stage Wires
    wire        RegWriteE, MemToRegE, MemWriteE, ALUSrcE, RegDstE;
    wire [3:0]  ALUCtrlE;
    wire [31:0] RD1E, RD2E, SignImmE;
    wire [4:0]  RsE, RtE, RdE;
    wire [31:0] ALUOutE, WriteDataE;
    wire [4:0]  WriteRegE;

    // Memory Stage Wires
    wire        RegWriteM, MemToRegM, MemWriteM;
    wire [31:0] ALUOutM, WriteDataM, ReadDataM;
    wire [4:0]  WriteRegM;

    // Writeback Stage Wires
    wire        RegWriteW, MemToRegW;
    wire [31:0] ALUOutW, ReadDataW, ResultW;
    wire [4:0]  WriteRegW;

    // Hazard Unit Wires
    wire        StallF, StallD, ForwardAD, ForwardBD, FlushE;
    wire [1:0]  ForwardAE, ForwardBE;

    // ========================================================
    // 1. Fetch Stage
    // ========================================================
    IF_Stage if_stage (
        .clk(clk),
        .rst(reset),
        .StallF(StallF),
        .PCSrcD(PCSrcD),
        .JumpD(JumpD),
        .PCBranchD(PCBranchD),
        .PCJumpD(PCJumpD),
        .InstrF(InstrF),
        .PCPlus4F(PCPlus4F)
    );

    // ========================================================
    // IF to ID Pipeline Register
    // ========================================================
    assign FlushD = PCSrcD | JumpD;

    IF_to_ID if_id_reg (
        .clk(clk),
        .rst(reset),
        .StallD(StallD),
        .FlushD(FlushD),
        .InstrF(InstrF),
        .PCPlus4F(PCPlus4F),
        .InstrD(InstrD),
        .PCPlus4D(PCPlus4D)
    );

    // ========================================================
    // 2. Decode Stage
    // ========================================================
    ID_Stage id_stage (
        .clk(clk),
        .rst(reset),
        .InstrD(InstrD),
        .PCPlus4D(PCPlus4D),
        .ResultW(ResultW),
        .WriteRegW(WriteRegW),
        .RegWriteW(RegWriteW),
        .ALUOutM(ALUOutM),
        .ForwardAD(ForwardAD),
        .ForwardBD(ForwardBD),
        .RegWriteD(RegWriteD),
        .MemToRegD(MemToRegD),
        .MemWriteD(MemWriteD),
        .ALUCtrlD(ALUCtrlD),
        .ALUSrcD(ALUSrcD),
        .RegDstD(RegDstD),
        .BranchD(BranchD),
        .JumpD(JumpD),
        .PCSrcD(PCSrcD),
        .RD1D(RD1D),
        .RD2D(RD2D),
        .RsD(RsD),
        .RtD(RtD),
        .RdD(RdD),
        .SignImmD(SignImmD),
        .PCBranchD(PCBranchD),
        .PCJumpD(PCJumpD)
    );

    // ========================================================
    // ID to EX Pipeline Register
    // ========================================================
    ID_to_EX id_ex_reg (
        .clk(clk),
        .rst(reset),
        .FlushE(FlushE),
        .RegWriteD(RegWriteD),
        .MemToRegD(MemToRegD),
        .MemWriteD(MemWriteD),
        .ALUCtrlD(ALUCtrlD),
        .ALUSrcD(ALUSrcD),
        .RegDstD(RegDstD),
        .RD1D(RD1D),
        .RD2D(RD2D),
        .RsD(RsD),
        .RtD(RtD),
        .RdD(RdD),
        .SignImmD(SignImmD),
        .RegWriteE(RegWriteE),
        .MemToRegE(MemToRegE),
        .MemWriteE(MemWriteE),
        .ALUCtrlE(ALUCtrlE),
        .ALUSrcE(ALUSrcE),
        .RegDstE(RegDstE),
        .RD1E(RD1E),
        .RD2E(RD2E),
        .RsE(RsE),
        .RtE(RtE),
        .RdE(RdE),
        .SignImmE(SignImmE)
    );

    // ========================================================
    // 3. Execute Stage
    // ========================================================
    EX_Stage ex_stage (
        .RD1E(RD1E),
        .RD2E(RD2E),
        .RsE(RsE),
        .RtE(RtE),
        .RdE(RdE),
        .SignImmE(SignImmE),
        .ALUSrcE(ALUSrcE),
        .RegDstE(RegDstE),
        .ALUCtrlE(ALUCtrlE),
        .ForwardAE(ForwardAE),
        .ForwardBE(ForwardBE),
        .ResultW(ResultW),
        .ALUOutM(ALUOutM),
        .ALUOutE(ALUOutE),
        .WriteDataE(WriteDataE),
        .WriteRegE(WriteRegE)
    );

    // ========================================================
    // EX to MEM Pipeline Register
    // ========================================================
    EX_to_MEM ex_mem_reg (
        .clk(clk),
        .rst(reset),
        .RegWriteE(RegWriteE),
        .MemToRegE(MemToRegE),
        .MemWriteE(MemWriteE),
        .ALUOutE(ALUOutE),
        .WriteDataE(WriteDataE),
        .WriteRegE(WriteRegE),
        .RegWriteM(RegWriteM),
        .MemToRegM(MemToRegM),
        .MemWriteM(MemWriteM),
        .ALUOutM(ALUOutM),
        .WriteDataM(WriteDataM),
        .WriteRegM(WriteRegM)
    );

    // ========================================================
    // 4. Memory Stage
    // ========================================================
    MEM_Stage mem_stage (
        .clk(clk),
        .MemWriteM(MemWriteM),
        .ALUOutM(ALUOutM),
        .WriteDataM(WriteDataM),
        .ReadDataM(ReadDataM)
    );

    // ========================================================
    // MEM to WB Pipeline Register
    // ========================================================
    MEM_to_WB mem_wb_reg (
        .clk(clk),
        .rst(reset),
        .RegWriteM(RegWriteM),
        .MemToRegM(MemToRegM),
        .ALUOutM(ALUOutM),
        .ReadDataM(ReadDataM),
        .WriteRegM(WriteRegM),
        .RegWriteW(RegWriteW),
        .MemToRegW(MemToRegW),
        .ALUOutW(ALUOutW),
        .ReadDataW(ReadDataW),
        .WriteRegW(WriteRegW)
    );

    // ========================================================
    // 5. Writeback Stage
    // ========================================================
    WB_Stage wb_stage (
        .ALUOutW(ALUOutW),
        .ReadDataW(ReadDataW),
        .MemToRegW(MemToRegW),
        .ResultW(ResultW)
    );

    // ========================================================
    // Hazard Detection & Forwarding Unit
    // ========================================================
    Hazard_Unit hazard_unit (
        .RsD(RsD),
        .RtD(RtD),
        .BranchD(BranchD),
        .RsE(RsE),
        .RtE(RtE),
        .WriteRegE(WriteRegE),
        .RegWriteE(RegWriteE),
        .MemToRegE(MemToRegE),
        .WriteRegM(WriteRegM),
        .RegWriteM(RegWriteM),
        .MemToRegM(MemToRegM),
        .WriteRegW(WriteRegW),
        .RegWriteW(RegWriteW),
        .StallF(StallF),
        .StallD(StallD),
        .ForwardAD(ForwardAD),
        .ForwardBD(ForwardBD),
        .FlushE(FlushE),
        .ForwardAE(ForwardAE),
        .ForwardBE(ForwardBE)
    );
	 
	assign PCF_out     = PCPlus4F;
assign ResultW_out = ResultW;

endmodule