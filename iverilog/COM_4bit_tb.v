`timescale 1ns / 1ps

module COM_4bit_tb();

reg  [3:0] A;
reg  [3:0] B;
reg        CIN;
wire       GT;
wire       EQ;
wire       LT;

reg        exp_gt, exp_eq, exp_lt;
integer    i, j;
integer    errors;

COM_4bit
x1 (
 .A( A ),
 .B( B ),
 .CIN( CIN ),
 .GT( GT ),
 .EQ( EQ ),
 .LT( LT )
);

initial begin
  $dumpfile("COM_4bit.vcd");
  $dumpvars(0, COM_4bit_tb);

  errors = 0;
  CIN    = 1'b1;          // bắt buộc = 1 để mạch tính B - A

  for (i = 0; i < 16; i = i + 1) begin
    for (j = 0; j < 16; j = j + 1) begin
      A = i;
      B = j;
      #10;                // chờ mạch ổn định

      // giá trị mong đợi tính độc lập, không lấy từ mạch
      exp_gt = (A >  B);
      exp_eq = (A == B);
      exp_lt = (A <  B);

      if (GT !== exp_gt || EQ !== exp_eq || LT !== exp_lt) begin
        errors = errors + 1;
        $display("ERROR: A=%0d B=%0d | GT=%b EQ=%b LT=%b | expected GT=%b EQ=%b LT=%b",
                 A, B, GT, EQ, LT, exp_gt, exp_eq, exp_lt);
      end
    end
  end

  if (errors == 0)
    $display("TEST PASSED: All 256 cases successful!");
  else
    $display("TEST FAILED: %0d errors", errors);

  $finish;
end

endmodule
