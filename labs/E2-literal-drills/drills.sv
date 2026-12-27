// Module 4 hands-on: 15 predict-the-output drills
// (literals, signedness, truncation). Run: iverilog -g2012 drills.sv && vvp a.out
module tb;
  logic [7:0] t; logic [15:0] v16; logic [39:0] v40; logic [7:0] y8, y9;
  int i = -3; logic [3:0] u = 2;
  logic signed [7:0] s = -4; logic [15:0] a16;
  logic [3:0] n; logic [11:0] x12; logic signed [7:0] p;
  initial begin
    $display("D1  %b", 6'o5);
    t = 12'h3A5;              $display("D2  %h", t);
    $display("D3  %0d", $bits('1));
    v16 = '1;                 $display("D4  %h", v16);
    v40 = 'hFFFF_FFFF;        $display("D5  %h", v40);
    $display("D6  %0d", 4'sb1110);
    $display("D7  %0d", -'d4 / 2);
    y8 = $signed(4'b1011);    $display("D8  %b", y8);
    y9 = $unsigned(4'sb1011); $display("D9  %b", y9);
    $display("D10 %b", i < u);
    a16 = s[7:0];             $display("D11 %h", a16);
    n = 8'hC7;                $display("D12 %h", n);
    x12 = -4'd3;              $display("D13 %h", x12);
    $display("D14 %0d", -4'd3);
    p = 8'sd200;              $display("D15 %0d", p);
    $finish;
  end
endmodule
