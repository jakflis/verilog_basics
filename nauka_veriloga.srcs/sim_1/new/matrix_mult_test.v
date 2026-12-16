`timescale 1ns / 1ps

module matrix_mult_test();

    reg clk = 1'b0;
    reg ce = 1'b1;
    reg signed [12:0] A;
    reg signed [12:0] B;
    wire signed [26:0] Y;
    wire signed [26:0] Z;
    
    matrix_mult u_matrix_mult(
        .clk(clk),
        .ce(ce),
        .A(A),
        .B(B),
        .Y(Y),
        .Z(Z)
    );
        
    initial begin
        forever #1 clk = ~clk;
    end
    
    initial begin
       
        A = 13'sd0;    
        B = 13'sd0;     
        #10;

        
        A = 13'sd16;    
        B = 13'sd0;     
        #10;

        
        A = 13'sd0;     
        B = 13'sd16;    
        #10;

        
        A = 13'sd8;     
        B = -13'sd4;    
        #10;

        
        A = 13'sd160;   
        B = -13'sd80;   
        #10;

        
        A = 13'sd4095;  
        B = 13'sd4095;  
        #10;

       
        A = -13'sd4096; 
        B = -13'sd4096; 
        #10;

        
        A = 13'sd4095;  
        B = -13'sd4096; 
        #10;

        $finish;
    end

endmodule
