`timescale 1ns / 1ps

module COM_8bit_tb();

reg signed [7:0] A;
reg signed [7:0] B;
reg              VDD;
reg              GND;
reg              CIN;
wire             GT;
wire             EQ;
wire             LT;

reg              exp_gt, exp_eq, exp_lt;
integer          i, j;
integer          errors;

COM_8bit
x1 (
 .A( A ),
 .B( B ),
 .VDD( VDD ),
 .GND( GND ),
 .CIN( CIN ),
 .GT( GT ),
 .EQ( EQ ),
 .LT( LT )
);

initial begin
  $dumpfile("COM_8bit.vcd");
  $dumpvars(0, COM_8bit_tb);

  errors = 0;
  VDD    = 1'b1;
  GND    = 1'b0;
  CIN    = 1'b1;   // CIN luôn bằng 1 để mạch tính B - A

  for (i = -128; i < 128; i = i + 1) begin
    for (j = -128; j < 128; j = j + 1) begin
      A = i;
      B = j;
      #10;

      exp_gt = (A >  B);   // so sánh có dấu vì A, B khai báo signed
      exp_eq = (A == B);
      exp_lt = (A <  B);

      if (GT !== exp_gt || EQ !== exp_eq || LT !== exp_lt) begin
        errors = errors + 1;
        if (errors <= 20)
          $display("ERROR: A=%0d B=%0d | GT=%b EQ=%b LT=%b | expected GT=%b EQ=%b LT=%b",
                   A, B, GT, EQ, LT, exp_gt, exp_eq, exp_lt);
      end
    end
  end

  if (errors == 0)
    $display("TEST PASSED: All 65536 signed cases successful!");
  else
    $display("TEST FAILED: %0d errors", errors);

  $finish;
end

endmodule
