# E5 – Union examples (packed, soft, tagged)

**Goal:** small runnable examples of every kind of union, as a reference for the L5 labs.

**SystemVerilog features:** packed unions (§7.3.1), soft packed unions (new in 1800-2023), tagged unions (§7.3.2),
`$bits`

## What's inside
| File | What it shows | Output |
|------|---------------|--------|
| `packed_views.sv` | one 16-bit word seen as a word, as two bytes and as a struct; write one member, read another | `word=beef … word=be00 … v+1=be01` |
| `same_size_members.sv` | members can have different types if they are the same size (`logic [7:0]` and `byte`) | `a=ff b=-1 bits=8` |
| `union_decoder.sv` | a union used as an instruction decoder | `op=LDI rd=2 imm=3ff \| … rs1=3 rs2=3` |
| `union_wiring.sv` | synthesis check: a packed union is just wiring | Yosys: 0 cells |
| `soft_union.sv` | `union soft`: members may have different sizes; write `b`, read `w` | `AA55` (checked at elaboration) |
| `soft_union_predict.sv` | soft union: write `12'h123`, then `n = 4'hF` | `12F` (checked at elaboration) |
| `tagged_union.sv` | building values with `tagged Valid (…)` / `tagged Invalid` | — |
| `tagged_union_sizes.sv` | a packed tagged union adds tag bits: `VInt` = 33 bits, 5 `int` members = 35 bits | checked at elaboration |

## How to run
```sh
iverilog -g2012 -o sim packed_views.sv && vvp sim                       # one file at a time
verilator --binary -Wno-fatal union_decoder.sv --top tb && ./obj_dir/Vtb
slang soft_union.sv                                                 # soft/tagged: elaboration check only
```

## Results
- All 8 files: **slang 0 diagnostics** (IEEE 1800-2023 mode).
- `packed_views.sv` and `same_size_members.sv` run on Icarus and Verilator.
- `union_decoder.sv` runs on Verilator. ⚙️ Icarus 12 wants an explicit cast for the enum assignment.
- ⚙️ The **soft** and **tagged** unions aren't supported by any free simulator yet. Those files check
  themselves at elaboration with `$error`, and slang elaborates them cleanly.

## What I learned
- In a plain packed union, every member must have the same width. `union soft` relaxes that.
- A packed union costs no hardware: it is just several names for the same wires.
- A tagged union stores which member is valid, and reading the wrong member is an error.
