# L1 – X-propagation table (predict, then run)

**Goal:** predict what 20 operators do with `x` and `z` bits, then run them on a 4-state simulator.

**SystemVerilog features:** 4-state values (§6.3.1), bitwise, reduction, logical and arithmetic operators,
shifts, `===` and `!=?` (§11.4), the conditional operator with an unknown select (§11.4.11)

## What's inside
| File | What it is |
|------|-----------|
| `x_prop_table.sv` | the 20 expressions, printed one per line |

## How it works
Inputs: `a = 4'b10x1`, `k = 4'b0110`, `z4 = 4'bzzzz`, `x1 = 1'bx`

| # | Expression | Result | Why |
|---|-----------|--------|-----|
| 1 | `a & k` | `00x0` | bitwise: x stays in its own bit, and `0 & x = 0` |
| 2 | `a \| k` | `1111` | `1 \| x = 1` |
| 3 | `a ^ k` | `11x1` | XOR with x is always x |
| 4 | `~a` | `01x0` | NOT x = x |
| 5 | `&a` | `0` | one known 0 decides an AND reduction |
| 6 | `\|a` | `1` | one known 1 decides an OR reduction |
| 7 | `^a` | `x` | parity needs every bit |
| 8 | `a && 1'b0` | `0` | logical AND with false |
| 9 | `a \|\| 1'b0` | `1` | `a` has a known 1, so it is true |
| 10 | `!a` | `0` | `a` is true, so `!a` is false |
| 11 | `x1 && 1'b1` | `x` | an unknown operand stays unknown |
| 12 | `a + k` | `xxxx` | arithmetic: one x bit makes the whole result x |
| 13 | `k << x1` | `xxxx` | an unknown shift amount gives all x |
| 14 | `a << 1` | `0x10` | a known shift moves the x bit along |
| 15 | `a < k` | `x` | relational compare with x gives x |
| 16 | `a === 4'b10x1` | `1` | case equality matches x to x exactly |
| 17 | `a !=? 4'b1xx0` | `1` | x on the right side is a don't-care, but bit 0 differs (1 vs 0) |
| 18 | `x1 ? k : ~k` | `xxxx` | unknown select: both sides merged bit by bit, and they differ everywhere |
| 19 | `{a[3:2], z4[1:0]}` | `10zz` | concatenation keeps z |
| 20 | `k == z4` | `x` | logical equality with z gives x |

## How to run
```sh
iverilog -g2012 -o sim x_prop_table.sv && vvp sim
```

## Results
```
slang:   0 diagnostics
Icarus:  the 20 results in the table above
```
⚙️ Run this lab on **Icarus**. Verilator is a 2-state simulator: it turns every x and z into 0 or 1, so its output for this lab is meaningless.

## What I learned
- **Bitwise operators keep an x local; arithmetic operators let it spread to every bit.**
- A known 0 decides an AND and a known 1 decides an OR, even when the other bits are x.
- `===` and `==?` are the comparisons that give definite answers with x.
