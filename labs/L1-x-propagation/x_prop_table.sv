// Lab L1: predict-then-run X-propagation table (20 expressions on 4-state values)
`default_nettype none
module lab1;
logic [3:0] a  = 4'b10x1;
logic [3:0] k  = 4'b0110;
logic [3:0] z4 = 4'bzzzz;
logic       x1 = 1'bx;
  initial begin	
	#1;$display("%2d %b", 1, a & k);
	#1;$display("%2d %b", 2, a | k);
	#1;$display("%2d %b", 3, a ^ k);
	#1;$display("%2d %b", 4, ~a);
	#1;$display("%2d %b", 5, &a);
	#1;$display("%2d %b", 6, |a);
	#1;$display("%2d %b", 7, ^a);
	#1;$display("%2d %b", 8, a && 1'b0);
	#1;$display("%2d %b", 9, a || 1'b0);
	#1;$display("%2d %b", 10, !a);
	#1;$display("%2d %b", 11, x1 && 1'b1);
	#1;$display("%2d %b", 12, a + k);
	#1;$display("%2d %b", 13, k << x1);
	#1;$display("%2d %b", 14, a << 1);
	#1;$display("%2d %b", 15, a < k);
	#1;$display("%2d %b", 16, a === 4'b10x1);
	#1;$display("%2d %b", 17, a !=? 4'b1xx0);
	#1;$display("%2d %b", 18, x1 ? k : ~k);
	#1;$display("%2d %b", 19, {a[3:2], z4[1:0]});
	#1;$display("%2d %b", 20, k == z4);	
  end
endmodule
