module ALU_32bit (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Control,
    output reg  [31:0] Result,
    output wire        Zero,
    output wire        Negative,
    output wire        CarryOut,
    output wire        Overflow
);

    
    // 1. Two's Complement (Bnegate & CarryIn)

    wire is_sub = (ALU_Control == 4'b0110) || (ALU_Control == 4'b0111);
    
    wire [31:0] B_eff = is_sub ? ~B : B;

    wire CarryIn = is_sub;


    // 2. 32-bit Adder/Subtractor
 
    wire [31:0] AddSub_Result = A + B_eff + CarryIn;

    // 3. Overflow Flag

    wire Cin31  = A[31] ^ B_eff[31] ^ AddSub_Result[31];
                        // the equations are in page 74 in the Lecture notes
   
    wire Cout31 = (A[31] & B_eff[31]) | (Cin31 & (A[31] ^ B_eff[31]));
    

    assign Overflow = Cin31 ^ Cout31;
    assign CarryOut = Cout31;

    
    // 4. SLT (Set XOR Overflow)

    wire Set = AddSub_Result[31];
    wire less_than = Set ^ Overflow;

    // 5. ALU Result Multiplexer
    always @(*) begin
        case (ALU_Control)
            4'b0000: Result = A & B;                        // AND
            4'b0001: Result = A | B;                        // OR
            4'b0010: Result = AddSub_Result;                // ADD
            4'b0110: Result = AddSub_Result;                // SUB
            4'b0111: Result = less_than ? 32'd1 : 32'd0;    // SLT 
            4'b1100: Result = ~(A | B);                     // NOR
            default: Result = 32'd0;                        // Default
        endcase
    end

    
    // 6. Zero and Negative Flags
    
    assign Zero = (Result == 32'd0);    // Noring for (A - B) result 
    assign Negative = Result[31];       // most significant bit indicates negative in 2's complement

endmodule