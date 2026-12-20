module fs_hs(
 input logic a,b,bin,
 output logic diff,bout
 );

logic b1,b2;
logic diff_wire;


 half_subtractor dut1(
    .a(a),
    .b(b),
    .diff(diff_wire),
    .borrow(b1)
 );

 half_subtractor dut2(
    .a(diff_wire),
    .b(bin),
    .diff(diff),
    .borrow(b2)

 );
 assign bout = b1 | b2;

 endmodule