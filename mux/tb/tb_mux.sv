`timescale 1ns/1ps
module tb_mux ;
logic a,b,c,d;
logic [1:0]sel;
logic e;
logic expected;

mux dut(
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .sel(sel),
    .e(e)
);

initial begin
    $dumpfile("mux.vcd");
	$dumpvars(0,tb_mux);
	$monitor("time =%0t a=%b b=%b c=%b d=%b sel=%b e=%b",$time, a, b,c, d, sel,e);
    a=1;b=1;c=1;d=1;
    for (int i=0; i < 4; i++) begin
        sel= i[1:0]; 
        #10;  
        case (sel)
                2'b00: expected = a;
                2'b01: expected = b;
                2'b10: expected = c;
                2'b11: expected = d;
        endcase

        if (e == expected)
            $display("PASS: sel=%b -> e=%b", sel, e);
        else
            $display("FAIL: sel=%b | Expected %b, Got %b", sel, expected, e);
    end

    $finish;
end
endmodule