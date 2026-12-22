import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S80e1d8d1406f1344594a0f2ca1c0354df34b74eb08719ad78b3a1b961fef71b2
def v3_0 : Nat := 1
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := (v6_0 ^^^ v4_0)
theorem j2 : (force 3 [v5_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ v3_0)
theorem j5 : (force 3 [v5_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
end S80e1d8d1406f1344594a0f2ca1c0354df34b74eb08719ad78b3a1b961fef71b2
namespace S81397d3bce7bc58adfc40494e9009a79edf88b8802ea95708a431b96f660234d
def v3_0 : Nat := 2
def v4_0 : Nat := 0
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v5_0
theorem j3 : (force 3 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end S81397d3bce7bc58adfc40494e9009a79edf88b8802ea95708a431b96f660234d
namespace S838bb2f362f7a30b2b7f92537ed0a297782a06a688c6cc1c4c779114ed0b4022
def v3_0 : Nat := 3
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v6_0
theorem j4 : (force 3 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end S838bb2f362f7a30b2b7f92537ed0a297782a06a688c6cc1c4c779114ed0b4022
namespace S83f14a45d1080a1e6253cc4d2702f9a6ab281bbd19a57e40aa723c03a4f674a4
def v3_0 : Nat := 7
def v4_0 : Nat := 4
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 7 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end S83f14a45d1080a1e6253cc4d2702f9a6ab281bbd19a57e40aa723c03a4f674a4
namespace S84e8ff1a3230bef862723446aeb6f0615ff7c9dc3c5e30cde429b1df54a393b4
def v3_0 : Nat := 8
def v4_0 : Nat := 4
def v5_0 : Nat := 10
def v6_0 : Nat := 5
def v7_0 : Nat := 3
def v8_0 : Nat := 10
def v9_0 : Nat := (v3_0 ^^^ v3_0)
def v10_0 : Nat := 15
theorem j0 : covers 15 [v9_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v8_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v4_0,v7_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 15 [v5_0,v7_0] [v3_0] = true := by decide +kernel
def v19_0 : Nat := (v5_0 ^^^ (v5_0 &&& v7_0))
theorem j8 : (force 15 [v9_0] 0 (v19_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j9 : covers 15 [v6_0,v7_0] [v3_0] = true := by decide +kernel
def v22_0 : Nat := ((v10_0 ^^^ v6_0) ^^^ (v7_0 ^^^ (v6_0 &&& v7_0)))
theorem j10 : (force 15 [v9_0] 0 (v22_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j11 : covers 15 [v7_0,v8_0] [v3_0] = true := by decide +kernel
def v25_0 : Nat := (v8_0 ^^^ (v7_0 &&& v8_0))
theorem j12 : (force 15 [v9_0] 0 (v25_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j13 : covers 15 [v4_0,v5_0,v6_0,v8_0] [v3_0] = false := by decide +kernel
theorem j14 : covers 15 [v4_0,v5_0,v6_0,v7_0,v8_0] [v3_0] = true := by decide +kernel
theorem j15 : covers 15 [v9_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j18 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 15 [v8_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 15 [v3_0,v7_0] [v4_0] = true := by decide +kernel
theorem j22 : covers 15 [v5_0,v7_0] [v4_0] = true := by decide +kernel
def v37_0 : Nat := ((v10_0 ^^^ v5_0) ^^^ (v7_0 ^^^ (v5_0 &&& v7_0)))
theorem j23 : (force 15 [v9_0] 0 (v37_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v6_0,v7_0] [v4_0] = true := by decide +kernel
def v40_0 : Nat := (v6_0 ^^^ (v6_0 &&& v7_0))
theorem j25 : (force 15 [v9_0] 0 (v40_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j26 : covers 15 [v7_0,v8_0] [v4_0] = true := by decide +kernel
def v43_0 : Nat := ((v10_0 ^^^ v7_0) ^^^ (v8_0 ^^^ (v7_0 &&& v8_0)))
theorem j27 : (force 15 [v9_0] 0 (v43_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j28 : covers 15 [v3_0,v5_0,v6_0,v8_0] [v4_0] = false := by decide +kernel
theorem j29 : covers 15 [v3_0,v5_0,v6_0,v7_0,v8_0] [v4_0] = true := by decide +kernel
theorem j30 : covers 15 [v9_0] [v5_0] = false := by decide +kernel
theorem j31 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 15 [v6_0] [v5_0] = true := by decide +kernel
def v51_0 : Nat := (v10_0 ^^^ v6_0)
theorem j34 : (force 15 [v9_0] 0 (v51_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j36 : covers 15 [v8_0] [v5_0] = true := by decide +kernel
def v55_0 : Nat := v8_0
theorem j37 : (force 15 [v9_0] 0 (v55_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j38 : covers 15 [v3_0,v4_0,v7_0] [v5_0] = false := by decide +kernel
theorem j39 : covers 15 [v3_0,v4_0,v6_0,v7_0,v8_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v9_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j42 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j43 : covers 15 [v5_0] [v6_0] = true := by decide +kernel
def v63_0 : Nat := (v10_0 ^^^ v5_0)
theorem j44 : (force 15 [v9_0] 0 (v63_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j45 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j46 : covers 15 [v8_0] [v6_0] = true := by decide +kernel
def v67_0 : Nat := (v10_0 ^^^ v8_0)
theorem j47 : (force 15 [v9_0] 0 (v67_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j48 : covers 15 [v3_0,v4_0,v7_0] [v6_0] = false := by decide +kernel
theorem j49 : covers 15 [v3_0,v4_0,v5_0,v7_0,v8_0] [v6_0] = true := by decide +kernel
theorem j50 : covers 15 [v9_0] [v7_0] = false := by decide +kernel
theorem j51 : covers 15 [v3_0] [v7_0] = false := by decide +kernel
theorem j52 : covers 15 [v4_0] [v7_0] = false := by decide +kernel
theorem j53 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j54 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j55 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j56 : covers 15 [v3_0,v4_0] [v7_0] = true := by decide +kernel
theorem j57 : covers 15 [v3_0,v5_0,v6_0,v8_0] [v7_0] = false := by decide +kernel
theorem j58 : covers 15 [v4_0,v5_0,v6_0,v8_0] [v7_0] = false := by decide +kernel
theorem j59 : covers 15 [v3_0,v4_0,v5_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j60 : covers 15 [v9_0] [v8_0] = false := by decide +kernel
theorem j61 : covers 15 [v3_0] [v8_0] = false := by decide +kernel
theorem j62 : covers 15 [v4_0] [v8_0] = false := by decide +kernel
theorem j63 : covers 15 [v5_0] [v8_0] = true := by decide +kernel
def v85_0 : Nat := v5_0
theorem j64 : (force 15 [v9_0] 0 (v85_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j65 : covers 15 [v6_0] [v8_0] = true := by decide +kernel
def v88_0 : Nat := (v10_0 ^^^ v6_0)
theorem j66 : (force 15 [v9_0] 0 (v88_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j67 : covers 15 [v7_0] [v8_0] = false := by decide +kernel
theorem j68 : covers 15 [v3_0,v4_0,v7_0] [v8_0] = false := by decide +kernel
theorem j69 : covers 15 [v3_0,v4_0,v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end S84e8ff1a3230bef862723446aeb6f0615ff7c9dc3c5e30cde429b1df54a393b4
namespace S87e9ee3b991b0c7bd6fedfa5295cf7a3a1fb3a647ba4b7b60f5b42ee544828fb
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 9
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := (v7_0 ^^^ (v4_0 ^^^ v5_0))
theorem j4 : (force 15 [v6_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := (v7_0 ^^^ (v3_0 ^^^ v5_0))
theorem j9 : (force 15 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := (v7_0 ^^^ (v3_0 ^^^ v4_0))
theorem j14 : (force 15 [v6_0] 0 (v24_0 ^^^ v5_0) == 1) = true := by decide +kernel
end S87e9ee3b991b0c7bd6fedfa5295cf7a3a1fb3a647ba4b7b60f5b42ee544828fb
namespace S891c174fdcb904e2b66a5c5336a4d97feb2e0edfb94fd59b7215b316a06ccf90
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 3
def v6_0 : Nat := 2
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 3
theorem j0 : covers 3 [v7_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := v7_0
theorem j1 : (force 3 [v7_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 3 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
def v17_0 : Nat := v7_0
theorem j7 : (force 3 [v7_0] 0 (v17_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j8 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 3 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v7_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := v8_0
theorem j13 : (force 3 [v7_0] 0 (v24_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j14 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
theorem j16 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 3 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j18 : covers 3 [v7_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 3 [v3_0] [v6_0] = false := by decide +kernel
theorem j20 : covers 3 [v4_0] [v6_0] = false := by decide +kernel
theorem j21 : covers 3 [v5_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 3 [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
end S891c174fdcb904e2b66a5c5336a4d97feb2e0edfb94fd59b7215b316a06ccf90
namespace S895cd3c347fbf6f1d1d02891e4546b76e027528ab1f5a1a513dfcc07a391dc01
def v3_0 : Nat := 13
def v4_0 : Nat := 5
def v5_0 : Nat := 8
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
end S895cd3c347fbf6f1d1d02891e4546b76e027528ab1f5a1a513dfcc07a391dc01
namespace S8b727582a589b492f6fbb4e646804e13ea5d807e4ec80fed00beccb94f6c33e0
def v3_0 : Nat := 6
def v4_0 : Nat := 5
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end S8b727582a589b492f6fbb4e646804e13ea5d807e4ec80fed00beccb94f6c33e0
namespace S8e4771174a980cd3be183fdd4f8819834dbbe3daf6745edd0f0239fec4effa1e
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 15
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v6_0] [v5_0] = true := by decide +kernel
def v17_0 : Nat := v7_0
theorem j9 : (force 15 [v6_0] 0 (v17_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j10 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
theorem j12 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S8e4771174a980cd3be183fdd4f8819834dbbe3daf6745edd0f0239fec4effa1e
