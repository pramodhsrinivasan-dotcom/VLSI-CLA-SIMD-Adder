# Build the Boolean board bitstream
# Run from this folder:  vivado -mode batch -source build_bitstream.tcl
set part xc7s50csga324-1
cd [file dirname [file normalize [info script]]]
file mkdir reports

read_verilog ../../Verilog/cla_verilog.v
read_verilog boolean_top.v
read_xdc boolean.xdc

synth_design -top boolean_top -part $part
opt_design
place_design
route_design

report_utilization    -file reports/utilization.rpt
report_timing_summary -file reports/timing.rpt
report_power          -file reports/power.rpt
report_drc            -file reports/drc.rpt
write_checkpoint -force reports/post_route.dcp

write_bitstream -force boolean_top.bit
