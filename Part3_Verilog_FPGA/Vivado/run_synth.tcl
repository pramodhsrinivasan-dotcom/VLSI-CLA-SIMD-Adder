# Batch synthesis + implementation for both designs
# Run from this folder:  vivado -mode batch -source run_synth.tcl
# Relative paths only: Vivado splits paths that contain spaces.
set part xc7s50csga324-1
cd [file dirname [file normalize [info script]]]

foreach top {cla_4bit_sync simd_8bit_sync} {
    set out reports/$top
    file mkdir $out

    read_verilog ../Verilog/cla_verilog.v
    read_verilog simd_8bit_sync.v
    read_xdc timing.xdc

    synth_design -top $top -part $part
    write_checkpoint -force $out/post_synth.dcp
    report_utilization     -file $out/utilization_synth.rpt
    report_timing_summary  -file $out/timing_synth.rpt
    report_timing -max_paths 5 -path_type full -file $out/critical_paths_synth.rpt
    catch {write_schematic -force -format pdf -orientation landscape $out/schematic_synth.pdf}

    opt_design
    place_design
    route_design
    write_checkpoint -force $out/post_route.dcp
    report_utilization     -file $out/utilization_impl.rpt
    report_timing_summary  -file $out/timing_impl.rpt
    report_timing -max_paths 5 -path_type full -file $out/critical_paths_impl.rpt
    report_power           -file $out/power_impl.rpt

    close_design
    close_project -quiet
}
