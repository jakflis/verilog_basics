`timescale 1ns / 1ps

module matrix_mult(
    input clk,
    input ce,
    input signed [12:0] A,
    input signed [12:0] B,
    output signed [26:0] Y,
    output signed [26:0] Z
    );
    
    localparam signed [12:0] M00 = -13'sd2; 
    localparam signed [12:0] M01 = 13'sd37;
    localparam signed [12:0] M10 = 13'sd50;
    localparam signed [12:0] M11 = -13'sd180;
    wire signed [25:0] A00;
    wire signed [25:0] B01;
    wire signed [25:0] A10;
    wire signed [25:0] B11;
    
    matrix_multiplier u_A00 (
        .CLK(clk),
        .A(M00),
        .B(A),
        .CE(ce),
        .P(A00)
    );
    
    matrix_multiplier u_B01 (
        .CLK(clk),
        .A(M01),
        .B(B),
        .CE(ce),
        .P(B01)
    );
    
    matrix_multiplier u_A10 (
        .CLK(clk),
        .A(M10),
        .B(A),
        .CE(ce),
        .P(A10)
    );
    
    matrix_multiplier u_B11 (
        .CLK(clk),
        .A(M11),
        .B(B),
        .CE(ce),
        .P(B11)
    );
  
    matrix_adder u_Y (
        .A(A00),
        .B(B01),
        .CLK(clk),
        .CE(ce),
        .S(Y)
   );
   
   matrix_adder u_Z (
        .A(A10),
        .B(B11),
        .CLK(clk),
        .CE(ce),
        .S(Z)
   );
        
   
    
endmodule
