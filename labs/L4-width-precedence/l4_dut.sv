// Lab L4: width and precedence traps - fixed design
`default_nettype none
module l4_dut (
  input  logic        [7:0] a, b,
  input  logic signed [7:0] s,
  input  logic        [3:0] status,
  output logic        [7:0] avg,
  output logic              ovf,
  output logic signed [7:0] s_div4,
  output logic              ready
);
  localparam logic [3:0] MASK = 4'b1000;
  assign avg    = ({1'b0,a} + b) >> 1;
  assign ovf    = {1'b0,a}+ b > 8'd255;
  assign s_div4 = (s >>> 2);
  assign ready  = (status & MASK) == MASK;
endmodule
`default_nettype wire
