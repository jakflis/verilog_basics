`timescale 1ns / 1ps

module delay_line_test();
    localparam N = 4;
    localparam DELAY = 0;
    reg clk = 1'b0;
    reg ce = 1'b1;
    reg [N-1:0] idata = 0;
    wire [N-1:0] odata;
    
    delay_line #(
        .N(N),
        .DELAY(DELAY)
    ) dut ( 
        .clk(clk),
        .ce(ce),
        .idata(idata),
        .odata(odata)
    );
    
    initial begin
        forever #5 clk = ~clk;
    end
    
    integer i;
    initial begin
        for(i=1; i<=6; i=i+1) begin
            @(negedge clk);
            idata = i;
        end
        
        @(negedge clk);
        ce = 1'b0;
        idata = 8'd7;
        @(negedge clk);
        idata = 8'd8;

        @(negedge clk);
        ce = 1'b1;
        idata = 8'd9;
        
        repeat(6) @(posedge clk);
        $finish;
    end 
            
endmodule
