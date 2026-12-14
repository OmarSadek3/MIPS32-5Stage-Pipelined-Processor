module Sign_Extend (
    input  wire [15:0] in_16bit,
    output wire [31:0] out_32bit
);
    assign out_32bit = {{16{in_16bit[15]}}, in_16bit};

endmodule