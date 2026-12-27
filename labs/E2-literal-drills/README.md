# E2 – Literal, sizing and signedness drills

**Goal:** fifteen predict-the-output drills on literals, truncation and signedness. Predict first, then run.

**SystemVerilog features:** sized/unsized literals and `'0 '1` (§5.7.1), signed literals, `$signed`/`$unsigned` (§11.7),
assignment truncation and extension, mixed signed/unsigned compares (§11.8.1)

## What's inside
| File | What it is |
|------|-----------|
| `drills.sv` | the 15 drills, D1–D15 |

## How to run
```sh
iverilog -g2012 -o sim drills.sv && vvp sim
```

## Results
Icarus and Verilator agree on all 15:

| Drill | Code | Output | Note |
|-------|------|--------|------|
| D1 | `6'o5` | `000101` | octal, padded to 6 bits |
| D2 | `t = 12'h3A5` (8-bit `t`) | `a5` | truncated on assignment |
| D3 | `$bits('1)` | `1` | unsized `'1` is self-determined as 1 bit |
| D4 | `v16 = '1` | `ffff` | `'1` fills the whole target |
| D5 | `v40 = 'hFFFF_FFFF` | `00ffffffff` | unsized hex is 32 bits, then zero-extended |
| D6 | `4'sb1110` | `-2` | signed literal |
| D7 | `-'d4 / 2` | `2147483646` | `'d4` is unsigned, so the whole expression is unsigned |
| D8 | `y8 = $signed(4'b1011)` | `11111011` | sign-extended |
| D9 | `y9 = $unsigned(4'sb1011)` | `00001011` | zero-extended |
| D10 | `i < u` (int −3, 4-bit unsigned 2) | `0` | mixed compare is done unsigned |
| D11 | `a16 = s[7:0]` (s = −4) | `00fc` | a part-select is always unsigned |
| D12 | `n = 8'hC7` (4-bit `n`) | `7` | truncated |
| D13 | `x12 = -4'd3` | `ffd` | widened to 12 bits first, then negated |
| D14 | `-4'd3` alone | `13` | 4-bit unsigned result |
| D15 | `p = 8'sd200` | `-56` | 200 doesn't fit in signed 8 bits |

```
slang: 0 errors (one intended warning on D15: "vector literal too large for the given number of bits")
```
The lint warnings in this file (truncation, widening) are the point of the drills.
