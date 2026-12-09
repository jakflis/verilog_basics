`timescale 1ns / 1ps

module read_file(
    output wire [7:0] data,
    output wire send
    );
    
    integer file;
    integer i;
    reg [7:0] r_data = 8'd0;
    reg r_send = 1'b0;
    
    assign data = r_data;
    assign send = r_send;
    
    initial begin
        file = $fopen("wejscie.txt", "rb");
        if(file == 0) begin
            $display("Nie mozna otworzyc pliku");
            $finish;
        end
        
        for(i=0; i<16; i=i+1) begin
            r_data = $fgetc(file);
            r_send = 1'b1;
            #2;
            r_send = 1'b0;
            #22;
        end
        
        $fclose(file);
    end  
    
endmodule
