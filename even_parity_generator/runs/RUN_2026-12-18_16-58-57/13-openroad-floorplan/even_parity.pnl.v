module even_parity (out,
    a);
 output out;
 input [3:0] a;

 wire _0_;
 wire _1_;
 wire VPWR;
 wire VGND;

 sky130_fd_sc_hd__xnor2_2 _2_ (.A(a[2]),
    .B(a[3]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_0_));
 sky130_fd_sc_hd__xor2_2 _3_ (.A(a[1]),
    .B(a[0]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_1_));
 sky130_fd_sc_hd__xnor2_2 _4_ (.A(_0_),
    .B(_1_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(out));
endmodule
