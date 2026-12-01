# Source this file from the Vivado Tcl Console before simulation if run folders were reset.
set asset_root [file dirname [file normalize [info script]]]
foreach variant {a b} {
    if {![file exists "$asset_root/vivado_$variant"]} {continue}
    set simdir "$asset_root/vivado_$variant/part_$variant.sim/sim_1/behav/xsim"
    file mkdir "$simdir/results"
    file mkdir "$simdir/programs"
    foreach asset [glob "$asset_root/programs/*"] {
        file copy -force $asset "$simdir/programs/[file tail $asset]"
    }
}
puts "Simulation directories and program files are ready."
