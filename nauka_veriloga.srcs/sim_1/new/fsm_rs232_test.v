`timescale 1ns / 1ps

module fsm_rs232_test();

    reg clk=1'b0;
    reg rst=1'b0;
    reg send=1'b0;
    reg [7:0]data = 8'b10101100;
    wire txd;
    
    fsm_rs232 dut(
        .clk(clk),
        .rst(rst),
        .send(send),
        .data(data),
        .txd(txd)
    );

    initial begin
        forever #5 clk = ~clk;
    end
    
    initial begin
        rst = 1'b1;
        repeat(2) @(negedge clk);
        rst = 1'b0;
        repeat(2) @(negedge clk);
        send = 1'b1;
        repeat(2) @(negedge clk);
        rst = 1'b1;
        repeat(2) @(negedge clk);
        rst = 1'b0;
        repeat(2) @(negedge clk);
        send = 1'b0;
        repeat(2) @(negedge clk);
        send = 1'b1;
        repeat(15) @(negedge clk);
        $finish;
    end               

endmodule
