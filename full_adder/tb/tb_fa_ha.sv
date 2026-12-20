`timescale 1ns/ 1ps
module tb_fa_ha;

logic a,b,c,sum,carry;

fa_ha dut(
	.a(a),
	.b(b),
	.c(c),
	.sum(sum),
	.carry(carry)
	);
initial begin 

	$dumpfile("fa_ha.vcd");
	$dumpvars(0,tb_fa_ha);
	$monitor("time =%0t a=%b b=%b c=%b sum=%b carry=%b",$time, a, b,c,sum,carry);
	
	for (int i=0;i<8 ;i++)begin
		{a,b,c}= i[2:0];
		#10;
		
		
	end
	$finish;
	end
	endmodule
	
