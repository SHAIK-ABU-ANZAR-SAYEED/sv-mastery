# E4 – Reverse the bits of a byte (coding rep)

**Goal:** reverse the bit order of an 8-bit value with pure wiring, tested on all 256 inputs.

**SystemVerilog features:** bit-selects and concatenation (§11.4.12), vector direction `[7:0]` vs `[0:7]` (§7.4)

## What's inside
| File | What it is |
|------|-----------|
| `bitrev.sv` | `r = {a[0],a[1],…,a[7]}` |
| `tb_bitrev.sv` | exhaustive self-checking testbench, checking every bit of all 256 inputs |

## How to run
```sh
iverilog -g2012 -o sim bitrev.sv tb_bitrev.sv && vvp sim
verilator --binary -Wall -Wno-fatal bitrev.sv tb_bitrev.sv --top tb_bitrev && ./obj_dir/Vtb_bitrev
```

## Results
```
slang:      0 diagnostics
Icarus:     bitrev: 0 wrong bits over all 256 inputs -> PASS
Verilator:  bitrev: 0 wrong bits over all 256 inputs -> PASS
Yosys:      0 cells (pure wiring)
```

## What I learned
- **Declaring `logic [0:7] t; assign t = a;` does not reverse anything.** Assignment copies left to right:
  the leftmost (MSB) bit goes to the leftmost bit, whatever the index labels say. That version gets
  1024 of 2048 bits wrong.
- Reversing has to be written explicitly, for example with a concatenation or a loop.
