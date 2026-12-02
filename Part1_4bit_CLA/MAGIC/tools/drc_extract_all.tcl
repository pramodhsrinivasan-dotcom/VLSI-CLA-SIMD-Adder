foreach c {inv nand2 nand3 nand4 nand5 and2 xor2 dff dff_test pg_block cla_block sum_block carry_gate cla_full simd_8bit baseline_8bit} {
  load $c
  select top cell
  expand
  drc catchup
  drc check
  drc catchup
  set n [drc listall count total]
  puts "DRCRESULT $c count=$n"
  set k 0
  foreach {msg boxes} [drc listall why] { if {$k < 10} { puts "   WHY: $msg  ([llength $boxes]) first=[lindex $boxes 0]" }; incr k }
  extract all
  ext2spice cthresh 0
  ext2spice
}
quit -noprompt
