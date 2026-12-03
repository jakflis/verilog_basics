`timescale 1ns / 1ps

module param_and2_test(
    );
    localparam LENGTH = 8;
    reg [LENGTH-1:0] a;
    wire y;
    integer i;
    
    param_and2 #(
        .LENGTH(LENGTH)
    )
    dut (
        .a(a),
        .y(y)
    );
    
    initial begin 
        for (i=0; i< (1<<LENGTH); i=i+1) begin
            a = i;
            #10;
        end
        $finish;
    end
    
endmodule
