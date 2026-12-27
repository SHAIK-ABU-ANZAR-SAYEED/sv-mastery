// Packed union: three views of one 16-bit word (Icarus + Verilator: word=beef ... v+1=be01)
// Packed union: one 16-bit storage, three views. Write one member, read another.
module tb;
  typedef struct packed { logic [7:0] hi, lo; } halves_t;
  typedef union packed {
    logic [15:0]      word;
    logic [1:0][7:0]  bytes;
    halves_t          h;
  } view_t;                        // hard packed: every member is 16 bits
  view_t v;
  initial begin
    v.word = 16'hBEEF;
    $display("word=%h bytes[1]=%h bytes[0]=%h h.hi=%0h h.lo=%0h", v.word, v.bytes[1], v.bytes[0], v.h.hi, v.h.lo);
    v.h.lo = 8'h00;                // write through another member
    $display("word=%h  v[15:8]=%h  $bits(view_t)=%0d  v+1=%h", v.word, v[15:8], $bits(view_t), v + 16'd1);
    $finish;
  end
endmodule
