`timescale 1ns / 1ps

module file_fsm_test();

    reg clk = 1'b0;
    wire rst = 1'b0;
    wire [7:0] data;
    wire send;
    wire txd;
    
    initial begin
        forever #1 clk = ~clk;
    end
    
    read_file dut_read (
        .data(data),
        .send(send)
    );
    
    write_file dut_write (
        .txd(txd)
    );
    
    fsm_rs232 dut_rs232 (
        .clk(clk),
        .rst(rst),
        .send(send),
        .data(data),
        .txd(txd)
    );
      
endmodule
