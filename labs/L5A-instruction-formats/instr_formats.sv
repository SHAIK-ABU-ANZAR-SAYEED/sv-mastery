`default_nettype none
module tb;
  typedef enum  logic [3:0]  {OP_ADD = 0, OP_SUB = 1, OP_AND = 2, OP_OR = 3, OP_LDI = 8, OP_JMP = 12} opcode_t;

  typedef struct packed {
    opcode_t    op;
    logic [3:0] rd;
    logic [3:0] rs1;
    logic [3:0] rs2;} r_fmt_t;

  typedef struct packed {
    opcode_t    op;
    logic [3:0] rd;
    logic [7:0] imm;} i_fmt_t;

  typedef struct packed {
    opcode_t     op;
    logic [11:0] target;} j_fmt_t;

  typedef union packed {
    r_fmt_t      r;
    i_fmt_t      i;
    j_fmt_t      j;
    logic [15:0] raw;} instr_u;

  instr_u u;

  initial begin opcode_t op;
    $display ("bits: r=%0d i=%0d j=%0d u=%0d",$bits(u.r),$bits(u.i),$bits(u.j),$bits(u));

    u.raw= 16'h0123; op =u.r.op;
    if (op inside {OP_ADD, OP_SUB, OP_AND, OP_OR})
      $display("%0h: %0s rd=%0h rs1=%0h rs2=%0h",u.raw, u.r.op.name(),u.r.rd, u.r.rs1, u.r.rs2);
    else if (op == OP_LDI)
      $display("%0h: %0s rd=%0h imm=%0h",u.raw, u.r.op.name(),u.i.rd, u.i.imm);
    else if (op == OP_JMP)
      $display("%0h: %0s  target=%0h", u.raw, u.j.op.name(), u.j.target);
    else
      $display("%0h: ILLEGAL op=%0h %0s",u.raw, u.j.op, u.j.op.name());

    u.raw= 16'h85a7; op=u.r.op;
    if (op inside {OP_ADD, OP_SUB, OP_AND, OP_OR})
      $display("%0h: %0s rd=%0h rs1=%0h rs2=%0h",u.raw, u.r.op.name(),u.r.rd, u.r.rs1, u.r.rs2);
    else if (op == OP_LDI)
      $display("%0h: %0s rd=%0h imm=%0h",u.raw, u.r.op.name(),u.i.rd, u.i.imm);
    else if (op == OP_JMP)
      $display("%0h: %0s  target=%0h", u.raw, u.j.op.name(), u.j.target);
    else
      $display("%0h: ILLEGAL op=%0h %0s",u.raw, u.j.op, u.j.op.name());

    u.raw= 16'hc3f0; op=u.r.op;
    if (op inside {OP_ADD, OP_SUB, OP_AND, OP_OR})
      $display("%0h: %0s rd=%0h rs1=%0h rs2=%0h",u.raw, u.r.op.name(),u.r.rd, u.r.rs1, u.r.rs2);
    else if (op == OP_LDI)
      $display("%0h: %0s rd=%0h imm=%0h",u.raw, u.r.op.name(),u.i.rd, u.i.imm);
    else if (op == OP_JMP)
      $display("%0h: %0s  target=%0h", u.raw, u.j.op.name(), u.j.target);
    else
      $display("%0h: ILLEGAL op=%0h %0s",u.raw, u.j.op, u.j.op.name());

    u.raw= 16'h7000; op=u.r.op;
    if (op inside {OP_ADD, OP_SUB, OP_AND, OP_OR})
      $display("%0h: %0s rd=%0h rs1=%0h rs2=%0h",u.raw, u.r.op.name(),u.r.rd, u.r.rs1, u.r.rs2);
    else if (op == OP_LDI)
      $display("%0h: %0s rd=%0h imm=%0h",u.raw, u.r.op.name(),u.i.rd, u.i.imm);
    else if (op == OP_JMP)
      $display("%0h: %0s  target=%0h", u.raw, u.j.op.name(), u.j.target);
    else
      $display("%0h: ILLEGAL op=%0h %0s",u.raw, u.j.op, u.j.op.name());
    $finish;
  end
endmodule
