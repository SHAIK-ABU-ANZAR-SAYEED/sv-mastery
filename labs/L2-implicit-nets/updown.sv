`default_nettype none
// Lab L2: implicit-net bug hunt - fixed version (the 3 typos are listed in the README)
module updown (
  input  logic       clk, rst_n, up,
  output logic [3:0] count,
  output logic       parity
);
  logic [3:0] nxt;

  assign nxt = up ? count + 4'd1 : count - 4'd1;

  always_ff @(posedge clk or negedge rst_n)
    if (!rst_n) count <= '0;
    else        count <= nxt;

  assign parity = ^count;
endmodule

module tb;
  logic       clk = 0, rst_n = 0, up = 1;
  logic [3:0] count;
  logic       parity;

  updown dut (.clk(clk), .rst_n(rst_n), .up(up), .count(count), .parity(parity));

  always #5 clk = ~clk;

  initial begin
    repeat (2) @(negedge clk);
    rst_n = 1;
    repeat (5) @(negedge clk) $display("up   count=%b parity=%b", count, parity);
    up = 0;
    repeat (3) @(negedge clk) $display("down count=%b parity=%b", count, parity);
    if (count !== 4'd2 || parity !== 1'b1) $display("RESULT: FAIL (count=%b parity=%b, expected 0010/1)", count, parity);
    else                                   $display("RESULT: PASS");
    $finish;
  end
endmodule
`default_nettype wire
