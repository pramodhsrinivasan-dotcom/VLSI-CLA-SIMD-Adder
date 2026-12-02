* MAGIC-extracted inv (lambda units: needs .option scale=0.09u)
.subckt inv_ext in out
M1000 out in gnd gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=80 ps=36
M1001 out in vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=160 ps=56
C0 in out 0.05f
C1 in vdd 0.11f
C2 out vdd 0.03f
C3 gnd gnd 0.07f
C4 out gnd 0.22f
C5 in gnd 0.41f
C6 vdd gnd 1.76f
.ends inv_ext
