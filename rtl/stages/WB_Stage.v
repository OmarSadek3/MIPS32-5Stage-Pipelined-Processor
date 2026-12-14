module WB_Stage (
    input  wire [31:0] ALUOutW,
    input  wire [31:0] ReadDataW,
    input  wire        MemToRegW,
    output wire [31:0] ResultW
);
    MUX_2to1_32bit MemToReg_MUX (
        .I0(ALUOutW),
        .I1(ReadDataW),
        .sel(MemToRegW),
        .Y(ResultW)
    );
endmodule