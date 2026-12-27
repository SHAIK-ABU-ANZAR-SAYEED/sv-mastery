# E6 – Functions and tasks

**Goal:** practice the different kinds of subroutine: six small functions and tasks, each with self-checks.

**SystemVerilog features:** `automatic` subroutines (§13.4.2), return types and `return` (§13.4.1),
recursion, `ref` arguments (§13.5.2), default values and named argument binding (§13.5.3, §13.5.4)

## What's inside
| File | What it is |
|------|-----------|
| `functions_tasks.sv` | the six subroutines and 12 self-checks |

## How it works
| # | Subroutine | Feature practiced |
|---|-----------|-------------------|
| F1 | `count_ones` | `foreach` over the bits of a vector |
| F2 | `parity` | XOR of all bits in a loop |
| F3 | `fib` | recursion (needs `automatic`) |
| F4 | `swap` | `task` with `ref` arguments |
| F5 | `max3` | default argument values, named argument binding |
| F6 | `reverse_bits` | concatenation |

## How to run
```sh
verilator --binary -Wall -Wno-fatal functions_tasks.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Verilator:  PASS: batch 1      (all 12 checks pass)
```
⚙️ Icarus 12 can't parse named argument binding (`max3(.c(7), .a(1))`). That's a tool limit, not
an error in the code, so run this lab on Verilator.

## What I learned
- Subroutines in a module are **static** by default. Recursion needs `automatic`, or every call shares one copy of the variables.
- `ref` arguments are live: the caller's variable changes right away. `output` arguments are only copied back at return.
- Don't put unsized constants in a concatenation: `{x, y} !== {8, 3}` is illegal (§11.4.12). Compare each part on its own.
