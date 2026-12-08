`timescale 1ns / 1ps

module fsm_rs232(
    input wire clk,
    input wire rst,
    input wire send,
    input wire [7:0]data,
    output reg txd = 1'b0
    );
    
    localparam [1:0] IDLE = 2'd0, START = 2'd1, SENDING = 2'd2, STOP = 2'd3;
    reg last_send = 1'b0;
    reg [7:0]tdata = 8'd0;
    reg [1:0] state = IDLE;
    reg [2:0] i = 3'd0;
    
    always @(posedge clk) begin
        last_send <= send;
        if(rst) begin
            state <= IDLE;
            txd <= 1'b0;
            tdata <= 8'd0;
            i <= 3'd0;
            
        end else begin
           
            case (state)
                IDLE: begin
                    if(!last_send && send) begin
                        tdata <= data;
                        state <= START;
                    end
                end
                START: begin
                    txd <= 1'b1;
                    state <= SENDING;
                end
                SENDING: begin
                    txd <= tdata[i];
                    if(i==3'd7) begin
                        i<=3'd0;
                        state <= STOP;
                    end else begin
                        i<=i+3'd1;
                    end    
                end
                STOP: begin
                    txd <= 1'b0;
                    state <= IDLE;
                end
                default: begin
                    state <= IDLE;
                end
            endcase
            end    
    end
                
                             
endmodule
