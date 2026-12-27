# E3 – 8-bit absolute value (coding rep)

**Goal:** a one-line combinational absolute value for a signed byte, tested on all 256 inputs.

**SystemVerilog features:** `logic signed`, the conditional operator, two's-complement negation (§11.4.3)

## What's inside
| File | What it is |
|------|-----------|
| `abs8.sv` | `y = x[7] ? -x : x` |
| `tb_abs8.sv` | exhaustive self-checking testbench (all 256 inputs) |

## How to run
```sh
iverilog -g2012 -o sim abs8.sv tb_abs8.sv && vvp sim
verilator --binary -Wall -Wno-fatal abs8.sv tb_abs8.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Icarus:     0 / 256 wrong
Verilator:  0 / 256 wrong
```

## What I learned
- The sign bit `x[7]` alone tells you whether the value is negative.
- −128 has no positive 8-bit signed counterpart. It works here because `y` is **unsigned**: `-(-128)` gives the bit pattern `1000_0000`, which reads as 128.
