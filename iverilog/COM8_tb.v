`timescale 1ns / 1ps

module COM8_tb();

reg signed [7:0] A;
reg signed [7:0] B;
wire             GT;
wire             EQ;
wire             LT;

reg              exp_gt, exp_eq, exp_lt;
integer          i, j;
integer          errors;

COM8
x1 (
  .A   ( A    ),
  .B   ( B    ),
  .VDD ( 1'b1 ),
  .GND ( 1'b0 ),
  .GT  ( GT   ),
  .EQ  ( EQ   ),
  .LT  ( LT   )
);

initial begin
  $dumpfile("COM8.vcd");
  $dumpvars(0, COM8_tb);

  errors = 0;

  for (i = -128; i <= 127; i = i + 1) begin
    for (j = -128; j <= 127; j = j + 1) begin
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
    $display("TEST PASSED: All 65536 signed cases successful!");
  else
    $display("TEST FAILED: %0d errors", errors);

  $finish;
end

endmodule