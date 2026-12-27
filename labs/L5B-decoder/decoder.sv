module decoder (
  input  logic [15:0] instr,
  output logic [3:0]  op, rd, rs1, rs2,
  output logic [7:0]  imm,
  output logic [11:0] target,
  output logic is_alu, is_ldi, is_jmp, illegal);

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

  assign u = instr;
  assign op = u.r.op;
  assign rd = u.r.rd;
  assign rs1 = u.r.rs1;
  assign rs2 = u.r.rs2;
  assign imm = u.i.imm;
  assign target = u.j.target;

  always @(*) begin
    is_alu =1'b0; is_ldi =1'b0; is_jmp =1'b0; illegal =1'b0;
    if (op inside {OP_ADD, OP_SUB, OP_AND, OP_OR }) is_alu = 1'b1;
    else if (op == OP_LDI) is_ldi=1'b1;
    else if (op == OP_JMP) is_jmp=1'b1;
    else illegal = 1'b1;
  end
endmodule
module tb;
  logic [15:0] instr;
  logic [3:0]  op, rd, rs1, rs2;
  logic [7:0]  imm;
  logic [11:0] target;
  logic        is_alu, is_ldi, is_jmp, illegal;
  int          errors = 0;

  decoder dut (.instr (instr), .op(op), .rd(rd), .rs1(rs1), .rs2(rs2), .imm(imm),
               .target(target), .is_alu(is_alu), .is_ldi(is_ldi), .is_jmp(is_jmp),
               .illegal(illegal));

  initial begin
    for ( int k= 4'b0; k<=16; k++) begin
      instr = {k[3:0], 12'hA5C}; #1;
      if (is_alu  !== (k <= 3)  ||
          is_ldi  !== (k == 8)  ||
          is_jmp  !== (k == 12) ||
          illegal !== !(k <= 3 || k == 8 || k == 12) ||
          op!==k || rd !== 4'hA || rs1 !== 4'h5 || rs2 !== 4'hC || imm!== 8'h5c || target !== 12'hA5C  ) begin
        $display("FAIL op=%0d alu=%b ldi=%b jmp=%b ill=%b", k, is_alu, is_ldi, is_jmp, illegal);
        errors++;
      end end

    if (errors == 0)
      $display("PASS: all 16 opcodes decoded correctly");
    else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
