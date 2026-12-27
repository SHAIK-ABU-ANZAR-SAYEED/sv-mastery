// Coding rep: 8-bit absolute value
`default_nettype none
module abs8 (input  logic signed [7:0] x,
             output logic        [7:0] y);
  assign y = x[7] ? -x : x;
endmodule
`default_nettype wire
