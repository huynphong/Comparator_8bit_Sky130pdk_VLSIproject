`timescale 100ps / 100ps

module FA_1bit_tb();

reg A;
reg B;
reg CIN;
wire SUM;
wire COUT;

FA_1bit
x1 (
 .A( A ),
 .B( B ),
 .CIN( CIN ),
 .SUM( SUM ),
 .COUT( COUT )
);

initial begin
  $dumpfile("FA_1bit.vcd");
  $dumpvars(0, FA_1bit_tb);
end

always begin
  A=0;B=0;CIN=0;#10
  A=1;B=0;CIN=0;#10
  A=0;B=1;CIN=0;#10
  A=1;B=1;CIN=0;#10
  A=0;B=0;CIN=1;#10
  A=1;B=0;CIN=1;#10
  A=0;B=1;CIN=1;#10
  A=1;B=1;CIN=1;#10
  $finish;
end

endmodule
