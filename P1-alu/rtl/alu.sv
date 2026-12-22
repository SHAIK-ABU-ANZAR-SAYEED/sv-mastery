`default_nettype none
module alu #(parameter int W = 8) (
  input  logic [W-1:0] a, b,
  input  logic [2:0]   op_in,
  output logic [W-1:0] y,
  output logic [3:0]   flags      // {z, n, c, v}
);

  typedef enum logic [2:0] {ADD, SUB, AND_, OR_, XOR_, SHL, SHR, PASSB} op_t;
  typedef struct packed { logic z, n, c, v; } flags_t;
  flags_t f;
  assign flags = f;

  always_comb begin
    y = '0; f = '0;

    unique case (op_in)
      ADD:  begin {f.c, y} = (W+1)'(a)+(W+1)'(b); f.v = (a[W -1] == b[W-1]) & (a[W -1] != y[W-1]); end
      SUB:  begin {f.c, y} = (W+1)'(a)-(W+1)'(b); f.v = (a[W -1] != b[W-1]) & (a[W -1] != y[W-1]); end
      AND_: y=a&b;
      OR_: y=a|b;
      XOR_: y=a^b;
      SHL: y=a<<1;
      SHR: y=a>>1;
      PASSB: y=b;
    endcase

    f.z = (y=='0);
    f.n = y[W-1];
  end
endmodule
