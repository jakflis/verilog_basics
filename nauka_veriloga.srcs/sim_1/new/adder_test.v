`timescale 1ns / 1ps

module adder_test( );
    reg clk = 1'b0;
    reg ce = 1'b1;
    reg signed [17:0] A, B, C;
    wire signed [17:0] Y;
    
    adder dut(
        .clk(clk),
        .ce(ce),
        .A(A),
        .B(B),
        .C(C),
        .Y(Y)
    );
    
    initial begin 
        forever #5 clk = ~ clk;
    end
    
    initial begin 
        A = 18'sd21198;
        B = -18'sd51605;
        C = 18'sd37049;
        
        #200 $finish;
    end  

endmodule
