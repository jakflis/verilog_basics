`timescale 1ns / 1ps

module adder(
    input  clk,
    input  ce,
    input  signed [17:0] A,
    input  signed [17:0] B,
    input  signed [17:0] C,
    output signed [17:0] Y
    );
    
    wire signed [18:0] sum;
    wire signed [17:0] c_delayed;
    wire signed [36:0] result;
    
    c_addsub_0 ip_adder (
        .A(A),
        .B(B),
        .CLK(clk),
        .CE(ce),
        .S(sum)
    );
    
    delay_line #(
        .N(18),
        .DELAY(2)
    ) delay_c (
        .clk(clk),
        .ce(ce),
        .idata(C),
        .odata(c_delayed)
    );
    
    mult_gen_0 ip_multiplier (
        .CLK(clk),
        .A(sum),
        .B(c_delayed),
        .CE(ce),
        .P(result)
    );
        
    assign Y = result[33:16];

endmodule
