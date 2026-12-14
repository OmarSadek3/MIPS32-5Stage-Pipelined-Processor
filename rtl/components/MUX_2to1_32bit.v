module MUX_2to1_32bit (
    input  wire [31:0] I0,    
    input  wire [31:0] I1,    
    input  wire        sel,  
    output wire [31:0] Y      
);

    assign Y = sel ? I1 : I0;

endmodule