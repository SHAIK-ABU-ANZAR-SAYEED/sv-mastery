# L6 – Making and removing accidental latches

**Goal:** write four blocks that infer latches by accident, compare which tools warn, then fix them.

**SystemVerilog features:** `always_comb` vs `always @(*)` (§9.2.2.2), latch inference, `case` coverage

## What's inside
| File | What it is |
|------|-----------|
| `latches_made.sv` | four blocks, each with an accidental latch (on purpose) |
| `latches_fixed.sv` | the same four blocks with no latches |

## How it works
| Block | How the latch happens | Fix |
|-------|----------------------|-----|
| `lat1` | `if` without `else` in `always_comb` | add `else y = 0` |
| `lat2` | `case` that misses `sel = 3` | assign `y = 0` before the `case` |
| `lat3` | `y` assigned in only one branch | assign `y` in both branches |
| `lat4` | `if` without `else` in `always @(*)` | change to `always_comb` and add `else` |

## Results
Tool comparison on `latches_made.sv`:

| Block | slang | Verilator `-Wall` | Yosys synthesis | Icarus |
|-------|-------|-------------------|-----------------|--------|
| `lat1` | latch warning | `LATCH` | **error** (latch in `always_comb`) | silent |
| `lat2` | latch warning | `CASEINCOMPLETE` | **error** | silent |
| `lat3` | latch warning | `LATCH` | **error** | silent |
| `lat4` (`always @(*)`) | **silent** | `LATCH` | builds a latch, **no error** | silent |

`latches_fixed.sv`: slang reports 0 diagnostics, and Yosys builds all four blocks with **no latches**.
Verilator only keeps a style note (`CASEINCOMPLETE`) on `lat2`, because the `case` has no `default`
item; the default value comes from the line before it.

## How to run
```sh
slang latches_made.sv                                # latch warnings
verilator --lint-only -Wall latches_made.sv          # LATCH / CASEINCOMPLETE warnings
yosys -p "read_verilog -sv latches_made.sv; synth -top lat4; stat"   # shows the $_DLATCH_ cell
```

## What I learned
- `always_comb` tells the tools "this must be combinational", so they report a latch. With
  `always @(*)`, slang and Yosys accept the latch silently.
- Icarus is a simulator, not a linter: it says nothing about latches.
- The simplest fix: give every output a default value at the top of the block.
