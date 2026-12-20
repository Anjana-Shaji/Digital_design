module counter (clk,
    rst_n,
    count,
    VPWR,
    VGND);
 input clk;
 input rst_n;
 output [7:0] count;
 inout VPWR;
 inout VGND;

 wire _00_;
 wire _01_;
 wire _02_;
 wire _03_;
 wire _04_;
 wire _05_;
 wire _06_;
 wire _07_;
 wire _08_;
 wire _09_;
 wire _10_;
 wire _11_;
 wire _12_;
 wire _13_;
 wire _14_;

 sky130_fd_sc_hd__inv_2 _15_ (.A(count[0]),
    .Y(_00_));
 sky130_fd_sc_hd__xor2_2 _16_ (.A(count[1]),
    .B(count[0]),
    .X(_01_));
 sky130_fd_sc_hd__and3_2 _17_ (.A(count[1]),
    .B(count[0]),
    .C(count[2]),
    .X(_08_));
 sky130_fd_sc_hd__a21oi_2 _18_ (.A1(count[1]),
    .A2(count[0]),
    .B1(count[2]),
    .Y(_09_));
 sky130_fd_sc_hd__nor2_2 _19_ (.A(_08_),
    .B(_09_),
    .Y(_02_));
 sky130_fd_sc_hd__nand2_2 _20_ (.A(count[3]),
    .B(_08_),
    .Y(_10_));
 sky130_fd_sc_hd__xor2_2 _21_ (.A(count[3]),
    .B(_08_),
    .X(_03_));
 sky130_fd_sc_hd__and3_2 _22_ (.A(count[3]),
    .B(count[4]),
    .C(_08_),
    .X(_11_));
 sky130_fd_sc_hd__xnor2_2 _23_ (.A(count[4]),
    .B(_10_),
    .Y(_04_));
 sky130_fd_sc_hd__and3_2 _24_ (.A(count[3]),
    .B(count[4]),
    .C(count[5]),
    .X(_12_));
 sky130_fd_sc_hd__o2bb2a_2 _25_ (.A1_N(_08_),
    .A2_N(_12_),
    .B1(_11_),
    .B2(count[5]),
    .X(_05_));
 sky130_fd_sc_hd__and3_2 _26_ (.A(count[6]),
    .B(_08_),
    .C(_12_),
    .X(_13_));
 sky130_fd_sc_hd__a21oi_2 _27_ (.A1(_08_),
    .A2(_12_),
    .B1(count[6]),
    .Y(_14_));
 sky130_fd_sc_hd__nor2_2 _28_ (.A(_13_),
    .B(_14_),
    .Y(_06_));
 sky130_fd_sc_hd__xor2_2 _29_ (.A(count[7]),
    .B(_13_),
    .X(_07_));
 sky130_fd_sc_hd__dfrtp_2 _30_ (.CLK(clk),
    .D(_06_),
    .RESET_B(rst_n),
    .Q(count[6]));
 sky130_fd_sc_hd__dfrtp_2 _31_ (.CLK(clk),
    .D(_07_),
    .RESET_B(rst_n),
    .Q(count[7]));
 sky130_fd_sc_hd__dfrtp_2 _32_ (.CLK(clk),
    .D(_00_),
    .RESET_B(rst_n),
    .Q(count[0]));
 sky130_fd_sc_hd__dfrtp_2 _33_ (.CLK(clk),
    .D(_01_),
    .RESET_B(rst_n),
    .Q(count[1]));
 sky130_fd_sc_hd__dfrtp_2 _34_ (.CLK(clk),
    .D(_02_),
    .RESET_B(rst_n),
    .Q(count[2]));
 sky130_fd_sc_hd__dfrtp_2 _35_ (.CLK(clk),
    .D(_03_),
    .RESET_B(rst_n),
    .Q(count[3]));
 sky130_fd_sc_hd__dfrtp_2 _36_ (.CLK(clk),
    .D(_04_),
    .RESET_B(rst_n),
    .Q(count[4]));
 sky130_fd_sc_hd__dfrtp_2 _37_ (.CLK(clk),
    .D(_05_),
    .RESET_B(rst_n),
    .Q(count[5]));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_19 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_20 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_21 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_22 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_23 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_24 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_25 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_26 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_27 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_28 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_29 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_30 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_31 ();
endmodule
