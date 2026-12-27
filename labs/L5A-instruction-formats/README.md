# L5A – Instruction formats with enum, struct and union

**Goal:** describe a 16-bit toy instruction set with types instead of raw bit slicing.

**SystemVerilog features:** `typedef enum` (§6.19), packed `struct` (§7.2), packed `union` (§7.3),
enum `.name()` (§6.19.5), `inside` (§11.4.13)

## What's inside
| File | What it is |
|------|-----------|
| `instr_formats.sv` | the types and a test that decodes and prints four instructions |

## How it works
- `opcode_t`: a 4-bit `enum` with `OP_ADD = 0`, `OP_SUB = 1`, `OP_AND = 2`, `OP_OR = 3`, `OP_LDI = 8` and `OP_JMP = 12`
- three packed `struct` formats that share the opcode field in the top 4 bits:
  ```
  R-type:  | op[15:12] | rd[11:8] | rs1[7:4] | rs2[3:0] |
  I-type:  | op[15:12] | rd[11:8] |      imm[7:0]       |
  J-type:  | op[15:12] |          target[11:0]          |
  ```
- a packed `union` that overlays the three formats with a raw 16-bit view, so one write
  to `u.raw` can be read back through any format
- the opcode picks the format to print: `inside` for the ALU group, `==` for LDI and JMP,
  and an `ILLEGAL` branch for everything else

## How to run
```sh
verilator --binary -Wall -Wno-fatal instr_formats.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Verilator:  bits: r=16 i=16 j=16 u=16
            123: OP_ADD rd=1 rs1=2 rs2=3
            85a7: OP_LDI rd=5 imm=a7
            c3f0: OP_JMP  target=3f0
            7000: ILLEGAL op=7
```
⚙️ Icarus 12 doesn't support the `inside` operator yet (*"sorry: inside expressions not supported"*), so run this lab on Verilator.

## What I learned
- In a plain (non-`soft`) packed union, every member must have the same width: all 16 bits here.
- `.name()` returns an empty string for a value that isn't an enum member, such as opcode 7.
- Enum values don't have to be consecutive (`OP_LDI = 8`, `OP_JMP = 12`).
