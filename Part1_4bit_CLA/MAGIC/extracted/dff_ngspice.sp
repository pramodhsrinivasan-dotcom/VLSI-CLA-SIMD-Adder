* MAGIC-extracted dff (lambda units: needs .option scale=0.09u)
.subckt dff_ext d clk q
M1000 a_52_10 clk a_44_10 gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1001 a_12_10 d gnd gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=368 ps=156
M1002 q a_74_78 gnd gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1003 a_74_78 a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=544 ps=200
M1004 a_74_78 clk a_74_10 gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1005 a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1006 a_12_78 d vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1007 q a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1008 a_44_10 a_12_10 gnd gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1009 a_12_10 clk a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1010 a_74_10 a_52_10 gnd gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
C0 clk a_74_78 0.37f
C1 vdd a_52_10 0.15f
C2 vdd a_74_78 0.15f
C3 gnd a_12_10 0.03f
C4 q a_74_78 0.03f
C5 d clk 0.07f
C6 clk a_12_10 0.35f
C7 d vdd 0.09f
C8 vdd clk 0.18f
C9 vdd a_12_10 0.03f
C10 clk a_52_10 0.22f
C11 vdd q 0.03f
C12 gnd gnd 0.31f
C13 q gnd 0.22f
C14 a_12_10 gnd 0.10f
C15 clk gnd 0.17f
C16 d gnd 0.51f
C17 a_74_78 gnd 0.51f
C18 a_52_10 gnd 0.50f
C19 vdd gnd 6.87f
.ends dff_ext
