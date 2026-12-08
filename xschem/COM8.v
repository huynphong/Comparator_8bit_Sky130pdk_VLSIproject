// sch_path: /home/me/Project/Com_8bit/xschem/COM8.sch
module COM8
(
  output wire EQ,
  output wire LT,
  output wire GT,
  input wire [7:0] A,
  input wire [7:0] B,
  input wire VDD,
  input wire GND
);
wire T00 ;
wire T01 ;
wire T02 ;
wire T03 ;
wire T04 ;
wire T05 ;
wire T06 ;
wire T07 ;
wire T11 ;
wire T12 ;
wire T13 ;
wire T14 ;
wire T15 ;
wire T16 ;
wire T17 ;
wire T18 ;
wire V00 ;
wire V01 ;
wire V02 ;
wire V03 ;
wire V04 ;
wire V05 ;
wire V06 ;
wire V07 ;
wire T0 ;
wire T1 ;
wire T2 ;
wire T3 ;
wire EQ_N ;
wire LT_N ;

sky130_fd_sc_hd__and2b_1
x2 ( 
 .A_N( A[0] ),
 .B( B[0] ),
 .X( V00 )
);


sky130_fd_sc_hd__xnor2_1
x1 ( 
 .A( A[0] ),
 .B( B[0] ),
 .Y( T00 )
);


sky130_fd_sc_hd__and2b_1
x3 ( 
 .A_N( A[1] ),
 .B( B[1] ),
 .X( V01 )
);


sky130_fd_sc_hd__xnor2_1
x4 ( 
 .A( A[1] ),
 .B( B[1] ),
 .Y( T01 )
);


sky130_fd_sc_hd__and2b_1
x5 ( 
 .A_N( A[2] ),
 .B( B[2] ),
 .X( V02 )
);


sky130_fd_sc_hd__xnor2_1
x6 ( 
 .A( A[2] ),
 .B( B[2] ),
 .Y( T02 )
);


sky130_fd_sc_hd__and2b_1
x7 ( 
 .A_N( A[3] ),
 .B( B[3] ),
 .X( V03 )
);


sky130_fd_sc_hd__xnor2_1
x8 ( 
 .A( A[3] ),
 .B( B[3] ),
 .Y( T03 )
);


sky130_fd_sc_hd__and2b_1
x9 ( 
 .A_N( A[4] ),
 .B( B[4] ),
 .X( V04 )
);


sky130_fd_sc_hd__xnor2_1
x10 ( 
 .A( A[4] ),
 .B( B[4] ),
 .Y( T04 )
);


sky130_fd_sc_hd__and2b_1
x11 ( 
 .A_N( A[5] ),
 .B( B[5] ),
 .X( V05 )
);


sky130_fd_sc_hd__xnor2_1
x12 ( 
 .A( A[5] ),
 .B( B[5] ),
 .Y( T05 )
);


sky130_fd_sc_hd__and2b_1
x13 ( 
 .A_N( A[6] ),
 .B( B[6] ),
 .X( V06 )
);


sky130_fd_sc_hd__xnor2_1
x14 ( 
 .A( A[6] ),
 .B( B[6] ),
 .Y( T06 )
);


sky130_fd_sc_hd__and2b_1
x15 ( 
 .A_N( B[7] ),
 .B( A[7] ),
 .X( V07 )
);


sky130_fd_sc_hd__xnor2_2
x16 ( 
 .A( A[7] ),
 .B( B[7] ),
 .Y( T07 )
);


sky130_fd_sc_hd__a21oi_1
x17 ( 
 .A1( V06 ),
 .A2( T07 ),
 .B1( V07 ),
 .Y( T17 )
);


sky130_fd_sc_hd__nand2_1
x18 ( 
 .A( T07 ),
 .B( T06 ),
 .Y( T18 )
);


sky130_fd_sc_hd__a21oi_1
x19 ( 
 .A1( V04 ),
 .A2( T05 ),
 .B1( V05 ),
 .Y( T15 )
);


sky130_fd_sc_hd__nand2_1
x20 ( 
 .A( T05 ),
 .B( T04 ),
 .Y( T16 )
);


sky130_fd_sc_hd__a21oi_1
x21 ( 
 .A1( V02 ),
 .A2( T03 ),
 .B1( V03 ),
 .Y( T13 )
);


sky130_fd_sc_hd__nand2_1
x22 ( 
 .A( T03 ),
 .B( T02 ),
 .Y( T14 )
);


sky130_fd_sc_hd__a21oi_1
x23 ( 
 .A1( V00 ),
 .A2( T01 ),
 .B1( V01 ),
 .Y( T11 )
);


sky130_fd_sc_hd__nand2_1
x24 ( 
 .A( T01 ),
 .B( T00 ),
 .Y( T12 )
);


sky130_fd_sc_hd__nor2_2
x25 ( 
 .A( T18 ),
 .B( T16 ),
 .Y( T3 )
);


sky130_fd_sc_hd__nor2_1
x26 ( 
 .A( T14 ),
 .B( T12 ),
 .Y( T1 )
);


sky130_fd_sc_hd__o21ai_1
x27 ( 
 .A1( T15 ),
 .A2( T18 ),
 .B1( T17 ),
 .Y( T2 )
);


sky130_fd_sc_hd__o21ai_1
x28 ( 
 .A1( T11 ),
 .A2( T14 ),
 .B1( T13 ),
 .Y( T0 )
);


sky130_fd_sc_hd__nand2_1
x29 ( 
 .A( T3 ),
 .B( T1 ),
 .Y( EQ_N )
);


sky130_fd_sc_hd__a21oi_2
x30 ( 
 .A1( T0 ),
 .A2( T3 ),
 .B1( T2 ),
 .Y( LT_N )
);


sky130_fd_sc_hd__and2_2
x31 ( 
 .A( LT_N ),
 .B( EQ_N ),
 .X( GT )
);


sky130_fd_sc_hd__inv_2
x32 ( 
 .A( LT_N ),
 .Y( LT )
);


sky130_fd_sc_hd__inv_2
x33 ( 
 .A( EQ_N ),
 .Y( EQ )
);

endmodule
