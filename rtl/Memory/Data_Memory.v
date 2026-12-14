module Data_Memory (
    input  wire        clk,
    input  wire        MemWrite,    // Control signal to enable writing (from sw instruction)
    input  wire [31:0] Address,     // Memory address from ALU result
    input  wire [31:0] Write_Data,  // Data to be written (usually from Register File Read_data_2)
    output wire [31:0] Read_Data    // Data read from memory
);

    // 1. Declare the memory array

    // Here we define 256 words, each 32-bits wide (Total size = 1 KB)
    reg [31:0] memory [0:255];
    
    integer i;

    // 2. Initialize memory to zeros 
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 32'd0;
        end
    end

    // 3. Synchronous Write

    always @(posedge clk) begin
        if (MemWrite) begin
            // Word alignment: Drop the first 2 bits [2^32 Byte addresses to 2^30 Word addresses]
            memory[Address[31:2]] <= Write_Data;
        end
    end

    // 4. Asynchronous Read

    assign Read_Data = memory[Address[31:2]] ;

endmodule