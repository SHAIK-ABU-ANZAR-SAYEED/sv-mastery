// Legal: logic [7:0] and byte members (same size, different types) -> a=ff b=-1 bits=8
module tb;
  typedef union packed { logic [7:0] a; byte b; } u_t;
  u_t u;
  initial begin
    u.b = -1;
    $display("a=%h b=%0d bits=%0d", u.a, u.b, $bits(u_t));
    $finish;
  end
endmodule
