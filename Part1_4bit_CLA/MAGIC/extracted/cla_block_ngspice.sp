* SPICE3 file created from cla_block.ext - technology: scmos

.option scale=0.09u

M1000 n_c1_a_12_10 g0_bar gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=3840 ps=1248
M1001 vdd t_c1_1 c1 vdd CMOSP w=20 l=2
+  ad=6560 pd=2136 as=160 ps=56
M1002 c1 g0_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1003 c1 t_c1_1 n_c1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1004 c2 t_c2_2 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1005 n_c2_a_12_10 g1_bar gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1006 vdd t_c2_1 c2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1007 c2 g1_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1008 c2 t_c2_2 n_c2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1009 n_c2_a_22_10 t_c2_1 n_c2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1010 c3 t_c3_2 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1011 n_c3_a_12_10 g2_bar gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1012 vdd t_c3_1 c3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1013 c3 t_c3_3 n_c3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1014 c3 g2_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1015 n_c3_a_32_10 t_c3_2 n_c3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1016 vdd t_c3_3 c3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1017 n_c3_a_22_10 t_c3_1 n_c3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1018 c4 t_c4_2 vdd vdd CMOSP w=20 l=2
+  ad=560 pd=176 as=0 ps=0
M1019 c4 t_c4_4 n_c4_a_42_10 Gnd CMOSN w=50 l=2
+  ad=600 pd=124 as=400 ps=116
M1020 n_c4_a_12_10 g3_bar gnd Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=0 ps=0
M1021 vdd t_c4_1 c4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1022 n_c4_a_42_10 t_c4_3 n_c4_a_32_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1023 c4 t_c4_4 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1024 c4 g3_bar vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1025 n_c4_a_32_10 t_c4_2 n_c4_a_22_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1026 vdd t_c4_3 c4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1027 n_c4_a_22_10 t_c4_1 n_c4_a_12_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1028 t_c4_2 g1 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1029 n_t_c4_2_a_12_10 p3 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1030 vdd p2 t_c4_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1031 t_c4_2 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1032 t_c4_2 g1 n_t_c4_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1033 n_t_c4_2_a_22_10 p2 n_t_c4_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1034 n_t_c4_1_a_12_10 p3 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1035 vdd g2 t_c4_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1036 t_c4_1 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1037 t_c4_1 g2 n_t_c4_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1038 t_c4_3 p1 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1039 n_t_c4_3_a_12_10 p3 gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1040 vdd p2 t_c4_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1041 t_c4_3 g0 n_t_c4_3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1042 t_c4_3 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1043 n_t_c4_3_a_32_10 p1 n_t_c4_3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1044 vdd g0 t_c4_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1045 n_t_c4_3_a_22_10 p2 n_t_c4_3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1046 t_c4_4 p1 vdd vdd CMOSP w=20 l=2
+  ad=560 pd=176 as=0 ps=0
M1047 t_c4_4 c0 n_t_c4_4_a_42_10 Gnd CMOSN w=50 l=2
+  ad=600 pd=124 as=400 ps=116
M1048 n_t_c4_4_a_12_10 p3 gnd Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=0 ps=0
M1049 vdd p2 t_c4_4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1050 n_t_c4_4_a_42_10 p0 n_t_c4_4_a_32_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1051 t_c4_4 c0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1052 t_c4_4 p3 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1053 n_t_c4_4_a_32_10 p1 n_t_c4_4_a_22_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1054 vdd p0 t_c4_4 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1055 n_t_c4_4_a_22_10 p2 n_t_c4_4_a_12_10 Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1056 n_t_c2_1_a_12_10 p1 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1057 vdd g0 t_c2_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1058 t_c2_1 p1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1059 t_c2_1 g0 n_t_c2_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1060 t_c2_2 c0 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1061 n_t_c2_2_a_12_10 p1 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1062 vdd p0 t_c2_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1063 t_c2_2 p1 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1064 t_c2_2 c0 n_t_c2_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1065 n_t_c2_2_a_22_10 p0 n_t_c2_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1066 g0_bar g0 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1067 g0_bar g0 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1068 g1_bar g1 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1069 g1_bar g1 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1070 g3_bar g3 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1071 g3_bar g3 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1072 g2_bar g2 gnd Gnd CMOSN w=10 l=2
+  ad=120 pd=44 as=0 ps=0
M1073 g2_bar g2 vdd vdd CMOSP w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1074 n_t_c3_1_a_12_10 p2 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1075 vdd g1 t_c3_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1076 t_c3_1 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1077 t_c3_1 g1 n_t_c3_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
M1078 t_c3_2 g0 vdd vdd CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1079 n_t_c3_2_a_12_10 p2 gnd Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=0 ps=0
M1080 vdd p1 t_c3_2 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1081 t_c3_2 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1082 t_c3_2 g0 n_t_c3_2_a_22_10 Gnd CMOSN w=30 l=2
+  ad=360 pd=84 as=240 ps=76
M1083 n_t_c3_2_a_22_10 p1 n_t_c3_2_a_12_10 Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1084 t_c3_3 p0 vdd vdd CMOSP w=20 l=2
+  ad=320 pd=112 as=0 ps=0
M1085 n_t_c3_3_a_12_10 p2 gnd Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1086 vdd p1 t_c3_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1087 t_c3_3 c0 n_t_c3_3_a_32_10 Gnd CMOSN w=40 l=2
+  ad=480 pd=104 as=320 ps=96
M1088 t_c3_3 p2 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1089 n_t_c3_3_a_32_10 p0 n_t_c3_3_a_22_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1090 vdd c0 t_c3_3 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1091 n_t_c3_3_a_22_10 p1 n_t_c3_3_a_12_10 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1092 n_t_c1_1_a_12_10 p0 gnd Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=0 ps=0
M1093 vdd c0 t_c1_1 vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1094 t_c1_1 p0 vdd vdd CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1095 t_c1_1 c0 n_t_c1_1_a_12_10 Gnd CMOSN w=20 l=2
+  ad=240 pd=64 as=0 ps=0
C0 g0 g3 0.00f
C1 c3 t_c3_3 0.30f
C2 c3 g2_bar 0.18f
C3 p1 p0 0.96f
C4 vdd t_c2_2 0.92f
C5 vdd t_c4_3 0.87f
C6 t_c3_3 t_c3_1 0.09f
C7 g3_bar g2 0.09f
C8 g2_bar t_c3_1 0.30f
C9 vdd c2 0.16f
C10 g1 p2 0.61f
C11 p2 t_c3_2 0.37f
C12 vdd c3 0.21f
C13 p3 t_c4_1 0.57f
C14 c1 p0 0.00f
C15 c4 t_c4_4 0.46f
C16 g0 p2 0.47f
C17 vdd t_c3_1 1.22f
C18 p1 c0 0.56f
C19 g3_bar g1 0.12f
C20 t_c4_4 p2 0.25f
C21 c4 t_c4_3 0.31f
C22 vdd g0_bar 0.45f
C23 t_c2_1 g1_bar 0.27f
C24 p3 g2 0.27f
C25 g3_bar g0 0.11f
C26 t_c4_3 p2 0.35f
C27 t_c4_1 g2 0.44f
C28 g0 t_c1_1 0.26f
C29 g3_bar t_c4_4 0.09f
C30 vdd g1_bar 1.32f
C31 t_c2_1 p0 0.19f
C32 t_c3_3 p0 0.58f
C33 g2_bar p0 0.19f
C34 p2 t_c3_1 0.69f
C35 p3 g1 0.19f
C36 t_c4_2 vdd 1.52f
C37 g3_bar t_c4_3 0.09f
C38 g1 t_c4_1 0.13f
C39 g0 p3 0.28f
C40 vdd p0 2.49f
C41 g0 t_c4_1 0.17f
C42 p3 t_c4_4 0.18f
C43 t_c2_1 c0 0.19f
C44 g3 p0 0.00f
C45 t_c3_3 c0 0.60f
C46 c0 g2_bar 0.19f
C47 c4 t_c4_2 0.38f
C48 t_c4_1 t_c4_4 0.09f
C49 g1 g2 0.19f
C50 t_c3_2 g2 0.19f
C51 p3 t_c4_3 0.28f
C52 t_c2_1 p1 0.56f
C53 p1 t_c3_3 0.44f
C54 vdd c0 3.02f
C55 p1 g2_bar 0.57f
C56 t_c4_2 p2 0.44f
C57 t_c4_3 t_c4_1 0.09f
C58 g0 g2 0.19f
C59 g0_bar t_c1_1 0.24f
C60 p2 p0 0.56f
C61 g3 c0 0.00f
C62 vdd p1 2.92f
C63 g1 t_c3_2 0.24f
C64 t_c4_2 g3_bar 0.09f
C65 g0 g1 1.39f
C66 g0 t_c3_2 0.65f
C67 vdd c1 0.10f
C68 g3_bar p0 0.10f
C69 c0 p2 0.56f
C70 t_c1_1 p0 0.37f
C71 t_c3_1 g2 0.19f
C72 t_c2_2 g1 0.15f
C73 g1 c2 0.09f
C74 t_c4_2 p3 0.37f
C75 p1 p2 1.33f
C76 g1 c3 0.07f
C77 g0 t_c2_2 0.23f
C78 c3 t_c3_2 0.38f
C79 t_c3_3 g2_bar 0.09f
C80 g3_bar c0 0.09f
C81 g0 t_c4_3 0.47f
C82 t_c4_2 t_c4_1 0.27f
C83 g0 c2 0.17f
C84 p3 p0 0.38f
C85 g1 t_c3_1 0.59f
C86 t_c3_1 t_c3_2 0.55f
C87 g0 c3 0.19f
C88 t_c2_1 vdd 1.22f
C89 c0 t_c1_1 0.68f
C90 t_c4_3 t_c4_4 0.43f
C91 t_c4_1 p0 0.10f
C92 vdd t_c3_3 1.15f
C93 vdd g2_bar 0.83f
C94 g3_bar p1 0.52f
C95 g0 t_c3_1 0.26f
C96 t_c2_2 c2 0.31f
C97 g0 g0_bar 0.44f
C98 p3 c0 0.38f
C99 p0 g2 0.19f
C100 t_c4_1 c0 0.09f
C101 g1 g1_bar 0.33f
C102 c1 t_c1_1 0.30f
C103 vdd g3 0.11f
C104 p3 p1 0.38f
C105 t_c4_2 g1 0.40f
C106 c3 t_c3_1 0.25f
C107 g0 g1_bar 0.21f
C108 t_c3_3 p2 0.37f
C109 g2_bar p2 0.62f
C110 p1 t_c4_1 0.09f
C111 c4 vdd 0.27f
C112 g1 p0 1.30f
C113 t_c3_2 p0 0.20f
C114 t_c4_2 g0 0.16f
C115 c0 g2 0.81f
C116 vdd p2 3.16f
C117 g0 p0 0.29f
C118 t_c4_2 t_c4_4 0.09f
C119 t_c2_2 g1_bar 0.09f
C120 g1_bar c2 0.18f
C121 p1 g2 0.81f
C122 t_c4_4 p0 0.19f
C123 t_c4_2 t_c4_3 0.21f
C124 g1 c0 0.19f
C125 g3_bar vdd 0.83f
C126 c0 t_c3_2 0.19f
C127 t_c2_2 p0 0.45f
C128 t_c4_3 p0 0.23f
C129 p0 c2 0.01f
C130 g0 c0 0.29f
C131 vdd t_c1_1 1.16f
C132 p1 g1 0.38f
C133 c3 p0 0.01f
C134 p1 t_c3_2 0.44f
C135 g3_bar g3 0.06f
C136 t_c4_4 c0 0.35f
C137 t_c3_1 p0 0.19f
C138 g0 p1 0.76f
C139 c4 g3_bar 0.18f
C140 vdd p3 1.73f
C141 t_c2_2 c0 0.61f
C142 t_c4_3 c0 0.09f
C143 p1 t_c4_4 0.38f
C144 g0_bar p0 0.20f
C145 g3_bar p2 0.69f
C146 vdd t_c4_1 1.22f
C147 g0 c1 0.10f
C148 p1 t_c2_2 0.37f
C149 p1 t_c4_3 0.48f
C150 t_c3_3 g2 0.19f
C151 c0 t_c3_1 0.19f
C152 g2_bar g2 0.39f
C153 g1_bar p0 0.20f
C154 g0_bar c0 0.10f
C155 t_c4_2 p0 0.10f
C156 vdd g2 2.05f
C157 p1 t_c3_1 0.19f
C158 c4 t_c4_1 0.25f
C159 t_c2_1 g1 0.22f
C160 p3 p2 1.40f
C161 g1 t_c3_3 0.17f
C162 g1 g2_bar 0.21f
C163 t_c3_3 t_c3_2 0.46f
C164 g2_bar t_c3_2 0.09f
C165 t_c4_1 p2 0.09f
C166 t_c2_1 g0 0.60f
C167 g0 t_c3_3 0.26f
C168 g0 g2_bar 0.20f
C169 g1_bar c0 0.44f
C170 vdd g1 1.61f
C171 vdd t_c3_2 0.91f
C172 g3_bar p3 0.38f
C173 t_c4_2 c0 0.38f
C174 g0_bar c1 0.19f
C175 vdd g0 0.89f
C176 p1 g1_bar 0.40f
C177 g3_bar t_c4_1 0.30f
C178 g3 g1 0.00f
C179 t_c2_1 t_c2_2 0.38f
C180 c0 p0 2.34f
C181 p2 g2 0.28f
C182 t_c2_1 c2 0.25f
C183 t_c4_2 p1 0.42f
C184 vdd t_c4_4 0.54f
C185 t_c1_1 Gnd 1.06f
C186 c0 Gnd 1.39f
C187 p0 Gnd 1.40f
C188 t_c3_3 Gnd 0.55f
C189 t_c3_2 Gnd 0.71f
C190 t_c3_1 Gnd 0.95f
C191 p2 Gnd 1.92f
C192 g2 Gnd 1.16f
C193 g3_bar Gnd 0.96f
C194 g3 Gnd 0.09f
C195 g1_bar Gnd 1.08f
C196 g1 Gnd 1.45f
C197 gnd Gnd 2.59f
C198 g0_bar Gnd 1.48f
C199 g0 Gnd 1.69f
C200 vdd Gnd 47.37f
C201 t_c2_2 Gnd 0.78f
C202 t_c2_1 Gnd 1.00f
C203 p1 Gnd 1.92f
C204 t_c4_4 Gnd 0.49f
C205 t_c4_3 Gnd 0.48f
C206 t_c4_1 Gnd 0.89f
C207 p3 Gnd 1.40f
C208 c4 Gnd 0.05f
C209 c3 Gnd 0.12f
C210 c2 Gnd 0.18f
C211 c1 Gnd 0.29f
