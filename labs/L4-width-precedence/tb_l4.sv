// Lab L4 - exhaustive self-checking testbench (65536 + 65536 + 256 + 16 cases)
module tb_l4;
  logic [7:0] a, b, avg; logic signed [7:0] s, s_div4; logic [3:0] status; logic ovf, ready;
  int e_avg = 0, e_ovf = 0, e_div = 0, e_rdy = 0;
  l4_dut dut (.*);
  initial begin
    for (int i = 0; i < 256; i++) for (int j = 0; j < 256; j++) begin
      a = i; b = j; #1;
      if (avg !== 8'((i + j) / 2)) e_avg++;
      if (ovf !== ((i + j) > 255)) e_ovf++;
    end
    for (int i = -128; i < 128; i++) begin
      s = i; #1;
      if (s_div4 !== 8'(i >>> 2)) e_div++;
    end
    for (int i = 0; i < 16; i++) begin
      status = i; #1;
      if (ready !== status[3]) e_rdy++;
    end
    $display("avg errors   : %0d / 65536", e_avg);
    $display("ovf errors   : %0d / 65536", e_ovf);
    $display("s_div4 errors: %0d / 256", e_div);
    $display("ready errors : %0d / 16", e_rdy);
    $display("%s", (e_avg + e_ovf + e_div + e_rdy) == 0 ? "PASS" : "FAIL");
    $finish;
  end
endmodule
