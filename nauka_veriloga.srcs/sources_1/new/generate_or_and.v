`timescale 1ns / 1ps

module and2(
    input wire a,
    input wire b,
    output wire y
    );
    assign y = a & b;
endmodule
    
module or2(
    input wire a,
    input wire b,
    output wire y
    );
    assign y= a | b;
endmodule
    
module generate_or_and #(
    parameter GATES = 8
    )(
    input wire [GATES-1:0] x,
    input wire [GATES-1:0] y,
    output wire z
    );
    
    localparam LEVELS = $clog2(GATES);
    wire [GATES-1:0] level [0:LEVELS];
    
    genvar i, j;
    generate
        for (i=0; i<GATES; i= i+1) begin
            and2 u_and(
                .a(x[i]),
                .b(y[i]),
                .y(level[0][i])
            );
        end
    
        for (j=1; j <= LEVELS; j=j+1) begin
            for(i=0; i< (GATES>>j); i=i+1) begin
                if(j%2) begin
                    or2 u_or (
                        .a(level[j-1][2*i]),
                        .b(level[j-1][2*i+1]),
                        .y(level[j][i])
                    );
                end else begin 
                and2 u_and (
                    .a(level[j-1][2*i]),
                    .b(level[j-1][2*i+1]),
                    .y(level[j][i])
                );
                end
            end
        end
    endgenerate
    
    assign z = level[LEVELS][0];
    
endmodule
