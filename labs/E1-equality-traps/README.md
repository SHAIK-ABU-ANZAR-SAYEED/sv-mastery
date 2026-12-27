# E1 – Ten equality and X traps

**Goal:** write ten small cases where x/z values give a surprising result, each with its expected
answer and an explanation in a comment.

**SystemVerilog features:** `==`, `!=`, `===`, `!==`, `==?`, `!=?` (§11.4.5, §11.4.6),
`if` with an unknown condition (§12.4), the conditional operator with an unknown select (§11.4.11), reduction `&`

## What's inside
| File | What it is |
|------|-----------|
| `traps.sv` | the ten traps; each line prints `expect=` next to `got=` |

## How it works
Inputs: `a = 4'b1x01`, `k = 4'b0110`, `l = 4'b1101`, `z4 = 4'bxxzz`, `x = 1'bx`

| Trap | Expression | Result | Rule |
|------|-----------|--------|------|
| T1 | `a & k` | `0x00` | x stays in its own bit |
| T2 | `a == k` | `0` | a known bit differs, so the result is definitely 0 |
| T3 | `a != k` | `1` | same reason |
| T4 | `a !== k` | `1` | case inequality never gives x |
| T5 | `l ==? a` | `1` | x/z bits on the right side are don't-cares |
| T6 | `k !=? a` | `1` | a known bit differs |
| T7 | `if (x)` | else branch | an unknown condition counts as false |
| T8 | `if (a > k)` | else branch | the compare is x, so it counts as false |
| T9 | `z4 ? k : ~k` | `xxxx` | unknown select: both sides merged bit by bit |
| T10 | `&a` | `0` | one known 0 decides the AND reduction |

## How to run
```sh
iverilog -g2012 -o sim traps.sv && vvp sim
```

## Results
```
slang:   0 diagnostics
Icarus:  T1 expect=0x00 got=0x00 … T10 expect=0 got=0   (all 10 match)
```
⚙️ Run on **Icarus** (4-state). Verilator can't build this file: it only accepts `==?`/`!=?` with a constant on the right side, and it is 2-state anyway.
