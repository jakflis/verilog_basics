`timescale 1ns / 1ps

module write_file(
    input wire txd
    );
    
    integer file;
    integer i;
    
    initial begin
        file = $fopen("wyjscie.txt", "wb");
        if (file == 0) begin
            $display("Nie mozna utworzyc pliku");
            $finish;
        end
        
        for (i=0; i<16*12; i=i+1) begin
            #2;
            $fwrite(file, "%b", txd);
        end
        
        $fclose(file);
        $finish;
    end
    
endmodule
