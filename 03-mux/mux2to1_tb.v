  reg a, b, sel;
  wire y;

  mux2to1 m1(a, b, sel, y);

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    a = 0; b = 1; sel = 0; #10;
    $display("a=%b b=%b sel=%b y=%b", a, b, sel, y);
    a = 0; b = 1; sel = 1; #10;
    $display("a=%b b=%b sel=%b y=%b", a, b, sel, y);
    a = 1; b = 0; sel = 0; #10;
    $display("a=%b b=%b sel=%b y=%b", a, b, sel, y);
    a = 1; b = 0; sel = 1; #10;
    $display("a=%b b=%b sel=%b y=%b", a, b, sel, y);
  end
endmodule