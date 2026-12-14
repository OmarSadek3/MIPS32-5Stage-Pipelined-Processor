module Hazard_Unit (
    // From Decode Stage
    input  wire [4:0] RsD,
    input  wire [4:0] RtD,
    input  wire       BranchD,
    
    // From Execute Stage
    input  wire [4:0] RsE,
    input  wire [4:0] RtE,
    input  wire [4:0] WriteRegE,
    input  wire       RegWriteE,
    input  wire       MemToRegE,
    
    // From Memory Stage
    input  wire [4:0] WriteRegM,
    input  wire       RegWriteM,
    input  wire       MemToRegM,
    
    // From Writeback Stage
    input  wire [4:0] WriteRegW,
    input  wire       RegWriteW,
    
    // Control Outputs
    output wire       StallF,
    output wire       StallD,
    output wire       ForwardAD,
    output wire       ForwardBD,
    output wire       FlushE,
    output reg  [1:0] ForwardAE,
    output reg  [1:0] ForwardBE
);

    /*  ================ الكود الأصلي (مقفول مؤقتًا) ================
    wire lwstall, branchstall;

    always @(*) begin
        if ((RsE != 5'd0) && (RsE == WriteRegM) && RegWriteM)
            ForwardAE = 2'b10;
        else if ((RsE != 5'd0) && (RsE == WriteRegW) && RegWriteW)
            ForwardAE = 2'b01;
        else
            ForwardAE = 2'b00;

        if ((RtE != 5'd0) && (RtE == WriteRegM) && RegWriteM)
            ForwardBE = 2'b10;
        else if ((RtE != 5'd0) && (RtE == WriteRegW) && RegWriteW)
            ForwardBE = 2'b01;
        else
            ForwardBE = 2'b00;
    end

    assign ForwardAD = (RsD != 5'd0) && (RsD == WriteRegM) && RegWriteM;
    assign ForwardBD = (RtD != 5'd0) && (RtD == WriteRegM) && RegWriteM;

    assign lwstall = ((RsD == RtE) || (RtD == RtE)) && MemToRegE;

    assign branchstall = (BranchD && RegWriteE && ((WriteRegE == RsD) || (WriteRegE == RtD))) ||
                         (BranchD && MemToRegM && ((WriteRegM == RsD) || (WriteRegM == RtD)));

    assign StallF = lwstall || branchstall;
    assign StallD = lwstall || branchstall;
    assign FlushE = lwstall || branchstall;
    ============================================================== */

    // ================ نسخة Stall-Only للقياس ================
    always @(*) begin
        ForwardAE = 2'b00;
        ForwardBE = 2'b00;
    end

    assign ForwardAD = 1'b0;
    assign ForwardBD = 1'b0;

    wire data_hazard_stall =
        ((RsD != 5'd0) && (((RsD == WriteRegE) && RegWriteE) || ((RsD == WriteRegM) && RegWriteM))) ||
        ((RtD != 5'd0) && (((RtD == WriteRegE) && RegWriteE) || ((RtD == WriteRegM) && RegWriteM)));

    assign StallF = data_hazard_stall;
    assign StallD = data_hazard_stall;
    assign FlushE = data_hazard_stall;

endmodule