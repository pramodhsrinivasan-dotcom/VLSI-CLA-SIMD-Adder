* SPICE3 file created from cla_full.ext - technology: scmos

.option scale=0.09u

M1000 dff_s3_a_52_10 clk dff_s3_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1001 dff_s3_a_12_10 s3_d gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=13168 ps=5196
M1002 sum3 dff_s3_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1003 dff_s3_a_74_78 dff_s3_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=21312 ps=7328
M1004 dff_s3_a_74_78 clk dff_s3_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1005 dff_s3_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1006 dff_s3_a_12_78 s3_d vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1007 sum3 dff_s3_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1008 dff_s3_a_44_10 dff_s3_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1009 dff_s3_a_12_10 clk dff_s3_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1010 dff_s3_a_74_10 dff_s3_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1011 xp3_a_64_78 xp3_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1012 xp3_a_38_10 b3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1013 xp3_a_12_10 a3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1014 xp3_a_64_10 b3 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1015 gnd xp3_a_38_10 xp3_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1016 vdd a3 xp3_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1017 xp3_a_12_10 a3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1018 xp3_a_64_78 b3 p3 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1019 p3 xp3_a_38_10 xp3_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1020 xp3_a_95_10 xp3_a_12_10 p3 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1021 xp3_a_38_10 b3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1022 p3 a3 xp3_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1023 sum0_load sum0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1024 sum0_load sum0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1025 n_c1_a_12_10 g0_bar gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1026 vdd t_c1_1 c1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1027 c1 g0_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1028 c1 t_c1_1 n_c1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1029 sum1_load sum1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1030 sum1_load sum1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1031 c2 t_c2_2 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1032 n_c2_a_12_10 g1_bar gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1033 vdd t_c2_1 c2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1034 c2 g1_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1035 c2 t_c2_2 n_c2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1036 n_c2_a_22_10 t_c2_1 n_c2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1037 sum2_load sum2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1038 sum2_load sum2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1039 c3 t_c3_2 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1040 n_c3_a_12_10 g2_bar gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1041 vdd t_c3_1 c3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1042 c3 t_c3_3 n_c3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1043 c3 g2_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1044 n_c3_a_32_10 t_c3_2 n_c3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1045 vdd t_c3_3 c3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1046 n_c3_a_22_10 t_c3_1 n_c3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1047 sum3_load sum3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1048 sum3_load sum3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1049 c4 t_c4_2 vdd vdd CMOSP w=20 l=2
+  ad=560 pd=176 as=0 ps=0
M1050 c4 t_c4_4 n_c4_a_42_10 Gnd CMOSN w=50 l=2
+  ad=600 pd=124 as=400 ps=116
M1051 n_c4_a_12_10 g3_bar gnd Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=0 ps=0
M1052 vdd t_c4_1 c4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1053 n_c4_a_42_10 t_c4_3 n_c4_a_32_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1054 c4 t_c4_4 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1055 c4 g3_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1056 n_c4_a_32_10 t_c4_2 n_c4_a_22_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1057 vdd t_c4_3 c4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1058 n_c4_a_22_10 t_c4_1 n_c4_a_12_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1059 t_c4_2 g1 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1060 n_t_c4_2_a_12_10 p3 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1061 vdd p2 t_c4_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1062 t_c4_2 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1063 t_c4_2 g1 n_t_c4_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1064 n_t_c4_2_a_22_10 p2 n_t_c4_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1065 n_t_c4_1_a_12_10 p3 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1066 vdd g2 t_c4_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1067 t_c4_1 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1068 t_c4_1 g2 n_t_c4_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1069 dff_c0_a_52_10 clk dff_c0_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1070 dff_c0_a_12_10 c0_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1071 c0 dff_c0_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1072 dff_c0_a_74_78 dff_c0_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1073 dff_c0_a_74_78 clk dff_c0_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1074 dff_c0_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1075 dff_c0_a_12_78 c0_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1076 c0 dff_c0_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1077 dff_c0_a_44_10 dff_c0_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1078 dff_c0_a_12_10 clk dff_c0_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1079 dff_c0_a_74_10 dff_c0_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1080 t_c4_3 p1 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1081 n_t_c4_3_a_12_10 p3 gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1082 vdd p2 t_c4_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1083 t_c4_3 g0 n_t_c4_3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1084 t_c4_3 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1085 n_t_c4_3_a_32_10 p1 n_t_c4_3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1086 vdd g0 t_c4_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1087 n_t_c4_3_a_22_10 p2 n_t_c4_3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1088 dff_b0_a_52_10 clk dff_b0_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1089 dff_b0_a_12_10 b0_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1090 b0 dff_b0_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1091 dff_b0_a_74_78 dff_b0_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1092 dff_b0_a_74_78 clk dff_b0_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1093 dff_b0_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1094 dff_b0_a_12_78 b0_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1095 b0 dff_b0_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1096 dff_b0_a_44_10 dff_b0_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1097 dff_b0_a_12_10 clk dff_b0_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1098 dff_b0_a_74_10 dff_b0_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1099 t_c4_4 p1 vdd vdd CMOSP w=20 l=2
+  ad=560 pd=176 as=0 ps=0
M1100 t_c4_4 c0 n_t_c4_4_a_42_10 Gnd CMOSN w=50 l=2
+  ad=600 pd=124 as=400 ps=116
M1101 n_t_c4_4_a_12_10 p3 gnd Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=0 ps=0
M1102 vdd p2 t_c4_4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1103 n_t_c4_4_a_42_10 p0 n_t_c4_4_a_32_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1104 t_c4_4 c0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1105 t_c4_4 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1106 n_t_c4_4_a_32_10 p1 n_t_c4_4_a_22_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1107 vdd p0 t_c4_4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1108 n_t_c4_4_a_22_10 p2 n_t_c4_4_a_12_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1109 n_t_c2_1_a_12_10 p1 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1110 vdd g0 t_c2_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1111 t_c2_1 p1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1112 t_c2_1 g0 n_t_c2_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1113 dff_b1_a_52_10 clk dff_b1_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1114 dff_b1_a_12_10 b1_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1115 b1 dff_b1_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1116 dff_b1_a_74_78 dff_b1_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1117 dff_b1_a_74_78 clk dff_b1_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1118 dff_b1_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1119 dff_b1_a_12_78 b1_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1120 b1 dff_b1_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1121 dff_b1_a_44_10 dff_b1_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1122 dff_b1_a_12_10 clk dff_b1_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1123 dff_b1_a_74_10 dff_b1_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1124 dff_a0_a_52_10 clk dff_a0_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1125 dff_a0_a_12_10 a0_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1126 a0 dff_a0_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1127 dff_a0_a_74_78 dff_a0_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1128 dff_a0_a_74_78 clk dff_a0_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1129 dff_a0_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1130 dff_a0_a_12_78 a0_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1131 a0 dff_a0_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1132 dff_a0_a_44_10 dff_a0_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1133 dff_a0_a_12_10 clk dff_a0_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1134 dff_a0_a_74_10 dff_a0_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1135 t_c2_2 c0 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1136 n_t_c2_2_a_12_10 p1 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1137 vdd p0 t_c2_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1138 t_c2_2 p1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1139 t_c2_2 c0 n_t_c2_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1140 n_t_c2_2_a_22_10 p0 n_t_c2_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1141 dff_b2_a_52_10 clk dff_b2_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1142 dff_b2_a_12_10 b2_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1143 b2 dff_b2_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1144 dff_b2_a_74_78 dff_b2_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1145 dff_b2_a_74_78 clk dff_b2_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1146 dff_b2_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1147 dff_b2_a_12_78 b2_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1148 b2 dff_b2_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1149 dff_b2_a_44_10 dff_b2_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1150 dff_b2_a_12_10 clk dff_b2_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1151 dff_b2_a_74_10 dff_b2_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1152 dff_a1_a_52_10 clk dff_a1_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1153 dff_a1_a_12_10 a1_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1154 a1 dff_a1_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1155 dff_a1_a_74_78 dff_a1_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1156 dff_a1_a_74_78 clk dff_a1_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1157 dff_a1_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1158 dff_a1_a_12_78 a1_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1159 a1 dff_a1_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1160 dff_a1_a_44_10 dff_a1_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1161 dff_a1_a_12_10 clk dff_a1_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1162 dff_a1_a_74_10 dff_a1_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1163 dff_c4_a_52_10 clk dff_c4_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1164 dff_c4_a_12_10 c4 gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1165 cout dff_c4_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1166 dff_c4_a_74_78 dff_c4_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1167 dff_c4_a_74_78 clk dff_c4_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1168 dff_c4_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1169 dff_c4_a_12_78 c4 vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1170 cout dff_c4_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1171 dff_c4_a_44_10 dff_c4_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1172 dff_c4_a_12_10 clk dff_c4_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1173 dff_c4_a_74_10 dff_c4_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1174 dff_b3_a_52_10 clk dff_b3_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1175 dff_b3_a_12_10 b3_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1176 b3 dff_b3_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1177 dff_b3_a_74_78 dff_b3_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1178 dff_b3_a_74_78 clk dff_b3_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1179 dff_b3_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1180 dff_b3_a_12_78 b3_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1181 b3 dff_b3_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1182 dff_b3_a_44_10 dff_b3_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1183 dff_b3_a_12_10 clk dff_b3_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1184 dff_b3_a_74_10 dff_b3_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1185 dff_a2_a_52_10 clk dff_a2_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1186 dff_a2_a_12_10 a2_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1187 a2 dff_a2_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1188 dff_a2_a_74_78 dff_a2_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1189 dff_a2_a_74_78 clk dff_a2_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1190 dff_a2_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1191 dff_a2_a_12_78 a2_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1192 a2 dff_a2_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1193 dff_a2_a_44_10 dff_a2_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1194 dff_a2_a_12_10 clk dff_a2_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1195 dff_a2_a_74_10 dff_a2_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1196 dff_a3_a_52_10 clk dff_a3_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1197 dff_a3_a_12_10 a3_in gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1198 a3 dff_a3_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1199 dff_a3_a_74_78 dff_a3_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1200 dff_a3_a_74_78 clk dff_a3_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1201 dff_a3_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1202 dff_a3_a_12_78 a3_in vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1203 a3 dff_a3_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1204 dff_a3_a_44_10 dff_a3_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1205 dff_a3_a_12_10 clk dff_a3_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1206 dff_a3_a_74_10 dff_a3_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1207 g0_bar g0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1208 g0_bar g0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1209 ag0_a_12_10 a0 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1210 vdd b0 ag0_a_12_78 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1211 g0 ag0_a_12_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1212 ag0_a_12_78 a0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1213 g0 ag0_a_12_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1214 ag0_a_12_78 b0 ag0_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1215 g1_bar g1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1216 g1_bar g1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1217 ag2_a_12_10 a2 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1218 vdd b2 ag2_a_12_78 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1219 g2 ag2_a_12_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1220 ag2_a_12_78 a2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1221 g2 ag2_a_12_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1222 ag2_a_12_78 b2 ag2_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1223 ag1_a_12_10 a1 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1224 vdd b1 ag1_a_12_78 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1225 g1 ag1_a_12_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1226 ag1_a_12_78 a1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1227 g1 ag1_a_12_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1228 ag1_a_12_78 b1 ag1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1229 g3_bar g3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1230 g3_bar g3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1231 g2_bar g2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1232 g2_bar g2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1233 ag3_a_12_10 a3 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1234 vdd b3 ag3_a_12_78 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1235 g3 ag3_a_12_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1236 ag3_a_12_78 a3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1237 g3 ag3_a_12_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1238 ag3_a_12_78 b3 ag3_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1239 cout_load cout gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1240 cout_load cout vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1241 xs0_a_64_78 xs0_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1242 xs0_a_38_10 c0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1243 xs0_a_12_10 p0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1244 xs0_a_64_10 c0 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1245 gnd xs0_a_38_10 xs0_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1246 vdd p0 xs0_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1247 xs0_a_12_10 p0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1248 xs0_a_64_78 c0 s0_d vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1249 s0_d xs0_a_38_10 xs0_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 xs0_a_95_10 xs0_a_12_10 s0_d Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1251 xs0_a_38_10 c0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1252 s0_d p0 xs0_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1253 xs1_a_64_78 xs1_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1254 xs1_a_38_10 c1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1255 xs1_a_12_10 p1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1256 xs1_a_64_10 c1 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1257 gnd xs1_a_38_10 xs1_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1258 vdd p1 xs1_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1259 xs1_a_12_10 p1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1260 xs1_a_64_78 c1 s1_d vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1261 s1_d xs1_a_38_10 xs1_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1262 xs1_a_95_10 xs1_a_12_10 s1_d Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1263 xs1_a_38_10 c1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1264 s1_d p1 xs1_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1265 xs2_a_64_78 xs2_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1266 xs2_a_38_10 c2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1267 xs2_a_12_10 p2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1268 xs2_a_64_10 c2 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1269 gnd xs2_a_38_10 xs2_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1270 vdd p2 xs2_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1271 xs2_a_12_10 p2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1272 xs2_a_64_78 c2 s2_d vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1273 s2_d xs2_a_38_10 xs2_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1274 xs2_a_95_10 xs2_a_12_10 s2_d Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1275 xs2_a_38_10 c2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1276 s2_d p2 xs2_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1277 n_t_c3_1_a_12_10 p2 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1278 vdd g1 t_c3_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1279 t_c3_1 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1280 t_c3_1 g1 n_t_c3_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1281 dff_s0_a_52_10 clk dff_s0_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1282 dff_s0_a_12_10 s0_d gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1283 sum0 dff_s0_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1284 dff_s0_a_74_78 dff_s0_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1285 dff_s0_a_74_78 clk dff_s0_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1286 dff_s0_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1287 dff_s0_a_12_78 s0_d vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1288 sum0 dff_s0_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1289 dff_s0_a_44_10 dff_s0_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1290 dff_s0_a_12_10 clk dff_s0_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1291 dff_s0_a_74_10 dff_s0_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1292 xs3_a_64_78 xs3_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1293 xs3_a_38_10 c3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1294 xs3_a_12_10 p3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1295 xs3_a_64_10 c3 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1296 gnd xs3_a_38_10 xs3_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1297 vdd p3 xs3_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1298 xs3_a_12_10 p3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1299 xs3_a_64_78 c3 s3_d vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1300 s3_d xs3_a_38_10 xs3_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1301 xs3_a_95_10 xs3_a_12_10 s3_d Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1302 xs3_a_38_10 c3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1303 s3_d p3 xs3_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1304 t_c3_2 g0 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1305 n_t_c3_2_a_12_10 p2 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1306 vdd p1 t_c3_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1307 t_c3_2 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1308 t_c3_2 g0 n_t_c3_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1309 n_t_c3_2_a_22_10 p1 n_t_c3_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 xp0_a_64_78 xp0_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1311 xp0_a_38_10 b0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1312 xp0_a_12_10 a0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1313 xp0_a_64_10 b0 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1314 gnd xp0_a_38_10 xp0_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1315 vdd a0 xp0_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1316 xp0_a_12_10 a0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1317 xp0_a_64_78 b0 p0 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1318 p0 xp0_a_38_10 xp0_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1319 xp0_a_95_10 xp0_a_12_10 p0 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1320 xp0_a_38_10 b0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1321 p0 a0 xp0_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1322 dff_s1_a_52_10 clk dff_s1_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1323 dff_s1_a_12_10 s1_d gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1324 sum1 dff_s1_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1325 dff_s1_a_74_78 dff_s1_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1326 dff_s1_a_74_78 clk dff_s1_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1327 dff_s1_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1328 dff_s1_a_12_78 s1_d vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1329 sum1 dff_s1_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1330 dff_s1_a_44_10 dff_s1_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1331 dff_s1_a_12_10 clk dff_s1_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1332 dff_s1_a_74_10 dff_s1_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1333 t_c3_3 p0 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1334 n_t_c3_3_a_12_10 p2 gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1335 vdd p1 t_c3_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1336 t_c3_3 c0 n_t_c3_3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1337 t_c3_3 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1338 n_t_c3_3_a_32_10 p0 n_t_c3_3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1339 vdd c0 t_c3_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 n_t_c3_3_a_22_10 p1 n_t_c3_3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1341 xp1_a_64_78 xp1_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1342 xp1_a_38_10 b1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1343 xp1_a_12_10 a1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1344 xp1_a_64_10 b1 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1345 gnd xp1_a_38_10 xp1_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1346 vdd a1 xp1_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1347 xp1_a_12_10 a1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1348 xp1_a_64_78 b1 p1 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1349 p1 xp1_a_38_10 xp1_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1350 xp1_a_95_10 xp1_a_12_10 p1 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1351 xp1_a_38_10 b1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1352 p1 a1 xp1_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1353 dff_s2_a_52_10 clk dff_s2_a_44_10 Gnd CMOSN w=16 l=2
+  ad=128 pd=48 as=96 ps=44
M1354 dff_s2_a_12_10 s2_d gnd Gnd CMOSN w=8 l=2
+  ad=64 pd=32 as=0 ps=0
M1355 sum2 dff_s2_a_74_78 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1356 dff_s2_a_74_78 dff_s2_a_52_10 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=72 as=0 ps=0
M1357 dff_s2_a_74_78 clk dff_s2_a_74_10 Gnd CMOSN w=12 l=2
+  ad=96 pd=40 as=72 ps=36
M1358 dff_s2_a_52_10 clk vdd vdd CMOSP w=12 l=2
+  ad=96 pd=40 as=0 ps=0
M1359 dff_s2_a_12_78 s2_d vdd vdd CMOSP w=16 l=2
+  ad=96 pd=44 as=0 ps=0
M1360 sum2 dff_s2_a_74_78 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1361 dff_s2_a_44_10 dff_s2_a_12_10 gnd Gnd CMOSN w=16 l=2
+  ad=0 pd=0 as=0 ps=0
M1362 dff_s2_a_12_10 clk dff_s2_a_12_78 vdd CMOSP w=16 l=2
+  ad=160 pd=52 as=0 ps=0
M1363 dff_s2_a_74_10 dff_s2_a_52_10 gnd Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
M1364 n_t_c1_1_a_12_10 p0 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1365 vdd c0 t_c1_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1366 t_c1_1 p0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1367 t_c1_1 c0 n_t_c1_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1368 xp2_a_64_78 xp2_a_12_10 vdd vdd CMOSP w=24 l=2
+  ad=384 pd=128 as=0 ps=0
M1369 xp2_a_38_10 b2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1370 xp2_a_12_10 a2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1371 xp2_a_64_10 b2 gnd Gnd CMOSN w=12 l=2
+  ad=228 pd=62 as=0 ps=0
M1372 gnd xp2_a_38_10 xp2_a_95_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=228 ps=62
M1373 vdd a2 xp2_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1374 xp2_a_12_10 a2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1375 xp2_a_64_78 b2 p2 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=384 ps=128
M1376 p2 xp2_a_38_10 xp2_a_75_78 vdd CMOSP w=24 l=2
+  ad=0 pd=0 as=0 ps=0
M1377 xp2_a_95_10 xp2_a_12_10 p2 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=96 ps=40
M1378 xp2_a_38_10 b2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1379 p2 a2 xp2_a_64_10 Gnd CMOSN w=12 l=2
+  ad=0 pd=0 as=0 ps=0
C0 p1 xp1_a_64_78 0.82f
C1 p2 xs2_a_64_78 0.37f
C2 vdd xs2_a_64_78 0.17f
C3 xs0_a_64_78 xs0_a_75_78 0.08f
C4 t_c4_2 p2 0.44f
C5 t_c4_3 t_c4_1 0.09f
C6 t_c4_2 vdd 0.72f
C7 b3 a3 0.73f
C8 vdd dff_s2_a_52_10 0.15f
C9 dff_a3_a_12_10 c0 0.05f
C10 dff_s1_a_52_10 s1_d 0.08f
C11 c4 t_c4_4 0.50f
C12 sum1_load vdd 0.03f
C13 t_c3_2 c3 0.38f
C14 p0 clk 0.11f
C15 s0_d dff_s0_a_12_10 0.06f
C16 xp0_a_75_78 vdd 0.23f
C17 xs1_a_64_78 xs1_a_75_78 0.08f
C18 xs2_a_12_10 xs2_a_64_78 0.08f
C19 dff_s3_a_12_10 vdd 0.03f
C20 t_c4_2 g3_bar 0.09f
C21 dff_b2_a_12_10 gnd 0.03f
C22 xs1_a_12_10 xs1_a_38_10 0.29f
C23 dff_b1_a_74_78 clk 0.45f
C24 a1 ag1_a_12_10 0.01f
C25 g2 t_c4_1 0.49f
C26 dff_c0_a_12_78 c0 0.01f
C27 dff_a3_a_12_10 vdd 0.03f
C28 vdd dff_a0_a_52_10 0.15f
C29 a2 clk 0.22f
C30 a2 xp2_a_75_78 0.14f
C31 vdd dff_b0_a_12_10 0.03f
C32 dff_s3_a_12_78 s3_d 0.00f
C33 c0 t_c4_1 0.09f
C34 g0_bar c0 0.10f
C35 g0 clk 0.11f
C36 a1 g0 0.31f
C37 s0_d p0 0.35f
C38 p0 t_c3_3 0.58f
C39 vdd dff_a1_a_52_10 0.15f
C40 dff_b0_a_74_78 b0 0.10f
C41 c0 dff_b2_a_74_78 0.06f
C42 dff_b2_a_52_10 b2 0.00f
C43 g3 t_c4_1 0.19f
C44 clk g1 0.11f
C45 dff_a2_a_74_78 a2 0.05f
C46 b1 c0 0.42f
C47 t_c4_1 p2 0.09f
C48 t_c4_1 vdd 1.22f
C49 g0_bar vdd 0.45f
C50 dff_a2_a_52_10 a2 0.00f
C51 p0 t_c1_1 0.37f
C52 a1_in vdd 0.09f
C53 n_t_c4_3_a_22_10 p3 0.03f
C54 dff_a2_a_12_78 clk 0.00f
C55 dff_a3_a_52_10 clk 0.29f
C56 c3 s3_d 0.11f
C57 dff_a1_a_12_10 gnd 0.03f
C58 c0 a3 0.47f
C59 dff_s2_a_12_10 gnd 0.03f
C60 t_c3_3 g2_bar 0.09f
C61 vdd dff_b2_a_74_78 0.15f
C62 b1_in vdd 0.09f
C63 t_c2_2 c0 0.37f
C64 t_c4_1 g3_bar 0.81f
C65 clk dff_a0_a_12_78 0.00f
C66 xp0_a_12_10 xp0_a_38_10 0.29f
C67 dff_b1_a_12_10 gnd 0.03f
C68 g0 t_c3_3 0.26f
C69 vdd a0 0.78f
C70 b1 vdd 0.92f
C71 b1 dff_b1_a_12_78 0.00f
C72 p1 xs1_a_12_10 0.53f
C73 ag1_a_12_78 vdd 0.21f
C74 dff_b0_a_52_10 vdd 0.15f
C75 t_c3_3 g1 0.19f
C76 dff_s3_a_52_10 clk 0.28f
C77 b0_in a0 0.05f
C78 vdd a3 1.05f
C79 t_c1_1 g0 0.26f
C80 s3_d gnd 0.01f
C81 c4 cout_load 0.06f
C82 t_c2_2 vdd 0.52f
C83 a2 xp2_a_12_10 0.53f
C84 p0 t_c4_3 0.10f
C85 g0_bar c1 0.19f
C86 dff_s1_a_12_10 vdd 0.03f
C87 dff_b2_a_52_10 clk 0.24f
C88 clk p1 0.11f
C89 a1 p1 0.40f
C90 clk p3 0.11f
C91 s1_d xs1_a_64_78 0.59f
C92 c0 xs2_a_95_10 0.01f
C93 p0 g2 0.80f
C94 vdd dff_s0_a_12_10 0.03f
C95 xs3_a_95_10 clk 0.01f
C96 p3 xs3_a_64_78 0.18f
C97 dff_b3_a_12_10 gnd 0.03f
C98 t_c4_3 g0 0.47f
C99 t_c4_2 t_c4_1 0.21f
C100 p0 c0 3.02f
C101 t_c2_2 c1 0.00f
C102 xp1_a_38_10 p1 0.18f
C103 xp1_a_12_10 xp1_a_64_78 0.08f
C104 p1 t_c3_3 0.44f
C105 s0_d xs0_a_64_78 0.65f
C106 c4 clk 0.22f
C107 c0 dff_b1_a_74_78 0.06f
C108 c0 g1_bar 0.19f
C109 xs0_a_64_10 c0 0.01f
C110 g2 g2_bar 0.33f
C111 xp3_a_38_10 p3 0.23f
C112 p0 g3 0.09f
C113 g0 g2 0.99f
C114 p0 p2 0.67f
C115 a2 c0 0.53f
C116 dff_c4_a_12_10 gnd 0.03f
C117 p0 vdd 3.35f
C118 c0 g2_bar 0.29f
C119 xp1_a_75_78 xp1_a_64_78 0.08f
C120 g2 g1 0.20f
C121 xp0_a_75_78 a0 0.01f
C122 clk dff_b2_a_12_10 0.42f
C123 g0 c0 0.39f
C124 dff_b1_a_74_78 vdd 0.15f
C125 g1_bar vdd 0.83f
C126 c0 xs1_a_38_10 0.04f
C127 b3 p3 0.15f
C128 p0 g3_bar 0.10f
C129 c0 g1 1.59f
C130 a2 p2 0.39f
C131 dff_s1_a_52_10 clk 0.28f
C132 a2 vdd 1.12f
C133 sum3 dff_s3_a_74_78 0.03f
C134 g0 g3 0.09f
C135 p2 g2_bar 0.62f
C136 gnd b0 0.08f
C137 vdd g2_bar 0.83f
C138 c4 dff_c4_a_74_78 0.07f
C139 g0 p2 0.58f
C140 dff_a2_a_12_78 c0 0.01f
C141 g0 vdd 1.06f
C142 dff_a3_a_52_10 c0 0.06f
C143 xs0_a_12_10 p0 0.53f
C144 g3 g1 0.09f
C145 vdd xs1_a_38_10 0.12f
C146 c2 s2_d 0.08f
C147 dff_a3_a_12_10 a3 0.00f
C148 t_c4_3 p1 0.48f
C149 dff_c0_a_12_10 gnd 0.03f
C150 p2 g1 0.83f
C151 vdd g1 3.56f
C152 p0 c1 0.44f
C153 t_c4_3 p3 0.33f
C154 c2 c0 0.23f
C155 g0 g3_bar 0.11f
C156 g1_bar c1 0.22f
C157 a2_in clk 0.08f
C158 c3 t_c3_1 0.25f
C159 dff_a3_a_52_10 vdd 0.15f
C160 c3 xs3_a_12_10 0.11f
C161 g1 g3_bar 0.09f
C162 dff_a1_a_12_10 clk 0.42f
C163 t_c3_2 t_c3_3 0.29f
C164 s1_d xs1_a_75_78 0.21f
C165 clk dff_s2_a_12_10 0.41f
C166 g2 p1 0.29f
C167 sum3_load c4 0.04f
C168 clk xp2_a_64_78 0.02f
C169 p1 s2_d 0.20f
C170 xp2_a_64_78 xp2_a_75_78 0.08f
C171 b1 b1_in 0.00f
C172 clk dff_b2_a_12_78 0.00f
C173 dff_b1_a_12_10 clk 0.42f
C174 g2 p3 0.41f
C175 b3 xp3_a_64_10 0.01f
C176 c2 p2 0.31f
C177 c2 vdd 0.68f
C178 c4 cout 0.26f
C179 b3_in clk 0.08f
C180 dff_b2_a_52_10 c0 0.01f
C181 g0 c1 0.38f
C182 c0 p1 0.89f
C183 t_c4_3 c4 0.25f
C184 dff_s3_a_52_10 vdd 0.15f
C185 p0 t_c4_2 0.36f
C186 c1 xs1_a_38_10 0.82f
C187 b1 ag1_a_12_78 0.38f
C188 clk c0_in 0.08f
C189 c0 p3 0.49f
C190 dff_b2_a_74_78 a3 0.00f
C191 clk s3_d 0.37f
C192 c1 g1 0.20f
C193 c2 xs2_a_12_10 0.10f
C194 g3 p1 0.54f
C195 p0 xp0_a_75_78 0.15f
C196 g3 p3 0.11f
C197 a1 xp1_a_12_10 0.49f
C198 dff_b2_a_52_10 vdd 0.15f
C199 p1 p2 1.93f
C200 vdd p1 3.93f
C201 xs0_a_64_78 vdd 0.17f
C202 dff_b3_a_52_10 clk 0.29f
C203 p3 p2 1.56f
C204 xs1_a_12_10 xs1_a_64_78 0.08f
C205 vdd p3 2.55f
C206 s3_d xs3_a_64_78 0.59f
C207 dff_c4_a_52_10 clk 0.22f
C208 g0 t_c4_2 0.28f
C209 xp0_a_38_10 b0 0.85f
C210 p1 g3_bar 0.09f
C211 c0 xs2_a_64_10 0.01f
C212 p3 g3_bar 0.11f
C213 p1 xs2_a_12_10 0.07f
C214 ag2_a_12_78 b2 0.49f
C215 t_c4_2 g1 0.37f
C216 a1 xp1_a_75_78 0.40f
C217 p3 xs3_a_38_10 0.22f
C218 dff_b3_a_12_10 clk 0.42f
C219 g3 c4 0.60f
C220 xp1_a_12_10 xp1_a_38_10 0.29f
C221 xp2_a_12_10 xp2_a_64_78 0.08f
C222 xp0_a_12_10 vdd 0.12f
C223 xs0_a_38_10 s0_d 0.17f
C224 xs0_a_12_10 xs0_a_64_78 0.08f
C225 c0 dff_b2_a_12_10 0.05f
C226 ag2_a_12_10 b2 0.01f
C227 c4 vdd 0.67f
C228 t_c3_2 g2 0.24f
C229 p0 t_c4_1 0.10f
C230 b3 c0_in 0.05f
C231 p0 g0_bar 0.20f
C232 xp3_a_12_10 xp3_a_38_10 0.29f
C233 dff_s2_a_74_78 sum2 0.03f
C234 c1 p1 0.53f
C235 clk dff_s2_a_74_78 0.43f
C236 clk dff_s0_a_52_10 0.28f
C237 dff_c4_a_12_10 clk 0.36f
C238 t_c3_2 c0 0.29f
C239 c4 g3_bar 0.18f
C240 sum2_load sum2 0.05f
C241 b2 xp2_a_38_10 0.85f
C242 p0 a0 0.53f
C243 vdd dff_b2_a_12_10 0.03f
C244 sum2_load clk 0.06f
C245 xs3_a_75_78 p3 0.14f
C246 sum3 clk 0.11f
C247 b3 xp3_a_12_10 0.11f
C248 b1 dff_b1_a_74_78 0.05f
C249 b1 ag1_a_12_10 0.01f
C250 g0 t_c4_1 0.17f
C251 p1 xs2_a_64_78 0.06f
C252 dff_a0_a_74_78 clk 0.44f
C253 dff_s1_a_52_10 vdd 0.15f
C254 t_c3_2 p2 0.62f
C255 g0_bar g0 0.44f
C256 t_c2_2 p0 0.40f
C257 t_c3_2 vdd 0.91f
C258 t_c4_2 p1 0.19f
C259 clk b0 0.32f
C260 dff_s2_a_12_10 s2_d 0.09f
C261 t_c4_1 g1 0.09f
C262 s0_d dff_s0_a_52_10 0.12f
C263 a2_in c0 0.00f
C264 t_c4_2 p3 0.47f
C265 t_c2_2 g1_bar 0.09f
C266 xp0_a_95_10 b0 0.01f
C267 sum0_load sum0 0.05f
C268 s1_d gnd 0.01f
C269 c3 gnd 0.17f
C270 clk dff_a1_a_74_78 0.44f
C271 a1 dff_a1_a_74_78 0.07f
C272 dff_c0_a_12_10 clk 0.36f
C273 c0 dff_b2_a_12_78 0.01f
C274 b3_in c0 0.00f
C275 xs2_a_38_10 s2_d 0.17f
C276 xp3_a_64_78 vdd 0.17f
C277 ag1_a_12_78 g1 0.03f
C278 a2_in vdd 0.09f
C279 t_c2_2 g0 0.68f
C280 c0 c0_in 0.00f
C281 dff_s1_a_74_78 sum1 0.03f
C282 xs1_a_12_10 xs1_a_75_78 0.01f
C283 dff_a1_a_12_10 vdd 0.03f
C284 vdd dff_s2_a_12_10 0.03f
C285 t_c4_2 c4 0.43f
C286 clk xp2_a_38_10 0.07f
C287 c0 xs2_a_38_10 0.07f
C288 p2 xp2_a_64_78 0.68f
C289 vdd xp2_a_64_78 0.17f
C290 clk b2_in 0.08f
C291 c0 xs1_a_64_10 0.01f
C292 dff_b1_a_12_10 vdd 0.03f
C293 c4 dff_c4_a_12_78 0.00f
C294 dff_a0_a_12_10 gnd 0.03f
C295 xp0_a_12_10 xp0_a_75_78 0.01f
C296 b3_in vdd 0.09f
C297 dff_s1_a_12_78 s1_d 0.00f
C298 xs0_a_38_10 c0 0.85f
C299 dff_a3_a_52_10 a3 0.00f
C300 dff_b3_a_52_10 c0 0.06f
C301 clk dff_c0_a_52_10 0.22f
C302 t_c2_1 c0 0.19f
C303 dff_b0_a_74_78 clk 0.44f
C304 vdd c0_in 0.09f
C305 s3_d p2 0.12f
C306 clk xs3_a_12_10 0.11f
C307 t_c4_1 p1 0.09f
C308 vdd s3_d 0.47f
C309 p2 xs2_a_38_10 0.23f
C310 sum3 sum3_load 0.05f
C311 vdd xs2_a_38_10 0.12f
C312 t_c4_1 p3 0.38f
C313 t_c2_2 c2 0.40f
C314 vdd xp1_a_12_10 0.12f
C315 xs0_a_38_10 vdd 0.12f
C316 p0 g1_bar 0.30f
C317 sum1 clk 0.11f
C318 dff_b3_a_52_10 vdd 0.15f
C319 dff_b3_a_12_10 c0 0.05f
C320 t_c2_1 vdd 1.22f
C321 vdd xp3_a_12_10 0.12f
C322 b1 p1 0.40f
C323 sum0_load s1_d 0.04f
C324 xs3_a_38_10 s3_d 0.17f
C325 xs3_a_12_10 xs3_a_64_78 0.08f
C326 s2_d xs2_a_75_78 0.03f
C327 xs2_a_12_10 xs2_a_38_10 0.29f
C328 dff_c4_a_52_10 vdd 0.15f
C329 ag1_a_12_78 p1 0.10f
C330 t_c3_3 t_c3_1 0.17f
C331 p0 g2_bar 0.19f
C332 b3 ag3_a_12_78 0.44f
C333 c4 t_c4_1 0.25f
C334 t_c2_2 p1 0.18f
C335 p0 g0 0.74f
C336 clk sum0 0.11f
C337 vdd xp1_a_75_78 0.23f
C338 dff_b3_a_12_10 vdd 0.03f
C339 p3 a3 0.39f
C340 p0 xs1_a_38_10 0.13f
C341 b1 xp1_a_64_10 0.01f
C342 xp2_a_12_10 xp2_a_38_10 0.29f
C343 g0 g1_bar 0.21f
C344 p0 g1 0.62f
C345 xs0_a_12_10 xs0_a_38_10 0.29f
C346 vdd xs1_a_64_78 0.17f
C347 xp0_a_12_10 a0 0.53f
C348 p2 xs2_a_75_78 0.01f
C349 vdd xs2_a_75_78 0.23f
C350 xs3_a_75_78 s3_d 0.19f
C351 a3_in b2 0.05f
C352 g1_bar g1 0.64f
C353 ag2_a_12_78 g2 0.04f
C354 t_c2_1 c1 0.23f
C355 vdd dff_s2_a_74_78 0.15f
C356 g0 g2_bar 0.20f
C357 vdd dff_s0_a_52_10 0.15f
C358 dff_c4_a_12_10 vdd 0.03f
C359 a2 g1 0.18f
C360 g2_bar g1 0.19f
C361 p0 c2 0.11f
C362 dff_s3_a_12_78 clk 0.01f
C363 xs2_a_12_10 xs2_a_75_78 0.01f
C364 sum2_load vdd 0.03f
C365 xp3_a_75_78 vdd 0.23f
C366 sum3 vdd 0.36f
C367 b2 gnd 0.08f
C368 xs1_a_12_10 s1_d 0.17f
C369 b2 xp2_a_64_10 0.01f
C370 g0 g1 0.39f
C371 ag0_a_12_78 vdd 0.21f
C372 c2 g1_bar 0.18f
C373 dff_a3_a_12_78 clk 0.00f
C374 dff_c0_a_12_10 c0 0.05f
C375 vdd dff_a0_a_74_78 0.15f
C376 dff_a2_a_12_10 gnd 0.03f
C377 clk dff_b0_a_12_78 0.00f
C378 vdd b0 0.74f
C379 dff_s3_a_12_10 s3_d 0.04f
C380 ag2_a_12_78 vdd 0.21f
C381 c2 g2_bar 0.20f
C382 p0 p1 1.48f
C383 xs0_a_64_78 p0 0.31f
C384 c2 g0 0.22f
C385 clk s1_d 0.39f
C386 c3 clk 0.34f
C387 vdd dff_a1_a_74_78 0.15f
C388 dff_c0_a_12_10 vdd 0.03f
C389 p0 p3 0.48f
C390 c0 b2_in 0.00f
C391 g2 t_c3_1 0.22f
C392 g1_bar p1 0.40f
C393 c2 g1 0.24f
C394 a3_in clk 0.08f
C395 ag3_a_12_78 g3 0.03f
C396 dff_s0_a_74_78 sum0 0.03f
C397 c0 dff_c0_a_52_10 0.06f
C398 ag3_a_12_78 vdd 0.21f
C399 c0 t_c3_1 0.29f
C400 xs2_a_64_78 xs2_a_75_78 0.08f
C401 b1 a2_in 0.05f
C402 dff_a3_a_74_78 clk 0.44f
C403 c0 xs3_a_12_10 0.06f
C404 xp2_a_38_10 p2 0.17f
C405 p1 g2_bar 0.67f
C406 vdd xp2_a_38_10 0.12f
C407 vdd b2_in 0.09f
C408 a1 gnd 0.01f
C409 clk gnd 0.06f
C410 g0 p1 1.01f
C411 xp0_a_12_10 p0 0.18f
C412 clk dff_a0_a_12_10 0.42f
C413 b1 dff_b1_a_12_10 0.00f
C414 p1 xs1_a_38_10 0.16f
C415 g0 p3 0.39f
C416 xp3_a_64_78 a3 0.37f
C417 c3 t_c3_3 0.46f
C418 p1 g1 0.66f
C419 vdd dff_c0_a_52_10 0.15f
C420 p2 t_c3_1 0.69f
C421 dff_b0_a_74_78 vdd 0.15f
C422 vdd t_c3_1 1.22f
C423 dff_s3_a_74_78 clk 0.44f
C424 xs3_a_12_10 p2 0.13f
C425 p3 g1 0.33f
C426 vdd xs3_a_12_10 0.12f
C427 vdd xs1_a_75_78 0.23f
C428 b3_in a3 0.05f
C429 xs3_a_64_10 c3 0.01f
C430 dff_s1_a_12_78 clk 0.01f
C431 sum1 vdd 0.36f
C432 s0_d gnd 0.03f
C433 b1 xp1_a_12_10 0.11f
C434 a1 xp1_a_64_78 0.09f
C435 xs3_a_12_10 xs3_a_38_10 0.29f
C436 c2 p1 0.26f
C437 p0 t_c3_2 0.20f
C438 clk dff_s0_a_12_78 0.01f
C439 vdd sum0 0.36f
C440 xp3_a_12_10 a3 0.53f
C441 t_c2_2 t_c2_1 0.21f
C442 b3 gnd 0.08f
C443 sum0_load clk 0.06f
C444 s0_d xs0_a_75_78 0.03f
C445 xs3_a_75_78 xs3_a_12_10 0.01f
C446 t_c3_2 g2_bar 0.09f
C447 p3 p1 0.54f
C448 xs0_a_95_10 c0 0.01f
C449 g0 t_c3_2 0.65f
C450 dff_a3_a_12_78 c0 0.01f
C451 ag0_a_12_10 b0 0.01f
C452 clk dff_s2_a_12_78 0.01f
C453 t_c3_2 g1 0.42f
C454 s0_d dff_s0_a_12_78 0.00f
C455 xp0_a_64_78 vdd 0.17f
C456 g2 c3 0.16f
C457 clk b2 0.22f
C458 dff_b1_a_52_10 clk 0.29f
C459 c0 s1_d 0.06f
C460 a1_in b0 0.05f
C461 c0 c3 0.09f
C462 ag0_a_12_78 a0 0.10f
C463 t_c4_3 t_c4_4 0.19f
C464 dff_a0_a_74_78 a0 0.03f
C465 a2 xp2_a_64_78 0.18f
C466 dff_a2_a_12_10 clk 0.42f
C467 dff_s1_a_74_78 clk 0.44f
C468 a3_in c0 0.00f
C469 p0 xs1_a_64_10 0.01f
C470 xp3_a_75_78 a3 0.01f
C471 dff_a2_a_74_78 b2 0.00f
C472 a0 b0 0.33f
C473 g2 gnd 0.01f
C474 g3 c3 0.20f
C475 sum1_load sum1 0.05f
C476 gnd s2_d 0.01f
C477 dff_a3_a_74_78 c0 0.06f
C478 xs0_a_38_10 p0 0.23f
C479 vdd s1_d 0.50f
C480 dff_b0_a_52_10 b0 0.06f
C481 dff_a2_a_52_10 b2 0.00f
C482 p0 t_c2_1 0.30f
C483 c3 p2 0.25f
C484 c3 vdd 0.90f
C485 c0 gnd 0.27f
C486 b1 dff_a1_a_74_78 0.01f
C487 a3_in vdd 0.09f
C488 t_c2_1 g1_bar 0.29f
C489 c0 t_c4_4 0.35f
C490 c3 g3_bar 0.29f
C491 t_c3_2 p1 0.61f
C492 dff_a3_a_74_78 vdd 0.15f
C493 g3 gnd 0.01f
C494 c3 xs3_a_38_10 0.82f
C495 clk sum2 0.11f
C496 g0 xp1_a_12_10 0.01f
C497 p2 gnd 0.02f
C498 a1 clk 0.19f
C499 clk xp2_a_75_78 0.07f
C500 b3 b2 0.03f
C501 vdd dff_a0_a_12_10 0.03f
C502 p0 xs1_a_64_78 0.06f
C503 t_c2_1 g0 0.60f
C504 xp2_a_12_10 b2 0.11f
C505 ag3_a_12_78 a3 0.16f
C506 p2 t_c4_4 0.25f
C507 vdd t_c4_4 0.54f
C508 dff_s3_a_74_78 vdd 0.15f
C509 t_c2_1 g1 0.19f
C510 c1 s1_d 0.08f
C511 dff_a2_a_74_78 clk 0.44f
C512 clk xs3_a_64_78 0.02f
C513 xp0_a_64_78 xp0_a_75_78 0.08f
C514 c2 xs2_a_38_10 0.83f
C515 t_c4_4 g3_bar 0.09f
C516 b3 xp3_a_95_10 0.01f
C517 xp3_a_64_78 p3 0.58f
C518 dff_a2_a_52_10 clk 0.29f
C519 vdd xp1_a_64_78 0.17f
C520 a1 xp1_a_38_10 0.18f
C521 s0_d clk 0.37f
C522 xs0_a_75_78 vdd 0.23f
C523 ag0_a_12_78 p0 0.05f
C524 cout cout_load 0.06f
C525 t_c2_1 c2 0.25f
C526 c1 gnd 0.11f
C527 dff_c4_a_74_78 clk 0.37f
C528 p0 b0 0.19f
C529 dff_s2_a_12_78 s2_d 0.00f
C530 p1 xs2_a_38_10 0.16f
C531 p3 s3_d 0.37f
C532 b3 clk 0.11f
C533 b3 ag3_a_12_10 0.01f
C534 xp1_a_12_10 p1 0.18f
C535 sum0_load vdd 0.03f
C536 xp2_a_12_10 clk 0.08f
C537 xp2_a_12_10 xp2_a_75_78 0.01f
C538 xs0_a_12_10 xs0_a_75_78 0.01f
C539 ag0_a_12_78 g0 0.03f
C540 c0 b2 0.33f
C541 t_c2_1 p1 0.56f
C542 c0 dff_b1_a_52_10 0.06f
C543 a2 ag2_a_12_78 0.22f
C544 xp3_a_12_10 p3 0.17f
C545 sum3_load clk 0.06f
C546 clk dff_s0_a_74_78 0.43f
C547 dff_a2_a_12_10 c0 0.05f
C548 xp0_a_38_10 vdd 0.12f
C549 t_c4_2 t_c4_4 0.31f
C550 xp1_a_75_78 p1 0.03f
C551 b2 p2 0.14f
C552 xp0_a_64_78 a0 0.31f
C553 vdd b2 1.20f
C554 dff_s3_a_12_10 gnd 0.03f
C555 dff_b1_a_52_10 vdd 0.15f
C556 b3 xp3_a_38_10 0.85f
C557 n_t_c3_3_a_22_10 g1 0.05f
C558 c0 xs1_a_12_10 0.07f
C559 vdd cout_load 0.03f
C560 p1 xs1_a_64_78 0.18f
C561 p0 t_c3_1 0.19f
C562 dff_a3_a_12_10 gnd 0.03f
C563 p1 xs2_a_75_78 0.06f
C564 a0_in clk 0.07f
C565 a2 xp2_a_38_10 0.22f
C566 dff_a2_a_12_10 vdd 0.03f
C567 a2 b2_in 0.05f
C568 dff_s1_a_74_78 vdd 0.15f
C569 gnd dff_b0_a_12_10 0.03f
C570 c4 dff_c4_a_52_10 0.07f
C571 g2 clk 0.11f
C572 clk s2_d 0.30f
C573 vdd xs1_a_12_10 0.12f
C574 dff_a3_a_12_78 a3 0.00f
C575 c0 clk 1.69f
C576 g2_bar t_c3_1 0.32f
C577 dff_c4_a_74_78 cout 0.03f
C578 xp3_a_75_78 p3 0.03f
C579 g0 t_c3_1 0.26f
C580 dff_a1_a_12_78 clk 0.00f
C581 g3 clk 0.40f
C582 g1 t_c3_1 0.63f
C583 vdd sum2 0.36f
C584 dff_a2_a_74_78 c0 0.06f
C585 t_c4_1 t_c4_4 0.09f
C586 clk p2 0.11f
C587 g2 t_c3_3 0.17f
C588 b2 xp2_a_95_10 0.01f
C589 p2 xp2_a_75_78 0.03f
C590 vdd xp2_a_75_78 0.23f
C591 a1 vdd 1.04f
C592 vdd clk 6.06f
C593 dff_b1_a_12_78 clk 0.00f
C594 a3_in a3 0.00f
C595 c0 xs1_a_95_10 0.01f
C596 a0 gnd 0.03f
C597 b1 gnd 0.10f
C598 c4 dff_c4_a_12_10 0.06f
C599 dff_b3_a_74_78 clk 0.44f
C600 dff_s1_a_12_10 s1_d 0.02f
C601 dff_a2_a_52_10 c0 0.06f
C602 s0_d c0 0.14f
C603 c0 t_c3_3 1.31f
C604 dff_a3_a_74_78 a3 0.05f
C605 c1 xs1_a_12_10 0.10f
C606 clk dff_c0_a_74_78 0.37f
C607 b0_in clk 0.08f
C608 xs3_a_64_78 p2 0.06f
C609 clk xs3_a_38_10 0.10f
C610 dff_a2_a_74_78 vdd 0.15f
C611 c2 t_c3_1 0.26f
C612 a3 gnd 0.01f
C613 vdd xs3_a_64_78 0.17f
C614 p0 xp0_a_64_78 0.69f
C615 xp0_a_12_10 b0 0.11f
C616 xp3_a_64_78 xp3_a_12_10 0.08f
C617 t_c1_1 c0 0.68f
C618 dff_a2_a_52_10 vdd 0.15f
C619 vdd xp1_a_38_10 0.12f
C620 p2 t_c3_3 0.47f
C621 s0_d vdd 0.51f
C622 dff_s1_a_12_10 gnd 0.03f
C623 vdd t_c3_3 1.15f
C624 b3 c0 0.12f
C625 vdd xp3_a_38_10 0.12f
C626 xp2_a_12_10 c0 0.07f
C627 n_t_c4_2_a_12_10 g2 0.04f
C628 dff_c4_a_74_78 vdd 0.15f
C629 p1 t_c3_1 0.29f
C630 t_c1_1 vdd 1.16f
C631 xs3_a_64_10 p2 0.01f
C632 xs3_a_75_78 clk 0.07f
C633 p1 xs1_a_75_78 0.14f
C634 gnd dff_s0_a_12_10 0.03f
C635 clk xp2_a_95_10 0.01f
C636 p3 xs3_a_12_10 0.53f
C637 dff_b3_a_12_78 clk 0.00f
C638 b3 vdd 2.55f
C639 p0 s1_d 0.12f
C640 p0 c3 0.10f
C641 b1 xp1_a_95_10 0.01f
C642 dff_b3_a_74_78 b3 0.03f
C643 xp2_a_12_10 p2 0.17f
C644 xp2_a_12_10 vdd 0.12f
C645 xs0_a_12_10 s0_d 0.17f
C646 t_c4_3 c0 0.24f
C647 xs3_a_75_78 xs3_a_64_78 0.08f
C648 sum3_load vdd 0.03f
C649 clk dff_s2_a_52_10 0.28f
C650 xp3_a_64_78 xp3_a_75_78 0.08f
C651 vdd dff_s0_a_74_78 0.15f
C652 sum1_load clk 0.06f
C653 dff_c4_a_12_78 clk 0.01f
C654 cout vdd 0.41f
C655 c3 g2_bar 0.18f
C656 p0 gnd 0.02f
C657 xp1_a_75_78 xp1_a_12_10 0.01f
C658 xp0_a_38_10 a0 0.23f
C659 t_c4_3 p2 0.35f
C660 c0 g2 0.20f
C661 dff_b2_a_74_78 b2 0.03f
C662 t_c4_3 vdd 1.90f
C663 dff_s3_a_12_10 clk 0.44f
C664 g0 c3 0.25f
C665 c0 s2_d 0.06f
C666 t_c1_1 c1 0.37f
C667 xs1_a_38_10 s1_d 0.17f
C668 b1 dff_b1_a_52_10 0.00f
C669 p0 t_c4_4 0.19f
C670 c3 g1 0.16f
C671 dff_a0_a_52_10 clk 0.29f
C672 dff_a3_a_12_10 clk 0.42f
C673 vdd a0_in 0.09f
C674 g3 g2 0.09f
C675 t_c4_3 g3_bar 0.09f
C676 a2 gnd 0.01f
C677 clk dff_b0_a_12_10 0.42f
C678 a3 b2 0.26f
C679 sum2_load s3_d 0.04f
C680 g2 p2 0.55f
C681 g2 vdd 1.24f
C682 p2 s2_d 0.27f
C683 vdd s2_d 0.48f
C684 g3 c0 0.09f
C685 xp0_a_64_10 b0 0.01f
C686 g0 gnd 0.01f
C687 xs0_a_75_78 p0 0.01f
C688 clk dff_a1_a_52_10 0.29f
C689 t_c3_2 t_c3_1 0.29f
C690 dff_c0_a_12_78 clk 0.00f
C691 c0 p2 0.78f
C692 c0 vdd 4.82f
C693 n_c3_a_32_10 p2 0.03f
C694 g2 g3_bar 0.12f
C695 gnd g1 0.01f
C696 xp3_a_75_78 xp3_a_12_10 0.01f
C697 dff_b3_a_74_78 c0 0.06f
C698 xs2_a_12_10 s2_d 0.17f
C699 a1_in clk 0.08f
C700 g3 p2 0.71f
C701 c0 dff_c0_a_74_78 0.09f
C702 c0 g3_bar 0.09f
C703 g3 vdd 0.67f
C704 c0 xs2_a_12_10 0.02f
C705 vdd p2 3.79f
C706 a1 b1_in 0.05f
C707 clk dff_b2_a_74_78 0.44f
C708 b1_in clk 0.08f
C709 clk a0 0.15f
C710 xp0_a_12_10 xp0_a_64_78 0.08f
C711 dff_b3_a_74_78 vdd 0.15f
C712 b1 clk 0.23f
C713 a1 b1 0.69f
C714 c2 gnd 0.11f
C715 p1 s1_d 0.38f
C716 c3 p1 0.17f
C717 xs0_a_12_10 c0 0.11f
C718 g3 g3_bar 0.46f
C719 a1 ag1_a_12_78 0.21f
C720 p2 g3_bar 0.50f
C721 c3 p3 0.12f
C722 dff_b0_a_52_10 clk 0.29f
C723 vdd dff_c0_a_74_78 0.15f
C724 b0_in vdd 0.09f
C725 vdd g3_bar 0.83f
C726 xs3_a_38_10 p2 0.16f
C727 vdd xs3_a_38_10 0.12f
C728 t_c4_3 t_c4_2 0.28f
C729 p2 xs2_a_12_10 0.52f
C730 clk a3 0.12f
C731 c0 c1 0.24f
C732 vdd xs2_a_12_10 0.12f
C733 xp0_a_38_10 p0 0.18f
C734 xs3_a_95_10 c3 0.01f
C735 xs0_a_12_10 vdd 0.12f
C736 dff_b3_a_12_78 c0 0.01f
C737 dff_s1_a_12_10 clk 0.40f
C738 p1 gnd 0.02f
C739 b1 xp1_a_38_10 0.85f
C740 xs3_a_12_10 s3_d 0.17f
C741 s2_d xs2_a_64_78 0.60f
C742 p3 gnd 0.01f
C743 t_c4_2 g2 0.04f
C744 t_c1_1 g0_bar 0.24f
C745 vdd c1 0.67f
C746 p1 t_c4_4 0.38f
C747 sum1_load s2_d 0.04f
C748 p3 t_c4_4 0.18f
C749 a2 b2 0.95f
C750 xs3_a_75_78 vdd 0.23f
C751 t_c4_2 c0 0.09f
C752 clk dff_s0_a_12_10 0.41f
C753 xp3_a_38_10 a3 0.23f
C754 p0 xs1_a_12_10 0.13f
C755 ag0_a_12_78 b0 0.49f
C756 xp2_a_75_78 Gnd 0.00f
C757 xp2_a_64_78 Gnd 0.00f
C758 p2 Gnd 3.35f
C759 xp2_a_38_10 Gnd 0.40f
C760 xp2_a_12_10 Gnd 0.68f
C761 t_c1_1 Gnd 0.80f
C762 sum2 Gnd 1.48f
C763 dff_s2_a_12_10 Gnd 0.10f
C764 dff_s2_a_74_78 Gnd 0.51f
C765 dff_s2_a_52_10 Gnd 0.50f
C766 xp1_a_75_78 Gnd 0.00f
C767 xp1_a_64_78 Gnd 0.00f
C768 p1 Gnd 3.27f
C769 xp1_a_38_10 Gnd 0.40f
C770 xp1_a_12_10 Gnd 0.68f
C771 t_c3_3 Gnd 0.57f
C772 sum1 Gnd 0.78f
C773 dff_s1_a_12_10 Gnd 0.10f
C774 dff_s1_a_74_78 Gnd 0.51f
C775 dff_s1_a_52_10 Gnd 0.50f
C776 xp0_a_75_78 Gnd 0.00f
C777 xp0_a_64_78 Gnd 0.00f
C778 p0 Gnd 3.16f
C779 xp0_a_38_10 Gnd 0.40f
C780 xp0_a_12_10 Gnd 0.68f
C781 t_c3_2 Gnd 0.72f
C782 xs3_a_75_78 Gnd 0.00f
C783 xs3_a_64_78 Gnd 0.00f
C784 s3_d Gnd 1.05f
C785 xs3_a_38_10 Gnd 0.40f
C786 xs3_a_12_10 Gnd 0.68f
C787 sum0 Gnd 1.48f
C788 dff_s0_a_12_10 Gnd 0.10f
C789 dff_s0_a_74_78 Gnd 0.51f
C790 dff_s0_a_52_10 Gnd 0.50f
C791 t_c3_1 Gnd 0.96f
C792 xs2_a_75_78 Gnd 0.00f
C793 xs2_a_64_78 Gnd 0.00f
C794 s2_d Gnd 1.52f
C795 xs2_a_38_10 Gnd 0.40f
C796 xs2_a_12_10 Gnd 0.68f
C797 xs1_a_75_78 Gnd 0.00f
C798 xs1_a_64_78 Gnd 0.00f
C799 s1_d Gnd 1.47f
C800 xs1_a_38_10 Gnd 0.40f
C801 xs1_a_12_10 Gnd 0.68f
C802 xs0_a_75_78 Gnd 0.00f
C803 xs0_a_64_78 Gnd 0.00f
C804 s0_d Gnd 1.50f
C805 xs0_a_38_10 Gnd 0.40f
C806 xs0_a_12_10 Gnd 0.68f
C807 cout_load Gnd 0.33f
C808 ag3_a_12_78 Gnd 0.48f
C809 g3_bar Gnd 0.98f
C810 g1 Gnd 1.65f
C811 ag1_a_12_78 Gnd 0.48f
C812 g2 Gnd 1.35f
C813 ag2_a_12_78 Gnd 0.48f
C814 g1_bar Gnd 1.07f
C815 g0 Gnd 1.88f
C816 ag0_a_12_78 Gnd 0.48f
C817 g0_bar Gnd 1.45f
C818 dff_a3_a_12_10 Gnd 0.10f
C819 a3_in Gnd 0.62f
C820 dff_a3_a_74_78 Gnd 0.51f
C821 dff_a3_a_52_10 Gnd 0.50f
C822 a2 Gnd 0.98f
C823 dff_a2_a_12_10 Gnd 0.10f
C824 a2_in Gnd 0.62f
C825 dff_a2_a_74_78 Gnd 0.51f
C826 dff_a2_a_52_10 Gnd 0.50f
C827 b3 Gnd 2.59f
C828 dff_b3_a_12_10 Gnd 0.10f
C829 b3_in Gnd 0.59f
C830 dff_b3_a_74_78 Gnd 0.51f
C831 dff_b3_a_52_10 Gnd 0.50f
C832 cout Gnd 1.60f
C833 dff_c4_a_12_10 Gnd 0.10f
C834 dff_c4_a_74_78 Gnd 0.51f
C835 dff_c4_a_52_10 Gnd 0.50f
C836 a1 Gnd 0.92f
C837 dff_a1_a_12_10 Gnd 0.10f
C838 a1_in Gnd 0.62f
C839 dff_a1_a_74_78 Gnd 0.51f
C840 dff_a1_a_52_10 Gnd 0.50f
C841 b2 Gnd 2.59f
C842 dff_b2_a_12_10 Gnd 0.10f
C843 b2_in Gnd 0.62f
C844 dff_b2_a_74_78 Gnd 0.51f
C845 dff_b2_a_52_10 Gnd 0.50f
C846 t_c2_2 Gnd 1.04f
C847 gnd Gnd 10.63f
C848 a0 Gnd 0.84f
C849 dff_a0_a_12_10 Gnd 0.10f
C850 clk Gnd 3.49f
C851 a0_in Gnd 0.62f
C852 dff_a0_a_74_78 Gnd 0.51f
C853 dff_a0_a_52_10 Gnd 0.50f
C854 vdd Gnd 225.67f
C855 b1 Gnd 2.58f
C856 dff_b1_a_12_10 Gnd 0.10f
C857 b1_in Gnd 0.31f
C858 dff_b1_a_74_78 Gnd 0.51f
C859 dff_b1_a_52_10 Gnd 0.50f
C860 t_c2_1 Gnd 1.02f
C861 t_c4_4 Gnd 0.46f
C862 b0 Gnd 2.58f
C863 dff_b0_a_12_10 Gnd 0.10f
C864 b0_in Gnd 0.62f
C865 dff_b0_a_74_78 Gnd 0.51f
C866 dff_b0_a_52_10 Gnd 0.50f
C867 t_c4_3 Gnd 0.49f
C868 c0 Gnd 2.78f
C869 dff_c0_a_12_10 Gnd 0.10f
C870 c0_in Gnd 0.62f
C871 dff_c0_a_74_78 Gnd 0.51f
C872 dff_c0_a_52_10 Gnd 0.50f
C873 t_c4_1 Gnd 0.91f
C874 c4 Gnd 1.17f
C875 sum3_load Gnd 0.33f
C876 c3 Gnd 1.61f
C877 sum2_load Gnd 0.33f
C878 c2 Gnd 1.55f
C879 sum1_load Gnd 0.33f
C880 c1 Gnd 1.80f
C881 sum0_load Gnd 0.33f
C882 xp3_a_75_78 Gnd 0.00f
C883 xp3_a_64_78 Gnd 0.00f
C884 p3 Gnd 3.65f
C885 xp3_a_38_10 Gnd 0.40f
C886 xp3_a_12_10 Gnd 0.68f
C887 sum3 Gnd 0.78f
C888 dff_s3_a_12_10 Gnd 0.10f
C889 dff_s3_a_74_78 Gnd 0.51f
C890 dff_s3_a_52_10 Gnd 0.50f
