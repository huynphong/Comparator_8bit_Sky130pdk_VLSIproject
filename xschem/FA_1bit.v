// sch_path: /home/me/Project/comparator_8bit/xschem/FA_1bit.sch
module FA_1bit
(
  output wire COUT,
  output wire SUM,
  input wire A,
  input wire B,
  input wire CIN,
  input wire VDD,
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
