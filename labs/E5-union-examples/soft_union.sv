// union soft: write b, read w -> AA55 (slang elaboration check)
module chk;
  typedef union soft { logic [15:0] w; logic [7:0] b; } su_t;
  function automatic logic [15:0] write_b_read_w();
    su_t u;
    u.w = 16'hAAAA;
    u.b = 8'h55;
    return u.w;
  endfunction
  localparam logic [15:0] R = write_b_read_w();
  if ($bits(su_t) != 16) $error("size");
  if (R !== 16'hAA55)    $error("expected AA55");
endmodule
