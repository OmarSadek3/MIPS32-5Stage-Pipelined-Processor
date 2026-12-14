module Shift_Left_2 (
    input  wire [31:0] in_data,
    output wire [31:0] out_data
);

    assign out_data = {in_data[29:0], 2'b00};

endmodule