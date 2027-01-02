import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S3b57ce1b6f19b50629e5009f16f4e7afc4b895a6d2d79f9e025cb2c89649d043
def v3_0 : Nat := 26
def v4_0 : Nat := 28
def v5_0 : Nat := 30
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 127
theorem j0 : covers 127 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 127 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 127 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 127 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 127 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 127 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 127 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 127 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 127 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 127 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v20_0 : Nat := (v3_0 ^^^ (v4_0 ^^^ (v3_0 &&& v4_0)))
theorem j12 : (force 127 [v6_0] 0 (v20_0 ^^^ v5_0) == 1) = true := by decide +kernel
end S3b57ce1b6f19b50629e5009f16f4e7afc4b895a6d2d79f9e025cb2c89649d043
namespace S3dd393c74f839450322d8be654ab9cc3aaf034a562bf7e7c37ed0f4221ac3d1f
def v3_0 : Nat := 63
def v4_0 : Nat := 7
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 63
theorem j0 : covers 63 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 63 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 63 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 63 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
end S3dd393c74f839450322d8be654ab9cc3aaf034a562bf7e7c37ed0f4221ac3d1f
namespace S430642d1f06d2f878976bc15c857759acb709a9ae4dedeff489dbd854b4eb7c2
def v3_0 : Nat := 0
def v4_0 : Nat := 16
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 31 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S430642d1f06d2f878976bc15c857759acb709a9ae4dedeff489dbd854b4eb7c2
namespace S4784e5da60b1f9edcd5131c546683c02733530558a41ad6d71c3f37e6401dba5
def v3_0 : Nat := 11
def v4_0 : Nat := 7
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S4784e5da60b1f9edcd5131c546683c02733530558a41ad6d71c3f37e6401dba5
namespace S489df56bc98b76369e89ad78fc72f6ccd52a9320f6bc87310d307e38a52d8602
def v3_0 : Nat := 2
def v4_0 : Nat := 1
def v5_0 : Nat := 3
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 7 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 7 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 7 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S489df56bc98b76369e89ad78fc72f6ccd52a9320f6bc87310d307e38a52d8602
namespace S48c52e293b40e2a179309fa04ccda567497b32355d39c45b2c3ceb2081d39f24
def v3_0 : Nat := 255
def v4_0 : Nat := 127
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 255
theorem j0 : covers 255 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 255 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
end S48c52e293b40e2a179309fa04ccda567497b32355d39c45b2c3ceb2081d39f24
namespace S4a9934f1bf92c634af13955f02e6898f8c1ff9f1aa92f0c53b2c369a4eee0c55
def v3_0 : Nat := 9
def v4_0 : Nat := 10
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S4a9934f1bf92c634af13955f02e6898f8c1ff9f1aa92f0c53b2c369a4eee0c55
namespace S4bae9c78374b8b049af6c52ae157ba99975c49b261955800f2e0f146c8ecb66b
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 8
def v6_0 : Nat := 4
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v27_0 : Nat := (v3_0 &&& v4_0)
theorem j18 : (force 15 [v7_0] 0 (v27_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v6_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j24 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v37_0 : Nat := (v3_0 ^^^ (v3_0 &&& v4_0))
theorem j27 : (force 15 [v7_0] 0 (v37_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j28 : covers 15 [v3_0,v5_0] [v6_0] = true := by decide +kernel
theorem j29 : covers 15 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S4bae9c78374b8b049af6c52ae157ba99975c49b261955800f2e0f146c8ecb66b
namespace S4c2b4da01fdddc535e7010f160aef6abf9acd3315b1bb1c7933cec223555e045
def v3_0 : Nat := 0
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 6
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := v7_0
theorem j1 : (force 15 [v7_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v5_0,v6_0] [v4_0] = true := by decide +kernel
def v23_0 : Nat := (v5_0 ^^^ v6_0)
theorem j13 : (force 15 [v7_0] 0 (v23_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j14 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j15 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0,v4_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v33_0 : Nat := (v4_0 ^^^ v6_0)
theorem j22 : (force 15 [v7_0] 0 (v33_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j23 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 15 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 15 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v43_0 : Nat := (v4_0 ^^^ v5_0)
theorem j31 : (force 15 [v7_0] 0 (v43_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j32 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S4c2b4da01fdddc535e7010f160aef6abf9acd3315b1bb1c7933cec223555e045
namespace S5621c672b27af444a6d1e014e69001037c83b295229ec9eacd09b3cacb4d7091
def v3_0 : Nat := 6
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end S5621c672b27af444a6d1e014e69001037c83b295229ec9eacd09b3cacb4d7091
