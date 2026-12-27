# L4 – Width and precedence traps

**Goal:** fix four expression bugs that come from expression widths, signedness and operator precedence,
and use the lint warnings to find them.

**SystemVerilog features:** context-determined expression width (§11.6), signed vs unsigned expressions (§11.8.1),
arithmetic shift `>>>` (§11.4.10), the operator precedence table (Table 11-2)

## What's inside
| File | What it is |
|------|-----------|
| `l4_dut.sv` | the fixed design |
| `tb_l4.sv` | exhaustive self-checking testbench provided with the lab (65536 + 65536 + 256 + 16 cases) |

## How it works
| Output | Original line | Bug | Fix |
|--------|---------------|-----|-----|
| `avg` | `(a + b) >> 1` | the sum is only 8 bits wide, so the carry is lost (no tool warns) | `({1'b0,a} + b) >> 1` makes the sum 9 bits |
| `ovf` | `a + b > 8'd255` | the compare is done in 8 bits, so it is never true | `{1'b0,a} + b > 8'd255` (9-bit context) |
| `s_div4` | `(s >>> 2) + 8'd0` | the unsigned `8'd0` makes the whole expression unsigned, so `>>>` fills with 0 | `(s >>> 2)` |
| `ready` | `status & MASK == MASK` | `==` binds tighter than `&` | `(status & MASK) == MASK` |

**The original design's results:** `avg` 32640 errors, `ovf` 32640, `s_div4` 128, `ready` 8, so `FAIL`.

## How to run
```sh
iverilog -g2012 -o sim l4_dut.sv tb_l4.sv && vvp sim
verilator --binary -Wall -Wno-fatal l4_dut.sv tb_l4.sv --top tb_l4 && ./obj_dir/Vtb_l4
```

## Results
```
slang:      0 diagnostics
Icarus:     avg 0 / 65536   ovf 0 / 65536   s_div4 0 / 256   ready 0 / 16   PASS
Verilator:  PASS
```

## What I learned
- An expression's width comes from its **context**, i.e. the widest operand, including the left side of an assignment. A comparison uses its own operands, not the 1-bit result.
- A single unsigned operand makes the whole expression unsigned, and that changes `>>>`.
- `==` binds tighter than `&`, `|` and `^`, so always use parentheses.
