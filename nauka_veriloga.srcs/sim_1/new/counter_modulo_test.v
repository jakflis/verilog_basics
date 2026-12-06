`timescale 1ns / 1ps

module counter_modulo_test();

    localparam N = 5;
    localparam WIDTH = $clog2(N);
    
    reg clk = 1'b0;
    reg ce = 1'b1;
    reg rst = 1'b0;
    wire [WIDTH-1:0] cnt;
    
    counter_modulo #(
        .N(N),
        .WIDTH(WIDTH)
    ) dut(
        .clk(clk),
        .rst(rst),
        .ce(ce),
        .cnt(cnt)
    );
    
    initial begin 
        forever #5 clk = ~clk;
    end
    
    initial begin
    repeat (10) @(negedge clk);
    ce = 0;
    repeat (5) @(negedge clk);
    ce = 1;
    repeat (5) @(negedge clk);
    rst = 1;
    repeat (3) @ (negedge clk);
    rst = 0;
    repeat (5) @(negedge clk);
    $finish;
    end
    
endmodule
