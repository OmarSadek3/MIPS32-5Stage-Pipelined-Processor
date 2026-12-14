module IF_to_ID (
    input  wire        clk,
    input  wire        rst,
    input  wire        StallD,
    input  wire        FlushD,
    input  wire [31:0] InstrF,
    input  wire [31:0] PCPlus4F,
    output reg  [31:0] InstrD,
    output reg  [31:0] PCPlus4D
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            InstrD   <= 32'd0;
            PCPlus4D <= 32'd0;
        end
        else if (~StallD) begin
            if (FlushD) begin
                InstrD   <= 32'd0; // NOP
                PCPlus4D <= 32'd0;
            end
            else begin
                InstrD   <= InstrF;
                PCPlus4D <= PCPlus4F;
            end
        end
    end
endmodule