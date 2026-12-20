`timescale 1ns/1ps

module tb_half_adder;
logic a,b,sum,c;

half_adder u_addr(
.a(a),
.b(b),
.sum(sum),
.c(c));

initial begin
$dumpfile("half_adder.vcd");
$dumpvars(0,tb_half_adder);
$monitor ("time =%0t a=%b b=%b sum=%b c=%b",$time,a,b,sum,c);

a = 0;b =0;#10;
a = 0;b= 1;#10;
a= 1 ;b = 0;#10;
a=1; b= 1; #10;
$finish;
end
endmodule
