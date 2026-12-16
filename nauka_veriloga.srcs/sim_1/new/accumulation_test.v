`timescale 1ns / 1ps

module accumulation_test();

    reg clk = 1'b0;
    reg rst = 1'b1;
    reg ce = 1'b1;
    reg signed [12:0] A = 13'sd0;
    wire signed [20:0] Y;
    
    accumulation dut(
        .clk(clk),
        .rst(rst),
        .ce(ce),
        .A(A),
        .Y(Y)
    );
    
    initial begin
        forever #1 clk = ~clk;
    end
    
    initial begin
        
        @(negedge clk);
        rst = 1'b0;
        
        A = 13'sd168;
        @(negedge clk);
        
        A = -13'sd52;
        @(negedge clk);
        
        rst = 1'b1;
        @(negedge clk);
        
        rst = 1'b0;
        A = 13'sd168;
        @(negedge clk);
        
        A = -13'sd52;
        @(negedge clk);
        
        A = 13'sd1602;
        @(negedge clk);
        
        A = -13'sd808;
        @(negedge clk);
        
        A = 13'sd401;
        @(negedge clk);
        
        A = -13'sd1932;
        @(negedge clk);
        
        A = 13'sd8;
        @(negedge clk);
        
        A = 13'sd3200;
        @(negedge clk);
        
        A = -13'sd251;
        @(negedge clk);
        
        A = 13'sd68;
        @(negedge clk);
       
        $finish;
    end
        

endmodule
