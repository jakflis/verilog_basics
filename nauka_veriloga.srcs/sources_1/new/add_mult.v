`timescale 1ns / 1ps

module add_mult(
    input clk,
    input ce,
    input signed [17:0] A,
    input signed [7:0] B,
    input signed [11:0] C,
    input signed [7:0] D,
    input signed [13:0] E,
    input signed [18:0] F,
    output signed [36:0] Y
    );
    
    wire signed [12:0] B_ext = {B, 5'b0};
    wire signed [18:0] sum_AB;
    wire signed [11:0] C_delayed;
    wire signed [30:0] XC;
    wire signed [10:0] D_ext = {D, 3'b0};
    wire signed [14:0] sum_DE;
    wire signed [17:0] E_ext = {E, 4'b0};
    wire signed [19:0] sum_EF;
    wire signed [34:0] DEF;
    wire signed [35:0] DEF_ext = {DEF, 1'b0};
    
    add_AB AB_adder(
        .A(A),
        .B(B_ext),
        .CLK(clk),
        .CE(ce),
        .S(sum_AB)
    );
    
    delay_line #(
        .N(12),
        .DELAY(2)
    ) delay_on_c (
        .clk(clk),
        .ce(ce),
        .idata(C),
        .odata(C_delayed)
    );
    
    mult_XC XC_multiplier(
        .CLK(clk),
        .A(sum_AB),
        .B(C_delayed),
        .CE(ce),
        .P(XC)
    );
    
    add_DE DE_adder(
        .A(D_ext),
        .B(E),
        .CLK(clk),
        .CE(ce),
        .S(sum_DE)
    );
    
    add_EF EF_adder(
        .A(E_ext),
        .B(F),
        .CLK(clk),
        .CE(ce),
        .S(sum_EF)
    );
    
    mult_sumDEsumEF DEF_multiplier(
        .CLK(clk),
        .A(sum_DE),
        .B(sum_EF),
        .CE(ce),
        .P(DEF)
    );
    
    add_XC_DEF XCDEF_adder(
        .A(XC),
        .B(DEF_ext),
        .CLK(clk),
        .CE(ce),
        .S(Y)
    );
    
   
endmodule
