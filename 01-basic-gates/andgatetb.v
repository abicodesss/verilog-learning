module test;
  reg a, b;
  wire y;

  andgate g1(a, b, y);

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    a = 0; b = 0; #10;
    $display("a=%b b=%b y=%b", a, b, y);
    a = 0; b = 1; #10;
    $display("a=%b b=%b y=%b", a, b, y);
    a = 1; b = 0; #10;
    $display("a=%b b=%b y=%b", a, b, y);
    a = 1; b = 1; #10;
    $display("a=%b b=%b y=%b", a, b, y);
  end
endmodule
