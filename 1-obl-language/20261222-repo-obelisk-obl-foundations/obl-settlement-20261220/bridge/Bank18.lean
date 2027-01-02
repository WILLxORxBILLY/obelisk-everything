import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sd4c13ef6257cf2bcf3b2771d230c3a0de238516768e67ed789e4627285c7b453
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 0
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
theorem j10 : covers 7 [v6_0] [v5_0] = true := by decide +kernel
def v21_0 : Nat := v6_0
theorem j11 : (force 7 [v6_0] 0 (v21_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j12 : covers 7 [v3_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 7 [v4_0] [v5_0] = true := by decide +kernel
theorem j14 : covers 7 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end Sd4c13ef6257cf2bcf3b2771d230c3a0de238516768e67ed789e4627285c7b453
namespace Sd4dfa7b9528e9800713056dfed5e11bc254b15931661345168d69d2d8610565c
def v3_0 : Nat := 4
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end Sd4dfa7b9528e9800713056dfed5e11bc254b15931661345168d69d2d8610565c
namespace Sd638f87bba7d36341818261918c0f36a7051a53f326977544618cffd2ca435d0
def v3_0 : Nat := 0
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v6_0
theorem j4 : (force 3 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end Sd638f87bba7d36341818261918c0f36a7051a53f326977544618cffd2ca435d0
namespace Sd6a3650087b0feb63c4336f5585bfc867bd0a1b3ae4a0decae5e4dc7a6269bc3
def v3_0 : Nat := 3
def v4_0 : Nat := 3
def v5_0 : Nat := 3
def v6_0 : Nat := 3
def v7_0 : Nat := 1
def v8_0 : Nat := 1
def v9_0 : Nat := (v3_0 ^^^ v3_0)
def v10_0 : Nat := 3
theorem j0 : covers 3 [v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := v10_0
theorem j1 : (force 3 [v9_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 3 [v7_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v8_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 3 [v4_0,v5_0,v6_0,v7_0,v8_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 3 [v9_0] [v4_0] = true := by decide +kernel
def v21_0 : Nat := v10_0
theorem j9 : (force 3 [v9_0] 0 (v21_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 3 [v8_0] [v4_0] = true := by decide +kernel
theorem j15 : covers 3 [v3_0,v5_0,v6_0,v7_0,v8_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 3 [v9_0] [v5_0] = true := by decide +kernel
def v30_0 : Nat := v10_0
theorem j17 : (force 3 [v9_0] 0 (v30_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j18 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
theorem j21 : covers 3 [v7_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 3 [v8_0] [v5_0] = true := by decide +kernel
theorem j23 : covers 3 [v3_0,v4_0,v6_0,v7_0,v8_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 3 [v9_0] [v6_0] = true := by decide +kernel
def v39_0 : Nat := v10_0
theorem j25 : (force 3 [v9_0] 0 (v39_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j26 : covers 3 [v3_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 3 [v4_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
theorem j29 : covers 3 [v7_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 3 [v8_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 3 [v3_0,v4_0,v5_0,v7_0,v8_0] [v6_0] = true := by decide +kernel
theorem j32 : covers 3 [v9_0] [v7_0] = false := by decide +kernel
theorem j33 : covers 3 [v3_0] [v7_0] = false := by decide +kernel
theorem j34 : covers 3 [v4_0] [v7_0] = false := by decide +kernel
theorem j35 : covers 3 [v5_0] [v7_0] = false := by decide +kernel
theorem j36 : covers 3 [v6_0] [v7_0] = false := by decide +kernel
theorem j37 : covers 3 [v8_0] [v7_0] = true := by decide +kernel
def v53_0 : Nat := v8_0
theorem j38 : (force 3 [v9_0] 0 (v53_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j39 : covers 3 [v3_0,v4_0,v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j40 : covers 3 [v3_0,v4_0,v5_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j41 : covers 3 [v9_0] [v8_0] = false := by decide +kernel
theorem j42 : covers 3 [v3_0] [v8_0] = false := by decide +kernel
theorem j43 : covers 3 [v4_0] [v8_0] = false := by decide +kernel
theorem j44 : covers 3 [v5_0] [v8_0] = false := by decide +kernel
theorem j45 : covers 3 [v6_0] [v8_0] = false := by decide +kernel
theorem j46 : covers 3 [v7_0] [v8_0] = true := by decide +kernel
def v63_0 : Nat := v7_0
theorem j47 : (force 3 [v9_0] 0 (v63_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j48 : covers 3 [v3_0,v4_0,v5_0,v6_0] [v8_0] = false := by decide +kernel
theorem j49 : covers 3 [v3_0,v4_0,v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end Sd6a3650087b0feb63c4336f5585bfc867bd0a1b3ae4a0decae5e4dc7a6269bc3
namespace Sda582b6176f25005179a7c7bf0fd0f9b5f661d88e7087f10dd61d079631d989a
def v3_0 : Nat := 3
def v4_0 : Nat := 5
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
end Sda582b6176f25005179a7c7bf0fd0f9b5f661d88e7087f10dd61d079631d989a
namespace Sdb3017ad54b8dd113dc9cd147a3166f711e8c01da22573b20fa1e495b9394a73
def v3_0 : Nat := 1
def v4_0 : Nat := 5
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end Sdb3017ad54b8dd113dc9cd147a3166f711e8c01da22573b20fa1e495b9394a73
namespace Sdc66c07bdbfbf20cb807102ffbb79c977e82e60bad9c58828ab75c14577e7018
def v3_0 : Nat := 2
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sdc66c07bdbfbf20cb807102ffbb79c977e82e60bad9c58828ab75c14577e7018
namespace Sde5db1cd974e41384ebc41dd81aa05be21e0d642fb0060c5daa32d273bba10a7
def v3_0 : Nat := 14
def v4_0 : Nat := 13
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end Sde5db1cd974e41384ebc41dd81aa05be21e0d642fb0060c5daa32d273bba10a7
namespace Sdfb37121b2ce80159c8607053620ec4f8114cca92238ead0db710f68f008c7dd
def v3_0 : Nat := 240
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 255
theorem j0 : covers 255 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 255 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 255 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 255 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 255 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 255 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 255 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end Sdfb37121b2ce80159c8607053620ec4f8114cca92238ead0db710f68f008c7dd
namespace Sdfb98bd0bf4f3dbcb3556d6062e19d79c34417e1235b35417b4ccd0544305420
def v3_0 : Nat := 13
def v4_0 : Nat := 11
def v5_0 : Nat := 6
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
end Sdfb98bd0bf4f3dbcb3556d6062e19d79c34417e1235b35417b4ccd0544305420
