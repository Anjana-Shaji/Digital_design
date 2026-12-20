module even_parity (out,
    a);
 output out;
 input [3:0] a;

 wire _0_;
 wire _1_;

 sky130_fd_sc_hd__xnor2_2 _2_ (.A(a[2]),
    .B(a[3]),
    .Y(_0_));
 sky130_fd_sc_hd__xor2_2 _3_ (.A(a[1]),
    .B(a[0]),
    .X(_1_));
 sky130_fd_sc_hd__xnor2_2 _4_ (.A(_0_),
    .B(_1_),
    .Y(out));
endmodule
