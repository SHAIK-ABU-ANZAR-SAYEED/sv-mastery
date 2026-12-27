# SystemVerilog Labs

Hands-on labs from my SystemVerilog training (IEEE 1800-2023). Each lab focuses on one language
feature and has its own folder with the code and a README that explains it.

All code is checked with three free tools:
- **slang**, a strict standard-conformance compiler
- **Icarus Verilog 12**
- **Verilator 5.020**

Bigger designs live in the project folders (`P1-alu`, …) at the top of this repo.

## Lab index

| Lab | Topic | Key features | Run on |
|-----|-------|--------------|--------|
| [L5A](L5A-instruction-formats/) | Instruction formats | `enum`, packed `struct`, packed `union`, `.name()` | Verilator |
| [L5B](L5B-decoder/) | Instruction decoder + self-checking TB | union field decode, `inside`, `!==` checks | Verilator |
| [L6](L6-latches/) | Making and removing accidental latches | `always_comb` vs `always @(*)`, tool warnings | slang, Verilator, Yosys |
| [L7](L7-adder-tree/) | Parameterized adder tree | `generate`, `genvar`, named blocks, typed parameters | Icarus, Verilator |
| [E1](E1-functions-tasks/) | Functions and tasks | `automatic`, recursion, `ref`, default and named arguments | Verilator |

*Labs L1–L4 (4-state operators and X-propagation, implicit-net bugs, 2-state reset masking,
width and precedence traps) come next; see "Coming soon" below.*

## How to run a lab

```sh
cd L7-adder-tree

# Icarus Verilog
iverilog -g2012 -o sim *.sv && vvp sim

# Verilator
verilator --binary -Wall -Wno-fatal *.sv --top tb && ./obj_dir/Vtb
```
The testbench module is called `tb` in every lab that has one. L6 has no testbench: it's checked with lint and synthesis, and the commands are in its README.

## Adding a new lab

1. Create a folder `LX-short-name/` containing the final `.sv` files.
2. Copy `_template/README.md` into it and fill it in: goal, features, files, how it works, results, what I learned.
3. Add one row to the **Lab index** table above.
4. Only add code that compiles with no errors and passes its own testbench.

## Coming soon

| Lab | Topic |
|-----|-------|
| L1 | Predict-then-run X-propagation table (4-state operators) |
| L2 | Implicit-net typo bug hunt (`` `default_nettype none ``) |
| L3 | Reset bug hidden by a 2-state `bit` |
| L4 | Width and precedence traps, reading lint warnings |
| L8 → | One new lab per module as the course goes on |
