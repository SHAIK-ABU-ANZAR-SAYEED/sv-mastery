# L5B – Instruction decoder + self-checking testbench

**Goal:** turn the L5A types into a `decoder` module and test all 16 opcodes automatically.

**SystemVerilog features:** packed union field decode (§7.3), `inside` (§11.4.13),
`!==` 4-state compare (§11.4.6), self-checking testbench loop

## What's inside
| File | What it is |
|------|-----------|
| `decoder.sv` | the `decoder` module and its testbench `tb` |

## How it works
- **Decoder:** a union overlays the instruction formats, and continuous assignments pull out every field:
  `op`, `rd`, `rs1`, `rs2`, `imm`, `target`.
- **Class flags:** combinational logic sets `is_alu`, `is_ldi`, `is_jmp` or `illegal`.
- **Testbench:** loops over all 16 opcodes with the fixed field pattern `A5C`. One combined `!==` check compares
  every output with the expected value, then it counts mismatches and prints PASS/FAIL.

## How to run
```sh
verilator --binary -Wall -Wno-fatal decoder.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Verilator:  PASS: all 16 opcodes decoded correctly
```
The testbench also catches injected bugs: LDI and JMP swapped, `rs2` wired to `rs1`, and `illegal` never set.
⚙️ Icarus 12 doesn't support `inside`, so run this lab on Verilator.

## What I learned
- **Off-by-one:** my first loop used `k <= 16`, which is 17 iterations. At `k = 16`, the opcode `k[3:0]`
  wraps to 0, so the check reported one false failure. `k < 16` covers exactly the 16 opcodes.
- A testbench bug can look exactly like a design bug. Check the testbench first when a single, odd case fails.
- A 4-bit loop counter with `k <= 15` never ends, because it wraps from 15 back to 0. That's why the loop uses an `int`.
