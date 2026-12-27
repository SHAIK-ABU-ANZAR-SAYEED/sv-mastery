// Exhaustive self-checking testbench for bitrev (all 256 inputs)
module tb_bitrev;
  logic [7:0] a, r; int err = 0;
  bitrev dut (.a(a), .r(r));
  initial begin
    for (int i = 0; i < 256; i++) begin
      a = i; #1;
      for (int k = 0; k < 8; k++) if (r[k] !== a[7-k]) err++;
    end
    $display("bitrev: %0d wrong bits over all 256 inputs -> %s", err, err == 0 ? "PASS" : "FAIL");
    $finish;
  end
endmodule
