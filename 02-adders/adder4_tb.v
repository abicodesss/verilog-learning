module test;
  reg [3:0] a, b;
  wire [3:0] sum;
  wire cout;

  adder4 add1(a, b, sum, cout);

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    a = 4'd5;  b = 4'd3;  #10;
    $display("a=%d b=%d sum=%d cout=%b", a, b, sum, cout);
    a = 4'd9;  b = 4'd8;  #10;
    $display("a=%d b=%d sum=%d cout=%b", a, b, sum, cout);
    a = 4'd15; b = 4'd1;  #10;
    $display("a=%d b=%d sum=%d cout=%b", a, b, sum, cout);
    a = 4'd0;  b = 4'd0;  #10;
    $display("a=%d b=%d sum=%d cout=%b", a, b, sum, cout);
  end
endmodule