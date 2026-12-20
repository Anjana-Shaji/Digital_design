`timescale 1ns/1ps
module tb_fs_hs ;
    logic a,b,bin,diff,bout;

    fs_hs uut(
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .bout(bout)
    );

    initial begin
        
        $dumpfile ("fs_hs.vcd");
        $dumpvars (0,tb_fs_hs);
        $monitor ("time =%0t a=%b b=%b bin =%b diff=%b bout =%b",$time ,a,b,bin,diff,bout);
        for (int i =0;i<8 ;i++)begin
            {a,b,bin}= i[2:0];
            #10;
            end
    $finish;
    end

endmodule
