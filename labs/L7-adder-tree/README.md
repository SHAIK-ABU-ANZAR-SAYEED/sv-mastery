# L7 – Parameterized adder tree with generate

**Goal:** add `N` words of `W` bits each with a binary tree of 2-input adders, built with `generate`.

**SystemVerilog features:** `generate` for/if (§27.4, §27.5), `genvar`, named generate blocks (§27.6),
typed parameters and `localparam` in the header (§6.20), size casts `OW'(…)` (§6.24.1)

## What's inside
| File | What it is |
|------|-----------|
| `adder_tree.sv` | the parameterized design |
| `tb_adder_tree.sv` | self-checking testbench with two DUTs |

## How it works
```
level 0:  in0 in1  in2 in3  in4 in5  in6 in7     N values
            \ /      \ /      \ /      \ /
level 1:    s0       s1       s2       s3        N/2
              \     /           \     /
level 2:        s0                s1             N/4
                   \             /
level 3:                 s0 = sum                1 value  (L = log2 N levels)
```
- `localparam L = $clog2(N)` and `OW = W + L`, so the sum is wide enough never to overflow
- an outer loop over levels and an inner loop over the values in each level
- **one array per level**, declared inside the level's named block `g_lvl[i]`
- value `j` of a level = values `2j` + `2j+1` of the previous level: `g_lvl[i-1].s[2*j] + g_lvl[i-1].s[(2*j)+1]`
- every generate block is named, so hierarchy paths are stable, e.g. `g_lvl[2].g_blk[1]`

**Testbench:**
- two DUTs at once: `N=8, W=8` and `N=4, W=16`
- corner cases (all 0s, all 1s) plus 1000 random vectors
- an `int` reference model computes the expected sum
- the check uses `!==`, so an x or z result is caught

## How to run
```sh
iverilog -g2012 -o sim adder_tree.sv tb_adder_tree.sv && vvp sim
verilator --binary -Wall -Wno-fatal adder_tree.sv tb_adder_tree.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Icarus:     Passed and errors=0
Verilator:  Passed and errors=0   (-Wall: no width warnings)
```
- **Other sizes:** also checked with N=4/W=16, N=2/W=8 and N=16/W=4.
- **Planted bugs:** the testbench catches all four:
  - `+` changed to `^`
  - the sum read from the wrong level
  - a node one bit too narrow
  - an undriven input word, which gives x

## What I learned
- **Build it by hand first.** Write the tree out for N = 4, find the line that repeats, then let generate write it.
- ⚙️ **Verilator limit.** Verilator 5.020 simulates a single 2-D array shared by all levels wrongly (`UNOPTFLAT`), so each level gets its own array.
- **Two meanings of `for`.** A `for` in the module body is a generate loop that builds hardware; a `for` inside `initial` or `always` runs during simulation.
- **Making it faster.** To raise the clock speed, add **pipeline registers** between the levels. This structure makes that a one-line change.
