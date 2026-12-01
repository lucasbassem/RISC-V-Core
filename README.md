# RISC-V Parts 1 and 2

Part 1 is the single-cycle CPU (`rtl/riscv_single_cycle.v`). Part 2 is the complete FSM-controlled multicycle CPU (`rtl/riscv_multicycle.v` and `rtl/multicycle_controller.v`). The separate Part 1 archive is also provided. Nothing has been submitted to Canvas.

## Start

Open `vivado_b/part_b.xpr` in Vivado 2025.2 for the complete project; choose simulation top `tb_part_b`. Open `vivado_a/part_a.xpr` for the single-cycle comparison. Extract the archive into a local directory outside OneDrive before rebuilding. The comparison target is Artix-7 xc7a35tcpg236-1; no physical board is required by the assignment.

Vivado may mark runs out-of-date after extraction because file timestamps and project locations changed. The measured reports and routed checkpoints are preserved in `reports/`; use synthesize.tcl to regenerate runs at the new location.

`RISC-V-Final-Report.pdf` is delivered separately from the project archive. `results/part_a` and `results/part_b` contain real test output, full memory dumps, commit traces and VCD waveforms. `reports/` contains actual Vivado synthesis/implementation reports when successful. See the PDF for measured results and limitations.

## Requirements interpreted

The assignment introduction mentions a pipeline, but the detailed Part B specification explicitly requires an FSM-controlled multicycle processor and says it prepares for pipelining. This implementation follows those detailed requirements. It executes one instruction at a time. Both CPUs support ADD, ADDI, SUB, AND, OR, MUL, SLLI, LW, SW, BEQ, BNE, JAL, JALR and custom HALT (exact word 000000ff). This is a subset plus MUL, not a full RV32IM implementation.

## RAM and debugging

Both use the same IP Catalog single-port Block Memory Generator: 256 x 32 bits, zero-initialized via COE, extra primitive output register disabled, clocked on the falling CPU edge. Define `VIVADO_RAM` to select it. The portable model is used only when that define is absent. Debug RAM ports are for testbench setup and readback; synthesis wrappers tie them off. CPU reset sets all registers to zero except sp=1024 and preserves RAM.

## Rebuild

From this directory with Vivado on PATH:

```
vivado -mode batch -source build.tcl -tclargs a all
vivado -mode batch -source build.tcl -tclargs b all
```

The testbench assets are copied into the XSim working directories automatically. If projects are already generated, `vivado -mode batch -source synthesize.tcl -tclargs a` (or b) regenerates synthesis and route reports. Do not run builds against a project already open elsewhere.

To generate the project and RAM IP without starting XSim, use `vivado -mode batch -source build.tcl -tclargs a setup` (or b setup), then use the RAM-model test script and synthesize.tcl separately.

Both CPUs passed all eight tests in Vivado 2025.2 XSim on October 31, 2026. Logs and independently verified memory/register/FSM CSV traces are in results/part_a/xsim and results/part_b/xsim. Earlier AMD-model Icarus evidence is also retained.

The archive includes simulation results directories and program assets. If you reset or remove simulation working files, source prepare_simulation.tcl from this root in the Vivado Tcl Console before launching simulation. Then use Run All. No design changes were needed for the successful XSim runs.

`python tools/verify_results.py` independently interprets the five valid programs and checks every memory word, every architectural register write, and all multicycle state transitions against the saved traces.

## Design and evidence

IF captures the instruction and sequential PC through the shared ALU. ID latches source operands and computes a branch/JAL target with that same ALU. EX computes arithmetic, memory addresses, branch comparisons or JALR targets. Loads/stores visit MEM; arithmetic/jumps bypass MEM. WB writes arithmetic, load or link results. Branches return from EX to IF; stores return from MEM to IF. HALT and faults freeze the processor. Arithmetic takes four cycles, loads five, stores four, branches three, and HALT two.

`programs/` includes assembly, machine words, listings and zero initialization. `venus/` includes compatible sources that replace custom HALT with an exit. Earlier actual Venus screenshots are in `reference-evidence/` if present. The independent interpreter supplements those comparisons. The synthesis ROM concatenates all five programs so every required instruction encoding is present; both wrappers use the identical ROM and constraints. Resource/timing measurements therefore describe these particular fixed-ROM builds, not an arbitrary software workload or a guaranteed frequency.

Review the report and source before the TA demonstration. The live demonstration cannot be completed by a local simulation.
