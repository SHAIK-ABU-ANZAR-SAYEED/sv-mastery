// union soft predict item: 12'h123 then n=F -> 12F (slang elaboration check)
module chk;
  typedef union soft { logic [11:0] w; logic [3:0] n; } su_t;
  function automatic logic [11:0] f(); su_t u; u.w = 12'h123; u.n = 4'hF; return u.w; endfunction
  localparam logic [11:0] R = f();
  if (R !== 12'h12F) $error("not 12F");
endmodule
