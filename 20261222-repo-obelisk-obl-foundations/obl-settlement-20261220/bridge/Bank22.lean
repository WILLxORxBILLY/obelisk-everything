import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sc51cdd8546b9d67230327d87821e40a2dfb2fe40d292e3e276c2a70e714f7d97
def v13_0 : Nat := 13
def v14_0 : Nat := 14
def v15_0 : Nat := 3
def v16_0 : Nat := v15_0
def v16_1 : Nat := v13_0
def v17_0 : Nat := 8
theorem j0 : reusable 15 [v15_0] [0,2] = false := by decide +kernel
theorem j1 : reusable 15 [v15_0] [0,1] = false := by decide +kernel
theorem j2 : reusable 15 [v16_0,v16_1] [2,2,1,1] = true := by decide +kernel
theorem j3 : covers 15 [v16_0,v16_1] [v17_0] = false := by decide +kernel
end Sc51cdd8546b9d67230327d87821e40a2dfb2fe40d292e3e276c2a70e714f7d97
namespace S3e6fbfce8b1836ee2cbd0d79be725363e28959e233447251b1891d7be6f4146f
def v5_0 : Nat := 9
def v6_0 : Nat := 6
def v7_0 : Nat := 12
def v8_0 : Nat := 10
def v9_0 : Nat := (v7_0 ^^^ v8_0)
theorem j0 : (force 15 [v5_0] 1 v9_0 == 1) = true := by decide +kernel
theorem j1 : (force 15 [v6_0] 1 v9_0 == 2) = true := by decide +kernel
end S3e6fbfce8b1836ee2cbd0d79be725363e28959e233447251b1891d7be6f4146f
namespace S10ad83580d8888a5bcba7d09754c4dfc5dd176df730441f53141e57e6bf8e4ac
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := (v5_0 &&& v6_0)
def v8_0 : Nat := (v5_0 ^^^ v6_0)
theorem j0 : covers 15 [v5_0,v6_0] [v7_0] = true := by decide +kernel
theorem j1 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j2 : derives 15 [v5_0,v6_0] [v7_0] = true := by decide +kernel
theorem j3 : derives 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j4 : build2 v5_0 v6_0 [v7_0] 0 = false := by decide +kernel
theorem j5 : build2 v5_0 v6_0 [v7_0] 1 = true := by decide +kernel
end S10ad83580d8888a5bcba7d09754c4dfc5dd176df730441f53141e57e6bf8e4ac
namespace S305be6fbcff0a42bbbe0a075eb282fb90a10716091e2c01f7b0b7faa4d022b1f
def v5_0 : Nat := 2
def v5_1 : Nat := 28
def v6_0 : Nat := 26
theorem j0 : (force 31 [v5_0,v5_1] 0 v6_0 == 1) = true := by decide +kernel
theorem j1 : (force 31 [v5_0,v5_1] 1 v6_0 == 2) = true := by decide +kernel
theorem j2 : covers 31 [v5_0,v5_1] [v6_0] = false := by decide +kernel
theorem j3 : covers 31 [v5_0,v5_1,v6_0] [v6_0] = true := by decide +kernel
end S305be6fbcff0a42bbbe0a075eb282fb90a10716091e2c01f7b0b7faa4d022b1f
