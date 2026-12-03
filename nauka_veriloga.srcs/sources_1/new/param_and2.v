`timescale 1ns / 1ps


module param_and2 #(
    parameter LENGTH = 8
    )
    (
    input [LENGTH-1:0] a,
    output y
    );
    wire [LENGTH-1:0] chain;
    assign chain[0]=a[0];
    
    genvar i;
    generate
        for(i=1; i<LENGTH; i=i+1) begin
            assign chain[i] = chain[i-1] & a[i];
        end
    endgenerate
    
    assign y = chain[LENGTH-1];
               
    
endmodule
