# SystemVerilog Labs

Hands-on labs and exercises from my SystemVerilog training (IEEE 1800-2023). Each one has its own
folder with the code and a README explaining what it does, the real tool output, and what I learned.

All code is checked with three free tools:
- **slang**, a strict standard-conformance compiler: every file here elaborates with 0 errors
- **Icarus Verilog 12**, a 4-state simulator, needed to see x and z
- **Verilator 5.020**, a fast 2-state simulator and linter

Bigger designs live in the project folders (`P1-alu`, …) at the top of this repo.

## Labs

| Lab | Topic | Key features | Run on |
|-----|-------|--------------|--------|
| [L1](L1-x-propagation/) | X-propagation table (predict, then run) | 4-state operators, `===`, `!=?`, `?:` with x | Icarus |
| [L2](L2-implicit-nets/) | Implicit-net typo bug hunt | `` `default_nettype none ``, `always_ff` | Icarus, Verilator |
| [L3](L3-reset-2state/) | Reset bug hidden by a 2-state type | `bit` vs `logic`, missing reset | Icarus |
| [L4](L4-width-precedence/) | Width and precedence traps | expression width, signedness, `>>>`, precedence | Icarus, Verilator |
| [L5A](L5A-instruction-formats/) | Instruction formats | `enum`, packed `struct`, packed `union` | Verilator |
| [L5B](L5B-decoder/) | Instruction decoder + self-checking TB | union field decode, `inside`, `!==` checks | Verilator |
| [L6](L6-latches/) | Making and removing accidental latches | `always_comb` vs `always @(*)` | slang, Verilator, Yosys |
| [L7](L7-adder-tree/) | Parameterized adder tree | `generate`, `genvar`, named blocks | Icarus, Verilator |

## Exercises and coding reps

| # | Topic | Key features | Run on |
|---|-------|--------------|--------|
| [E1](E1-equality-traps/) | Ten equality and X traps | `==` `===` `==?`, `if` with x | Icarus |
| [E2](E2-literal-drills/) | Literal, sizing and signedness drills | literals, `$signed`, truncation | Icarus, Verilator |
| [E3](E3-abs8/) | 8-bit absolute value | signed compare, negation | Icarus, Verilator |
| [E4](E4-bitrev/) | Reverse the bits of a byte | concatenation, `[7:0]` vs `[0:7]` | Icarus, Verilator |
| [E5](E5-union-examples/) | Union examples | packed, `soft` and `tagged` unions | slang, Verilator |
| [E6](E6-functions-tasks/) | Functions and tasks | `automatic`, recursion, `ref`, default arguments | Verilator |

## How to run

Each folder's README lists the exact files. The general pattern:

```sh
# Icarus Verilog (4-state, shows x and z)
iverilog -g2012 -o sim *.sv && vvp sim

# Verilator (2-state); --top names the testbench module
verilator --binary -Wall -Wno-fatal *.sv --top tb && ./obj_dir/Vtb
```
"Run on" in the tables names the tools that support everything the lab uses. ⚙️ notes in each README explain the tool limits.

## Adding a new lab

1. Create a folder `LX-short-name/` (or `EX-…` for an exercise) containing the final `.sv` files.
2. Copy `_template/README.md` into it and fill it in: goal, features, files, how it works, results, what I learned.
3. Add one row to the right table above.
4. Only add code that compiles with no errors and passes its own testbench.

## Coming next

One new lab per module as the course goes on: L8 is next.
