import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Se1a76b131111a58eea652b6b8558e9b398652bb194cfdb3aeb35beeb443e1dcb
def v3_0 : Nat := 10
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Se1a76b131111a58eea652b6b8558e9b398652bb194cfdb3aeb35beeb443e1dcb
namespace Se280ebe22d556bac4969a1e0607abef3281301aa6eab961a45d36a0ef62ff403
def v3_0 : Nat := 170
def v4_0 : Nat := 106
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 255
theorem j0 : covers 255 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
end Se280ebe22d556bac4969a1e0607abef3281301aa6eab961a45d36a0ef62ff403
namespace Se3e51fe983fddbb6fbe58f2b2a40e00c5b481b15270a426ad7f42cc4ca54cc3b
def v3_0 : Nat := 12
def v4_0 : Nat := 8
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Se3e51fe983fddbb6fbe58f2b2a40e00c5b481b15270a426ad7f42cc4ca54cc3b
namespace Se70ed4a0d89535aad17373e284e5f0241836675498ab048bf95ff0785eb5d594
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := (v4_0 ^^^ v5_0)
theorem j4 : (force 15 [v6_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := (v3_0 ^^^ v5_0)
theorem j9 : (force 15 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := (v3_0 ^^^ v4_0)
theorem j14 : (force 15 [v6_0] 0 (v24_0 ^^^ v5_0) == 1) = true := by decide +kernel
end Se70ed4a0d89535aad17373e284e5f0241836675498ab048bf95ff0785eb5d594
namespace Se7c817109f0030b927f4c8a7c5fe65fc2a80cd442daaf7a00a27764578a6c89c
def v3_0 : Nat := 2
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 3 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end Se7c817109f0030b927f4c8a7c5fe65fc2a80cd442daaf7a00a27764578a6c89c
namespace Se8546ca608171718a696c8b76a0d20ca8d34582828d717ab7eb48d658b70937b
def v3_0 : Nat := 6
def v4_0 : Nat := 5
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
end Se8546ca608171718a696c8b76a0d20ca8d34582828d717ab7eb48d658b70937b
namespace Se87e186310801a6339de3ee1856b0cbfffabed020fb5292379817ffef23f0dc8
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 14
def v7_0 : Nat := 8
def v8_0 : Nat := (v3_0 ^^^ v3_0)
def v9_0 : Nat := 15
theorem j0 : covers 15 [v8_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := (v4_0 ^^^ v5_0)
theorem j6 : (force 15 [v8_0] 0 (v16_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j7 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 15 [v4_0,v7_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 15 [v4_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j10 : covers 15 [v5_0,v6_0,v7_0] [v3_0] = false := by decide +kernel
theorem j11 : covers 15 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j12 : covers 15 [v8_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v29_0 : Nat := (v3_0 ^^^ v5_0)
theorem j18 : (force 15 [v8_0] 0 (v29_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v7_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 15 [v3_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j22 : covers 15 [v5_0,v6_0,v7_0] [v4_0] = false := by decide +kernel
theorem j23 : covers 15 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 15 [v8_0] [v5_0] = false := by decide +kernel
theorem j25 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j27 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j28 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j29 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v42_0 : Nat := (v3_0 ^^^ v4_0)
theorem j30 : (force 15 [v8_0] 0 (v42_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j31 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 15 [v3_0,v7_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j34 : covers 15 [v4_0,v7_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 15 [v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 15 [v3_0,v4_0,v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j37 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j38 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j39 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j40 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j42 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v56_0 : Nat := (v3_0 ^^^ (v4_0 ^^^ (v3_0 &&& v4_0)))
theorem j43 : (force 15 [v8_0] 0 (v56_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j44 : covers 15 [v3_0,v5_0] [v6_0] = true := by decide +kernel
def v59_0 : Nat := (v3_0 ^^^ (v5_0 ^^^ (v3_0 &&& v5_0)))
theorem j45 : (force 15 [v8_0] 0 (v59_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j46 : covers 15 [v3_0,v7_0] [v6_0] = false := by decide +kernel
theorem j47 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v63_0 : Nat := (v4_0 ^^^ (v5_0 ^^^ (v4_0 &&& v5_0)))
theorem j48 : (force 15 [v8_0] 0 (v63_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j49 : covers 15 [v4_0,v7_0] [v6_0] = false := by decide +kernel
theorem j50 : covers 15 [v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j51 : covers 15 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j53 : covers 15 [v3_0] [v7_0] = false := by decide +kernel
theorem j54 : covers 15 [v4_0] [v7_0] = false := by decide +kernel
theorem j55 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j56 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j57 : covers 15 [v3_0,v4_0] [v7_0] = true := by decide +kernel
def v74_0 : Nat := (v3_0 &&& v4_0)
theorem j58 : (force 15 [v8_0] 0 (v74_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j59 : covers 15 [v3_0,v5_0] [v7_0] = true := by decide +kernel
def v77_0 : Nat := (v3_0 ^^^ (v3_0 &&& v5_0))
theorem j60 : (force 15 [v8_0] 0 (v77_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j61 : covers 15 [v3_0,v6_0] [v7_0] = false := by decide +kernel
theorem j62 : covers 15 [v4_0,v5_0] [v7_0] = true := by decide +kernel
def v81_0 : Nat := (v4_0 ^^^ (v4_0 &&& v5_0))
theorem j63 : (force 15 [v8_0] 0 (v81_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j64 : covers 15 [v4_0,v6_0] [v7_0] = false := by decide +kernel
theorem j65 : covers 15 [v5_0,v6_0] [v7_0] = true := by decide +kernel
theorem j66 : covers 15 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end Se87e186310801a6339de3ee1856b0cbfffabed020fb5292379817ffef23f0dc8
namespace Se976cc164f0faf65dbe32b36bff8805bc270db7b6a40276789e2d2f75aca7121
def v3_0 : Nat := 14
def v4_0 : Nat := 14
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v4_0
theorem j2 : (force 15 [v5_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := v3_0
theorem j5 : (force 15 [v5_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
end Se976cc164f0faf65dbe32b36bff8805bc270db7b6a40276789e2d2f75aca7121
namespace Sec57a0e4a8f54c5f49e841144d8a145d3f21a41de95ccf78a872e54833b8a0bb
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 14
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
theorem j8 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v20_0 : Nat := (v3_0 ^^^ (v4_0 ^^^ (v3_0 &&& v4_0)))
theorem j12 : (force 15 [v6_0] 0 (v20_0 ^^^ v5_0) == 1) = true := by decide +kernel
end Sec57a0e4a8f54c5f49e841144d8a145d3f21a41de95ccf78a872e54833b8a0bb
namespace Secbb47d3604b8925c9388eaa782013107c7ac4735738437dfcae5ff30c4b0375
def v3_0 : Nat := 14
def v4_0 : Nat := 8
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Secbb47d3604b8925c9388eaa782013107c7ac4735738437dfcae5ff30c4b0375
