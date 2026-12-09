`timescale 1ns / 1ps

module txd_rxd_fsm_test();

    reg clk = 1'b0;
    wire rst = 1'b0;
    wire[7:0] tx_data;
    wire send;
    wire serial_line;
    wire [7:0] rx_data;
    wire received;
    
    read_file read_dut (
        .data(tx_data),
        .send(send)
    );
    
    fsm_rs232 txd_dut (
        .clk(clk),
        .rst(rst),
        .send(send),
        .data(tx_data),
        .txd(serial_line)
    );
    
    fsm_rxd rxd_dut (
        .clk(clk),
        .rst(rst),
        .rxd(serial_line),
        .data(rx_data),
        .received(received)
    );
    
    ascii_conv write_dut (
        .clk(clk),
        .data(rx_data),
        .received(received)
    );
    
    initial begin
        forever #1 clk = ~clk;
    end

endmodule
