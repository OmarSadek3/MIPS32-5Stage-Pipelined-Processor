module EX_Stage (
    input  wire [31:0] RD1E,
    input  wire [31:0] RD2E,
    input  wire [4:0]  RsE,
    input  wire [4:0]  RtE,
    input  wire [4:0]  RdE,
    input  wire [31:0] SignImmE,
    
    // Control Signals
    input  wire        ALUSrcE,
    input  wire        RegDstE,
    input  wire [3:0]  ALUCtrlE,
    
    // Forwarding Signals & Data
    input  wire [1:0]  ForwardAE,
    input  wire [1:0]  ForwardBE,
    input  wire [31:0] ResultW,
    input  wire [31:0] ALUOutM,
    
    // Outputs to EX/MEM
    output wire [31:0] ALUOutE,
    output wire [31:0] WriteDataE,
    output wire [4:0]  WriteRegE
);
    wire [31:0] SrcAE, SrcBE;
    wire        ZeroE, NegativeE, CarryOutE, OverflowE;

    MUX_3to1_32bit ForwardA_MUX (
        .I0(RD1E),
        .I1(ResultW),
        .I2(ALUOutM),
        .sel(ForwardAE),
        .Y(SrcAE)
    );

    // مخرج الـ MUX ده هو نفسه WriteDataE عشان يحل الـ Hazard بتاع sw كمان
    MUX_3to1_32bit ForwardB_MUX (
        .I0(RD2E),
        .I1(ResultW),
        .I2(ALUOutM),
        .sel(ForwardBE),
        .Y(WriteDataE)
    );

    MUX_2to1_32bit ALUSrc_MUX (
        .I0(WriteDataE),
        .I1(SignImmE),
        .sel(ALUSrcE),
        .Y(SrcBE)
    );

    ALU_32bit alu (
        .A(SrcAE),
        .B(SrcBE),
        .ALU_Control(ALUCtrlE),
        .Result(ALUOutE),
        .Zero(ZeroE),
        .Negative(NegativeE),
        .CarryOut(CarryOutE),
        .Overflow(OverflowE)
    );

    MUX_2to1_5bit RegDst_MUX (
        .I0(RtE),
        .I1(RdE),
        .sel(RegDstE),
        .Y(WriteRegE)
    );
endmodule