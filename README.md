# 4-bit CLA and SIMD-reconfigurable 8-bit adder (180 nm)

Course project for VLSI Design (IIIT Hyderabad, Monsoon 2026). It covers a registered 4-bit carry look-ahead adder in 180 nm CMOS, from schematic and sizing to layout and post-layout timing and power. It also has an 8-bit adder that can split into two 4-bit lanes, and both designs in Verilog, run on a Spartan-7 FPGA.

Full report: [Report/VLSI_Final_Report.pdf](Report/VLSI_Final_Report.pdf)

## Main results (post-layout, 1.8 V)

| | Schematic | Post-layout |
|---|---|---|
| Worst path (a0 → P0 → C3 → S3) | 545.5 ps | 818.5 ps |
| f_max (simulated, registered) | 1.493 GHz | 0.971 GHz |
| Power at f_max | 2.233 mW | 2.132 mW |
| Full 4-bit CLA layout | | 1164 × 722 λ (6807 µm²) |

SIMD adder vs. baseline 8-bit adder, both post-layout:
- Delay: +14.4 %
- Power: +2.8 %
- Area: no extra area; the carry-gating cell fits in an existing row.

All 15 layouts pass DRC with 0 errors.

## Layout

```
Tech_Files/                 SCMOS tech file and the 180 nm model cards
Part1_4bit_CLA/
  NGSPICE/                  schematic and post-layout decks (gates, P/G, CLA, sum, DFF,
                            full adder, critical path, f_max, power)
    sizing_sweep/           DFF and XOR sizing runs
  MAGIC/                    .mag layouts (leaf gates, blocks, cla_full) + tech file
    extracted/              ext2spice netlists (.spice) and ngspice versions (_ngspice.sp)
    tools/                  layout generator, LVS check, netlist converter, DRC script
Part2_8bit_SIMD_CLA/
  NGSPICE/                  SIMD and baseline 8-bit decks, delay and power
  MAGIC/                    carry_gate, simd_8bit, baseline_8bit layouts + extracted netlists
Part3_Verilog_FPGA/
  Verilog/                  behavioural + gate-level models, self-checking and waveform testbenches
  Vivado/                   batch synthesis script, timing constraint, reports
    board/                  Boolean board top, pin constraints, build/program scripts, bitstream
Report/                     LaTeX source, figures and the final PDF
```

## Running

**NGSPICE**: run each deck from its own folder, because the include paths are relative.
```
cd Part1_4bit_CLA/NGSPICE
ngspice -b cla_full.cir
```
Post-layout decks (`*_postlayout*.cir`) include the netlists in `MAGIC/extracted/`.

**MAGIC**:
```
cd Part1_4bit_CLA/MAGIC
magic -T ./SCN6M_DEEP.09.tech cla_full
```

**Verilog (Icarus)**:
```
cd Part3_Verilog_FPGA/Verilog
iverilog -o tb_selfcheck.vvp cla_verilog.v cla_gate_level.v tb_selfcheck.v
vvp tb_selfcheck.vvp
```
This runs 263,168 checks: every input of the 4-bit CLA, the registered CLA, and the SIMD adder in both modes. All pass.

**Vivado 2021.1**: target part `xc7s50csga324-1`.
- `Vivado/run_synth.tcl` synthesizes and implements both designs and writes the reports to `Vivado/reports/`.
- `Vivado/board/make_project.tcl` builds the Boolean board project and bitstream. Set `proj_dir` in the script to a path with no spaces first.
- `Vivado/board/program_board.tcl` programs the board.
