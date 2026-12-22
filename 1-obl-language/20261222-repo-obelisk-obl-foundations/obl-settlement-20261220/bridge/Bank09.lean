import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S2a186f6d4e7c738648f8e145a26d99d190bfd7231f705d9e71168d61630d671a
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 2
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 3
theorem j0 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v6_0
theorem j1 : (force 3 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 3 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
def v15_0 : Nat := v6_0
theorem j6 : (force 3 [v6_0] 0 (v15_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j7 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 3 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 3 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 3 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end S2a186f6d4e7c738648f8e145a26d99d190bfd7231f705d9e71168d61630d671a
namespace S2e3ac5266394541303763fc647af2bfdd97e921cb93b0a13c352af8290a69ade
def v3_0 : Nat := 10
def v4_0 : Nat := 12
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S2e3ac5266394541303763fc647af2bfdd97e921cb93b0a13c352af8290a69ade
namespace S2f3c64c45643433e0123c03fd58844ae75155e7539bb0b590332c97c003dba0b
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S2f3c64c45643433e0123c03fd58844ae75155e7539bb0b590332c97c003dba0b
namespace S2f4d98abfe2048a9ce77b1a8bfc1594f72e518a0c1e12946526d0d9efa7feaae
def v3_0 : Nat := 6
def v4_0 : Nat := 12
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S2f4d98abfe2048a9ce77b1a8bfc1594f72e518a0c1e12946526d0d9efa7feaae
namespace S30112e09d4c686fa379ba54f2077818b75bb501f15f3885d6d6d890d2c4c9b52
def v3_0 : Nat := 1
def v4_0 : Nat := 2
def v5_0 : Nat := 1
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 3
theorem j0 : covers 3 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ v4_0)
theorem j2 : (force 3 [v6_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := v5_0
theorem j4 : (force 3 [v6_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v6_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := (v7_0 ^^^ v3_0)
theorem j8 : (force 3 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v21_0 : Nat := (v7_0 ^^^ v5_0)
theorem j10 : (force 3 [v6_0] 0 (v21_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j11 : covers 3 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
def v26_0 : Nat := v3_0
theorem j14 : (force 3 [v6_0] 0 (v26_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j15 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
def v29_0 : Nat := (v7_0 ^^^ v4_0)
theorem j16 : (force 3 [v6_0] 0 (v29_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j17 : covers 3 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S30112e09d4c686fa379ba54f2077818b75bb501f15f3885d6d6d890d2c4c9b52
namespace S30292924013e02685e8415e946081287ed345fa0a0c3ce913d2602bf8ab22d03
def v3_0 : Nat := 14
def v4_0 : Nat := 13
def v5_0 : Nat := 11
def v6_0 : Nat := 23
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 31
theorem j0 : covers 31 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 31 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 31 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 31 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 31 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 31 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 31 [v7_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 31 [v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 31 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 31 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 31 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 31 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 31 [v7_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 31 [v4_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 31 [v6_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 31 [v3_0,v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 31 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 31 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j23 : covers 31 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 31 [v7_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 31 [v3_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 31 [v4_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 31 [v5_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 31 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 31 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 31 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j31 : covers 31 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S30292924013e02685e8415e946081287ed345fa0a0c3ce913d2602bf8ab22d03
namespace S32fd66c89c276141a4b4bb60c77b70ce95f61ae883e7415b08358e4db882f403
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 24
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 31
theorem j0 : covers 31 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 31 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 31 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := (v4_0 ^^^ v5_0)
theorem j5 : (force 31 [v7_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 31 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 31 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 31 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 31 [v7_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 31 [v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 31 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v24_0 : Nat := (v3_0 ^^^ v5_0)
theorem j14 : (force 31 [v7_0] 0 (v24_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j15 : covers 31 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 31 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 31 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 31 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 31 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 31 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 31 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v34_0 : Nat := (v3_0 ^^^ v4_0)
theorem j23 : (force 31 [v7_0] 0 (v34_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j24 : covers 31 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j25 : covers 31 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 31 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 31 [v7_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 31 [v3_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 31 [v4_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 31 [v5_0] [v6_0] = false := by decide +kernel
theorem j31 : covers 31 [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
end S32fd66c89c276141a4b4bb60c77b70ce95f61ae883e7415b08358e4db882f403
namespace S33bba5eb9d9827acad5409832cdf907482a04a25dc3e50ae3d0b59485c9b02af
def v3_0 : Nat := 6
def v4_0 : Nat := 4
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end S33bba5eb9d9827acad5409832cdf907482a04a25dc3e50ae3d0b59485c9b02af
namespace S354a45b848ebbc41b3f0d938f02763c888ba56c9c0400a6946f817053cd6db0c
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 1
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v6_0
theorem j1 : (force 7 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 7 [v6_0] [v4_0] = true := by decide +kernel
def v15_0 : Nat := v6_0
theorem j6 : (force 7 [v6_0] 0 (v15_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j7 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 7 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 7 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end S354a45b848ebbc41b3f0d938f02763c888ba56c9c0400a6946f817053cd6db0c
namespace S378da3274c356cd492a2a4ba34e0aed0b7be96928dc96605adce27b81e7cab4f
def v3_0 : Nat := 17
def v4_0 : Nat := 119
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 127
theorem j0 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 127 [v3_0] [v4_0] = false := by decide +kernel
end S378da3274c356cd492a2a4ba34e0aed0b7be96928dc96605adce27b81e7cab4f
