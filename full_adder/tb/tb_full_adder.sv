`timescale 1ns/ 1ps
module tb_full_adder;

logic a,b,c,sum,carry;

full_adder dut(
	.a(a),
	.b(b),
	.c(c),
	.sum(sum),
	.carry(carry)
	);
initial begin 

	$dumpfile("full_adder.vcd");
	$dumpvars(0,tb_full_adder);
	$monitor("time =%0t a=%b b=%b c=%b sum=%b carry=%b",$time, a, b,c,sum,carry);
	
	for (int i=0;i<8 ;i++)begin
		{a,b,c}= i[2:0];
		#10;
		
		
	end
	$finish;
	end
	endmodule
	
