module test;
  reg a, b;
  wire sum, carry;

  half_adder h1(a, b, sum, carry);

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    a = 0; b = 0; #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
    a = 0; b = 1; #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
    a = 1; b = 0; #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
    a = 1; b = 1; #10;
    $display("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
  end
endmodule