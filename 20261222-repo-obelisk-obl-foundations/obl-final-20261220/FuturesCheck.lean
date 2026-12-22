import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace S12bd8b593fb68b2bbec02ab00dd9339250f1c3b3b42e0f84adecdd7fef0f76dc
def v2_0 : Nat := 255
def v3_0 : Nat := 0
def v4_0 : Nat := 147
def v5_0 : Nat := 201
def v6_0 : Nat := 174
def v7_0 : Nat := 255
def v8_0 : Nat := 54
def v9_0 : Nat := 167
def v10_0 : Nat := 255
def v11_0 : Nat := 122
def v12_0 : Nat := 255
def v13_0 : Nat := v8_0
def v14_0 : Nat := (v7_0 ^^^ v8_0)
def v15_0 : Nat := (v7_0 ^^^ (v13_0 &&& (v8_0 ^^^ v10_0)))
def v16_0 : Nat := (v10_0 ^^^ (v14_0 &&& (v10_0 ^^^ v7_0)))
def v17_0 : Nat := v13_0
def v18_0 : Nat := v14_0
theorem j0 : (force 255 [v2_0] 1 v7_0 == 2) = true := by decide +kernel
theorem j1 : (force 255 [v2_0] 1 v10_0 == 2) = true := by decide +kernel
theorem j2 : (force 255 [v2_0] 1 (v13_0 ^^^ v5_0) == 2) = true := by decide +kernel
theorem j3 : (force 255 [v2_0] 1 (v14_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j4 : (force 255 [v2_0] 1 v15_0 == 2) = true := by decide +kernel
theorem j5 : (force 255 [v2_0] 1 v17_0 == 3) = true := by decide +kernel
theorem j6 : (force 255 [v2_0] 1 v18_0 == 3) = true := by decide +kernel
theorem j7 : (force 255 [v2_0] 1 v16_0 == 2) = true := by decide +kernel
end S12bd8b593fb68b2bbec02ab00dd9339250f1c3b3b42e0f84adecdd7fef0f76dc
namespace S8d13ae0f119c0fed828e8086220f27ac42ba9b69925ffd41b2d11c7492d6b1a9
def v2_0 : Nat := 0xc000
def v3_0 : Nat := 0x3000
def v4_0 : Nat := 0xf00
def v5_0 : Nat := 96
def v6_0 : Nat := 156
def v7_0 : Nat := 3
def v8_0 : Nat := 0xa7b
def v9_0 : Nat := (v8_0 &&& v6_0)
def v10_0 : Nat := (v9_0 ^^^ (v8_0 ^^^ (v7_0 ^^^ v5_0)))
def v11_0 : Nat := (v6_0 ^^^ v9_0)
def v12_0 : Nat := (v3_0 ^^^ (v10_0 ^^^ v11_0))
def v13_0 : Nat := (v2_0 ^^^ v9_0)
def v14_0 : Nat := (v4_0 ^^^ v10_0)
def v15_0 : Nat := v7_0
def v15_1 : Nat := v5_0
def v15_2 : Nat := v12_0
def v15_3 : Nat := v13_0
def v15_4 : Nat := v14_0
def v16_0 : Nat := 0xa18
def v17_0 : Nat := 0x3ae4
def v17_1 : Nat := 0xc078
def v17_2 : Nat := 0x500
theorem j0 : covers 0xffff [v3_0,v4_0,v5_0,v6_0,v7_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v4_0,v5_0,v6_0,v7_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j2 : covers 0xffff [v2_0,v4_0,v5_0,v6_0,v7_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j3 : covers 0xffff [v2_0,v4_0,v5_0,v6_0,v7_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j4 : covers 0xffff [v2_0,v3_0,v5_0,v6_0,v7_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j5 : covers 0xffff [v2_0,v3_0,v5_0,v6_0,v7_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v2_0,v3_0,v4_0,v6_0,v7_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j7 : covers 0xffff [v2_0,v3_0,v4_0,v6_0,v7_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v2_0,v3_0,v4_0,v5_0,v7_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j9 : covers 0xffff [v2_0,v3_0,v4_0,v5_0,v7_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v2_0,v3_0,v4_0,v5_0,v6_0,v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j11 : covers 0xffff [v2_0,v3_0,v4_0,v5_0,v6_0,v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = true := by decide +kernel
theorem j12 : covers 0xffff [v17_0,v17_1,v17_2] [v15_0,v15_1,v15_2,v15_3,v15_4] = true := by decide +kernel
theorem j13 : covers 0xffff [v15_0,v15_1,v15_2,v15_3,v15_4] [v17_0,v17_1,v17_2] = true := by decide +kernel
theorem j14 : covers 0xffff [v16_0] [v15_0,v15_1,v15_2,v15_3,v15_4] = false := by decide +kernel
theorem j15 : covers 0xffff [v15_0,v15_1,v15_2,v15_3,v15_4] [v16_0] = false := by decide +kernel
end S8d13ae0f119c0fed828e8086220f27ac42ba9b69925ffd41b2d11c7492d6b1a9
