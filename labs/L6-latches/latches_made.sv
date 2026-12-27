`default_nettype none
module lat1 (
  input  logic en, a,
  output logic y);

  always_comb begin
    if (en)
      y=a;
  end
endmodule

module lat2 (
  input  logic a,b,c,
  input  logic [1:0] sel,
  output logic y);

  always_comb begin
    case(sel) begin
      2'd0: y=a;
      2'd1: y=b;
      2'd2: y=c;
    end
  end
endmodule

module lat3 (
  input  logic s, a,b,
  output logic x, y);

  always_comb begin
    if (s) begin
      x=a;
      y=b;
    end
    else
      x=a;
  end
endmodule

module lat4 (
  input  logic en, a,
  output logic y);

  always @(*) begin
    if (en)
      y=a;
  end
endmodule
