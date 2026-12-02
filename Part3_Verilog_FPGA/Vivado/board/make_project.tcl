# Make a Vivado GUI project for the Boolean board and build it to a bitstream
# Run from this folder:  vivado -mode batch -source make_project.tcl
# Project goes to D:/VLSI_FPGA (no spaces in the path, as the course slides advise)
cd [file dirname [file normalize [info script]]]
set proj_dir D:/VLSI_FPGA/boolean_simd

create_project boolean_simd $proj_dir -part xc7s50csga324-1 -force
set_property target_language Verilog [current_project]

import_files -norecurse [list ../../Verilog/cla_verilog.v boolean_top.v]
import_files -fileset constrs_1 -norecurse boolean.xdc
import_files -fileset sim_1 -norecurse tb_boolean_top.v
set_property top boolean_top [current_fileset]
set_property top tb_boolean_top [get_filesets sim_1]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 2
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 2
wait_on_run impl_1
puts "impl_1 status: [get_property STATUS [get_runs impl_1]]"
close_project
