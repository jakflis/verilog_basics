`timescale 1ns / 1ps

module ascii_conv(
    input wire clk,
    input wire [7:0] data,
    input wire received
    );
    
    integer file;
    integer cnt=0;
    
    initial begin 
        file = $fopen("wyjscie_ascii.txt", "wb");
        if (file == 0) begin
            $display("Nie mozna utworzyc pliku");
            $finish;
        end
    end
    
    always @(posedge clk) begin
        if(received) begin
            $fwrite(file, "%c", data);
            cnt = cnt+1;
            if(cnt == 16) begin
                $fclose(file);
                $finish;
            end
        end
    end
    
endmodule
