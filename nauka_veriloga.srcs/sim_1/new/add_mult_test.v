`timescale 1ns / 1ps

module add_mult_test( );

    reg clk = 1'b0;
    reg ce = 1'b1;
    reg signed [17:0] A;
    reg signed [7:0] B;
    reg signed [11:0] C;
    reg signed [7:0] D;
    reg signed [13:0] E;
    reg signed [18:0] F;
    wire signed [36:0] Y;
    
    add_mult dut (
        .clk(clk),
        .ce(ce),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .E(E),
        .F(F),
        .Y(Y)
    );
    
    initial begin
        forever #1 clk = ~clk;
    end
    
    initial begin
        
        A = -18'sd25687;  
        B = 8'sd59;       
        C = -12'sd630;    
        D = 8'sd36;       
        E = -14'sd3200;   
        F = 19'sd68895;   
        @(negedge clk);

        
        A = 18'sd256;    
        B = 8'sd16;       
        C = 12'sd384;     
        D = 8'sd4;        
        E = 14'sd32;     
        F = 19'sd1024;    
        @(negedge clk);

        
        A = -18'sd640;    
        B = 8'sd4;        
        C = 12'sd512;     
        D = -8'sd6;       
        E = 14'sd80;      
        F = -19'sd256;    
        @(negedge clk);

        
        A = 18'sd128;     
        B = 8'sd4;        
        C = -12'sd64;     
        D = 8'sd1;        
        E = 14'sd8;       
        F = 19'sd128;     
        @(negedge clk);

        repeat(10) @(posedge clk);
        $finish;
    end
    
endmodule
