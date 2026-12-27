// Synthesis check: Yosys 0.33 -> 0 cells (a packed union is pure wiring)
`default_nettype none
module dec (input  logic [13:0] raw, output logic [1:0] op, output logic [9:0] imm, output logic [1:0] rs2);
  typedef struct packed { logic [1:0] op, rd, rs1, rs2; logic [5:0] pad; } r_fmt;
  typedef struct packed { logic [1:0] op, rd; logic [9:0] imm; }           i_fmt;
  typedef union packed { r_fmt r; i_fmt i; logic [13:0] raw; } instr_u;
  instr_u u;
  assign u.raw = raw;
  assign op  = u.i.op;
  assign imm = u.i.imm;
  assign rs2 = u.r.rs2;
endmodule
