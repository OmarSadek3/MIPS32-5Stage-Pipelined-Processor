module MEM_to_WB (
    input  wire        clk,
    input  wire        rst,
    
    // Control Signals (M -> W)
    input  wire        RegWriteM,
    input  wire        MemToRegM,
    
    // Datapath Signals (M -> W)
    input  wire [31:0] ALUOutM,
    input  wire [31:0] ReadDataM,
    input  wire [4:0]  WriteRegM,
    
    // Outputs to WB Stage
    output reg         RegWriteW,
    output reg         MemToRegW,
    output reg  [31:0] ALUOutW,
    output reg  [31:0] ReadDataW,
    output reg  [4:0]  WriteRegW
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            RegWriteW <= 1'b0;
            MemToRegW <= 1'b0;
            ALUOutW   <= 32'd0;
            ReadDataW <= 32'd0;
            WriteRegW <= 5'd0;
        end
        else begin
            RegWriteW <= RegWriteM;
            MemToRegW <= MemToRegM;
            ALUOutW   <= ALUOutM;
            ReadDataW <= ReadDataM;
            WriteRegW <= WriteRegM;
        end
    end
endmodule