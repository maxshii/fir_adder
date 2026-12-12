/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : Q-2019.12-SP5-3
// Date      : Fri Dec 11 16:56:43 2026
/////////////////////////////////////////////////////////////


module cia_16_1 ( a, b, c_in, s );
  input [15:0] a;
  input [15:0] b;
  output [16:0] s;
  input c_in;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16;

  CKAN2D0 U1 ( .A1(b[0]), .A2(a[0]), .Z(n2) );
  IAO21D0 U2 ( .A1(b[0]), .A2(a[0]), .B(n2), .ZN(s[0]) );
  FA1D0 U3 ( .A(a[1]), .B(b[1]), .CI(n2), .CO(n3), .S(s[1]) );
  FA1D0 U4 ( .A(a[2]), .B(b[2]), .CI(n3), .CO(n4), .S(s[2]) );
  FA1D0 U5 ( .A(a[3]), .B(b[3]), .CI(n4), .CO(n5), .S(s[3]) );
  FA1D0 U6 ( .A(a[4]), .B(b[4]), .CI(n5), .CO(n6), .S(s[4]) );
  FA1D0 U7 ( .A(a[5]), .B(b[5]), .CI(n6), .CO(n7), .S(s[5]) );
  FA1D0 U8 ( .A(a[6]), .B(b[6]), .CI(n7), .CO(n8), .S(s[6]) );
  FA1D0 U9 ( .A(a[7]), .B(b[7]), .CI(n8), .CO(n9), .S(s[7]) );
  FA1D0 U10 ( .A(a[8]), .B(b[8]), .CI(n9), .CO(n10), .S(s[8]) );
  FA1D0 U11 ( .A(a[9]), .B(b[9]), .CI(n10), .CO(n11), .S(s[9]) );
  FA1D0 U12 ( .A(a[10]), .B(b[10]), .CI(n11), .CO(n12), .S(s[10]) );
  FA1D0 U13 ( .A(a[11]), .B(b[11]), .CI(n12), .CO(n13), .S(s[11]) );
  FA1D0 U14 ( .A(a[12]), .B(b[12]), .CI(n13), .CO(n14), .S(s[12]) );
  FA1D0 U15 ( .A(a[13]), .B(b[13]), .CI(n14), .CO(n15), .S(s[13]) );
  FA1D0 U16 ( .A(a[14]), .B(b[14]), .CI(n15), .CO(n16), .S(s[14]) );
  FA1D0 U17 ( .A(a[15]), .B(b[15]), .CI(n16), .CO(s[16]), .S(s[15]) );
endmodule


module cia_17 ( a, b, c_in, s );
  input [16:0] a;
  input [16:0] b;
  output [17:0] s;
  input c_in;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17;

  CKAN2D0 U1 ( .A1(b[0]), .A2(a[0]), .Z(n2) );
  IAO21D0 U2 ( .A1(b[0]), .A2(a[0]), .B(n2), .ZN(s[0]) );
  FA1D0 U3 ( .A(a[1]), .B(b[1]), .CI(n2), .CO(n3), .S(s[1]) );
  FA1D0 U4 ( .A(a[2]), .B(b[2]), .CI(n3), .CO(n4), .S(s[2]) );
  FA1D0 U5 ( .A(a[3]), .B(b[3]), .CI(n4), .CO(n5), .S(s[3]) );
  FA1D0 U6 ( .A(a[4]), .B(b[4]), .CI(n5), .CO(n6), .S(s[4]) );
  FA1D0 U7 ( .A(a[5]), .B(b[5]), .CI(n6), .CO(n7), .S(s[5]) );
  FA1D0 U8 ( .A(a[6]), .B(b[6]), .CI(n7), .CO(n8), .S(s[6]) );
  FA1D0 U9 ( .A(a[7]), .B(b[7]), .CI(n8), .CO(n9), .S(s[7]) );
  FA1D0 U10 ( .A(a[8]), .B(b[8]), .CI(n9), .CO(n10), .S(s[8]) );
  FA1D0 U11 ( .A(a[9]), .B(b[9]), .CI(n10), .CO(n11), .S(s[9]) );
  FA1D0 U12 ( .A(a[10]), .B(b[10]), .CI(n11), .CO(n12), .S(s[10]) );
  FA1D0 U13 ( .A(a[11]), .B(b[11]), .CI(n12), .CO(n13), .S(s[11]) );
  FA1D0 U14 ( .A(a[12]), .B(b[12]), .CI(n13), .CO(n14), .S(s[12]) );
  FA1D0 U15 ( .A(a[13]), .B(b[13]), .CI(n14), .CO(n15), .S(s[13]) );
  FA1D0 U16 ( .A(a[14]), .B(b[14]), .CI(n15), .CO(n16), .S(s[14]) );
  FA1D0 U17 ( .A(a[15]), .B(b[15]), .CI(n16), .CO(n17), .S(s[15]) );
  FA1D0 U18 ( .A(a[16]), .B(b[16]), .CI(n17), .CO(s[17]), .S(s[16]) );
endmodule


module cia_16_0 ( a, b, c_in, s );
  input [15:0] a;
  input [15:0] b;
  output [16:0] s;
  input c_in;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16;

  CKAN2D0 U1 ( .A1(b[0]), .A2(a[0]), .Z(n2) );
  IAO21D0 U2 ( .A1(b[0]), .A2(a[0]), .B(n2), .ZN(s[0]) );
  FA1D0 U3 ( .A(a[1]), .B(b[1]), .CI(n2), .CO(n3), .S(s[1]) );
  FA1D0 U4 ( .A(a[2]), .B(b[2]), .CI(n3), .CO(n4), .S(s[2]) );
  FA1D0 U5 ( .A(a[3]), .B(b[3]), .CI(n4), .CO(n5), .S(s[3]) );
  FA1D0 U6 ( .A(a[4]), .B(b[4]), .CI(n5), .CO(n6), .S(s[4]) );
  FA1D0 U7 ( .A(a[5]), .B(b[5]), .CI(n6), .CO(n7), .S(s[5]) );
  FA1D0 U8 ( .A(a[6]), .B(b[6]), .CI(n7), .CO(n8), .S(s[6]) );
  FA1D0 U9 ( .A(a[7]), .B(b[7]), .CI(n8), .CO(n9), .S(s[7]) );
  FA1D0 U10 ( .A(a[8]), .B(b[8]), .CI(n9), .CO(n10), .S(s[8]) );
  FA1D0 U11 ( .A(a[9]), .B(b[9]), .CI(n10), .CO(n11), .S(s[9]) );
  FA1D0 U12 ( .A(a[10]), .B(b[10]), .CI(n11), .CO(n12), .S(s[10]) );
  FA1D0 U13 ( .A(a[11]), .B(b[11]), .CI(n12), .CO(n13), .S(s[11]) );
  FA1D0 U14 ( .A(a[12]), .B(b[12]), .CI(n13), .CO(n14), .S(s[12]) );
  FA1D0 U15 ( .A(a[13]), .B(b[13]), .CI(n14), .CO(n15), .S(s[13]) );
  FA1D0 U16 ( .A(a[14]), .B(b[14]), .CI(n15), .CO(n16), .S(s[14]) );
  FA1D0 U17 ( .A(a[15]), .B(b[15]), .CI(n16), .CO(s[16]), .S(s[15]) );
endmodule


module fir4_cia_tree ( clk, reset, a, s );
  input [15:0] a;
  output [17:0] s;
  input clk, reset;
  wire   N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15, N16, N17,
         N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31,
         N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59,
         N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N70, N71, N72, N73,
         N74, N75, N76, N77, N78, N79, N80, N81, N82, N83, N84;
  wire   [15:0] ar;
  wire   [15:0] br;
  wire   [16:0] sum0;
  wire   [15:0] cr;
  wire   [15:0] dr;
  wire   [16:0] sum1;
  wire   [17:0] sum;

  cia_16_1 adder0 ( .a(ar), .b(br), .c_in(1'b0), .s(sum0) );
  cia_16_0 adder1 ( .a(cr), .b(dr), .c_in(1'b0), .s(sum1) );
  cia_17 adder2 ( .a(sum0), .b(sum1), .c_in(1'b0), .s(sum) );
  DFQD1 ar_reg_15_ ( .D(N18), .CP(clk), .Q(ar[15]) );
  DFQD1 ar_reg_14_ ( .D(N17), .CP(clk), .Q(ar[14]) );
  DFQD1 ar_reg_13_ ( .D(N16), .CP(clk), .Q(ar[13]) );
  DFQD1 ar_reg_12_ ( .D(N15), .CP(clk), .Q(ar[12]) );
  DFQD1 ar_reg_11_ ( .D(N14), .CP(clk), .Q(ar[11]) );
  DFQD1 ar_reg_10_ ( .D(N13), .CP(clk), .Q(ar[10]) );
  DFQD1 ar_reg_9_ ( .D(N12), .CP(clk), .Q(ar[9]) );
  DFQD1 ar_reg_8_ ( .D(N11), .CP(clk), .Q(ar[8]) );
  DFQD1 ar_reg_7_ ( .D(N10), .CP(clk), .Q(ar[7]) );
  DFQD1 ar_reg_6_ ( .D(N9), .CP(clk), .Q(ar[6]) );
  DFQD1 ar_reg_5_ ( .D(N8), .CP(clk), .Q(ar[5]) );
  DFQD1 ar_reg_4_ ( .D(N7), .CP(clk), .Q(ar[4]) );
  DFQD1 ar_reg_3_ ( .D(N6), .CP(clk), .Q(ar[3]) );
  DFQD1 ar_reg_2_ ( .D(N5), .CP(clk), .Q(ar[2]) );
  DFQD1 ar_reg_1_ ( .D(N4), .CP(clk), .Q(ar[1]) );
  DFQD1 ar_reg_0_ ( .D(N3), .CP(clk), .Q(ar[0]) );
  DFQD1 br_reg_15_ ( .D(N34), .CP(clk), .Q(br[15]) );
  DFQD1 br_reg_14_ ( .D(N33), .CP(clk), .Q(br[14]) );
  DFQD1 br_reg_13_ ( .D(N32), .CP(clk), .Q(br[13]) );
  DFQD1 br_reg_12_ ( .D(N31), .CP(clk), .Q(br[12]) );
  DFQD1 br_reg_11_ ( .D(N30), .CP(clk), .Q(br[11]) );
  DFQD1 br_reg_10_ ( .D(N29), .CP(clk), .Q(br[10]) );
  DFQD1 br_reg_9_ ( .D(N28), .CP(clk), .Q(br[9]) );
  DFQD1 br_reg_8_ ( .D(N27), .CP(clk), .Q(br[8]) );
  DFQD1 br_reg_7_ ( .D(N26), .CP(clk), .Q(br[7]) );
  DFQD1 br_reg_6_ ( .D(N25), .CP(clk), .Q(br[6]) );
  DFQD1 br_reg_5_ ( .D(N24), .CP(clk), .Q(br[5]) );
  DFQD1 br_reg_4_ ( .D(N23), .CP(clk), .Q(br[4]) );
  DFQD1 br_reg_3_ ( .D(N22), .CP(clk), .Q(br[3]) );
  DFQD1 br_reg_2_ ( .D(N21), .CP(clk), .Q(br[2]) );
  DFQD1 br_reg_1_ ( .D(N20), .CP(clk), .Q(br[1]) );
  DFQD1 br_reg_0_ ( .D(N19), .CP(clk), .Q(br[0]) );
  DFQD1 cr_reg_15_ ( .D(N50), .CP(clk), .Q(cr[15]) );
  DFQD1 cr_reg_14_ ( .D(N49), .CP(clk), .Q(cr[14]) );
  DFQD1 cr_reg_13_ ( .D(N48), .CP(clk), .Q(cr[13]) );
  DFQD1 cr_reg_12_ ( .D(N47), .CP(clk), .Q(cr[12]) );
  DFQD1 cr_reg_11_ ( .D(N46), .CP(clk), .Q(cr[11]) );
  DFQD1 cr_reg_10_ ( .D(N45), .CP(clk), .Q(cr[10]) );
  DFQD1 cr_reg_9_ ( .D(N44), .CP(clk), .Q(cr[9]) );
  DFQD1 cr_reg_8_ ( .D(N43), .CP(clk), .Q(cr[8]) );
  DFQD1 cr_reg_7_ ( .D(N42), .CP(clk), .Q(cr[7]) );
  DFQD1 cr_reg_6_ ( .D(N41), .CP(clk), .Q(cr[6]) );
  DFQD1 cr_reg_5_ ( .D(N40), .CP(clk), .Q(cr[5]) );
  DFQD1 cr_reg_4_ ( .D(N39), .CP(clk), .Q(cr[4]) );
  DFQD1 cr_reg_3_ ( .D(N38), .CP(clk), .Q(cr[3]) );
  DFQD1 cr_reg_2_ ( .D(N37), .CP(clk), .Q(cr[2]) );
  DFQD1 cr_reg_1_ ( .D(N36), .CP(clk), .Q(cr[1]) );
  DFQD1 cr_reg_0_ ( .D(N35), .CP(clk), .Q(cr[0]) );
  DFQD1 dr_reg_15_ ( .D(N66), .CP(clk), .Q(dr[15]) );
  DFQD1 dr_reg_14_ ( .D(N65), .CP(clk), .Q(dr[14]) );
  DFQD1 dr_reg_13_ ( .D(N64), .CP(clk), .Q(dr[13]) );
  DFQD1 dr_reg_12_ ( .D(N63), .CP(clk), .Q(dr[12]) );
  DFQD1 dr_reg_11_ ( .D(N62), .CP(clk), .Q(dr[11]) );
  DFQD1 dr_reg_10_ ( .D(N61), .CP(clk), .Q(dr[10]) );
  DFQD1 dr_reg_9_ ( .D(N60), .CP(clk), .Q(dr[9]) );
  DFQD1 dr_reg_8_ ( .D(N59), .CP(clk), .Q(dr[8]) );
  DFQD1 dr_reg_7_ ( .D(N58), .CP(clk), .Q(dr[7]) );
  DFQD1 dr_reg_6_ ( .D(N57), .CP(clk), .Q(dr[6]) );
  DFQD1 dr_reg_5_ ( .D(N56), .CP(clk), .Q(dr[5]) );
  DFQD1 dr_reg_4_ ( .D(N55), .CP(clk), .Q(dr[4]) );
  DFQD1 dr_reg_3_ ( .D(N54), .CP(clk), .Q(dr[3]) );
  DFQD1 dr_reg_2_ ( .D(N53), .CP(clk), .Q(dr[2]) );
  DFQD1 dr_reg_1_ ( .D(N52), .CP(clk), .Q(dr[1]) );
  DFQD1 dr_reg_0_ ( .D(N51), .CP(clk), .Q(dr[0]) );
  DFQD1 s_reg_0_ ( .D(N67), .CP(clk), .Q(s[0]) );
  DFQD1 s_reg_1_ ( .D(N68), .CP(clk), .Q(s[1]) );
  DFQD1 s_reg_2_ ( .D(N69), .CP(clk), .Q(s[2]) );
  DFQD1 s_reg_3_ ( .D(N70), .CP(clk), .Q(s[3]) );
  DFQD1 s_reg_4_ ( .D(N71), .CP(clk), .Q(s[4]) );
  DFQD1 s_reg_5_ ( .D(N72), .CP(clk), .Q(s[5]) );
  DFQD1 s_reg_6_ ( .D(N73), .CP(clk), .Q(s[6]) );
  DFQD1 s_reg_7_ ( .D(N74), .CP(clk), .Q(s[7]) );
  DFQD1 s_reg_8_ ( .D(N75), .CP(clk), .Q(s[8]) );
  DFQD1 s_reg_9_ ( .D(N76), .CP(clk), .Q(s[9]) );
  DFQD1 s_reg_10_ ( .D(N77), .CP(clk), .Q(s[10]) );
  DFQD1 s_reg_11_ ( .D(N78), .CP(clk), .Q(s[11]) );
  DFQD1 s_reg_12_ ( .D(N79), .CP(clk), .Q(s[12]) );
  DFQD1 s_reg_13_ ( .D(N80), .CP(clk), .Q(s[13]) );
  DFQD1 s_reg_14_ ( .D(N81), .CP(clk), .Q(s[14]) );
  DFQD1 s_reg_15_ ( .D(N82), .CP(clk), .Q(s[15]) );
  DFQD1 s_reg_16_ ( .D(N83), .CP(clk), .Q(s[16]) );
  DFQD1 s_reg_17_ ( .D(N84), .CP(clk), .Q(s[17]) );
  INR2D0 U87 ( .A1(sum[17]), .B1(reset), .ZN(N84) );
  INR2D0 U88 ( .A1(a[14]), .B1(reset), .ZN(N17) );
  INR2D0 U89 ( .A1(a[13]), .B1(reset), .ZN(N16) );
  INR2D0 U90 ( .A1(a[12]), .B1(reset), .ZN(N15) );
  INR2D0 U91 ( .A1(a[11]), .B1(reset), .ZN(N14) );
  INR2D0 U92 ( .A1(a[10]), .B1(reset), .ZN(N13) );
  INR2D0 U93 ( .A1(a[9]), .B1(reset), .ZN(N12) );
  INR2D0 U94 ( .A1(a[8]), .B1(reset), .ZN(N11) );
  INR2D0 U95 ( .A1(a[7]), .B1(reset), .ZN(N10) );
  INR2D0 U96 ( .A1(a[6]), .B1(reset), .ZN(N9) );
  INR2D0 U97 ( .A1(a[5]), .B1(reset), .ZN(N8) );
  INR2D0 U98 ( .A1(a[4]), .B1(reset), .ZN(N7) );
  INR2D0 U99 ( .A1(a[3]), .B1(reset), .ZN(N6) );
  INR2D0 U100 ( .A1(a[2]), .B1(reset), .ZN(N5) );
  INR2D0 U101 ( .A1(a[1]), .B1(reset), .ZN(N4) );
  INR2D0 U102 ( .A1(a[0]), .B1(reset), .ZN(N3) );
  INR2D0 U103 ( .A1(ar[15]), .B1(reset), .ZN(N34) );
  INR2D0 U104 ( .A1(ar[14]), .B1(reset), .ZN(N33) );
  INR2D0 U105 ( .A1(ar[13]), .B1(reset), .ZN(N32) );
  INR2D0 U106 ( .A1(ar[12]), .B1(reset), .ZN(N31) );
  INR2D0 U107 ( .A1(ar[11]), .B1(reset), .ZN(N30) );
  INR2D0 U108 ( .A1(ar[10]), .B1(reset), .ZN(N29) );
  INR2D0 U109 ( .A1(ar[9]), .B1(reset), .ZN(N28) );
  INR2D0 U110 ( .A1(ar[8]), .B1(reset), .ZN(N27) );
  INR2D0 U111 ( .A1(ar[7]), .B1(reset), .ZN(N26) );
  INR2D0 U112 ( .A1(ar[6]), .B1(reset), .ZN(N25) );
  INR2D0 U113 ( .A1(ar[5]), .B1(reset), .ZN(N24) );
  INR2D0 U114 ( .A1(ar[4]), .B1(reset), .ZN(N23) );
  INR2D0 U115 ( .A1(ar[3]), .B1(reset), .ZN(N22) );
  INR2D0 U116 ( .A1(ar[2]), .B1(reset), .ZN(N21) );
  INR2D0 U117 ( .A1(ar[1]), .B1(reset), .ZN(N20) );
  INR2D0 U118 ( .A1(ar[0]), .B1(reset), .ZN(N19) );
  INR2D0 U119 ( .A1(br[15]), .B1(reset), .ZN(N50) );
  INR2D0 U120 ( .A1(br[14]), .B1(reset), .ZN(N49) );
  INR2D0 U121 ( .A1(br[13]), .B1(reset), .ZN(N48) );
  INR2D0 U122 ( .A1(br[12]), .B1(reset), .ZN(N47) );
  INR2D0 U123 ( .A1(br[11]), .B1(reset), .ZN(N46) );
  INR2D0 U124 ( .A1(br[10]), .B1(reset), .ZN(N45) );
  INR2D0 U125 ( .A1(br[9]), .B1(reset), .ZN(N44) );
  INR2D0 U126 ( .A1(br[8]), .B1(reset), .ZN(N43) );
  INR2D0 U127 ( .A1(br[7]), .B1(reset), .ZN(N42) );
  INR2D0 U128 ( .A1(a[15]), .B1(reset), .ZN(N18) );
  INR2D0 U129 ( .A1(br[6]), .B1(reset), .ZN(N41) );
  INR2D0 U130 ( .A1(br[5]), .B1(reset), .ZN(N40) );
  INR2D0 U131 ( .A1(br[4]), .B1(reset), .ZN(N39) );
  INR2D0 U132 ( .A1(br[3]), .B1(reset), .ZN(N38) );
  INR2D0 U133 ( .A1(br[2]), .B1(reset), .ZN(N37) );
  INR2D0 U134 ( .A1(br[1]), .B1(reset), .ZN(N36) );
  INR2D0 U135 ( .A1(br[0]), .B1(reset), .ZN(N35) );
  INR2D0 U136 ( .A1(cr[15]), .B1(reset), .ZN(N66) );
  INR2D0 U137 ( .A1(cr[14]), .B1(reset), .ZN(N65) );
  INR2D0 U138 ( .A1(cr[13]), .B1(reset), .ZN(N64) );
  INR2D0 U139 ( .A1(cr[12]), .B1(reset), .ZN(N63) );
  INR2D0 U140 ( .A1(cr[11]), .B1(reset), .ZN(N62) );
  INR2D0 U141 ( .A1(cr[10]), .B1(reset), .ZN(N61) );
  INR2D0 U142 ( .A1(cr[9]), .B1(reset), .ZN(N60) );
  INR2D0 U143 ( .A1(cr[8]), .B1(reset), .ZN(N59) );
  INR2D0 U144 ( .A1(cr[7]), .B1(reset), .ZN(N58) );
  INR2D0 U145 ( .A1(cr[6]), .B1(reset), .ZN(N57) );
  INR2D0 U146 ( .A1(cr[5]), .B1(reset), .ZN(N56) );
  INR2D0 U147 ( .A1(cr[4]), .B1(reset), .ZN(N55) );
  INR2D0 U148 ( .A1(cr[3]), .B1(reset), .ZN(N54) );
  INR2D0 U149 ( .A1(cr[2]), .B1(reset), .ZN(N53) );
  INR2D0 U150 ( .A1(cr[1]), .B1(reset), .ZN(N52) );
  INR2D0 U151 ( .A1(cr[0]), .B1(reset), .ZN(N51) );
  INR2D0 U152 ( .A1(sum[0]), .B1(reset), .ZN(N67) );
  INR2D0 U153 ( .A1(sum[1]), .B1(reset), .ZN(N68) );
  INR2D0 U154 ( .A1(sum[2]), .B1(reset), .ZN(N69) );
  INR2D0 U155 ( .A1(sum[3]), .B1(reset), .ZN(N70) );
  INR2D0 U156 ( .A1(sum[4]), .B1(reset), .ZN(N71) );
  INR2D0 U157 ( .A1(sum[5]), .B1(reset), .ZN(N72) );
  INR2D0 U158 ( .A1(sum[6]), .B1(reset), .ZN(N73) );
  INR2D0 U159 ( .A1(sum[7]), .B1(reset), .ZN(N74) );
  INR2D0 U160 ( .A1(sum[8]), .B1(reset), .ZN(N75) );
  INR2D0 U161 ( .A1(sum[9]), .B1(reset), .ZN(N76) );
  INR2D0 U162 ( .A1(sum[10]), .B1(reset), .ZN(N77) );
  INR2D0 U163 ( .A1(sum[11]), .B1(reset), .ZN(N78) );
  INR2D0 U164 ( .A1(sum[12]), .B1(reset), .ZN(N79) );
  INR2D0 U165 ( .A1(sum[13]), .B1(reset), .ZN(N80) );
  INR2D0 U166 ( .A1(sum[14]), .B1(reset), .ZN(N81) );
  INR2D0 U167 ( .A1(sum[15]), .B1(reset), .ZN(N82) );
  INR2D0 U168 ( .A1(sum[16]), .B1(reset), .ZN(N83) );
endmodule

