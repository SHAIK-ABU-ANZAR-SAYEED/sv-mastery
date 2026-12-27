`default_nettype none
module tb;

  function automatic int count_ones  (logic [15:0] v);
    int cnt =0;
    foreach (v[i]) begin
      if (v[i]) cnt++;
    end
    return cnt;
  endfunction

  function automatic logic parity (logic [7:0] b);
    logic p=0;
    foreach (b[i]) begin
      p=p^b[i];
    end
    return p;
  endfunction

  function automatic int fib(int n);
    if (n==0) return 0;
    else if (n==1) return 1;
    else return (fib(n-1)+fib(n-2));
  endfunction

  task automatic swap (ref int a, ref int b);
    int tmp;
    tmp=a;
    a=b;
    b=tmp;
  endtask

  function automatic int max3(int a, int b = 0, int c = 0);
    if ((a>b)&&(a>c)) return a;
    else if (b>c) return b;
    else return c;
  endfunction

  function automatic logic [7:0] reverse_bits(logic [7:0] x);
    return {x[0],x[1],x[2],x[3],x[4],x[5],x[6],x[7]};
  endfunction

  int errors = 0;
  int x,y;
  initial begin

    if (count_ones(16'hF0F1) !== 9) begin $display("FAIL F1 ..."); errors++; end
    if (count_ones(16'h0000) !== 0) begin $display("FAIL F1 ..."); errors++; end
    if (parity(8'b1011_0001) !== 0) begin $display("FAIL F2 ..."); errors++; end
    if (parity(8'h07) !== 1) begin $display("FAIL F2 ..."); errors++; end
    if (fib(1) !== 1) begin $display("FAIL F3 ..."); errors++; end
    if (fib(10) !== 55) begin $display("FAIL F3 ..."); errors++; end

    x=3; y=8; swap(x, y);
    if (x !== 8 || y !== 3) begin $display("FAIL F4 ..."); errors++; end

    if (max3(5) !== 5) begin $display("FAIL F5 ..."); errors++; end
    if (max3(-1) !== 0) begin $display("FAIL F5 ..."); errors++; end
    if (max3(4,9,2) !== 9) begin $display("FAIL F5 ..."); errors++; end
    if (max3(.c(7), .a(1)) !== 7) begin $display("FAIL F5 ..."); errors++; end
    if (reverse_bits(8'b1100_0001) !== 8'b1000_0011) begin $display("FAIL F6 ..."); errors++; end


    if (errors>0) begin $display ("FAIL: %0d errors",errors); end
    else begin $display ("PASS: batch 1"); end
    $finish;
  end
endmodule
