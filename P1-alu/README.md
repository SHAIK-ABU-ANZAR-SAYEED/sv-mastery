# P1 · Parameterised ALU with exhaustive self-checking testbench

SystemVerilog ALU (`rtl/alu.sv`), parameterised on data width `W` (default 8), with:

- 8 operations selected by a 3-bit opcode, named with an `enum`: ADD, SUB, AND, OR, XOR, SHL, SHR, PASSB
- a packed-struct flags output `{z, n, c, v}`: zero, negative, carry/borrow, signed overflow
- a single `always_comb` block with defaults first (no latches) and `unique case`
- carry captured with a `(W+1)'` size cast

## Verification

`tb/tb_alu.sv` checks **every** combination of `a`, `b` and opcode at `W = 4` (2048 cases) against an
independent reference model written in plain 32-bit `int` arithmetic, compares outputs and all four flags
with `!==`, and prints `PASS` or `FAIL: N errors`.

The testbench was itself checked against deliberately broken ALUs to prove it catches bugs:

| DUT | Result |
|---|---|
| this ALU | PASS: all 2048 cases |
| ADD overflow flag stuck at 0 | FAIL: 64 errors |
| `n` flag taken from the LSB | FAIL: 960 errors |

## Results

| Check | Result |
|---|---|
| slang (IEEE 1800-2023 mode) | 0 errors, 0 warnings |
| Verilator 5.020 `-Wall` | clean |
| Yosys 0.33 synthesis | 253 cells, no latches |
| Exhaustive test, W = 4 | 2048 / 2048 pass |
| Exhaustive test, W = 8 (trainer's model) | 524288 / 524288 pass |

## Run it

```sh
verilator --binary --timing --top-module tb rtl/alu.sv tb/tb_alu.sv -o sim && ./obj_dir/sim
```

Note: Icarus Verilog 12 cannot compile the RTL (it does not support writing packed-struct members inside
`always_comb`), so use Verilator or a commercial simulator.
