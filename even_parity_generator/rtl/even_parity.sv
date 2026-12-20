module even_parity(
	input logic[3:0]a,
	output logic out
);
assign out = a[0]^ a[1] ^ a[2]^a[3];

endmodule
