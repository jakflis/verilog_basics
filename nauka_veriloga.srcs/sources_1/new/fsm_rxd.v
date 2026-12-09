`timescale 1ns / 1ps

module fsm_rxd(
    input wire clk,
    input wire rst,
    input wire rxd,
    output wire [7:0]data,
    output wire received
    );
    
    localparam [1:0] IDLE = 2'd0, RECEIVING = 2'd1, STOP = 2'd2;
    reg [1:0] state = IDLE;
    reg [2:0] bit_cnt = 3'd0;
    reg [7:0] r_data = 8'd0;
    reg r_received = 1'b0;
    
    assign data = r_data;
    assign received = r_received;
    
    always @(posedge clk) begin
        if(rst) begin
            state <= IDLE;
            r_data <= 8'd0;
            bit_cnt <= 3'd0;
            r_received <= 1'd0;
        end else begin 
            case (state)
                IDLE: begin
                    r_received <= 1'd0;
                    if (rxd == 1'b1) begin
                        state <= RECEIVING;
                        bit_cnt <= 3'd0;
                    end
                end
                RECEIVING: begin
                    r_data[bit_cnt] <= rxd;
                    if(bit_cnt == 3'd7) begin
                        r_received <= 1'd1;
                        state <= STOP;
                    end else begin
                        bit_cnt <= bit_cnt +1'd1;
                    end
                end
                STOP: begin
                    r_received <= 1'd0;
                    state <= IDLE;
                end
                default: begin
                    state <= IDLE;
                end
            endcase
       end
   end
    
endmodule
