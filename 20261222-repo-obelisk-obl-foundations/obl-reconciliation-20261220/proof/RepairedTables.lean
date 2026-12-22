import Kernel
open OblStudy
set_option maxRecDepth 8000
namespace S04bdc7df077bc36b074f682cda0338ce50daee1bad35132c721686b358440d26
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 15
def v5_0 : Nat := (v2_0 &&& (v4_0 ^^^ v3_0))
def v6_0 : Nat := (v5_0 ^^^ 4)
theorem j0 : (force 15 [v4_0] 1 v6_0 == 1) = true := by decide +kernel
end S04bdc7df077bc36b074f682cda0338ce50daee1bad35132c721686b358440d26
namespace Se71a899b3e11135b94d00fbdbe2a00f7d4b3035e66d4b802614a8f4e010fea1e
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0xf0f0
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0xffff
def v7_0 : Nat := (v2_0 ^^^ v4_0)
def v8_0 : Nat := (v3_0 ^^^ v5_0)
def v9_0 : Nat := ((v7_0 ^^^ v8_0) ^^^ (v7_0 &&& v8_0))
def v10_0 : Nat := (v9_0 &&& (v6_0 ^^^ v3_0))
def v11_0 : Nat := (v10_0 ^^^ 0xb0e)
theorem j0 : (force 0xffff [v6_0] 1 v11_0 == 1) = true := by decide +kernel
end Se71a899b3e11135b94d00fbdbe2a00f7d4b3035e66d4b802614a8f4e010fea1e
namespace Sdb0fe43112b7bb79ee9f7768b2e72bb009b64e867306ebb83043bf556b8b747f
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 15
def v5_0 : Nat := (v4_0 ^^^ v4_0)
def v6_0 : Nat := (v4_0 &&& v2_0)
def v7_0 : Nat := (v5_0 &&& v2_0)
def v8_0 : Nat := (v5_0 &&& v3_0)
def v9_0 : Nat := (v4_0 &&& v3_0)
def v10_0 : Nat := ((v6_0 &&& v9_0) ^^^ (v7_0 &&& v8_0))
def v11_0 : Nat := ((v2_0 ^^^ v3_0) ^^^ v10_0)
def v12_0 : Nat := (v10_0 ^^^ 8)
theorem j0 : (force 15 [v4_0] 1 v12_0 == 1) = true := by decide +kernel
def v14_0 : Nat := (v11_0 ^^^ 14)
theorem j1 : (force 15 [v4_0] 1 v14_0 == 1) = true := by decide +kernel
end Sdb0fe43112b7bb79ee9f7768b2e72bb009b64e867306ebb83043bf556b8b747f
namespace S9e26adfb8a5d7abc4827bf5f0349d03cb1379c98a9e7c3ca3257e89b08d81261
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 15
def v5_0 : Nat := (v4_0 ^^^ (v2_0 &&& v3_0))
def v6_0 : Nat := (v5_0 ^^^ 7)
theorem j0 : (force 15 [v4_0] 1 v6_0 == 1) = true := by decide +kernel
end S9e26adfb8a5d7abc4827bf5f0349d03cb1379c98a9e7c3ca3257e89b08d81261
namespace Sa4f5dbbd87b4de8acf386ffdc1982dd826024657c9d3f4779442594a0cce9b87
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0xf0f0
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0xffff
def v7_0 : Nat := (v2_0 &&& v3_0)
def v8_0 : Nat := (v4_0 &&& v5_0)
def v9_0 : Nat := ((v7_0 ^^^ v8_0) ^^^ (v7_0 &&& v8_0))
def v10_0 : Nat := v7_0
def v11_0 : Nat := (v8_0 &&& (v6_0 ^^^ v7_0))
def v12_0 : Nat := (v6_0 ^^^ v9_0)
def v13_0 : Nat := (v9_0 ^^^ 0xf888)
theorem j0 : (force 0xffff [v6_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v10_0 ^^^ 0xf000)
theorem j1 : (force 0xffff [v6_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v11_0 ^^^ 0x888)
theorem j2 : (force 0xffff [v6_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v12_0 ^^^ 0x777)
theorem j3 : (force 0xffff [v6_0] 1 v19_0 == 1) = true := by decide +kernel
end Sa4f5dbbd87b4de8acf386ffdc1982dd826024657c9d3f4779442594a0cce9b87
namespace S348feee9b296e6cc74acb526c7760e1033ecd911127fe10a404c4bc7344cb687
def v2_0 : Nat := 0xffff
def v3_0 : Nat := 0xff00
def v4_0 : Nat := 0xf0f0
def v5_0 : Nat := 0xcccc
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := 0x6996
def v8_0 : Nat := (v3_0 ^^^ v4_0)
def v9_0 : Nat := (v3_0 ^^^ v5_0)
def v10_0 : Nat := (v3_0 ^^^ v6_0)
def v11_0 : Nat := (v3_0 ^^^ v7_0)
def v12_0 : Nat := (v4_0 ^^^ v5_0)
def v13_0 : Nat := (v4_0 ^^^ v6_0)
def v14_0 : Nat := (v4_0 ^^^ v7_0)
def v15_0 : Nat := (v5_0 ^^^ v6_0)
def v16_0 : Nat := (v5_0 ^^^ v7_0)
def v17_0 : Nat := (v6_0 ^^^ v7_0)
def v18_0 : Nat := (((v8_0 ^^^ v9_0) ^^^ v10_0) ^^^ v11_0)
def v19_0 : Nat := (((v8_0 ^^^ v12_0) ^^^ v13_0) ^^^ v14_0)
def v20_0 : Nat := (((v9_0 ^^^ v12_0) ^^^ v15_0) ^^^ v16_0)
def v21_0 : Nat := (((v10_0 ^^^ v13_0) ^^^ v15_0) ^^^ v17_0)
def v22_0 : Nat := (((v11_0 ^^^ v14_0) ^^^ v16_0) ^^^ v17_0)
def v23_0 : Nat := ((v8_0 ^^^ v12_0) ^^^ v9_0)
def v24_0 : Nat := ((v8_0 ^^^ v13_0) ^^^ v10_0)
def v25_0 : Nat := ((v8_0 ^^^ v14_0) ^^^ v11_0)
def v26_0 : Nat := ((v9_0 ^^^ v15_0) ^^^ v10_0)
def v27_0 : Nat := ((v9_0 ^^^ v16_0) ^^^ v11_0)
def v28_0 : Nat := ((v10_0 ^^^ v17_0) ^^^ v11_0)
def v29_0 : Nat := ((v12_0 ^^^ v15_0) ^^^ v13_0)
def v30_0 : Nat := ((v12_0 ^^^ v16_0) ^^^ v14_0)
def v31_0 : Nat := ((v13_0 ^^^ v17_0) ^^^ v14_0)
def v32_0 : Nat := ((v15_0 ^^^ v17_0) ^^^ v16_0)
def v33_0 : Nat := (v18_0 ^^^ 0xff00)
theorem j0 : (force 0xffff [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v19_0 ^^^ 0xf0f0)
theorem j1 : (force 0xffff [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v20_0 ^^^ 0xcccc)
theorem j2 : (force 0xffff [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v21_0 ^^^ 0xaaaa)
theorem j3 : (force 0xffff [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v22_0 ^^^ 0x6996)
theorem j4 : (force 0xffff [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := (v23_0 ^^^ 0)
theorem j5 : (force 0xffff [v2_0] 1 v43_0 == 1) = true := by decide +kernel
def v45_0 : Nat := (v24_0 ^^^ 0)
theorem j6 : (force 0xffff [v2_0] 1 v45_0 == 1) = true := by decide +kernel
def v47_0 : Nat := (v25_0 ^^^ 0)
theorem j7 : (force 0xffff [v2_0] 1 v47_0 == 1) = true := by decide +kernel
def v49_0 : Nat := (v26_0 ^^^ 0)
theorem j8 : (force 0xffff [v2_0] 1 v49_0 == 1) = true := by decide +kernel
def v51_0 : Nat := (v27_0 ^^^ 0)
theorem j9 : (force 0xffff [v2_0] 1 v51_0 == 1) = true := by decide +kernel
def v53_0 : Nat := (v28_0 ^^^ 0)
theorem j10 : (force 0xffff [v2_0] 1 v53_0 == 1) = true := by decide +kernel
def v55_0 : Nat := (v29_0 ^^^ 0)
theorem j11 : (force 0xffff [v2_0] 1 v55_0 == 1) = true := by decide +kernel
def v57_0 : Nat := (v30_0 ^^^ 0)
theorem j12 : (force 0xffff [v2_0] 1 v57_0 == 1) = true := by decide +kernel
def v59_0 : Nat := (v31_0 ^^^ 0)
theorem j13 : (force 0xffff [v2_0] 1 v59_0 == 1) = true := by decide +kernel
def v61_0 : Nat := (v32_0 ^^^ 0)
theorem j14 : (force 0xffff [v2_0] 1 v61_0 == 1) = true := by decide +kernel
end S348feee9b296e6cc74acb526c7760e1033ecd911127fe10a404c4bc7344cb687
