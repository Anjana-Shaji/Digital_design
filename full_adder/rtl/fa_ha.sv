module fa_ha(
 input logic a,b,c,
 output logic sum,carry
 );

logic c1,c2;
logic sum_wire;


 half_adder dut1(
    .a(a),
    .b(b),
    .sum(sum_wire),
    .c(c1)
 );

 half_adder dut2(
    .a(sum_wire),
    .b(c),
    .sum(sum),
    .c(c2)

 );
 assign carry = c1 | c2;

 endmodule