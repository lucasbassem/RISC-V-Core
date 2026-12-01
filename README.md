# RISC-V Core

![Verilog](https://img.shields.io/badge/RTL-Verilog-2563eb)
![Target](https://img.shields.io/badge/FPGA-Artix--7-7c3aed)
![Toolchain](https://img.shields.io/badge/Vivado-2025.2-0f766e)

**Two processor architectures. One instruction set. Independently checked execution traces.**

A 32-bit RISC-V processor design in Verilog, comparing a single-cycle implementation with an FSM-controlled multicycle core. The project brings together a shared-ALU datapath, FPGA block RAM, a small assembler, self-checking testbenches, and a Python reference interpreter.

[Architecture](#architecture) · [Results](#verified-results) · [Quick start](#quick-start) · [Source map](#repository-structure)

## Highlights

- Single-cycle baseline and multicycle core with explicit fetch, decode, execute, memory, and writeback states.
- Integer arithmetic, multiplication, branches, jumps, and load/store operations.
- 1 KiB data memory with both a portable simulation model and a Vivado Block Memory Generator implementation.
- Eight test scenarios per core, including illegal instructions and memory-access faults.
- Independent validation of all 256 memory words, register writes, and multicycle state transitions for five programs.
- Saved synthesis, placement/routing, and simulation evidence for an Artix-7 target.

## Architecture

The multicycle core executes one instruction at a time and reuses its ALU across instruction fetch, target calculation, and execution. Intermediate registers preserve operands and results between states.

```mermaid
flowchart LR
    IF[Fetch] --> ID[Decode]
    ID --> EX[Execute]
    EX -->|Load / store| MEM[Memory]
    EX -->|ALU / jump| WB[Writeback]
    EX -->|Branch| IF
    MEM -->|Load| WB
    MEM -->|Store| IF
    WB --> IF
    ID -->|HALT| STOP[Stopped]
```

Faults also enter the stopped state and suppress architectural side effects.

| Operation | Multicycle latency |
| --- | ---: |
| Arithmetic / jump | 4 cycles |
| Load | 5 cycles |
| Store | 4 cycles |
| Branch | 3 cycles |
| HALT | 2 cycles |

**Supported instructions:** `ADD`, `ADDI`, `SUB`, `AND`, `OR`, `MUL`, `SLLI`, `LW`, `SW`, `BEQ`, `BNE`, `JAL`, `JALR`, and custom `HALT` (`0x000000ff`). This is a RISC-V instruction subset with multiplication; it does not implement the full RV32IM ISA or a pipeline.

Both cores use a 256 × 32-bit single-port data RAM. The FPGA configuration clocks RAM on the falling CPU edge with its extra primitive output register disabled. Defining `VIVADO_RAM` selects the vendor IP; otherwise the portable model is used. Reset clears registers, initializes `sp` to 1024, and preserves data memory. Testbench debug ports support setup and readback; synthesis wrappers tie them off.

## Verified results

The saved Vivado 2025.2 XSim logs record all eight tests passing for each core: two basic programs, recursive factorial, a branch sum, instruction edge cases, an illegal instruction, a misaligned store, and an out-of-range load.

[Single-cycle simulation log](results/part_a/xsim/simulation.log) · [Multicycle simulation log](results/part_b/xsim/simulation.log) · [Independent checks](results/independent-checks.log)

### FPGA implementation

Routed results for `xc7a35tcpg236-1`, with a **50 ns clock constraint (20 MHz)**:

| Metric | Single-cycle | Multicycle |
| --- | ---: | ---: |
| Slice LUTs | 1,390 | 1,311 |
| Slice registers | 1,057 | 1,306 |
| Block RAM tiles | 0.5 | 0.5 |
| DSPs | 3 | 3 |
| Worst setup slack | +6.562 ns | +4.397 ns |

[Single-cycle utilization](reports/part_a_routed_utilization.rpt) · [Multicycle utilization](reports/part_b_routed_utilization.rpt) · [Single-cycle timing](reports/part_a_routed_timing.rpt) · [Multicycle timing](reports/part_b_routed_timing.rpt)

These measurements use identical fixed program ROMs containing the five valid programs. They describe these builds, not a maximum-frequency measurement or a general performance advantage. The reports retain methodology warnings, including wide multipliers and I/O timing guidance. Physical-board operation has not been demonstrated here.

## Quick start

### Check the saved execution traces

Requires Python 3; no third-party Python packages are needed.

```sh
git clone https://github.com/lucasbassem/RISC-V-Core.git
cd RISC-V-Core
python tools/verify_results.py
```

The checker independently interprets each valid program and compares its memory and register-write sequence with the committed traces. It also validates each multicycle FSM transition. This checks saved evidence; it does not rerun an HDL simulation.

### Run a portable simulation

On Windows, install Icarus Verilog and pass its `bin` directory:

```powershell
.\run_portable.ps1 -IcarusBin 'C:\path\to\iverilog\bin'
python tools/verify_results.py
```

The script compiles and runs both testbenches. Program sources and their assembled `.hex` and `.lst` files are in [`programs/`](programs/). Regenerate these assets with `python tools/assemble.py` after editing assembly.

### Build with Vivado

With Vivado 2025.2 on `PATH`, run from the repository root:

```sh
vivado -mode batch -source build.tcl -tclargs a all
vivado -mode batch -source build.tcl -tclargs b all
```

Use `a` for the single-cycle core and `b` for the multicycle core. The scripts generate the projects, RAM IP, and simulation assets. Generated project directories are intentionally excluded from Git.

For project/IP setup only:

```sh
vivado -mode batch -source build.tcl -tclargs b setup
```

Then open `vivado_b/part_b.xpr` and select simulation top `tb_part_b`. Use `vivado_a/part_a.xpr` and `tb_part_a` for the baseline. To regenerate synthesis and route reports for an existing project:

```sh
vivado -mode batch -source synthesize.tcl -tclargs b
```

Close the project in other Vivado sessions before rebuilding. If simulation working files are reset, source `prepare_simulation.tcl` from the repository root in the Vivado Tcl Console before launching simulation, then use **Run All**. The optional `run_vendor_ram.ps1` script runs Icarus against generated AMD RAM models after project setup.

## Repository structure

| Path | Purpose |
| --- | --- |
| [`rtl/`](rtl/) | Processor cores, FSM controller, RAM, and synthesis wrappers |
| [`tb/`](tb/) | Self-checking single-cycle and multicycle testbenches |
| [`programs/`](programs/) | Assembly, machine code, listings, and RAM initialization |
| [`tools/`](tools/) | Assembler and independent reference interpreter |
| [`constraints/`](constraints/) | FPGA timing constraints |
| [`results/`](results/) | Saved memory dumps, commit traces, state traces, and simulation logs |
| [`reports/`](reports/) | Vivado utilization, timing, and design-rule reports |
| [`venus/`](venus/) | Simulator-compatible assembly variants using an exit ECALL |
| [`reference-evidence/`](reference-evidence/) | Captured Venus reference outputs |

Build products, waveforms, checkpoints, and generated vendor sources stay local. The source, scripts, and text evidence are tracked so the design can be reviewed and rebuilt without committing an entire tool workspace.
