// sch_path: /home/me/Project/comparator_8bit/xschem/COM_8bit.sch
module COM_8bit
(
  output wire GT,
  output wire EQ,
  output wire LT,
  input wire [7:0] A,
  input wire [7:0] B,
  input wire VDD,
  input wire GND,
  input wire CIN
);
wire C0 ;
wire C1 ;
wire C2 ;
wire C3 ;
wire SUM0 ;
wire SUM1 ;
wire SUM2 ;
wire SUM3 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;
wire net5 ;
wire PIN1 ;
wire PIN2 ;

FA_1bit
x1 ( 
 .A( net4 ),
 .SUM( SUM3 ),
 .B( B[3] ),
 .CIN( C2 ),
 .VDD( VDD ),
 .COUT( C3 ),
 .GND( GND )
);


FA_1bit
x2 ( 
 .A( net3 ),
 .SUM( SUM2 ),
 .B( B[2] ),
 .CIN( C1 ),
 .VDD( VDD ),
 .COUT( C2 ),
 .GND( GND )
);


FA_1bit
x3 ( 
 .A( net1 ),
 .SUM( SUM1 ),
 .B( B[1] ),
 .CIN( C0 ),
 .VDD( VDD ),
 .COUT( C1 ),
 .GND( GND )
);


FA_1bit
x4 ( 
 .A( net2 ),
 .SUM( SUM0 ),
 .B( B[0] ),
 .CIN( CIN ),
 .VDD( VDD ),
 .COUT( C0 ),
 .GND( GND )
);


sky130_fd_sc_hd__inv_1
x5 ( 
 .A( A[3] ),
 .Y( net4 )
);


sky130_fd_sc_hd__inv_1
x6 ( 
 .A( A[2] ),
 .Y( net3 )
);


sky130_fd_sc_hd__inv_1
x7 ( 
 .A( A[1] ),
 .Y( net1 )
);


sky130_fd_sc_hd__inv_1
x8 ( 
 .A( A[0] ),
 .Y( net2 )
);


sky130_fd_sc_hd__nor4_1
x9 ( 
 .A( SUM0 ),
 .B( SUM1 ),
 .C( SUM2 ),
 .D( SUM3 ),
 .Y( PIN1 )
);


sky130_fd_sc_hd__nor2_1
x11 ( 
 .A( GT ),
 .B( EQ ),
 .Y( LT )
);


COM_4bit
x12 ( 
 .GT( GT ),
 .A( {B[7],A[6],A[5],A[4]} ),
 .B( {A[7],B[6],B[5],B[4]} ),
 .EQ( PIN2 ),
 .CIN( C3 ),
 .LT( net5 ),
 .VDD( VDD ),
 .GND( GND )
);


sky130_fd_sc_hd__and2_2
x13 ( 
 .A( PIN2 ),
 .B( PIN1 ),
 .X( EQ )
);

endmodule

// expanding   symbol:  FA_1bit.sym # of pins=7
// sym_path: /home/me/Project/comparator_8bit/xschem/FA_1bit.sym
// sch_path: /home/me/Project/comparator_8bit/xschem/FA_1bit.sch
module FA_1bit
(
  input wire A,
  output wire SUM,
  input wire B,
  input wire CIN,
  input wire VDD,
  output wire COUT,
  input wire GND
);
wire T1 ;
wire T2 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;
wire net5 ;


sky130_fd_sc_hd__nand2_1
x1 ( 
 .A( A ),
 .B( B ),
 .Y( T1 )
);


sky130_fd_sc_hd__nand2_1
x2 ( 
 .A( A ),
 .B( T1 ),
 .Y( net1 )
);


sky130_fd_sc_hd__nand2_1
x3 ( 
 .A( T1 ),
 .B( B ),
 .Y( net2 )
);


sky130_fd_sc_hd__nand2_1
x4 ( 
 .A( net1 ),
 .B( net2 ),
 .Y( net3 )
);


sky130_fd_sc_hd__nand2_1
x5 ( 
 .A( net3 ),
 .B( CIN ),
 .Y( T2 )
);


sky130_fd_sc_hd__nand2_1
x6 ( 
 .A( net3 ),
 .B( T2 ),
 .Y( net4 )
);


sky130_fd_sc_hd__nand2_1
x7 ( 
 .A( T2 ),
 .B( CIN ),
 .Y( net5 )
);


sky130_fd_sc_hd__nand2_1
x8 ( 
 .A( net4 ),
 .B( net5 ),
 .Y( SUM )
);


sky130_fd_sc_hd__nand2_1
x9 ( 
 .A( T1 ),
 .B( T2 ),
 .Y( COUT )
);

endmodule

// expanding   symbol:  COM_4bit.sym # of pins=8
// sym_path: /home/me/Project/comparator_8bit/xschem/COM_4bit.sym
// sch_path: /home/me/Project/comparator_8bit/xschem/COM_4bit.sch
module COM_4bit
(
  output wire GT,
  input wire [3:0] A,
  input wire [3:0] B,
  output wire EQ,
  input wire CIN,
  output wire LT,
  input wire VDD,
  input wire GND
);
wire C0 ;
wire C1 ;
wire C2 ;
wire C3 ;
wire SUM0 ;
wire SUM1 ;
wire SUM2 ;
wire SUM3 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;


FA_1bit
x1 ( 
 .A( net4 ),
 .SUM( SUM3 ),
 .B( B[3] ),
 .CIN( C2 ),
 .VDD( VDD ),
 .COUT( C3 ),
 .GND( GND )
);


FA_1bit
x2 ( 
 .A( net3 ),
 .SUM( SUM2 ),
 .B( B[2] ),
 .CIN( C1 ),
 .VDD( VDD ),
 .COUT( C2 ),
 .GND( GND )
);


FA_1bit
x3 ( 
 .A( net1 ),
 .SUM( SUM1 ),
 .B( B[1] ),
 .CIN( C0 ),
 .VDD( VDD ),
 .COUT( C1 ),
 .GND( GND )
);


FA_1bit
x4 ( 
 .A( net2 ),
 .SUM( SUM0 ),
 .B( B[0] ),
 .CIN( CIN ),
 .VDD( VDD ),
 .COUT( C0 ),
 .GND( GND )
);


sky130_fd_sc_hd__inv_1
x5 ( 
 .A( A[3] ),
 .Y( net4 )
);


sky130_fd_sc_hd__inv_1
x6 ( 
 .A( A[2] ),
 .Y( net3 )
);


sky130_fd_sc_hd__inv_1
x7 ( 
 .A( A[1] ),
 .Y( net1 )
);


sky130_fd_sc_hd__inv_1
x8 ( 
 .A( A[0] ),
 .Y( net2 )
);


sky130_fd_sc_hd__nor4_1
x9 ( 
 .A( SUM0 ),
 .B( SUM1 ),
 .C( SUM2 ),
 .D( SUM3 ),
 .Y( EQ )
);


sky130_fd_sc_hd__inv_1
x10 ( 
 .A( C3 ),
 .Y( GT )
);


sky130_fd_sc_hd__nor2_1
x11 ( 
 .A( GT ),
 .B( EQ ),
 .Y( LT )
);

endmodule
