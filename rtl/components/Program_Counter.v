module Program_Counter (
    input  wire        clk,
    input  wire        rst,
    input  wire        en,      // Enable signal to control when the PC should update
    input  wire [31:0] PC_in,
    output reg  [31:0] PC_out
);

    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // The first address in Instruction Memory
            PC_out <= 32'h00000000; 
        end 
        else if (en) begin
            
            // Register the new address
            // This is the address of the next instruction to be executed
            
            PC_out <= PC_in;
        end
    end

endmodule