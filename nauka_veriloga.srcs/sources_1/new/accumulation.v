`timescale 1ns / 1ps

module accumulation(
    input clk,
    input rst,
    input ce,
    input signed [12:0] A,
    output signed [20:0] Y    
    );
    
    reg signed [20:0] register; 
    wire signed [20:0] sum_nxt;
    
    accum_adder accumulator(
        .A(A),
        .B(register),
        .CE(ce),
        .S(sum_nxt)
    );
    
    always @(posedge clk) begin
        if (rst) begin
            register <= 21'sd0;
        end else if (ce) begin
            register <= sum_nxt;
        end
    end
    
    assign Y = register;
            
endmodule
