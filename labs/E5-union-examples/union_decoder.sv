// Packed union as an instruction decoder (Verilator: op=LDI rd=2 imm=3ff | rs1=3 rs2=3; Icarus 12 wants a cast)
module tb;
  typedef enum logic [1:0] {ALU, LDI, JMP, NOP} op_t;
  typedef struct packed { op_t op; logic [1:0] rd, rs1, rs2; logic [5:0] pad; } r_fmt;
  typedef struct packed { op_t op; logic [1:0] rd; logic [9:0] imm; }         i_fmt;
  typedef union packed { r_fmt r; i_fmt i; logic [13:0] raw; } instr_u;
  instr_u ins;
  op_t    o;
  initial begin
    ins.raw = 14'b01_10_1111111111;           // LDI, rd=2, imm=0x3FF
    o = ins.i.op;
    $display("op=%s rd=%0d imm=%h | same bits seen as r_fmt: rs1=%0d rs2=%0d", o.name(), ins.i.rd, ins.i.imm, ins.r.rs1, ins.r.rs2);
    $finish;
  end
endmodule
