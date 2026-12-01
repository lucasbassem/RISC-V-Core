# vivado -mode batch -source build.tcl -tclargs a|b [sim|all]
set root [file dirname [file normalize [info script]]]
cd $root
set variant [lindex $argv 0]
if {$variant ni {a b}} {error "choose a or b"}
set mode [lindex $argv 1]
set name part_$variant
create_project $name "$root/vivado_$variant" -part xc7a35tcpg236-1 -force
set_property target_language Verilog [current_project]
set_property verilog_define VIVADO_RAM [get_filesets sources_1]
set_property verilog_define VIVADO_RAM [get_filesets sim_1]
add_files [glob "$root/rtl/*.v"]
add_files "$root/programs/synthesis.hex"
set_property file_type {Memory Initialization Files} [get_files synthesis.hex]
add_files -fileset constrs_1 "$root/constraints/timing.xdc"
create_ip -name blk_mem_gen -vendor xilinx.com -library ip -module_name data_ram_ip
set_property -dict [list CONFIG.Memory_Type {Single_Port_RAM} CONFIG.Write_Width_A {32} CONFIG.Write_Depth_A {256} CONFIG.Read_Width_A {32} CONFIG.Enable_A {Use_ENA_Pin} CONFIG.Register_PortA_Output_of_Memory_Primitives {false} CONFIG.Load_Init_File {true} CONFIG.Coe_File "$root/programs/zero.coe" CONFIG.Use_RSTA_Pin {false}] [get_ips data_ram_ip]
generate_target all [get_ips data_ram_ip]
set_property top top_$variant [get_filesets sources_1]
add_files -fileset sim_1 "$root/tb/tb_part_$variant.v"
set_property top tb_part_$variant [get_filesets sim_1]
set_property xsim.simulate.runtime 0ns [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
set simdir "$root/vivado_$variant/$name.sim/sim_1/behav/xsim"
file mkdir "$simdir/results"
file copy -force "$root/programs" "$simdir/programs"
if {$mode ne "setup"} {
if {![catch {launch_simulation} sim_error]} {
    log_wave -r /*
    run all
    close_sim
} else {
    puts "SIMULATION BLOCKED/FAILED: $sim_error"
}
}
file mkdir "$root/results/$name"
foreach f [glob -nocomplain "$simdir/results/*"] {file copy -force $f "$root/results/$name/"}
foreach f [glob -nocomplain "$simdir/*.wdb" "$simdir/xsim.log"] {file copy -force $f "$root/results/$name/"}
if {$mode eq "all"} {
    set_property STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY rebuilt [get_runs synth_1]
    launch_runs synth_1 -jobs 4
    wait_on_run synth_1
    open_run synth_1
    report_utilization -file "$root/reports/${name}_synth_utilization.rpt"
    report_timing_summary -file "$root/reports/${name}_synth_timing.rpt"
    launch_runs impl_1 -to_step route_design -jobs 4
    wait_on_run impl_1
    open_run impl_1
    report_utilization -file "$root/reports/${name}_routed_utilization.rpt"
    report_timing_summary -file "$root/reports/${name}_routed_timing.rpt"
    report_drc -file "$root/reports/${name}_drc.rpt"
    write_checkpoint -force "$root/reports/${name}_routed.dcp"
}
close_project
