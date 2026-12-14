module Instruction_Memory (
    input  wire [31:0] Read_Address,
    output wire [31:0] Instruction
);

    // Memory declaration: 64 words, each 32-bits wide
    reg [31:0] RAM [0:63];

    // Load instructions from external text file at the start of simulation
    initial begin
        $readmemh("fibonacci_bench.txt", RAM);
    end        

    // Asynchronous read logic with word alignment
    // Dividing by 4 by dropping the lower 2 address bits (Read_Address[31:2])
    assign Instruction = RAM[Read_Address[31:2]];

endmodule