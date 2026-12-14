module Register_File (
    input             clk,
    input             rst,
    
    // Inputs
    input      [4:0]  Read_register_1,
    input      [4:0]  Read_register_2,
    input      [4:0]  Write_register,
    input      [31:0] Write_data,
    input             RegWrite,
    
    // Outputs
    output     [31:0] Read_data_1,
    output     [31:0] Read_data_2
);

    // 1. Register Array Declaration (The Memory)
    // 32 registers, each 32-bits wide

    reg [31:0] registers [0:31];
    
    integer i;

    // Writing Data
    // Writing happens ONLY on the negative edge of the clock

    always @(negedge clk or posedge rst) begin
        if (rst) begin
            
            // Reset all registers to 0

            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'd0;
            end
        end 
        else begin

            // Write only if Enable is HIGH AND the target is NOT Register 0
            if (RegWrite && (Write_register != 5'd0)) begin
                registers[Write_register] <= Write_data;
            end
        end
    end

    // Reading happens continuously (asynchronous read)
    // Forcing Register 0 to always output 0 as a hardware safety measure
    assign Read_data_1 = (Read_register_1 == 5'd0) ? 32'd0 : registers[Read_register_1];
    assign Read_data_2 = (Read_register_2 == 5'd0) ? 32'd0 : registers[Read_register_2];

endmodule