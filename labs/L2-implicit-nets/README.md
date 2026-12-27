# L2 – Implicit-net typo bug hunt

**Goal:** find three typos in an up/down counter that compile without any error, then make the
compiler catch them.

**SystemVerilog features:** implicit nets and `` `default_nettype none `` (§6.10, §22.8),
`always_ff` with asynchronous reset, reduction XOR for parity

## What's inside
| File | What it is |
|------|-----------|
| `updown.sv` | the fixed 4-bit up/down counter with a parity output, plus its self-checking testbench |

## How it works
The handout had three misspelled names. Without `` `default_nettype none ``, each one silently creates
a new 1-bit wire:

| Line in the handout | Problem | Fix |
|---------------------|---------|-----|
| `assign nxt_count = …` | `nxt_count` becomes a new wire, so `nxt` is never driven | `assign nxt = …` |
| `assign praity = ^count;` | `praity` becomes a new wire, so `parity` is never driven | `assign parity = …` |
| `.count(cuont)` in the testbench | `cuont` becomes a 1-bit wire, so the testbench's `count` is never connected | `.count(count)` |

**The handout's result (Icarus):** only a width warning, then
`RESULT: FAIL (count=xxxx parity=x, expected 0010/1)`.

**With `` `default_nettype none `` at the top, all three become compile errors:**
```
slang: error: use of undeclared identifier 'nxt_count'
       error: use of undeclared identifier 'praity'; did you mean 'parity'?
       error: use of undeclared identifier 'cuont'
```

## How to run
```sh
iverilog -g2012 -o sim updown.sv && vvp sim
verilator --binary -Wall -Wno-fatal updown.sv --top tb && ./obj_dir/Vtb
```

## Results
```
slang:      0 diagnostics
Icarus:     up   count=0001 parity=1 … down count=0010 parity=1   RESULT: PASS
Verilator:  RESULT: PASS
```

## What I learned
- An undeclared name in Verilog/SV is not an error by default. It quietly becomes a 1-bit wire.
- Start every file with `` `default_nettype none `` and end it with `` `default_nettype wire ``.
