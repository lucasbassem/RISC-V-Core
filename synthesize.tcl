set root [file dirname [file normalize [info script]]]
cd $root
set variant [lindex $argv 0]
set name part_$variant
file mkdir "$root/reports"
open_project "$root/vivado_$variant/$name.xpr"
# Resolve ROM initialization from the run directory and include it in archives.
add_files -norecurse "$root/programs/synthesis.hex"
set_property file_type {Memory Initialization Files} [get_files synthesis.hex]
reset_run synth_1
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {error "Synthesis failed"}
open_run synth_1
report_utilization -file "$root/reports/${name}_synth_utilization.rpt"
report_timing_summary -file "$root/reports/${name}_synth_timing.rpt"
launch_runs impl_1 -to_step route_design -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error "Implementation failed"}
open_run impl_1
report_utilization -file "$root/reports/${name}_routed_utilization.rpt"
report_timing_summary -file "$root/reports/${name}_routed_timing.rpt"
report_drc -file "$root/reports/${name}_drc.rpt"
write_checkpoint -force "$root/reports/${name}_routed.dcp"
close_project
