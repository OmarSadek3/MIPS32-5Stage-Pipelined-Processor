module ALU_Control (
    input  wire [1:0] ALUOp,       // 2-bit control signal from Main Control Unit
    input  wire [5:0] Funct,       // 6-bit function field from Instruction[5:0]
    output reg  [3:0] ALUCtrl      // 4-bit control signal sent to the ALU
);


    always @(*) begin
        case (ALUOp)
            2'b00: begin
                
					 // Load/Store instructions need address calculation (Addition)
                
					 ALUCtrl = 4'b0010; 
            end
            
            2'b01: begin
                
					 // Branch instructions need comparison (Subtraction)
                
					 ALUCtrl = 4'b0110; 
            end
            
            2'b10: begin
                
					 // R-Type instructions depend on the Funct field
					 
                case (Funct)
                    6'b100000: ALUCtrl = 4'b0010; // add
                    6'b100010: ALUCtrl = 4'b0110; // sub
                    6'b100100: ALUCtrl = 4'b0000; // and
                    6'b100101: ALUCtrl = 4'b0001; // or
                    6'b101010: ALUCtrl = 4'b0111; // slt
                    6'b100111: ALUCtrl = 4'b1100; // nor
                    default:   ALUCtrl = 4'b0000; 
                endcase
            end
            
            default: begin
               
                ALUCtrl = 4'b0000;
            end
        endcase
    end

endmodule