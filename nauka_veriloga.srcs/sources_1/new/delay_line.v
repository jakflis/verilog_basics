`timescale 1ns / 1ps

module delay_line #(
    parameter N = 8,
    parameter DELAY = 2
    )
    (
    input clk,
    input ce,
    input [N-1:0] idata,
    output [N-1:0] odata
    );
    
    wire [N-1:0] tdata [DELAY:0];
    
    assign tdata[0] = idata;
    
    genvar i;
    generate
        for (i=0; i < DELAY; i = i+1) begin
            delay_reg #(
                .N(N)
            ) dut_reg (
                .clk(clk),
                .ce(ce),
                .d(tdata[i]),
                .q(tdata[i+1])
                );
        end
    endgenerate 
    assign odata = tdata[DELAY];
        
endmodule
