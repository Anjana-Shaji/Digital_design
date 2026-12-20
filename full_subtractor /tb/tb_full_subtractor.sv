`timescale 1ns/1ps
module tb_full_subtractor ;
    logic a,b,bin,diff,borrow;

    full_subtractor uut(
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .borrow(borrow)
    );

    initial begin
        
        $dumpfile ("full_subtractor.vcd");
        $dumpvars (0,tb_full_subtractor);
        $monitor ("time =%0t a=%b b=%b bin =%b diff=%b borrow =%b",$time ,a,b,bin,diff,borrow);
        for (int i =0;i<8 ;i++)begin
            {a,b,bin}= i[2:0];
            #10;
            end
    $finish;
    end

endmodule
