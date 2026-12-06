`timescale 1ns / 1ps

module counter_modulo #(
    parameter N = 3,
    parameter WIDTH = $clog2(N)
    )(
    input clk,
    input ce,
    input rst,
    output [WIDTH-1:0]cnt
    );
    
    reg [WIDTH-1:0] val=0;
    
    always @(posedge clk) begin
        if (rst) val <= 0;
        else if (ce) begin 
            if (val == N-1)
                val <= 0;
            else
                val <= val+1;
        end
    end
        
    assign cnt = val;
    
endmodule
