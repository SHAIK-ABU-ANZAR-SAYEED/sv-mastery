# SystemVerilog Labs

Hands-on labs from my SystemVerilog training (IEEE 1800-2023). Each lab focuses on one
language feature. I write the code and check it with three free tools: the **slang**
compiler (strict standard checker), **Icarus Verilog 12** and **Verilator 5.020**.
Larger designs live in the project folders (`P1-alu`, …) at the top of this repo.

| Lab | Topic | Key SystemVerilog features | Status |
|-----|-------|----------------------------|--------|
| [L5A](#l5a--instruction-formats-with-enum-struct-and-union) | Instruction formats | `typedef enum`, packed `struct`, packed `union`, `.name()`, `inside` | ✅ runs |
| [L5B](#l5b--instruction-decoder--self-checking-testbench) | Instruction decoder | union-based field decode, `inside`, self-checking loop | ⚠️ 1 open fix |
| [L6](#l6--making-and-removing-accidental-latches) | Accidental latches | `always_comb` vs `always @(*)`, latch inference | ⚠️ 2 open fixes |
| [L7](#l7--parameterized-adder-tree-with-generate) | Adder tree | `generate` for/if, `genvar`, named blocks, typed parameters | ✅ passes |
| [E1](#e1--functions-and-tasks) | Functions & tasks | `automatic`, recursion, `ref`, default and named arguments | ✅ passes |

---

## L5A – Instruction formats with enum, struct and union

**Goal:** describe a 16-bit toy instruction set with types instead of raw bit slicing.

- `opcode_t`: a 4-bit `enum` (`OP_ADD`, `OP_SUB`, `OP_AND`, `OP_OR`, `OP_LDI = 8`, `OP_JMP = 12`)
- three packed `struct` formats that share the opcode field:
  - R-type `op | rd | rs1 | rs2`
  - I-type `op | rd | imm[7:0]`
  - J-type `op | target[11:0]`
- a packed `union` that overlays all three formats and a raw 16-bit view
- prints each instruction decoded by its opcode, including an `ILLEGAL` case

**File:** `L5A-instruction-formats/instr_formats.sv`

**Output (Verilator):**
```
bits: r=16 i=16 j=16 u=16
123: OP_ADD rd=1 rs1=2 rs2=3
85a7: OP_LDI rd=5 imm=a7
c3f0: OP_JMP  target=3f0
7000: ILLEGAL op=7
```
*What I learned:* in a plain (non-`soft`) packed union every member must have the same width (all 16 bits here).
`enum.name()` returns `""` for a value that isn't a member, such as opcode 7.

---

## L5B – Instruction decoder + self-checking testbench

**Goal:** turn L5A's types into a synthesizable `decoder` module and a testbench that
checks all 16 opcodes by itself.

- **Decoder outputs:** the instruction fields (`op`, `rd`, `rs1`, `rs2`, `imm`, `target`) and the class flags `is_alu`, `is_ldi`, `is_jmp`, `illegal`.
- **Testbench:** drives every opcode with a fixed field pattern (`A5C`), compares *all* outputs in one combined check, then counts errors and prints PASS/FAIL.

**File:** `L5B-decoder/decoder.sv` (module + testbench)

**Output (Verilator):**
```
FAIL op=16 alu=1 ldi=0 jmp=0 ill=0
FAIL: 1 errors
```
⚠️ **Open fix: an off-by-one in the testbench, not in the decoder.** The loop runs `k <= 16`,
which is 17 iterations. At `k = 16`, `k[3:0]` wraps to opcode 0, and `op !== k` compares 0 with 16,
so one false failure is reported. With `k < 16` the testbench prints `PASS`. It also catches
injected decoder bugs (LDI/JMP swapped, `rs2` wired to `rs1`, `illegal` never set).

---

## L6 – Making and removing accidental latches

**Goal:** write four blocks that *infer latches by accident*, see which tools warn, then fix them.

| Block | How the latch happens | Fix |
|-------|----------------------|-----|
| `lat1` | `if` without `else` in `always_comb` | add `else y = 0` |
| `lat2` | `case` without `default` | assign a default `y = 0` before the `case` |
| `lat3` | `y` assigned in only one branch | assign `y` in both branches |
| `lat4` | `if` without `else` in `always @(*)` | change to `always_comb` and add `else` |

**Files:** `L6-latches/latches_made.sv` (the latch versions), `L6-latches/latches_fixed.sv` (the fixes)

**Tool comparison (what I found):**
- **slang:** reports `inferred-latch` for the `always_comb` blocks, but stays silent on `always @(*)`.
- **Verilator:** reports a `LATCH` warning for each one (for the `case` block, a `CASEINCOMPLETE` warning instead).
- **Yosys:** refuses latches in `always_comb` but quietly builds one for `always @(*)`.
- **Icarus:** gives no warning at all.

The lesson: use `always_comb`, so the tools can tell you about the latch.

⚠️ **Open fixes (syntax only):**
- `latches_made.sv`, `lat2`: `case (sel) begin … end` should be `case (sel) … endcase`.
- `latches_fixed.sv`, `lat3`: the `always_comb begin` is missing its closing `end`.

With those two fixes, all four fixed blocks build with **no latches**.

---

## L7 – Parameterized adder tree with generate

**Goal:** add `N` words of `W` bits each with a binary tree of 2-input adders, built
entirely with `generate`.

```
level 0:  in0 in1  in2 in3  in4 in5  in6 in7     N values
            \ /      \ /      \ /      \ /
level 1:    s0       s1       s2       s3        N/2
              \     /           \     /
level 2:        s0                s1             N/4
                   \             /
level 3:                 s0 = sum                1 value  (L = log2 N levels)
```

- `adder_tree #(N, W)` with `localparam L = $clog2(N)` and `OW = W + L` (the sum never overflows)
- an outer `for (genvar i …)` loop over levels and an inner loop over the values of each level
- **one array per level**, declared inside the level's named block (`g_lvl[i].s`); value `j` of a level is the sum of values `2j` and `2j+1` from the level before (`g_lvl[i-1].s[2*j]` and `g_lvl[i-1].s[2*j+1]`)
- every generate block is named, so the hierarchy names are stable: `g_lvl[2].g_blk[1]`, and so on

**Testbench:** two DUTs at once (`N=8, W=8` and `N=4, W=16`). It tries corner cases (all 0s,
all 1s) plus 1000 random vectors, computes the expected sum with an `int` reference model,
and compares with `!==` so x/z can't hide a bug.

**Files:** `L7-adder-tree/adder_tree.sv`, `L7-adder-tree/tb_adder_tree.sv`

**Results:**
```
slang:      0 diagnostics
Icarus:     Passed and errors=0
Verilator:  Passed and errors=0   (-Wall: no width warnings)
```
Also checked with N=4/W=16, N=2/W=8 and N=16/W=4. The testbench catches four planted design
bugs: `+` changed to `^`, the sum read from the wrong level, a node one bit too narrow,
and an undriven input word that produces x.

*What I learned:*
- Verilator 5.020 simulates a single 2-D array shared by all levels incorrectly
  (`UNOPTFLAT`), which is why each level has its own array.
- For timing, this structure is the place to add **pipeline registers** between levels.

---

## E1 – Functions and tasks

Six small subroutines with 12 self-checks:

| # | Subroutine | Feature practiced |
|---|-----------|-------------------|
| F1 | `count_ones` | `foreach` over bits, `automatic` |
| F2 | `parity` | XOR reduction in a loop |
| F3 | `fib` | recursion (needs `automatic`) |
| F4 | `swap` | `task` with `ref` arguments |
| F5 | `max3` | default argument values, named argument binding |
| F6 | `reverse_bits` | concatenation |

**File:** `E1-functions-tasks/functions_tasks.sv`

**Results:** slang reports 0 diagnostics; Verilator prints `PASS` (all 12 checks).
Icarus 12 can't parse named argument binding (`max3(.c(7), .a(1))`), which is a tool limitation, not a code error.

---

## How to run

```sh
# Icarus Verilog
iverilog -g2012 -o sim adder_tree.sv tb_adder_tree.sv && vvp sim

# Verilator
verilator --binary -Wall -Wno-fatal adder_tree.sv tb_adder_tree.sv --top tb && ./obj_dir/Vtb
```

Labs L1–L4 (4-state operators and X-propagation, implicit-net bugs, 2-state reset masking,
width and precedence traps) were done earlier. Their files will be added here later.
