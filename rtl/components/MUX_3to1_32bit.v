module MUX_3to1_32bit (
    input  wire [31:0] I0,    
    input  wire [31:0] I1,    
    input  wire [31:0] I2,    
    input  wire [1:0]    sel,  
    output wire [31:0] Y      
);

    assign Y = (sel == 2'b00) ? I0 : (sel == 2'b01) ? I1 : I2;

endmodule