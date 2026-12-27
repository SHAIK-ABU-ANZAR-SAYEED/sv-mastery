// Exercise: 10 equality-operator and X traps, each with its expected result
`default_nettype none
module traps;
logic [3:0] a  = 4'b1x01;
logic [3:0] k  = 4'b0110;
logic [3:0] l  = 4'b1101;
logic [3:0] z4 = 4'bxxzz;
logic       x = 1'bx;
logic b;
  initial begin	

// Trap 1: x OR 1 is 1, but x AND 1 is unknown (x)
	#1;$display("T1 expect=0x00 got=%b", a & k);
// Trap 2: == gives a definite 0, not x: bit 3 is 1 vs 0, so the values
//         can never be equal whatever the x is
	#1;$display("T2 expect=0 got=%b", a == k);
// Trap 3: != gives a definite 1, not x: bit 3 is 1 vs 0
	#1;$display("T3 expect=1 got=%b", a != k);
// Trap 4: !== gives a definite 1, not x: bit 3 is 1 vs 0
	#1;$display("T4 expect=1 got=%b", a !== k);
// Trap 5: ==? gives a definite 1, not x: x/z bits on the right side are don't-cares
	#1;$display("T5 expect=1 got=%b", l ==? a);
// Trap 6: !=? gives a definite 1, not x: bit 3 is 1 vs 0, so the don't-cares don't matter
	#1;$display("T6 expect=1 got=%b", k !=? a) ;
// Trap 7: an if condition that is x counts as false, so the else branch runs
if (x) b=1; else b=0;
	#1;$display("T7 expect=0 got=%b",  b) ;
// Trap 8: a > k is x (unknown bit), so the else branch runs
 if (a>k) b=1; else b=0;
	#1;$display("T8 expect=0 got=%b", b) ;
// Trap 9: an x select in ?: merges both results bit by bit; k and ~k differ in every bit -> xxxx
	#1;$display("T9 expect=xxxx got=%b",  z4 ? k : ~k) ;
// Trap 10: reduction & needs only one known 0 to give 0
	#1;$display("T10 expect=0 got=%b",  &a) ;
end
endmodule
