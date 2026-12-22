module tb;
  localparam int W = 4;

  logic [W-1:0] a, b;
  logic [2:0] op;
  logic [W-1:0]y;
  logic [3:0] flags;

  alu #(.W(W)) dut ( .a(a) , .b(b), .op_in (op), .y(y) , .flags(flags));

  int errors = 0;
  logic [W-1:0] ey;
  logic  ec, ev, ez, en;
  int u, s, sa, sb;

  initial begin

    for (int o=0; o<=7 ; o++) begin
      for (int i=0; i<=(2**W-1) ; i++) begin
        for (int j=0; j<=(2**W-1) ; j++) begin
          a = i; b = j; op = o; #1;

          unique case (o)
            0: begin u = i+j; ey = u; ec = (u > 2**W - 1) ;
                 sa = $signed(a); sb = $signed(b); s = sa + sb ; ev=(s > 7) || (s < -8); end
            1: begin u = i-j; ey = u; ec = (i<j) ;
                 sa = $signed(a); sb = $signed(b); s = sa - sb ; ev=(s > 7) || (s < -8); end
            2: begin ey = a & b; ec= 0; ev= 0; end
            3: begin ey = a | b; ec= 0; ev= 0; end
            4: begin ey = a ^ b; ec= 0; ev= 0; end
            5: begin ey = a<<1; ec= 0; ev= 0; end
            6: begin ey = a>>1; ec= 0; ev= 0; end
            7: begin ey = b; ec= 0; ev= 0; end
          endcase
          ez = (ey == 0); en = ey[W-1];

          if (y !== ey || flags !== {ez, en, ec, ev}) begin errors++; if (errors <6) begin $display ( " FAIL op: %0d, a: %0d, b: %0d, Actual: y: %0d, flags: %0b, Expected: y: %0d, flags: %0b", o,i,j,y,flags,ey, {ez,en,ec,ev}); end end
        end
      end
    end
    if (errors==0) begin $display ("PASS: all 2048 cases"); end
    else begin  $display ("FAIL: %0d errors", errors); end
    $finish;
  end
endmodule
