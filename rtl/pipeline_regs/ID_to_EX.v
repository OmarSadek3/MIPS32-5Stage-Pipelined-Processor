module ID_to_EX (
    input  wire        clk,
    input  wire        rst,
    input  wire        FlushE,
    
    // Control Signals (D -> E)
    input  wire        RegWriteD,
    input  wire        MemToRegD,
    input  wire        MemWriteD,
    input  wire [3:0]  ALUCtrlD,
    input  wire        ALUSrcD,
    input  wire        RegDstD,
    
    // Datapath Signals (D -> E)
    input  wire [31:0] RD1D,
    input  wire [31:0] RD2D,
    input  wire [4:0]  RsD,
    input  wire [4:0]  RtD,
    input  wire [4:0]  RdD,
    input  wire [31:0] SignImmD,
    
    // Outputs to EX Stage
    output reg         RegWriteE,
    output reg         MemToRegE,
    output reg         MemWriteE,
    output reg  [3:0]  ALUCtrlE,
    output reg         ALUSrcE,
    output reg         RegDstE,
    output reg  [31:0] RD1E,
    output reg  [31:0] RD2E,
    output reg  [4:0]  RsE,
    output reg  [4:0]  RtE,
    output reg  [4:0]  RdE,
    output reg  [31:0] SignImmE
);
   always @(posedge clk or posedge rst) begin
        if (rst) begin
            RegWriteE <= 1'b0;
            MemToRegE <= 1'b0;
            MemWriteE <= 1'b0;
            ALUCtrlE  <= 4'b0000;
            ALUSrcE   <= 1'b0;
            RegDstE   <= 1'b0;
            RD1E      <= 32'd0;
            RD2E      <= 32'd0;
            RsE       <= 5'd0;
            RtE       <= 5'd0;
            RdE       <= 5'd0;
            SignImmE  <= 32'd0;
        end
        else if (FlushE) begin
            RegWriteE <= 1'b0;
            MemToRegE <= 1'b0;
            MemWriteE <= 1'b0;
            ALUCtrlE  <= 4'b0000;
            ALUSrcE   <= 1'b0;
            RegDstE   <= 1'b0;
            RD1E      <= 32'd0;
            RD2E      <= 32'd0;
            RsE       <= 5'd0;
            RtE       <= 5'd0;
            RdE       <= 5'd0;
            SignImmE  <= 32'd0;
        end
        else begin
            RegWriteE <= RegWriteD;
            MemToRegE <= MemToRegD;
            MemWriteE <= MemWriteD;
            ALUCtrlE  <= ALUCtrlD;
            ALUSrcE   <= ALUSrcD;
            RegDstE   <= RegDstD;
            RD1E      <= RD1D;
            RD2E      <= RD2D;
            RsE       <= RsD;
            RtE       <= RtD;
            RdE       <= RdD;
            SignImmE  <= SignImmD;
        end
    end
endmodule