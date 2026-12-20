`timescale 1ns/ 1ps
module tb_parallel_adder;

logic [3:0]a,b,sum;
logic cin,cout;
logic [4:0] expected; 

parallel_adder dut(
	.a(a),
	.b(b),
	.cin(cin),
	.sum(sum),
	.cout(cout)
	);
initial begin 

	$dumpfile("parallel_adder.vcd");
	$dumpvars(0,tb_parallel_adder);
	$monitor("time =%0t a=%b b=%b cin=%b sum=%b cout=%b",$time, a, b,cin,sum,cout);
	for (int i=0;i<512 ;i++)begin
		{cin,a,b}= i[8:0];
		#10;
		expected =cin + a + b;
		if ({cout,sum} == expected)
			$display("test pass");
		else
			$display("FAIL: %0d + %0d + %0d | Expected %0d, Got %0d", a, b, cin, expected, {cout, sum});
	end

	$finish;
	end
	endmodule
	
