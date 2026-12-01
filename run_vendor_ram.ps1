param(
    [ValidateSet('a','b')][string]$Part='b',
    [string]$VivadoRoot='C:\AMDDesignTools\2025.2\Vivado',
    [string]$IcarusBin=(Join-Path $PSScriptRoot '..\.tools\bin')
)
$ErrorActionPreference='Stop'
$sim=Join-Path $PSScriptRoot "vivado_$Part/part_$Part.sim/sim_1/behav/xsim"
if(!(Test-Path "$PSScriptRoot/vivado_$Part/part_$Part.gen/sources_1/ip/data_ram_ip/sim/data_ram_ip.v")){throw 'Generate the Vivado project/IP with build.tcl first.'}
New-Item -ItemType Directory -Force $sim | Out-Null
New-Item -ItemType Directory -Force "$sim/programs" | Out-Null
Copy-Item "$PSScriptRoot/programs/*" "$sim/programs" -Force
Copy-Item "$PSScriptRoot/vivado_$Part/part_$Part.gen/sources_1/ip/data_ram_ip/data_ram_ip.mif" "$sim/data_ram_ip.mif" -Force
Push-Location $sim
try {
    New-Item -ItemType Directory -Force results | Out-Null
    $sources=@("$VivadoRoot/data/ip/xilinx/blk_mem_gen_v8_4/simulation/blk_mem_gen_v8_4.v",
        "$PSScriptRoot/vivado_$Part/part_$Part.gen/sources_1/ip/data_ram_ip/sim/data_ram_ip.v",
        "$PSScriptRoot/rtl/data_memory.v")
    if($Part -eq 'b'){$sources+=@("$PSScriptRoot/rtl/multicycle_controller.v","$PSScriptRoot/rtl/riscv_multicycle.v")}
    else {$sources+="$PSScriptRoot/rtl/riscv_single_cycle.v"}
    $sources+="$PSScriptRoot/tb/tb_part_$Part.v"
    & "$IcarusBin/iverilog.exe" -g2012 -DVIVADO_RAM -s "tb_part_$Part" -o vendor.vvp @sources
    if($LASTEXITCODE -ne 0){throw 'Compile failed'}
    & "$IcarusBin/vvp.exe" vendor.vvp 2>&1 | Tee-Object vendor_simulation.log
    if($LASTEXITCODE -ne 0){throw 'Simulation failed'}
    $marker="ALL PART $($Part.ToUpper()) TESTS PASSED"
    if(!(Select-String -Path vendor_simulation.log -SimpleMatch $marker -Quiet)){throw 'Simulation did not reach its success marker'}
    $dest=Join-Path $PSScriptRoot "results/part_$Part"
    New-Item -ItemType Directory -Force $dest | Out-Null
    Copy-Item results/* $dest -Force
    Copy-Item vendor_simulation.log "$dest/simulation.log" -Force
} finally {Pop-Location}
