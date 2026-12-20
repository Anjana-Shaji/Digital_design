module parallel_adder(
    input logic [3:0]a,b,
    input logic cin,
    output logic [3:0]sum,
    output logic cout
);
logic c0,c1,c2,c3;
full_adder uut0(
    .a(a[0]),
    .b(b[0]),
    .c(cin),
    .sum(sum[0]),
    .carry(c0)
);
full_adder uut1(
    .a(a[1]),
    .b(b[1]),
    .c(c0),
    .sum(sum[1]),
    .carry(c1)
);
full_adder uut2(
    .a(a[2]),
    .b(b[2]),
    .c(c1),
    .sum(sum[2]),
    .carry(c2)
);

full_adder uut3(
    .a(a[3]),
    .b(b[3]),
    .c(c2),
    .sum(sum[3]),
    .carry(c3)
);

assign cout =c3;
endmodule
