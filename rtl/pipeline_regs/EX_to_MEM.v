module EX_to_MEM (
    input  wire        clk,
    input  wire        rst,
    
    // Control Signals (E -> M)
    input  wire        RegWriteE,
    input  wire        MemToRegE,
    input  wire        MemWriteE,
    
    // Datapath Signals (E -> M)
    input  wire [31:0] ALUOutE,
    input  wire [31:0] WriteDataE,
    input  wire [4:0]  WriteRegE,
    
    // Outputs to MEM Stage
    output reg         RegWriteM,
    output reg         MemToRegM,
    output reg         MemWriteM,
    output reg  [31:0] ALUOutM,
    output reg  [31:0] WriteDataM,
    output reg  [4:0]  WriteRegM
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            RegWriteM  <= 1'b0;
            MemToRegM  <= 1'b0;
            MemWriteM  <= 1'b0;
            ALUOutM    <= 32'd0;
            WriteDataM <= 32'd0;
            WriteRegM  <= 5'd0;
        end
        else begin
            RegWriteM  <= RegWriteE;
            MemToRegM  <= MemToRegE;
            MemWriteM  <= MemWriteE;
            ALUOutM    <= ALUOutE;
            WriteDataM <= WriteDataE;
            WriteRegM  <= WriteRegE;
        end
    end
endmodule