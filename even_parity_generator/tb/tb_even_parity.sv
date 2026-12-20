`timescale 1ns/1ps

module tb_even_parity;
logic [3:0]a_inp;
logic  out;
integer i;

even_parity u_parity(
.a(a_inp),
.out(out));

initial begin

	$dumpfile("sim/even_parity.vcd");
	$dumpvars(0,tb_even_parity);
	
	$monitor ("Time =%0t | Input = %b | Parity =%b" ,$time ,a_inp, out);
	for (i=0;i<16;i++)begin
		a_inp = i;
		#10;
	end
	$finish;
end
endmodule
