module Main_Control (
    input  wire [5:0] Opcode,
    output reg        RegDst,
    output reg        ALUSrc,
    output reg        MemToReg,
    output reg        RegWrite,
    output reg        MemWrite,
    output reg        Branch,
    output reg  [1:0] ALUOp,
    output reg        Jump
);

    // Behavioral implementation of the Main Control Unit Truth Table
    always @(*) begin
        // Default all signals to 0 to prevent unintentional latches
        RegDst   = 1'b0;
        ALUSrc   = 1'b0;
        MemToReg = 1'b0;
        RegWrite = 1'b0;
        MemWrite = 1'b0;
        Branch   = 1'b0;
        ALUOp    = 2'b00;
        Jump     = 1'b0;

        case (Opcode)
            6'b000000: begin // R-Type (add, sub, and, or, slt)
                RegDst   = 1'b1;
                ALUSrc   = 1'b0;
                MemToReg = 1'b0;
                RegWrite = 1'b1;
                ALUOp    = 2'b10;
            end
            
            6'b100011: begin // lw (Load Word)
                RegDst   = 1'b0;
                ALUSrc   = 1'b1;
                MemToReg = 1'b1;
                RegWrite = 1'b1;
                ALUOp    = 2'b00;
            end
            
            6'b101011: begin // sw (Store Word)
                // RegDst and MemToReg are Don't Cares 
                ALUSrc   = 1'b1;
                MemWrite = 1'b1;
                ALUOp    = 2'b00;
            end
            
            6'b000100: begin // beq (Branch on Equal)
                // RegDst and MemToReg are Don't Cares 
                ALUSrc   = 1'b0;
                Branch   = 1'b1;
                ALUOp    = 2'b01;
            end
            
            6'b001000: begin // addi (Add Immediate)
                RegDst   = 1'b0;
                ALUSrc   = 1'b1;
                MemToReg = 1'b0;
                RegWrite = 1'b1;
                ALUOp    = 2'b00;
            end
            
            6'b000010: begin // j (Jump)
                // Most signals are Don't Cares
                Jump     = 1'b1;
            end
            
            default: begin
                // If Opcode is not recognized, all control signals remain 0
            end
        endcase
    end

endmodule