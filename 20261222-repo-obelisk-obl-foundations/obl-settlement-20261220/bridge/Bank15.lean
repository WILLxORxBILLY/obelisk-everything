import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sa91199a1d61b23bb135fc894bd2b7289cf6a7f5f54939ae9608dae8b32fddf3e
def v3_0 : Nat := 0
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 102
def v7_0 : Nat := 0
def v8_0 : Nat := 204
def v9_0 : Nat := 170
def v10_0 : Nat := 102
def v11_0 : Nat := (v3_0 ^^^ v3_0)
def v12_0 : Nat := 255
theorem j0 : covers 255 [v11_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := v11_0
theorem j1 : (force 255 [v11_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 255 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 255 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v7_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 255 [v8_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 255 [v9_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 255 [v10_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v3_0] = true := by decide +kernel
theorem j10 : covers 255 [v11_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 255 [v6_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 255 [v7_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 255 [v8_0] [v4_0] = true := by decide +kernel
def v30_0 : Nat := v8_0
theorem j16 : (force 255 [v11_0] 0 (v30_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j17 : covers 255 [v9_0] [v4_0] = false := by decide +kernel
theorem j18 : covers 255 [v10_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 255 [v5_0,v6_0] [v4_0] = true := by decide +kernel
def v35_0 : Nat := (v5_0 ^^^ v6_0)
theorem j20 : (force 255 [v11_0] 0 (v35_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j21 : covers 255 [v5_0,v10_0] [v4_0] = true := by decide +kernel
def v38_0 : Nat := (v5_0 ^^^ v10_0)
theorem j22 : (force 255 [v11_0] 0 (v38_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j23 : covers 255 [v6_0,v9_0] [v4_0] = true := by decide +kernel
def v41_0 : Nat := (v6_0 ^^^ v9_0)
theorem j24 : (force 255 [v11_0] 0 (v41_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j25 : covers 255 [v9_0,v10_0] [v4_0] = true := by decide +kernel
def v44_0 : Nat := (v9_0 ^^^ v10_0)
theorem j26 : (force 255 [v11_0] 0 (v44_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j27 : covers 255 [v3_0,v5_0,v7_0,v9_0] [v4_0] = false := by decide +kernel
theorem j28 : covers 255 [v3_0,v6_0,v7_0,v10_0] [v4_0] = false := by decide +kernel
theorem j29 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v4_0] = true := by decide +kernel
theorem j30 : covers 255 [v11_0] [v5_0] = false := by decide +kernel
theorem j31 : covers 255 [v3_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 255 [v6_0] [v5_0] = false := by decide +kernel
theorem j34 : covers 255 [v7_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 255 [v8_0] [v5_0] = false := by decide +kernel
theorem j36 : covers 255 [v9_0] [v5_0] = true := by decide +kernel
def v56_0 : Nat := v9_0
theorem j37 : (force 255 [v11_0] 0 (v56_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j38 : covers 255 [v10_0] [v5_0] = false := by decide +kernel
theorem j39 : covers 255 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v60_0 : Nat := (v4_0 ^^^ v6_0)
theorem j40 : (force 255 [v11_0] 0 (v60_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j41 : covers 255 [v4_0,v10_0] [v5_0] = true := by decide +kernel
def v63_0 : Nat := (v4_0 ^^^ v10_0)
theorem j42 : (force 255 [v11_0] 0 (v63_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j43 : covers 255 [v6_0,v8_0] [v5_0] = true := by decide +kernel
def v66_0 : Nat := (v6_0 ^^^ v8_0)
theorem j44 : (force 255 [v11_0] 0 (v66_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j45 : covers 255 [v8_0,v10_0] [v5_0] = true := by decide +kernel
def v69_0 : Nat := (v8_0 ^^^ v10_0)
theorem j46 : (force 255 [v11_0] 0 (v69_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j47 : covers 255 [v3_0,v4_0,v7_0,v8_0] [v5_0] = false := by decide +kernel
theorem j48 : covers 255 [v3_0,v6_0,v7_0,v10_0] [v5_0] = false := by decide +kernel
theorem j49 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v5_0] = true := by decide +kernel
theorem j50 : covers 255 [v11_0] [v6_0] = false := by decide +kernel
theorem j51 : covers 255 [v3_0] [v6_0] = false := by decide +kernel
theorem j52 : covers 255 [v4_0] [v6_0] = false := by decide +kernel
theorem j53 : covers 255 [v5_0] [v6_0] = false := by decide +kernel
theorem j54 : covers 255 [v7_0] [v6_0] = false := by decide +kernel
theorem j55 : covers 255 [v8_0] [v6_0] = false := by decide +kernel
theorem j56 : covers 255 [v9_0] [v6_0] = false := by decide +kernel
theorem j57 : covers 255 [v10_0] [v6_0] = true := by decide +kernel
def v82_0 : Nat := v10_0
theorem j58 : (force 255 [v11_0] 0 (v82_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j59 : covers 255 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v85_0 : Nat := (v4_0 ^^^ v5_0)
theorem j60 : (force 255 [v11_0] 0 (v85_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j61 : covers 255 [v4_0,v9_0] [v6_0] = true := by decide +kernel
def v88_0 : Nat := (v4_0 ^^^ v9_0)
theorem j62 : (force 255 [v11_0] 0 (v88_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j63 : covers 255 [v5_0,v8_0] [v6_0] = true := by decide +kernel
def v91_0 : Nat := (v5_0 ^^^ v8_0)
theorem j64 : (force 255 [v11_0] 0 (v91_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j65 : covers 255 [v8_0,v9_0] [v6_0] = true := by decide +kernel
def v94_0 : Nat := (v8_0 ^^^ v9_0)
theorem j66 : (force 255 [v11_0] 0 (v94_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j67 : covers 255 [v3_0,v4_0,v7_0,v8_0] [v6_0] = false := by decide +kernel
theorem j68 : covers 255 [v3_0,v5_0,v7_0,v9_0] [v6_0] = false := by decide +kernel
theorem j69 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v6_0] = true := by decide +kernel
theorem j70 : covers 255 [v11_0] [v7_0] = true := by decide +kernel
def v100_0 : Nat := v11_0
theorem j71 : (force 255 [v11_0] 0 (v100_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j72 : covers 255 [v3_0] [v7_0] = true := by decide +kernel
theorem j73 : covers 255 [v4_0] [v7_0] = true := by decide +kernel
theorem j74 : covers 255 [v5_0] [v7_0] = true := by decide +kernel
theorem j75 : covers 255 [v6_0] [v7_0] = true := by decide +kernel
theorem j76 : covers 255 [v8_0] [v7_0] = true := by decide +kernel
theorem j77 : covers 255 [v9_0] [v7_0] = true := by decide +kernel
theorem j78 : covers 255 [v10_0] [v7_0] = true := by decide +kernel
theorem j79 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v7_0] = true := by decide +kernel
theorem j80 : covers 255 [v11_0] [v8_0] = false := by decide +kernel
theorem j81 : covers 255 [v3_0] [v8_0] = false := by decide +kernel
theorem j82 : covers 255 [v4_0] [v8_0] = true := by decide +kernel
def v113_0 : Nat := v4_0
theorem j83 : (force 255 [v11_0] 0 (v113_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j84 : covers 255 [v5_0] [v8_0] = false := by decide +kernel
theorem j85 : covers 255 [v6_0] [v8_0] = false := by decide +kernel
theorem j86 : covers 255 [v7_0] [v8_0] = false := by decide +kernel
theorem j87 : covers 255 [v9_0] [v8_0] = false := by decide +kernel
theorem j88 : covers 255 [v10_0] [v8_0] = false := by decide +kernel
theorem j89 : covers 255 [v5_0,v6_0] [v8_0] = true := by decide +kernel
def v121_0 : Nat := (v5_0 ^^^ v6_0)
theorem j90 : (force 255 [v11_0] 0 (v121_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j91 : covers 255 [v5_0,v10_0] [v8_0] = true := by decide +kernel
def v124_0 : Nat := (v5_0 ^^^ v10_0)
theorem j92 : (force 255 [v11_0] 0 (v124_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j93 : covers 255 [v6_0,v9_0] [v8_0] = true := by decide +kernel
def v127_0 : Nat := (v6_0 ^^^ v9_0)
theorem j94 : (force 255 [v11_0] 0 (v127_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j95 : covers 255 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v130_0 : Nat := (v9_0 ^^^ v10_0)
theorem j96 : (force 255 [v11_0] 0 (v130_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j97 : covers 255 [v3_0,v5_0,v7_0,v9_0] [v8_0] = false := by decide +kernel
theorem j98 : covers 255 [v3_0,v6_0,v7_0,v10_0] [v8_0] = false := by decide +kernel
theorem j99 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v8_0] = true := by decide +kernel
theorem j100 : covers 255 [v11_0] [v9_0] = false := by decide +kernel
theorem j101 : covers 255 [v3_0] [v9_0] = false := by decide +kernel
theorem j102 : covers 255 [v4_0] [v9_0] = false := by decide +kernel
theorem j103 : covers 255 [v5_0] [v9_0] = true := by decide +kernel
def v139_0 : Nat := v5_0
theorem j104 : (force 255 [v11_0] 0 (v139_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j105 : covers 255 [v6_0] [v9_0] = false := by decide +kernel
theorem j106 : covers 255 [v7_0] [v9_0] = false := by decide +kernel
theorem j107 : covers 255 [v8_0] [v9_0] = false := by decide +kernel
theorem j108 : covers 255 [v10_0] [v9_0] = false := by decide +kernel
theorem j109 : covers 255 [v4_0,v6_0] [v9_0] = true := by decide +kernel
def v146_0 : Nat := (v4_0 ^^^ v6_0)
theorem j110 : (force 255 [v11_0] 0 (v146_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j111 : covers 255 [v4_0,v10_0] [v9_0] = true := by decide +kernel
def v149_0 : Nat := (v4_0 ^^^ v10_0)
theorem j112 : (force 255 [v11_0] 0 (v149_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j113 : covers 255 [v6_0,v8_0] [v9_0] = true := by decide +kernel
def v152_0 : Nat := (v6_0 ^^^ v8_0)
theorem j114 : (force 255 [v11_0] 0 (v152_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j115 : covers 255 [v8_0,v10_0] [v9_0] = true := by decide +kernel
def v155_0 : Nat := (v8_0 ^^^ v10_0)
theorem j116 : (force 255 [v11_0] 0 (v155_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j117 : covers 255 [v3_0,v4_0,v7_0,v8_0] [v9_0] = false := by decide +kernel
theorem j118 : covers 255 [v3_0,v6_0,v7_0,v10_0] [v9_0] = false := by decide +kernel
theorem j119 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v9_0] = true := by decide +kernel
theorem j120 : covers 255 [v11_0] [v10_0] = false := by decide +kernel
theorem j121 : covers 255 [v3_0] [v10_0] = false := by decide +kernel
theorem j122 : covers 255 [v4_0] [v10_0] = false := by decide +kernel
theorem j123 : covers 255 [v5_0] [v10_0] = false := by decide +kernel
theorem j124 : covers 255 [v6_0] [v10_0] = true := by decide +kernel
def v165_0 : Nat := v6_0
theorem j125 : (force 255 [v11_0] 0 (v165_0 ^^^ v10_0) == 1) = true := by decide +kernel
theorem j126 : covers 255 [v7_0] [v10_0] = false := by decide +kernel
theorem j127 : covers 255 [v8_0] [v10_0] = false := by decide +kernel
theorem j128 : covers 255 [v9_0] [v10_0] = false := by decide +kernel
theorem j129 : covers 255 [v4_0,v5_0] [v10_0] = true := by decide +kernel
def v171_0 : Nat := (v4_0 ^^^ v5_0)
theorem j130 : (force 255 [v11_0] 0 (v171_0 ^^^ v10_0) == 1) = true := by decide +kernel
theorem j131 : covers 255 [v4_0,v9_0] [v10_0] = true := by decide +kernel
def v174_0 : Nat := (v4_0 ^^^ v9_0)
theorem j132 : (force 255 [v11_0] 0 (v174_0 ^^^ v10_0) == 1) = true := by decide +kernel
theorem j133 : covers 255 [v5_0,v8_0] [v10_0] = true := by decide +kernel
def v177_0 : Nat := (v5_0 ^^^ v8_0)
theorem j134 : (force 255 [v11_0] 0 (v177_0 ^^^ v10_0) == 1) = true := by decide +kernel
theorem j135 : covers 255 [v8_0,v9_0] [v10_0] = true := by decide +kernel
def v180_0 : Nat := (v8_0 ^^^ v9_0)
theorem j136 : (force 255 [v11_0] 0 (v180_0 ^^^ v10_0) == 1) = true := by decide +kernel
theorem j137 : covers 255 [v3_0,v4_0,v7_0,v8_0] [v10_0] = false := by decide +kernel
theorem j138 : covers 255 [v3_0,v5_0,v7_0,v9_0] [v10_0] = false := by decide +kernel
theorem j139 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = true := by decide +kernel
end Sa91199a1d61b23bb135fc894bd2b7289cf6a7f5f54939ae9608dae8b32fddf3e
namespace Sabb438612f1ae0322d9480ec02644c9363fb4f78317c3ef3b5b4410afac61b2c
def v3_0 : Nat := 2
def v4_0 : Nat := 1
def v5_0 : Nat := 0
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 7 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 7 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 7 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 7 [v6_0] [v5_0] = true := by decide +kernel
def v17_0 : Nat := v6_0
theorem j9 : (force 7 [v6_0] 0 (v17_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j10 : covers 7 [v3_0] [v5_0] = true := by decide +kernel
theorem j11 : covers 7 [v4_0] [v5_0] = true := by decide +kernel
theorem j12 : covers 7 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end Sabb438612f1ae0322d9480ec02644c9363fb4f78317c3ef3b5b4410afac61b2c
namespace Saec3b242505669503f89c6177d3306010d1a1c7c30539bff830bf90f796d758e
def v3_0 : Nat := 14
def v4_0 : Nat := 13
def v5_0 : Nat := 3
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end Saec3b242505669503f89c6177d3306010d1a1c7c30539bff830bf90f796d758e
namespace Sb0f2552b71810561def924b5873f096f6ca4549b91be99b2388a9854d1eaf30c
def v3_0 : Nat := 12
def v4_0 : Nat := 9
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sb0f2552b71810561def924b5873f096f6ca4549b91be99b2388a9854d1eaf30c
namespace Sb1c1be4ba947218c2a6f0467a50d3d0f1d37834b0a7ed615cff09043b889a663
def v3_0 : Nat := 1
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end Sb1c1be4ba947218c2a6f0467a50d3d0f1d37834b0a7ed615cff09043b889a663
namespace Sb237f32779dcb8a342657523908a8eda65743b72bc74a1e48b3565413f6cb36a
def v3_0 : Nat := 3
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = false := by decide +kernel
end Sb237f32779dcb8a342657523908a8eda65743b72bc74a1e48b3565413f6cb36a
namespace Sb385e5b2f7aba7c27139a3641ecfe2a41a5349365b50b7f49483bb5704edd206
def v3_0 : Nat := 5
def v4_0 : Nat := 6
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sb385e5b2f7aba7c27139a3641ecfe2a41a5349365b50b7f49483bb5704edd206
namespace Sb3873606e52aecddc849db0379d281a6f2731750b8d8480d9a54bc809b4459e5
def v3_0 : Nat := 8
def v4_0 : Nat := 4
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sb3873606e52aecddc849db0379d281a6f2731750b8d8480d9a54bc809b4459e5
namespace Sb43f8dc51789eaa85eae28d39bfc4ace2929e8ec003740d4c9ad5dd597d2735c
def v3_0 : Nat := 2
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := 0
def v7_0 : Nat := 2
def v8_0 : Nat := (v3_0 ^^^ v3_0)
def v9_0 : Nat := 3
theorem j0 : covers 3 [v8_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := v5_0
theorem j3 : (force 3 [v8_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j4 : covers 3 [v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 3 [v7_0] [v3_0] = true := by decide +kernel
def v17_0 : Nat := v7_0
theorem j6 : (force 3 [v8_0] 0 (v17_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j7 : covers 3 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 3 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 3 [v8_0] [v4_0] = true := by decide +kernel
def v22_0 : Nat := v8_0
theorem j10 : (force 3 [v8_0] 0 (v22_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j11 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
theorem j15 : covers 3 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 3 [v8_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
def v31_0 : Nat := v3_0
theorem j18 : (force 3 [v8_0] 0 (v31_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j19 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 3 [v7_0] [v5_0] = true := by decide +kernel
def v36_0 : Nat := v7_0
theorem j22 : (force 3 [v8_0] 0 (v36_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j23 : covers 3 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j24 : covers 3 [v3_0,v4_0,v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j25 : covers 3 [v8_0] [v6_0] = true := by decide +kernel
def v41_0 : Nat := v8_0
theorem j26 : (force 3 [v8_0] 0 (v41_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j27 : covers 3 [v3_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 3 [v4_0] [v6_0] = true := by decide +kernel
theorem j29 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 3 [v7_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 3 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j32 : covers 3 [v8_0] [v7_0] = false := by decide +kernel
theorem j33 : covers 3 [v3_0] [v7_0] = true := by decide +kernel
def v50_0 : Nat := v3_0
theorem j34 : (force 3 [v8_0] 0 (v50_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j35 : covers 3 [v4_0] [v7_0] = false := by decide +kernel
theorem j36 : covers 3 [v5_0] [v7_0] = true := by decide +kernel
def v54_0 : Nat := v5_0
theorem j37 : (force 3 [v8_0] 0 (v54_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j38 : covers 3 [v6_0] [v7_0] = false := by decide +kernel
theorem j39 : covers 3 [v4_0,v6_0] [v7_0] = false := by decide +kernel
theorem j40 : covers 3 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end Sb43f8dc51789eaa85eae28d39bfc4ace2929e8ec003740d4c9ad5dd597d2735c
namespace Sb474ce916a33af921d0bff4a1c3cb0d9ff21dcf004fe20e02ad93ded5d559908
def v3_0 : Nat := 6
def v4_0 : Nat := 48
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 63
theorem j0 : covers 63 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 63 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
end Sb474ce916a33af921d0bff4a1c3cb0d9ff21dcf004fe20e02ad93ded5d559908
