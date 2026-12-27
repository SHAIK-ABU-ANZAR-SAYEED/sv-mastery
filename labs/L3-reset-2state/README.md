# L3 – Reset bug hidden by a 2-state type

**Goal:** show how a missing reset looks fine with 2-state `bit` but fails with 4-state `logic`.

**SystemVerilog features:** 2-state vs 4-state types (§6.11), default initial values (§6.8),
`always_ff` with asynchronous reset, `!==` checks

## What's inside
| File | What it is |
|------|-----------|
| `reset_counters.sv` | the same counter declared with `bit` and with `logic` (fixed), plus one testbench for both |

## How it works
- Both counters count `inc` pulses, and the testbench gives three pulses, so it expects `cnt = 3`.
- **The bug:** the original reset only cleared `busy`, never `cnt`:
  ```systemverilog
  if (!rst_n) busy <= 1'b0;          // cnt has no starting value
  ```
- **What the original printed:**

  | Simulator | `cnt_bit` (2-state) | `cnt_logic` (4-state) |
  |-----------|---------------------|-----------------------|
  | Icarus | `cnt=011 PASS`, but only by luck: a `bit` starts at 0 | `cnt=xxx FAIL`: the bug shows up |
  | Verilator (2-state) | `PASS` | `PASS`: the bug is hidden in both |

- **The fix:** reset every register.
  ```systemverilog
  if (!rst_n) begin busy <= 1'b0; cnt <= '0; end
  ```

## How to run
```sh
iverilog -g2012 -o sim reset_counters.sv && vvp sim
```

## Results
```
slang:      0 diagnostics
Icarus:     cnt_bit: cnt=011 PASS    cnt_logic: cnt=011 PASS
Verilator:  cnt_bit: cnt=011 PASS    cnt_logic: cnt=011 PASS
```

## What I learned
- 2-state types (`bit`, `int`) start at 0 and can never hold x, so a missing reset goes unnoticed.
- Use `logic` for design registers and check with a 4-state simulator: the x is the warning sign.
- A 2-state simulator such as Verilator hides this kind of bug.
