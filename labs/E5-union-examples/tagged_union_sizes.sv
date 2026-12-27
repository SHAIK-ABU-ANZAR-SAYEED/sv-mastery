// Packed tagged union sizes: VInt = 33 bits, 5 int members = 35 bits (slang)
module chk;
  typedef union tagged packed { void Invalid; int Valid; } VInt;
  typedef union tagged packed { int a; int b; int c; int d; int e; } T5;
  if ($bits(VInt) != 33) $error("VInt not 33");
  if ($bits(T5) != 35) $error("T5 not 35");
endmodule
