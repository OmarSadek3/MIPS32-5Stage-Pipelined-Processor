module MUX_2to1_5bit (
    input  wire [4:0] I0,    
    input  wire [4:0] I1,    
    input  wire       sel,  
    output wire [4:0] Y     
);

    assign Y = sel ? I1 : I0;

endmodule