// Tagged union: building values with 'tagged' (slang only)
module tb;
  typedef union tagged {
    void Invalid;
    int  Valid;
  } VInt;
  VInt vi1, vi2;
  int  x;
  initial begin
    vi1 = tagged Valid (23 + 34);
    vi2 = tagged Invalid;
    x   = vi1.Valid;
    $display("x=%0d", x);
    $finish;
  end
endmodule
