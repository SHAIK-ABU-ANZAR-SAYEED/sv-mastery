// Coding rep: reverse the bit order of a byte
`default_nettype none
module bitrev (input logic [7:0] a, output logic [7:0] r);
  assign r = {a[0],a[1],a[2],a[3],a[4],a[5],a[6],a[7]};
endmodule
`default_nettype wire
