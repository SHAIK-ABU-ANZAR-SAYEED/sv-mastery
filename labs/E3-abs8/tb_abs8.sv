// Exhaustive self-checking testbench for abs8 (all 256 inputs)
module tb;
  logic signed [7:0] x; logic [7:0] y; int errs = 0, shown = 0;
  abs8 dut(.x(x), .y(y));
  initial begin
    for (int v = -128; v <= 127; v++) begin
      x = v; #1;
      if (y !== ((v < 0) ? -v : v)) begin
        errs++;
        if (shown < 4) begin shown++; $display("FAIL x=%0d: y=%0d expected %0d", v, y, (v<0)?-v:v); end
      end
    end
    $display("%0d / 256 wrong", errs);
    $finish;
  end
endmodule
