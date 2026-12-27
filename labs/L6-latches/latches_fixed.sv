`default_nettype none
module lat1 (
  input  logic en, a,
  output logic y);

  always_comb begin
    if (en)
      y=a;
    else y=1'b0;
  end
endmodule

module lat2 (
  input  logic a,b,c,
  input  logic [1:0] sel,
  output logic y);

  always_comb begin
    y=1'b0;
    case(sel)
      2'd0: y=a;
      2'd1: y=b;
      2'd2: y=c;
    endcase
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
    else begin
      x=a;
      y=1'b0;
    end
  end
endmodule

module lat4 (
  input  logic en, a,
  output logic y);

  always_comb begin
    if (en)
      y=a;
    else y=1'b0;
  end
endmodule
