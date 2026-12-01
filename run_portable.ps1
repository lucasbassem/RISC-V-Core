param([string]$IcarusBin=(Join-Path $PSScriptRoot '..\.tools\bin'))
$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
    foreach($part in @('a','b')) {
        New-Item -ItemType Directory -Force results | Out-Null
        $sources=@('rtl/data_memory.v')
        if($part -eq 'b'){$sources+=@('rtl/multicycle_controller.v','rtl/riscv_multicycle.v')}
        else{$sources+='rtl/riscv_single_cycle.v'}
        & "$IcarusBin/iverilog.exe" -g2012 -s "tb_part_$part" -o "results/part_$part.vvp" @sources "tb/tb_part_$part.v"
        if($LASTEXITCODE -ne 0){throw 'Compile failed'}
        & "$IcarusBin/vvp.exe" "results/part_$part.vvp" 2>&1 | Tee-Object "results/portable_$part.log"
        if($LASTEXITCODE -ne 0){throw 'Simulation failed'}
    }
} finally {Pop-Location}
