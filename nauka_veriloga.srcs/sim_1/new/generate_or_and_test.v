`timescale 1ns / 1ps

module tb_generate_or_and();

    localparam GATES = 8;

    reg  [GATES-1:0] x;
    reg  [GATES-1:0] y;
    wire             z;

    generate_or_and #(
        .GATES(GATES)
    ) dut (
        .x(x),
        .y(y),
        .z(z)
    );

    task check_vector(
        input [GATES-1:0] tx,
        input [GATES-1:0] ty,
        input             expected_z
    );
        begin
            x = tx;
            y = ty;
            #10; 
            if (z === expected_z)
                $display("czas=%0t | x=%b y=%b | z=%b (oczekiwane %b) -> OK",
                         $time, x, y, z, expected_z);
            else
                $display("czas=%0t | x=%b y=%b | z=%b (oczekiwane %b) -> BLAD!",
                         $time, x, y, z, expected_z);
        end
    endtask

    initial begin
        check_vector(8'b0000_0000, 8'b0000_0000, 1'b0);
        check_vector(8'b1111_1111, 8'b1111_1111, 1'b1); 
        check_vector(8'b1010_1010, 8'b0101_0101, 1'b0); 
        check_vector(8'b0000_0101, 8'b0000_0101, 1'b1);
        check_vector(8'b1010_0000, 8'b1111_0000, 1'b1);
        check_vector(8'b1000_0001, 8'b1111_1111, 1'b0); 
        check_vector(8'b0000_0011, 8'b0000_0011, 1'b0);
        check_vector(8'b0101_0010, 8'b1111_0010, 1'b1); 
        #10;
        $finish;
    end

endmodule