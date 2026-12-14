module MEM_Stage (
    input  wire        clk,
    input  wire        MemWriteM,
    
    input  wire [31:0] ALUOutM,
    input  wire [31:0] WriteDataM,
    output wire [31:0] ReadDataM
);
    Data_Memory dmem (
        .clk(clk),
        .MemWrite(MemWriteM),
        .Address(ALUOutM),
        .Write_Data(WriteDataM),
        .Read_Data(ReadDataM)
    );
endmodule