import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S8f777e37e257e3f39f985700c57e773a9075ff5dd5a09c87b0e93cc216e23c3f
def v3_0 : Nat := 0xff00
def v4_0 : Nat := 0xf0f0
def v5_0 : Nat := 0xcccc
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 0xffff
theorem j0 : covers 0xffff [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 0xffff [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 0xffff [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 0xffff [v4_0,v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 0xffff [v7_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 0xffff [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 0xffff [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 0xffff [v6_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 0xffff [v3_0,v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 0xffff [v7_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 0xffff [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 0xffff [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 0xffff [v6_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 0xffff [v3_0,v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 0xffff [v7_0] [v6_0] = false := by decide +kernel
theorem j16 : covers 0xffff [v3_0] [v6_0] = false := by decide +kernel
theorem j17 : covers 0xffff [v4_0] [v6_0] = false := by decide +kernel
theorem j18 : covers 0xffff [v5_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 0xffff [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
end S8f777e37e257e3f39f985700c57e773a9075ff5dd5a09c87b0e93cc216e23c3f
namespace S8faa042b3594649472c16677a16713c3b698f5de43bf1796130d0bd7318e726f
def v3_0 : Nat := 2
def v4_0 : Nat := 1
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
end S8faa042b3594649472c16677a16713c3b698f5de43bf1796130d0bd7318e726f
namespace S939ad2a1e88a9bcec3642ee686efe7b9a2522ea0cb1e809209fd6a5b6ffebe05
def v3_0 : Nat := 7
def v4_0 : Nat := 4
def v5_0 : Nat := 1
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v7_0
theorem j1 : (force 7 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 7 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 7 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 7 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end S939ad2a1e88a9bcec3642ee686efe7b9a2522ea0cb1e809209fd6a5b6ffebe05
namespace S9636381473df779fb38e3ce1d6bd12cb30d030318ded63c2a7e7bac6f94cde56
def v3_0 : Nat := 12
def v4_0 : Nat := 6
def v5_0 : Nat := 6
def v6_0 : Nat := 3
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := (v8_0 ^^^ v6_0)
theorem j4 : (force 15 [v7_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
def v20_0 : Nat := v5_0
theorem j10 : (force 15 [v7_0] 0 (v20_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j11 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
def v28_0 : Nat := v4_0
theorem j17 : (force 15 [v7_0] 0 (v28_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j18 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j21 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0] [v6_0] = true := by decide +kernel
def v35_0 : Nat := (v8_0 ^^^ v3_0)
theorem j23 : (force 15 [v7_0] 0 (v35_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 15 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S9636381473df779fb38e3ce1d6bd12cb30d030318ded63c2a7e7bac6f94cde56
namespace S9890f50bb77eaaf6d23f6aaf4fd1c10fde9a3d0a166d739d399d9d9a29fd1394
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 3
def v7_0 : Nat := 5
def v8_0 : Nat := (v3_0 ^^^ v3_0)
def v9_0 : Nat := 15
theorem j0 : covers 15 [v8_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := (v9_0 ^^^ v6_0)
theorem j4 : (force 15 [v8_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v18_0 : Nat := (v4_0 ^^^ v5_0)
theorem j7 : (force 15 [v8_0] 0 (v18_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j8 : covers 15 [v4_0,v7_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 15 [v5_0,v7_0] [v3_0] = true := by decide +kernel
def v22_0 : Nat := (v9_0 ^^^ (v5_0 ^^^ v7_0))
theorem j10 : (force 15 [v8_0] 0 (v22_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j11 : covers 15 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j12 : covers 15 [v8_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v7_0] [v4_0] = true := by decide +kernel
def v30_0 : Nat := (v9_0 ^^^ v7_0)
theorem j17 : (force 15 [v8_0] 0 (v30_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v33_0 : Nat := (v3_0 ^^^ v5_0)
theorem j19 : (force 15 [v8_0] 0 (v33_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j20 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 15 [v5_0,v6_0] [v4_0] = true := by decide +kernel
def v37_0 : Nat := (v9_0 ^^^ (v5_0 ^^^ v6_0))
theorem j22 : (force 15 [v8_0] 0 (v37_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j23 : covers 15 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 15 [v8_0] [v5_0] = false := by decide +kernel
theorem j25 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j27 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j28 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j29 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v46_0 : Nat := (v3_0 ^^^ v4_0)
theorem j30 : (force 15 [v8_0] 0 (v46_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j31 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 15 [v3_0,v7_0] [v5_0] = true := by decide +kernel
def v50_0 : Nat := (v9_0 ^^^ (v3_0 ^^^ v7_0))
theorem j33 : (force 15 [v8_0] 0 (v50_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j34 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v53_0 : Nat := (v9_0 ^^^ (v4_0 ^^^ v6_0))
theorem j35 : (force 15 [v8_0] 0 (v53_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j36 : covers 15 [v4_0,v7_0] [v5_0] = false := by decide +kernel
theorem j37 : covers 15 [v6_0,v7_0] [v5_0] = true := by decide +kernel
def v57_0 : Nat := (v6_0 ^^^ v7_0)
theorem j38 : (force 15 [v8_0] 0 (v57_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j39 : covers 15 [v3_0,v4_0,v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 15 [v3_0] [v6_0] = true := by decide +kernel
def v62_0 : Nat := (v9_0 ^^^ v3_0)
theorem j42 : (force 15 [v8_0] 0 (v62_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j43 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j44 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j45 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j46 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v68_0 : Nat := (v9_0 ^^^ (v4_0 ^^^ v5_0))
theorem j47 : (force 15 [v8_0] 0 (v68_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j48 : covers 15 [v4_0,v7_0] [v6_0] = false := by decide +kernel
theorem j49 : covers 15 [v5_0,v7_0] [v6_0] = true := by decide +kernel
def v72_0 : Nat := (v5_0 ^^^ v7_0)
theorem j50 : (force 15 [v8_0] 0 (v72_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j51 : covers 15 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j53 : covers 15 [v3_0] [v7_0] = false := by decide +kernel
theorem j54 : covers 15 [v4_0] [v7_0] = true := by decide +kernel
def v78_0 : Nat := (v9_0 ^^^ v4_0)
theorem j55 : (force 15 [v8_0] 0 (v78_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j56 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j57 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j58 : covers 15 [v3_0,v5_0] [v7_0] = true := by decide +kernel
def v83_0 : Nat := (v9_0 ^^^ (v3_0 ^^^ v5_0))
theorem j59 : (force 15 [v8_0] 0 (v83_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j60 : covers 15 [v3_0,v6_0] [v7_0] = false := by decide +kernel
theorem j61 : covers 15 [v5_0,v6_0] [v7_0] = true := by decide +kernel
def v87_0 : Nat := (v5_0 ^^^ v6_0)
theorem j62 : (force 15 [v8_0] 0 (v87_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j63 : covers 15 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end S9890f50bb77eaaf6d23f6aaf4fd1c10fde9a3d0a166d739d399d9d9a29fd1394
namespace S9f5f14cf1c411e56b45298c715f4960d9aa7254fda7234a3ccdda870c08f6cf6
def v3_0 : Nat := 11
def v4_0 : Nat := 13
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
end S9f5f14cf1c411e56b45298c715f4960d9aa7254fda7234a3ccdda870c08f6cf6
namespace Sa0ee2f8179229da1220995dad6719ba20709b2e447913a9d4e510e4c24e7121a
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := v5_0
theorem j3 : (force 15 [v7_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j4 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v6_0] [v4_0] = true := by decide +kernel
def v21_0 : Nat := v6_0
theorem j11 : (force 15 [v7_0] 0 (v21_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j12 : covers 15 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
def v27_0 : Nat := v3_0
theorem j16 : (force 15 [v7_0] 0 (v27_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j17 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j21 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 15 [v4_0] [v6_0] = true := by decide +kernel
def v36_0 : Nat := v4_0
theorem j24 : (force 15 [v7_0] 0 (v36_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j25 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 15 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sa0ee2f8179229da1220995dad6719ba20709b2e447913a9d4e510e4c24e7121a
namespace Sa2b24fac1f5dbb612f3a7d3b0569910f84e8d12e2e9d4a700c46f65baaea354e
def v3_0 : Nat := 3
def v4_0 : Nat := 1
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = false := by decide +kernel
end Sa2b24fac1f5dbb612f3a7d3b0569910f84e8d12e2e9d4a700c46f65baaea354e
namespace Sa83065d1222265041016e3f01ae7461c590aba76a55f3c37e18ecce704a8016e
def v3_0 : Nat := 0
def v4_0 : Nat := 1
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = false := by decide +kernel
end Sa83065d1222265041016e3f01ae7461c590aba76a55f3c37e18ecce704a8016e
namespace Sa89cc163625c1e3577443fb16a860ff5d380c276860f3818ee2f353a29c60b3e
def v3_0 : Nat := 3
def v4_0 : Nat := 3
def v5_0 : Nat := 0
def v6_0 : Nat := 1
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 3
theorem j0 : covers 3 [v7_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := v8_0
theorem j1 : (force 3 [v7_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 3 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
def v17_0 : Nat := v8_0
theorem j7 : (force 3 [v7_0] 0 (v17_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j8 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 3 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v7_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := v7_0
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
end Sa89cc163625c1e3577443fb16a860ff5d380c276860f3818ee2f353a29c60b3e
