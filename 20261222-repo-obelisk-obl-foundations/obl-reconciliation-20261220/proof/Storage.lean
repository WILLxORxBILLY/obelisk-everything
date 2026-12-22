import Kernel
open OblStudy
set_option maxRecDepth 8000
namespace S654ea22ec5ac40f5bb2b4b6b2fa9af4a6b6cafd0fe76101917bbd26dd92d80cd
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 10
def v11_0 : Nat := 12
theorem j0 : covers 15 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 15 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 12
def v15_0 : Nat := 10
theorem j2 : covers 15 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 15 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 10
def v19_0 : Nat := 6
theorem j4 : covers 15 [v18_0,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 15 [v18_0,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := 12
def v23_0 : Nat := 6
theorem j6 : covers 15 [v22_0,v9_0] [v23_0] = true := by decide +kernel
theorem j7 : covers 15 [v22_0,v23_0] [v9_0] = true := by decide +kernel
def v26_0 : Nat := (v8_0 ^^^ 6)
theorem j8 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v9_0 ^^^ 6)
theorem j9 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
end S654ea22ec5ac40f5bb2b4b6b2fa9af4a6b6cafd0fe76101917bbd26dd92d80cd
namespace S718cc5e093cc1d9152e0098e01b17bf86c729dc47619626e9caa7386145050e8
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := 160
def v6_0 : Nat := 204
def v7_0 : Nat := 8
def v8_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v13_0 ^^^ (v11_0 &&& (v13_0 ^^^ v3_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := v11_0
def v17_0 : Nat := 204
def v17_1 : Nat := 240
def v18_0 : Nat := 160
theorem j0 : covers 255 [v17_0,v17_1,v15_0] [v18_0] = true := by decide +kernel
theorem j1 : covers 255 [v17_0,v17_1,v18_0] [v15_0] = true := by decide +kernel
def v21_0 : Nat := 204
def v21_1 : Nat := 240
def v22_0 : Nat := 72
theorem j2 : covers 255 [v21_0,v21_1,v16_0] [v22_0] = true := by decide +kernel
theorem j3 : covers 255 [v21_0,v21_1,v22_0] [v16_0] = true := by decide +kernel
def v25_0 : Nat := 160
def v26_0 : Nat := 72
theorem j4 : covers 255 [v25_0,v16_0] [v26_0] = true := by decide +kernel
theorem j5 : covers 255 [v25_0,v26_0] [v16_0] = true := by decide +kernel
def v29_0 : Nat := (v11_0 ^^^ 72)
theorem j6 : (force 255 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v13_0 ^^^ 160)
theorem j7 : (force 255 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v15_0 ^^^ 160)
theorem j8 : (force 255 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v16_0 ^^^ 72)
theorem j9 : (force 255 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
end S718cc5e093cc1d9152e0098e01b17bf86c729dc47619626e9caa7386145050e8
namespace Se032db453b57fbffbacc7970342124fa7424b530ad9b17fced8c277b12ef9b38
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 4
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 0
def v16_0 : Nat := 6
theorem j0 : covers 15 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 15 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 6
def v20_0 : Nat := 2
theorem j2 : covers 15 [v19_0,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 15 [v19_0,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := (v8_0 ^^^ 2)
theorem j4 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v10_0 ^^^ 4)
theorem j5 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v12_0 ^^^ 6)
theorem j6 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v14_0 ^^^ 4)
theorem j7 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
end Se032db453b57fbffbacc7970342124fa7424b530ad9b17fced8c277b12ef9b38
namespace S1cffbd05e84e277dbaf764b251da28b85e49b6c27018ab5bcd5957db4286b412
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 16
def v6_0 : Nat := v4_0
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := v6_0
def v12_0 : Nat := 0
def v13_0 : Nat := 16
theorem j0 : covers 31 [v12_0,v10_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 31 [v12_0,v13_0] [v10_0] = true := by decide +kernel
def v16_0 : Nat := 0
def v17_0 : Nat := 8
theorem j2 : covers 31 [v16_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 31 [v16_0,v17_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := (v6_0 ^^^ 8)
theorem j4 : (force 31 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 16)
theorem j5 : (force 31 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v10_0 ^^^ 16)
theorem j6 : (force 31 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 8)
theorem j7 : (force 31 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
end S1cffbd05e84e277dbaf764b251da28b85e49b6c27018ab5bcd5957db4286b412
namespace S1dfc9087db599503df11825309c38d225670401f49b216404aac13ab027f1639
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 96
def v5_0 : Nat := 124
def v6_0 : Nat := 112
def v7_0 : Nat := 42
def v8_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := (v5_0 ^^^ (v6_0 &&& (v5_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v11_0
def v13_0 : Nat := 106
def v13_1 : Nat := 12
def v13_2 : Nat := 112
def v14_0 : Nat := 42
theorem j0 : covers 127 [v13_0,v13_1,v13_2,v12_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 127 [v13_0,v13_1,v13_2,v14_0] [v12_0] = true := by decide +kernel
def v17_0 : Nat := 106
def v17_1 : Nat := 12
def v17_2 : Nat := 112
def v18_0 : Nat := 76
theorem j2 : covers 127 [v17_0,v17_1,v17_2,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 127 [v17_0,v17_1,v17_2,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := 42
def v22_0 : Nat := 76
theorem j4 : covers 127 [v21_0,v12_0] [v22_0] = true := by decide +kernel
theorem j5 : covers 127 [v21_0,v22_0] [v12_0] = true := by decide +kernel
def v25_0 : Nat := (v11_0 ^^^ 76)
theorem j6 : (force 127 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v12_0 ^^^ 76)
theorem j7 : (force 127 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
end S1dfc9087db599503df11825309c38d225670401f49b216404aac13ab027f1639
namespace Sae2ed40a4a182eb3d6b04b88ce4c1191914788dacbf01a1c3d95dfda57427fa3
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 16
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 26
def v7_1 : Nat := 28
def v7_2 : Nat := 32
def v8_0 : Nat := 12
theorem j0 : covers 63 [v7_0,v7_1,v7_2,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 63 [v7_0,v7_1,v7_2,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := 26
def v11_1 : Nat := 28
def v11_2 : Nat := 32
def v12_0 : Nat := 8
theorem j2 : covers 63 [v11_0,v11_1,v11_2,v6_0] [v12_0] = true := by decide +kernel
theorem j3 : covers 63 [v11_0,v11_1,v11_2,v12_0] [v6_0] = true := by decide +kernel
def v15_0 : Nat := (v5_0 ^^^ 16)
theorem j4 : (force 63 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v6_0 ^^^ 16)
theorem j5 : (force 63 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
end Sae2ed40a4a182eb3d6b04b88ce4c1191914788dacbf01a1c3d95dfda57427fa3
namespace Se6019e8db7565e905490c79c9dfb11d2cdacb1c8bb1e76f14bd83de665c1e0e6
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xa18
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 0xcf9c
def v7_1 : Nat := 0xf60
def v7_2 : Nat := 0xf000
def v8_0 : Nat := 0x3ae4
def v8_1 : Nat := 0xc078
def v8_2 : Nat := 0x500
theorem j0 : covers 0xffff [v7_0,v7_1,v7_2,v6_0] [v8_0,v8_1,v8_2] = true := by decide +kernel
theorem j1 : covers 0xffff [v7_0,v7_1,v7_2,v8_0,v8_1,v8_2] [v6_0] = true := by decide +kernel
def v11_0 : Nat := (v5_0 ^^^ 0xa18)
theorem j2 : (force 0xffff [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ 0xa18)
theorem j3 : (force 0xffff [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end Se6019e8db7565e905490c79c9dfb11d2cdacb1c8bb1e76f14bd83de665c1e0e6
namespace Sa583bc736e577a34f5921c4b252ea10a6bdda530c24f3279eeb974b731a116b7
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 12
def v10_0 : Nat := 8
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 10
def v14_0 : Nat := 8
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := (v7_0 ^^^ 8)
theorem j4 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v8_0 ^^^ 8)
theorem j5 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
end Sa583bc736e577a34f5921c4b252ea10a6bdda530c24f3279eeb974b731a116b7
namespace S966b967e7c26f512f19444b4d8fe3c5740065827387ebb7532856bed8243025a
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0x33cc
def v5_0 : Nat := 0x5a5a
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 0x5a5a
def v10_0 : Nat := 0x7bde
theorem j0 : covers 0xffff [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 0x33cc
def v14_0 : Nat := 0x7bde
theorem j2 : covers 0xffff [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := 0xf0f0
def v17_1 : Nat := 0xff00
def v18_0 : Nat := 0x7bde
theorem j4 : covers 0xffff [v17_0,v17_1,v8_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v17_0,v17_1,v18_0] [v8_0] = true := by decide +kernel
def v21_0 : Nat := 0xaaaa
def v21_1 : Nat := 0xcccc
def v22_0 : Nat := 0x7bde
theorem j6 : covers 0xffff [v21_0,v21_1,v8_0] [v22_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v21_0,v21_1,v22_0] [v8_0] = true := by decide +kernel
def v25_0 : Nat := (v7_0 ^^^ 0x7bde)
theorem j8 : (force 0xffff [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v8_0 ^^^ 0x7bde)
theorem j9 : (force 0xffff [v2_0] 1 v27_0 == 1) = true := by decide +kernel
end S966b967e7c26f512f19444b4d8fe3c5740065827387ebb7532856bed8243025a
namespace S3b51e82306239c6974cd7323e47927be3870192bdd43fd64bf0acb82f47bfba9
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 122
def v5_0 : Nat := 124
def v6_0 : Nat := 16
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v13_0 ^^^ (v10_0 &&& (v13_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v13_0 ^^^ (v10_0 &&& (v13_0 ^^^ v3_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := 122
def v18_1 : Nat := 4
def v19_0 : Nat := 122
def v19_1 : Nat := 124
theorem j0 : covers 255 [v18_0,v18_1,v15_0] [v19_0,v19_1] = true := by decide +kernel
theorem j1 : covers 255 [v18_0,v18_1,v19_0,v19_1] [v15_0] = true := by decide +kernel
def v22_0 : Nat := 122
def v22_1 : Nat := 124
def v23_0 : Nat := 110
theorem j2 : covers 255 [v22_0,v22_1,v17_0] [v23_0] = true := by decide +kernel
theorem j3 : covers 255 [v22_0,v22_1,v23_0] [v17_0] = true := by decide +kernel
def v26_0 : Nat := (v10_0 ^^^ 104)
theorem j4 : (force 255 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v13_0 ^^^ 16)
theorem j5 : (force 255 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v15_0 ^^^ 120)
theorem j6 : (force 255 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v17_0 ^^^ 16)
theorem j7 : (force 255 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
end S3b51e82306239c6974cd7323e47927be3870192bdd43fd64bf0acb82f47bfba9
namespace S011ce4bf89313adec6ebd5b365feab94331e23487908ac9039202bdbdffb1f17
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 4
def v7_1 : Nat := 8
def v8_0 : Nat := 14
theorem j0 : covers 15 [v7_0,v7_1,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 15 [v7_0,v7_1,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := (v5_0 ^^^ 2)
theorem j2 : (force 15 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ 2)
theorem j3 : (force 15 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end S011ce4bf89313adec6ebd5b365feab94331e23487908ac9039202bdbdffb1f17
namespace Se18db247b4613e50219e6151b13db6327079f71261f19b9f41cbade2a5c031cd
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := v4_0
def v7_0 : Nat := v5_0
def v8_0 : Nat := v6_0
def v9_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := 0
def v13_0 : Nat := 10
theorem j0 : covers 15 [v12_0,v8_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 15 [v12_0,v13_0] [v8_0] = true := by decide +kernel
def v16_0 : Nat := 10
def v17_0 : Nat := 6
theorem j2 : covers 15 [v16_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 15 [v16_0,v17_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := 12
def v21_0 : Nat := 6
theorem j4 : covers 15 [v20_0,v11_0] [v21_0] = true := by decide +kernel
theorem j5 : covers 15 [v20_0,v21_0] [v11_0] = true := by decide +kernel
def v24_0 : Nat := (v6_0 ^^^ 10)
theorem j6 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v7_0 ^^^ 12)
theorem j7 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v8_0 ^^^ 10)
theorem j8 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v11_0 ^^^ 6)
theorem j9 : (force 15 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
end Se18db247b4613e50219e6151b13db6327079f71261f19b9f41cbade2a5c031cd
namespace S7a840bc4ea10a3c9f738b865d30a65363b2f4035565c45a52d00a8340e56ad59
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 0
def v11_0 : Nat := 6
theorem j0 : covers 15 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 15 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 12
def v15_0 : Nat := 6
theorem j2 : covers 15 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 15 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 10
def v19_0 : Nat := 6
theorem j4 : covers 15 [v18_0,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 15 [v18_0,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 6)
theorem j6 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 6)
theorem j7 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
end S7a840bc4ea10a3c9f738b865d30a65363b2f4035565c45a52d00a8340e56ad59
namespace S70989c6e2e3e7bd71ef99ea83930781ce16115b6614e318b92c237fe05cb03e4
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 2
def v7_1 : Nat := 4
def v8_0 : Nat := 14
theorem j0 : covers 15 [v7_0,v7_1,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 15 [v7_0,v7_1,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := 2
def v11_1 : Nat := 4
def v12_0 : Nat := 12
theorem j2 : covers 15 [v11_0,v11_1,v6_0] [v12_0] = true := by decide +kernel
theorem j3 : covers 15 [v11_0,v11_1,v12_0] [v6_0] = true := by decide +kernel
def v15_0 : Nat := (v5_0 ^^^ 8)
theorem j4 : (force 15 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v6_0 ^^^ 8)
theorem j5 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
end S70989c6e2e3e7bd71ef99ea83930781ce16115b6614e318b92c237fe05cb03e4
namespace S364a26a52c2e6ec12b204c4c05b8f656986681894de295234c8950506a1b4ea1
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 8
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 12
def v10_0 : Nat := 14
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 10
def v14_0 : Nat := 14
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := 6
def v18_0 : Nat := 14
theorem j4 : covers 15 [v17_0,v8_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 15 [v17_0,v18_0] [v8_0] = true := by decide +kernel
def v21_0 : Nat := 8
def v22_0 : Nat := 14
theorem j6 : covers 15 [v21_0,v8_0] [v22_0] = true := by decide +kernel
theorem j7 : covers 15 [v21_0,v22_0] [v8_0] = true := by decide +kernel
def v25_0 : Nat := (v7_0 ^^^ 14)
theorem j8 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v8_0 ^^^ 14)
theorem j9 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
end S364a26a52c2e6ec12b204c4c05b8f656986681894de295234c8950506a1b4ea1
namespace S55a0bd4b5ce728457df946e49ec67bf753c0350fc4a44e72622c887dd60d499b
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 32
def v6_0 : Nat := v4_0
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v6_0
def v10_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := 0
def v13_0 : Nat := 2
theorem j0 : covers 127 [v12_0,v9_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 127 [v12_0,v13_0] [v9_0] = true := by decide +kernel
def v16_0 : Nat := 2
def v17_0 : Nat := 32
theorem j2 : covers 127 [v16_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 127 [v16_0,v17_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := (v6_0 ^^^ 2)
theorem j4 : (force 127 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 32)
theorem j5 : (force 127 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 2)
theorem j6 : (force 127 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 32)
theorem j7 : (force 127 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
end S55a0bd4b5ce728457df946e49ec67bf753c0350fc4a44e72622c887dd60d499b
namespace S803d4b23d25535ab080b6a4d67bf367821eefd2ff52cc34d794084d76a401891
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 2
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 2
def v9_1 : Nat := 12
def v10_0 : Nat := 10
theorem j0 : covers 15 [v9_0,v9_1,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v9_1,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 4
def v13_1 : Nat := 8
def v14_0 : Nat := 10
theorem j2 : covers 15 [v13_0,v13_1,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v13_1,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := (v7_0 ^^^ 10)
theorem j4 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v8_0 ^^^ 10)
theorem j5 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
end S803d4b23d25535ab080b6a4d67bf367821eefd2ff52cc34d794084d76a401891
namespace S867553c3e868860dc3c67417b5706e52f0402ce910d1f39f1cbab4556af419ff
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 0
def v10_0 : Nat := 2
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 12
def v14_0 : Nat := 2
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := 10
def v18_0 : Nat := 2
theorem j4 : covers 15 [v17_0,v8_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 15 [v17_0,v18_0] [v8_0] = true := by decide +kernel
def v21_0 : Nat := (v7_0 ^^^ 2)
theorem j6 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v8_0 ^^^ 2)
theorem j7 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
end S867553c3e868860dc3c67417b5706e52f0402ce910d1f39f1cbab4556af419ff
namespace Saeb5705ef6fabc5a541439d86554a20b0d5ad5b562ac3277e907c14119eff8ac
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 90
def v5_0 : Nat := 108
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v7_0
def v11_0 : Nat := (v9_0 ^^^ (v7_0 &&& (v9_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := 14
def v13_1 : Nat := 112
def v14_0 : Nat := 90
theorem j0 : covers 127 [v13_0,v13_1,v10_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 127 [v13_0,v13_1,v14_0] [v10_0] = true := by decide +kernel
def v17_0 : Nat := 14
def v17_1 : Nat := 112
def v18_0 : Nat := 108
theorem j2 : covers 127 [v17_0,v17_1,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 127 [v17_0,v17_1,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := 90
def v21_1 : Nat := 84
def v21_2 : Nat := 32
def v22_0 : Nat := 108
theorem j4 : covers 127 [v21_0,v21_1,v21_2,v12_0] [v22_0] = true := by decide +kernel
theorem j5 : covers 127 [v21_0,v21_1,v21_2,v22_0] [v12_0] = true := by decide +kernel
def v25_0 : Nat := 18
def v25_1 : Nat := 28
def v25_2 : Nat := 96
def v26_0 : Nat := 90
theorem j6 : covers 127 [v25_0,v25_1,v25_2,v10_0] [v26_0] = true := by decide +kernel
theorem j7 : covers 127 [v25_0,v25_1,v25_2,v26_0] [v10_0] = true := by decide +kernel
def v29_0 : Nat := (v7_0 ^^^ 36)
theorem j8 : (force 127 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v9_0 ^^^ 72)
theorem j9 : (force 127 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v10_0 ^^^ 36)
theorem j10 : (force 127 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v12_0 ^^^ 108)
theorem j11 : (force 127 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
end Saeb5705ef6fabc5a541439d86554a20b0d5ad5b562ac3277e907c14119eff8ac
namespace Sd1294867e527361eee51b855b25923747ac4e7503d523c31a060b7616fbbc5ce
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 10
def v10_0 : Nat := 8
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 12
def v14_0 : Nat := 8
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := (v7_0 ^^^ 8)
theorem j4 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v8_0 ^^^ 8)
theorem j5 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
end Sd1294867e527361eee51b855b25923747ac4e7503d523c31a060b7616fbbc5ce
namespace Sd3af584661c6c1ccfecb2bc097dacab42095b87591ab1315bb3e88ff89d5f14a
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 12
def v11_0 : Nat := 6
theorem j0 : covers 15 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 15 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 10
def v15_0 : Nat := 6
theorem j2 : covers 15 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 15 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := (v8_0 ^^^ 6)
theorem j4 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v9_0 ^^^ 6)
theorem j5 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
end Sd3af584661c6c1ccfecb2bc097dacab42095b87591ab1315bb3e88ff89d5f14a
namespace Sed16a4253bc7b83ba6f5991ec100b6228544847890441243f68e9978cb526800
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 6
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 12
def v11_0 : Nat := 10
theorem j0 : covers 15 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 15 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 12
def v15_0 : Nat := 6
theorem j2 : covers 15 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 15 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 12
def v19_0 : Nat := 10
theorem j4 : covers 15 [v18_0,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 15 [v18_0,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := 6
def v23_0 : Nat := 12
theorem j6 : covers 15 [v22_0,v9_0] [v23_0] = true := by decide +kernel
theorem j7 : covers 15 [v22_0,v23_0] [v9_0] = true := by decide +kernel
def v26_0 : Nat := (v8_0 ^^^ 10)
theorem j8 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v9_0 ^^^ 10)
theorem j9 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
end Sed16a4253bc7b83ba6f5991ec100b6228544847890441243f68e9978cb526800
namespace Scb17b26d610595ed81e5cd724efe4dc0ceae42c54bf51ef2bfb7a0ece58f94bb
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xc33c
def v5_0 : Nat := 0x9966
def v6_0 : Nat := 0xa55a
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v6_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v11_0
def v13_0 : Nat := 0xaaaa
def v13_1 : Nat := 0x33cc
def v13_2 : Nat := 0xff0
def v14_0 : Nat := 0xc33c
theorem j0 : covers 0xffff [v13_0,v13_1,v13_2,v12_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v13_0,v13_1,v13_2,v14_0] [v12_0] = true := by decide +kernel
def v17_0 : Nat := 0xc33c
def v18_0 : Nat := 0xff00
theorem j2 : covers 0xffff [v17_0,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v17_0,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := (v11_0 ^^^ 0xff00)
theorem j4 : (force 0xffff [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v12_0 ^^^ 0xff00)
theorem j5 : (force 0xffff [v2_0] 1 v23_0 == 1) = true := by decide +kernel
end Scb17b26d610595ed81e5cd724efe4dc0ceae42c54bf51ef2bfb7a0ece58f94bb
namespace S76b909e357d35b5f32d575511d38010d16791ee6c9b189a80555f8c6d7d97d34
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 2
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := v7_0
def v12_0 : Nat := (v10_0 ^^^ (v7_0 &&& (v10_0 ^^^ v3_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := 0
def v15_0 : Nat := 2
def v15_1 : Nat := 4
theorem j0 : covers 7 [v14_0,v11_0,v13_0] [v15_0,v15_1] = true := by decide +kernel
theorem j1 : covers 7 [v14_0,v15_0,v15_1] [v11_0,v13_0] = true := by decide +kernel
def v18_0 : Nat := 6
def v19_0 : Nat := 2
def v19_1 : Nat := 4
theorem j2 : covers 7 [v18_0,v11_0,v13_0] [v19_0,v19_1] = true := by decide +kernel
theorem j3 : covers 7 [v18_0,v19_0,v19_1] [v11_0,v13_0] = true := by decide +kernel
def v22_0 : Nat := 2
def v23_0 : Nat := 2
def v23_1 : Nat := 4
theorem j4 : covers 7 [v22_0,v11_0,v13_0] [v23_0,v23_1] = true := by decide +kernel
theorem j5 : covers 7 [v22_0,v23_0,v23_1] [v11_0,v13_0] = true := by decide +kernel
def v26_0 : Nat := (v7_0 ^^^ 2)
theorem j6 : (force 7 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v10_0 ^^^ 4)
theorem j7 : (force 7 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v11_0 ^^^ 2)
theorem j8 : (force 7 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v13_0 ^^^ 4)
theorem j9 : (force 7 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
end S76b909e357d35b5f32d575511d38010d16791ee6c9b189a80555f8c6d7d97d34
namespace Sbf164da17685ec46f85f54059d38ce30c0775e821b666d28fee0cd07cf9ade69
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 12
def v10_0 : Nat := 8
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 10
def v14_0 : Nat := 8
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := 6
def v18_0 : Nat := 8
theorem j4 : covers 15 [v17_0,v8_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 15 [v17_0,v18_0] [v8_0] = true := by decide +kernel
def v21_0 : Nat := (v7_0 ^^^ 8)
theorem j6 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v8_0 ^^^ 8)
theorem j7 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
end Sbf164da17685ec46f85f54059d38ce30c0775e821b666d28fee0cd07cf9ade69
namespace Sa05cf4704d010979dc070ef9d686f9da13f4097e96e6109475adebfac77bcdef
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xff00
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0xcccc
def v7_0 : Nat := 0xf0f0
def v8_0 : Nat := v5_0
def v9_0 : Nat := v6_0
def v10_0 : Nat := v7_0
def v11_0 : Nat := v4_0
def v12_0 : Nat := v8_0
def v13_0 : Nat := v9_0
def v14_0 : Nat := v10_0
def v15_0 : Nat := v11_0
def v16_0 : Nat := 0
def v17_0 : Nat := 0xaaaa
def v17_1 : Nat := 0xcccc
def v17_2 : Nat := 0xf0f0
def v17_3 : Nat := 0xff00
theorem j0 : covers 0xffff [v16_0,v12_0,v13_0,v14_0,v15_0] [v17_0,v17_1,v17_2,v17_3] = true := by decide +kernel
theorem j1 : covers 0xffff [v16_0,v17_0,v17_1,v17_2,v17_3] [v12_0,v13_0,v14_0,v15_0] = true := by decide +kernel
def v20_0 : Nat := 0xcccc
def v20_1 : Nat := 0xf0f0
def v20_2 : Nat := 0xff00
def v21_0 : Nat := 0xaaaa
def v21_1 : Nat := 0xcccc
def v21_2 : Nat := 0xf0f0
def v21_3 : Nat := 0xff00
theorem j2 : covers 0xffff [v20_0,v20_1,v20_2,v12_0,v13_0,v14_0,v15_0] [v21_0,v21_1,v21_2,v21_3] = true := by decide +kernel
theorem j3 : covers 0xffff [v20_0,v20_1,v20_2,v21_0,v21_1,v21_2,v21_3] [v12_0,v13_0,v14_0,v15_0] = true := by decide +kernel
def v24_0 : Nat := 0xaaaa
def v24_1 : Nat := 0xf0f0
def v24_2 : Nat := 0xff00
def v25_0 : Nat := 0xaaaa
def v25_1 : Nat := 0xcccc
def v25_2 : Nat := 0xf0f0
def v25_3 : Nat := 0xff00
theorem j4 : covers 0xffff [v24_0,v24_1,v24_2,v12_0,v13_0,v14_0,v15_0] [v25_0,v25_1,v25_2,v25_3] = true := by decide +kernel
theorem j5 : covers 0xffff [v24_0,v24_1,v24_2,v25_0,v25_1,v25_2,v25_3] [v12_0,v13_0,v14_0,v15_0] = true := by decide +kernel
def v28_0 : Nat := 0xaaaa
def v28_1 : Nat := 0xcccc
def v28_2 : Nat := 0xff00
def v29_0 : Nat := 0xaaaa
def v29_1 : Nat := 0xcccc
def v29_2 : Nat := 0xf0f0
def v29_3 : Nat := 0xff00
theorem j6 : covers 0xffff [v28_0,v28_1,v28_2,v12_0,v13_0,v14_0,v15_0] [v29_0,v29_1,v29_2,v29_3] = true := by decide +kernel
theorem j7 : covers 0xffff [v28_0,v28_1,v28_2,v29_0,v29_1,v29_2,v29_3] [v12_0,v13_0,v14_0,v15_0] = true := by decide +kernel
def v32_0 : Nat := 0xaaaa
def v32_1 : Nat := 0xcccc
def v32_2 : Nat := 0xf0f0
def v33_0 : Nat := 0xaaaa
def v33_1 : Nat := 0xcccc
def v33_2 : Nat := 0xf0f0
def v33_3 : Nat := 0xff00
theorem j8 : covers 0xffff [v32_0,v32_1,v32_2,v12_0,v13_0,v14_0,v15_0] [v33_0,v33_1,v33_2,v33_3] = true := by decide +kernel
theorem j9 : covers 0xffff [v32_0,v32_1,v32_2,v33_0,v33_1,v33_2,v33_3] [v12_0,v13_0,v14_0,v15_0] = true := by decide +kernel
def v36_0 : Nat := (v8_0 ^^^ 0xaaaa)
theorem j10 : (force 0xffff [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v9_0 ^^^ 0xcccc)
theorem j11 : (force 0xffff [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := (v10_0 ^^^ 0xf0f0)
theorem j12 : (force 0xffff [v2_0] 1 v40_0 == 1) = true := by decide +kernel
def v42_0 : Nat := (v11_0 ^^^ 0xff00)
theorem j13 : (force 0xffff [v2_0] 1 v42_0 == 1) = true := by decide +kernel
def v44_0 : Nat := (v12_0 ^^^ 0xaaaa)
theorem j14 : (force 0xffff [v2_0] 1 v44_0 == 1) = true := by decide +kernel
def v46_0 : Nat := (v13_0 ^^^ 0xcccc)
theorem j15 : (force 0xffff [v2_0] 1 v46_0 == 1) = true := by decide +kernel
def v48_0 : Nat := (v14_0 ^^^ 0xf0f0)
theorem j16 : (force 0xffff [v2_0] 1 v48_0 == 1) = true := by decide +kernel
def v50_0 : Nat := (v15_0 ^^^ 0xff00)
theorem j17 : (force 0xffff [v2_0] 1 v50_0 == 1) = true := by decide +kernel
end Sa05cf4704d010979dc070ef9d686f9da13f4097e96e6109475adebfac77bcdef
namespace S9ecb63ef7b7aa5e7e47b4c49a6485e6eaa7c50cbb66793914a2d69be8325b6a6
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 56
def v5_0 : Nat := 54
def v6_0 : Nat := 18
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v6_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := v9_0
def v14_0 : Nat := (v12_0 ^^^ (v9_0 &&& (v12_0 ^^^ v3_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := 54
def v17_0 : Nat := 36
theorem j0 : covers 63 [v16_0,v13_0] [v17_0] = true := by decide +kernel
theorem j1 : covers 63 [v16_0,v17_0] [v13_0] = true := by decide +kernel
def v20_0 : Nat := 18
def v20_1 : Nat := 36
def v21_0 : Nat := 24
theorem j2 : covers 63 [v20_0,v20_1,v15_0] [v21_0] = true := by decide +kernel
theorem j3 : covers 63 [v20_0,v20_1,v21_0] [v15_0] = true := by decide +kernel
def v24_0 : Nat := 56
def v25_0 : Nat := 24
theorem j4 : covers 63 [v24_0,v15_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 63 [v24_0,v25_0] [v15_0] = true := by decide +kernel
def v28_0 : Nat := (v9_0 ^^^ 36)
theorem j6 : (force 63 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v12_0 ^^^ 24)
theorem j7 : (force 63 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v13_0 ^^^ 36)
theorem j8 : (force 63 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v15_0 ^^^ 24)
theorem j9 : (force 63 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
end S9ecb63ef7b7aa5e7e47b4c49a6485e6eaa7c50cbb66793914a2d69be8325b6a6
namespace S5454c940dd839b9a6a28e88121e20b81cda6437fd8fd342c23705e1f2555fd6e
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 252
def v5_0 : Nat := 250
def v6_0 : Nat := 240
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v8_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v3_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v6_0
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v9_0 ^^^ (v10_0 &&& (v9_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := 250
def v14_1 : Nat := 252
def v15_0 : Nat := 240
theorem j0 : covers 255 [v14_0,v14_1,v11_0] [v15_0] = true := by decide +kernel
theorem j1 : covers 255 [v14_0,v14_1,v15_0] [v11_0] = true := by decide +kernel
def v18_0 : Nat := 252
def v19_0 : Nat := 248
theorem j2 : covers 255 [v18_0,v13_0] [v19_0] = true := by decide +kernel
theorem j3 : covers 255 [v18_0,v19_0] [v13_0] = true := by decide +kernel
def v22_0 : Nat := 250
def v23_0 : Nat := 248
theorem j4 : covers 255 [v22_0,v13_0] [v23_0] = true := by decide +kernel
theorem j5 : covers 255 [v22_0,v23_0] [v13_0] = true := by decide +kernel
def v26_0 : Nat := (v9_0 ^^^ 8)
theorem j6 : (force 255 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v10_0 ^^^ 240)
theorem j7 : (force 255 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v11_0 ^^^ 240)
theorem j8 : (force 255 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v13_0 ^^^ 248)
theorem j9 : (force 255 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
end S5454c940dd839b9a6a28e88121e20b81cda6437fd8fd342c23705e1f2555fd6e
namespace S998112f5e8bba8b3c699c9c70c9fcfc49ab6afacf46ef905027c21ba7f1ebb80
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 4
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 0
def v16_0 : Nat := 6
theorem j0 : covers 15 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 15 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 6
def v19_1 : Nat := 8
def v20_0 : Nat := 12
theorem j2 : covers 15 [v19_0,v19_1,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 15 [v19_0,v19_1,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := (v8_0 ^^^ 2)
theorem j4 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v10_0 ^^^ 4)
theorem j5 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v12_0 ^^^ 6)
theorem j6 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v14_0 ^^^ 4)
theorem j7 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
end S998112f5e8bba8b3c699c9c70c9fcfc49ab6afacf46ef905027c21ba7f1ebb80
namespace Scda6404c0cc41cc944f01280d31b03803d0ca1498acb70762672535e813bc243
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xff00
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 0
def v8_0 : Nat := 0xff00
theorem j0 : covers 0xffff [v7_0,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v7_0,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := 0x9696
def v12_0 : Nat := 0xff00
theorem j2 : covers 0xffff [v11_0,v6_0] [v12_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v11_0,v12_0] [v6_0] = true := by decide +kernel
def v15_0 : Nat := 0x5a5a
def v16_0 : Nat := 0xff00
theorem j4 : covers 0xffff [v15_0,v6_0] [v16_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v15_0,v16_0] [v6_0] = true := by decide +kernel
def v19_0 : Nat := (v5_0 ^^^ 0xff00)
theorem j6 : (force 0xffff [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v6_0 ^^^ 0xff00)
theorem j7 : (force 0xffff [v2_0] 1 v21_0 == 1) = true := by decide +kernel
end Scda6404c0cc41cc944f01280d31b03803d0ca1498acb70762672535e813bc243
namespace S29d0a71cf17f8269e9e6e77387583ec9df3ea405a3d472daddd53f747fd332ce
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 8
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 14
def v16_0 : Nat := 12
theorem j0 : covers 15 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 15 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 2
def v20_0 : Nat := 10
theorem j2 : covers 15 [v19_0,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 15 [v19_0,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := 2
def v23_1 : Nat := 12
def v24_0 : Nat := 10
theorem j4 : covers 15 [v23_0,v23_1,v14_0] [v24_0] = true := by decide +kernel
theorem j5 : covers 15 [v23_0,v23_1,v24_0] [v14_0] = true := by decide +kernel
def v27_0 : Nat := (v8_0 ^^^ 4)
theorem j6 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v10_0 ^^^ 8)
theorem j7 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v12_0 ^^^ 12)
theorem j8 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v14_0 ^^^ 8)
theorem j9 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
end S29d0a71cf17f8269e9e6e77387583ec9df3ea405a3d472daddd53f747fd332ce
namespace S853449d19c97895435033c8c0b9079e8f61c27823b7f6819a8961d9ece76c3b5
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 28
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v6_0 ^^^ (v4_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v6_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v2_0 ^^^ (v12_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v13_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v12_0 ^^^ (v9_0 &&& (v12_0 ^^^ v3_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := 28
def v21_0 : Nat := 16
theorem j0 : covers 31 [v20_0,v15_0] [v21_0] = true := by decide +kernel
theorem j1 : covers 31 [v20_0,v21_0] [v15_0] = true := by decide +kernel
def v24_0 : Nat := 12
def v25_0 : Nat := 16
theorem j2 : covers 31 [v24_0,v15_0] [v25_0] = true := by decide +kernel
theorem j3 : covers 31 [v24_0,v25_0] [v15_0] = true := by decide +kernel
def v28_0 : Nat := 12
def v28_1 : Nat := 16
def v29_0 : Nat := 30
theorem j4 : covers 31 [v28_0,v28_1,v17_0] [v29_0] = true := by decide +kernel
theorem j5 : covers 31 [v28_0,v28_1,v29_0] [v17_0] = true := by decide +kernel
def v32_0 : Nat := 12
def v32_1 : Nat := 16
def v33_0 : Nat := 8
theorem j6 : covers 31 [v32_0,v32_1,v19_0] [v33_0] = true := by decide +kernel
theorem j7 : covers 31 [v32_0,v32_1,v33_0] [v19_0] = true := by decide +kernel
def v36_0 : Nat := (v9_0 ^^^ 18)
theorem j8 : (force 31 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v12_0 ^^^ 24)
theorem j9 : (force 31 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := (v15_0 ^^^ 15)
theorem j10 : (force 31 [v2_0] 1 v40_0 == 1) = true := by decide +kernel
def v42_0 : Nat := (v17_0 ^^^ 2)
theorem j11 : (force 31 [v2_0] 1 v42_0 == 1) = true := by decide +kernel
def v44_0 : Nat := (v19_0 ^^^ 8)
theorem j12 : (force 31 [v2_0] 1 v44_0 == 1) = true := by decide +kernel
end S853449d19c97895435033c8c0b9079e8f61c27823b7f6819a8961d9ece76c3b5
namespace S690a04edb44f552eb7778a14c989f377555965f58a40bf0259bc9354473fa347
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 2
def v7_1 : Nat := 12
def v8_0 : Nat := 4
theorem j0 : covers 15 [v7_0,v7_1,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 15 [v7_0,v7_1,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := (v5_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ 8)
theorem j3 : (force 15 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end S690a04edb44f552eb7778a14c989f377555965f58a40bf0259bc9354473fa347
namespace S01de4b348083ac5466cf74d5100dd46b03900a41cdc9bdd0655202b6fb794582
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 22
def v5_0 : Nat := 24
def v6_0 : Nat := 4
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := 4
def v14_0 : Nat := 22
theorem j0 : covers 31 [v13_0,v12_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 31 [v13_0,v14_0] [v12_0] = true := by decide +kernel
def v17_0 : Nat := 22
def v17_1 : Nat := 24
def v18_0 : Nat := 4
theorem j2 : covers 31 [v17_0,v17_1,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 31 [v17_0,v17_1,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := (v10_0 ^^^ 18)
theorem j4 : (force 31 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v12_0 ^^^ 13)
theorem j5 : (force 31 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
end S01de4b348083ac5466cf74d5100dd46b03900a41cdc9bdd0655202b6fb794582
namespace S5340e739ed6e5bc516dc87def5350b611e486f57b3779a4226780270c03d5453
def v2_0 : Nat := 0xffffffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xffff00
def v5_0 : Nat := 0xaa5555aa
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 0xffff00
def v11_0 : Nat := 0xaaaaaaaa
theorem j0 : covers 0xffffffff [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 0xffffffff [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 0xaa5555aa
def v15_0 : Nat := 0xaaaaaaaa
theorem j2 : covers 0xffffffff [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 0xffffffff [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 0xcccccccc
def v18_1 : Nat := 0xf0f0f0f0
def v18_2 : Nat := 0xff00ff00
def v18_3 : Nat := 0xffff0000
def v19_0 : Nat := 0xaaaaaaaa
theorem j4 : covers 0xffffffff [v18_0,v18_1,v18_2,v18_3,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 0xffffffff [v18_0,v18_1,v18_2,v18_3,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 0xaaaaaaaa)
theorem j6 : (force 0xffffffff [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 0xaaaaaaaa)
theorem j7 : (force 0xffffffff [v2_0] 1 v24_0 == 1) = true := by decide +kernel
end S5340e739ed6e5bc516dc87def5350b611e486f57b3779a4226780270c03d5453
namespace S3235b3018ea5e4167770e126d25d1981bfe48a2fb74f47cff43c67e32c4d3717
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 20
def v5_0 : Nat := 24
def v6_0 : Nat := 32
def v7_0 : Nat := 2
def v8_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v3_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v2_0)))
def v13_0 : Nat := (v12_0 ^^^ (v4_0 &&& (v12_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v11_0 ^^^ (v14_0 &&& (v11_0 ^^^ v3_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := 0
def v19_0 : Nat := 60
theorem j0 : covers 63 [v18_0,v15_0] [v19_0] = true := by decide +kernel
theorem j1 : covers 63 [v18_0,v19_0] [v15_0] = true := by decide +kernel
def v22_0 : Nat := 20
def v22_1 : Nat := 24
def v22_2 : Nat := 32
def v23_0 : Nat := 2
theorem j2 : covers 63 [v22_0,v22_1,v22_2,v17_0] [v23_0] = true := by decide +kernel
theorem j3 : covers 63 [v22_0,v22_1,v22_2,v23_0] [v17_0] = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 2)
theorem j4 : (force 63 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v14_0 ^^^ 60)
theorem j5 : (force 63 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v15_0 ^^^ 60)
theorem j6 : (force 63 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v17_0 ^^^ 2)
theorem j7 : (force 63 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
end S3235b3018ea5e4167770e126d25d1981bfe48a2fb74f47cff43c67e32c4d3717
namespace Sbb31bf3df9ab45bf48fbec7ff0de1440dedd22e2e594bdfbed5d7096ce2d3a41
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 48
def v5_0 : Nat := 170
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := v6_0
def v10_0 : Nat := 12
def v11_0 : Nat := 60
theorem j0 : covers 255 [v10_0,v8_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 255 [v10_0,v11_0] [v8_0] = true := by decide +kernel
def v14_0 : Nat := 204
def v14_1 : Nat := 240
def v15_0 : Nat := 170
theorem j2 : covers 255 [v14_0,v14_1,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 255 [v14_0,v14_1,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := (v6_0 ^^^ 170)
theorem j4 : (force 255 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v7_0 ^^^ 48)
theorem j5 : (force 255 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 48)
theorem j6 : (force 255 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 170)
theorem j7 : (force 255 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
end Sbb31bf3df9ab45bf48fbec7ff0de1440dedd22e2e594bdfbed5d7096ce2d3a41
namespace S92f92795ae5cb863fc1e7a0e836ac63e824526d801bba26f2c79db9ce2c1e011
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 48
def v5_0 : Nat := 62
def v6_0 : Nat := 32
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v4_0
def v10_0 : Nat := (v9_0 ^^^ (v8_0 &&& (v9_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v9_0
def v13_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v9_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 0
def v16_0 : Nat := 62
theorem j0 : covers 63 [v15_0,v11_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 63 [v15_0,v16_0] [v11_0] = true := by decide +kernel
def v19_0 : Nat := 62
def v20_0 : Nat := 48
theorem j2 : covers 63 [v19_0,v12_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 63 [v19_0,v20_0] [v12_0] = true := by decide +kernel
def v23_0 : Nat := 10
def v23_1 : Nat := 12
def v23_2 : Nat := 48
def v24_0 : Nat := 16
theorem j4 : covers 63 [v23_0,v23_1,v23_2,v14_0] [v24_0] = true := by decide +kernel
theorem j5 : covers 63 [v23_0,v23_1,v23_2,v24_0] [v14_0] = true := by decide +kernel
def v27_0 : Nat := (v8_0 ^^^ 46)
theorem j6 : (force 63 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v9_0 ^^^ 48)
theorem j7 : (force 63 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v11_0 ^^^ 62)
theorem j8 : (force 63 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v12_0 ^^^ 48)
theorem j9 : (force 63 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v14_0 ^^^ 32)
theorem j10 : (force 63 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
end S92f92795ae5cb863fc1e7a0e836ac63e824526d801bba26f2c79db9ce2c1e011
namespace S0a923794e6475d600533661d8c368a15bea1dd162f7d0c9a34dabe13309a9f26
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 8
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 0
def v16_0 : Nat := 10
theorem j0 : covers 15 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 15 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 0
def v20_0 : Nat := 10
theorem j2 : covers 15 [v19_0,v12_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 15 [v19_0,v20_0] [v12_0] = true := by decide +kernel
def v23_0 : Nat := 10
def v24_0 : Nat := 2
def v24_1 : Nat := 8
theorem j4 : covers 15 [v23_0,v14_0] [v24_0,v24_1] = true := by decide +kernel
theorem j5 : covers 15 [v23_0,v24_0,v24_1] [v14_0] = true := by decide +kernel
def v27_0 : Nat := (v8_0 ^^^ 2)
theorem j6 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v10_0 ^^^ 8)
theorem j7 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v12_0 ^^^ 10)
theorem j8 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v14_0 ^^^ 8)
theorem j9 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
end S0a923794e6475d600533661d8c368a15bea1dd162f7d0c9a34dabe13309a9f26
namespace S92a399db8752f301fd998de985fe663e7f2b4205ebd477b972c7801f30e0b070
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v4_0
def v9_0 : Nat := (v7_0 ^^^ (v8_0 &&& (v7_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := v8_0
def v12_0 : Nat := 10
def v13_0 : Nat := 12
theorem j0 : covers 15 [v12_0,v10_0,v11_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 15 [v12_0,v13_0] [v10_0,v11_0] = true := by decide +kernel
def v16_0 : Nat := 12
def v17_0 : Nat := 14
theorem j2 : covers 15 [v16_0,v10_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 15 [v16_0,v17_0] [v10_0,v11_0] = true := by decide +kernel
def v20_0 : Nat := (v7_0 ^^^ 2)
theorem j4 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 12)
theorem j5 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v10_0 ^^^ 2)
theorem j6 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 12)
theorem j7 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
end S92a399db8752f301fd998de985fe663e7f2b4205ebd477b972c7801f30e0b070
namespace S0cb3b465f46fd2fed65c1b33dc52e7cdc2183230bf97830eb836249218ba5eb5
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 136
def v8_0 : Nat := 240
theorem j0 : covers 255 [v7_0,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 255 [v7_0,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := 170
def v11_1 : Nat := 204
def v12_0 : Nat := 240
theorem j2 : covers 255 [v11_0,v11_1,v6_0] [v12_0] = true := by decide +kernel
theorem j3 : covers 255 [v11_0,v11_1,v12_0] [v6_0] = true := by decide +kernel
def v15_0 : Nat := (v5_0 ^^^ 240)
theorem j4 : (force 255 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v6_0 ^^^ 240)
theorem j5 : (force 255 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
end S0cb3b465f46fd2fed65c1b33dc52e7cdc2183230bf97830eb836249218ba5eb5
namespace Se31a6c58eabf1d31e617c03151ad3ceff6ad528862258b4091988be325b6408c
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 238
def v5_0 : Nat := 254
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := 170
def v10_1 : Nat := 204
def v11_0 : Nat := 254
theorem j0 : covers 255 [v10_0,v10_1,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 255 [v10_0,v10_1,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 238
def v15_0 : Nat := 16
theorem j2 : covers 255 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 255 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 254
def v19_0 : Nat := 16
theorem j4 : covers 255 [v18_0,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 255 [v18_0,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := (v7_0 ^^^ 16)
theorem j6 : (force 255 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 239)
theorem j7 : (force 255 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
end Se31a6c58eabf1d31e617c03151ad3ceff6ad528862258b4091988be325b6408c
namespace S8425d3941f32ad9afe05e027e60cfdbc176aceecb6454acebb7d377e4f2dde6e
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 150
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v13_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v14_0 ^^^ (v11_0 &&& (v14_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v14_0 ^^^ (v11_0 &&& (v14_0 ^^^ v3_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := 170
def v19_1 : Nat := 204
def v20_0 : Nat := 240
theorem j0 : covers 255 [v19_0,v19_1,v16_0] [v20_0] = true := by decide +kernel
theorem j1 : covers 255 [v19_0,v19_1,v20_0] [v16_0] = true := by decide +kernel
def v23_0 : Nat := 90
def v23_1 : Nat := 204
def v24_0 : Nat := 240
theorem j2 : covers 255 [v23_0,v23_1,v16_0] [v24_0] = true := by decide +kernel
theorem j3 : covers 255 [v23_0,v23_1,v24_0] [v16_0] = true := by decide +kernel
def v27_0 : Nat := 170
def v27_1 : Nat := 60
def v28_0 : Nat := 240
theorem j4 : covers 255 [v27_0,v27_1,v16_0] [v28_0] = true := by decide +kernel
theorem j5 : covers 255 [v27_0,v27_1,v28_0] [v16_0] = true := by decide +kernel
def v31_0 : Nat := 170
def v31_1 : Nat := 204
def v32_0 : Nat := 128
theorem j6 : covers 255 [v31_0,v31_1,v18_0] [v32_0] = true := by decide +kernel
theorem j7 : covers 255 [v31_0,v31_1,v32_0] [v18_0] = true := by decide +kernel
def v35_0 : Nat := (v11_0 ^^^ 112)
theorem j8 : (force 255 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v14_0 ^^^ 128)
theorem j9 : (force 255 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v16_0 ^^^ 240)
theorem j10 : (force 255 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v18_0 ^^^ 128)
theorem j11 : (force 255 [v2_0] 1 v41_0 == 1) = true := by decide +kernel
end S8425d3941f32ad9afe05e027e60cfdbc176aceecb6454acebb7d377e4f2dde6e
namespace S6a72bb33b8c632b1429687e089c7d41f03d16ed9fdd8000df8450de29baafe1c
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 42
def v6_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v4_0 ^^^ (v5_0 &&& (v4_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 42
def v11_0 : Nat := 6
theorem j0 : covers 63 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 63 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 10
def v14_1 : Nat := 12
def v14_2 : Nat := 48
def v15_0 : Nat := 42
theorem j2 : covers 63 [v14_0,v14_1,v14_2,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 63 [v14_0,v14_1,v14_2,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := (v8_0 ^^^ 44)
theorem j4 : (force 63 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v9_0 ^^^ 44)
theorem j5 : (force 63 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
end S6a72bb33b8c632b1429687e089c7d41f03d16ed9fdd8000df8450de29baafe1c
namespace Sbe64a91ddf1b85e69eeb7cafc149ff47385d63160177fb3451338a7e6cd7fe75
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 24
def v5_0 : Nat := 12
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v10_0 ^^^ (v7_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 12
def v16_0 : Nat := 28
theorem j0 : covers 31 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 31 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 24
def v20_0 : Nat := 28
theorem j2 : covers 31 [v19_0,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 31 [v19_0,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := 28
def v24_0 : Nat := 4
theorem j4 : covers 31 [v23_0,v14_0] [v24_0] = true := by decide +kernel
theorem j5 : covers 31 [v23_0,v24_0] [v14_0] = true := by decide +kernel
def v27_0 : Nat := 24
def v28_0 : Nat := 4
theorem j6 : covers 31 [v27_0,v14_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 31 [v27_0,v28_0] [v14_0] = true := by decide +kernel
def v31_0 : Nat := (v7_0 ^^^ 4)
theorem j8 : (force 31 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v10_0 ^^^ 16)
theorem j9 : (force 31 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v12_0 ^^^ 16)
theorem j10 : (force 31 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v14_0 ^^^ 27)
theorem j11 : (force 31 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
end Sbe64a91ddf1b85e69eeb7cafc149ff47385d63160177fb3451338a7e6cd7fe75
namespace Sddad42f588e68e35364301db3a05388588590d2cf06a91a4d62a776e242d584a
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := 204
def v6_0 : Nat := 40
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v13_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v3_0)))
def v14_0 : Nat := (v12_0 ^^^ (v4_0 &&& (v12_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v15_0 ^^^ (v11_0 &&& (v15_0 ^^^ v3_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v15_0 ^^^ (v11_0 &&& (v15_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := 178
def v20_1 : Nat := 60
def v20_2 : Nat := 192
def v21_0 : Nat := 24
theorem j0 : covers 255 [v20_0,v20_1,v20_2,v17_0] [v21_0] = true := by decide +kernel
theorem j1 : covers 255 [v20_0,v20_1,v20_2,v21_0] [v17_0] = true := by decide +kernel
def v24_0 : Nat := 178
def v25_0 : Nat := 60
theorem j2 : covers 255 [v24_0,v19_0] [v25_0] = true := by decide +kernel
theorem j3 : covers 255 [v24_0,v25_0] [v19_0] = true := by decide +kernel
def v28_0 : Nat := (v11_0 ^^^ 20)
theorem j4 : (force 255 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v15_0 ^^^ 40)
theorem j5 : (force 255 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v17_0 ^^^ 40)
theorem j6 : (force 255 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v19_0 ^^^ 60)
theorem j7 : (force 255 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
end Sddad42f588e68e35364301db3a05388588590d2cf06a91a4d62a776e242d584a
namespace S25eac63b0658b25f7d581268ce4025d782ddc7cc000177cb5a0bafdd8de84764
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0x6ca0
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v6_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v8_0
def v13_0 : Nat := v11_0
def v14_0 : Nat := 0xcccc
def v15_0 : Nat := 0x8888
theorem j0 : covers 0xffff [v14_0,v12_0] [v15_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v14_0,v15_0] [v12_0] = true := by decide +kernel
def v18_0 : Nat := 0xaaaa
def v18_1 : Nat := 0xcccc
def v19_0 : Nat := 0xe428
theorem j2 : covers 0xffff [v18_0,v18_1,v13_0] [v19_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v18_0,v18_1,v19_0] [v13_0] = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 0x8888)
theorem j4 : (force 0xffff [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v11_0 ^^^ 0x6ca0)
theorem j5 : (force 0xffff [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v12_0 ^^^ 0x8888)
theorem j6 : (force 0xffff [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v13_0 ^^^ 0x6ca0)
theorem j7 : (force 0xffff [v2_0] 1 v28_0 == 1) = true := by decide +kernel
end S25eac63b0658b25f7d581268ce4025d782ddc7cc000177cb5a0bafdd8de84764
namespace S8462c9e33268a4bee227771d2b4f22d23366db4e2de40ba10424b1aed2d4f6e5
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 150
def v5_0 : Nat := 170
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 150
def v11_0 : Nat := 60
theorem j0 : covers 255 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 255 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 170
def v15_0 : Nat := 60
theorem j2 : covers 255 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 255 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := (v8_0 ^^^ 60)
theorem j4 : (force 255 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v9_0 ^^^ 60)
theorem j5 : (force 255 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
end S8462c9e33268a4bee227771d2b4f22d23366db4e2de40ba10424b1aed2d4f6e5
namespace Sb11b54e8f34f4509f044b6c56c1733cd71cbc133c4c57cf2d71f97cc2b3b5426
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 4
def v6_0 : Nat := 6
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := 10
def v12_1 : Nat := 4
def v13_0 : Nat := 8
theorem j0 : covers 15 [v12_0,v12_1,v11_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 15 [v12_0,v12_1,v13_0] [v11_0] = true := by decide +kernel
def v16_0 : Nat := 6
def v17_0 : Nat := 8
theorem j2 : covers 15 [v16_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 15 [v16_0,v17_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := 10
def v20_1 : Nat := 4
def v21_0 : Nat := 12
theorem j4 : covers 15 [v20_0,v20_1,v11_0] [v21_0] = true := by decide +kernel
theorem j5 : covers 15 [v20_0,v20_1,v21_0] [v11_0] = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 8)
theorem j6 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 7)
theorem j7 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
end Sb11b54e8f34f4509f044b6c56c1733cd71cbc133c4c57cf2d71f97cc2b3b5426
namespace S96d6916f81b3f580381e75710f6703e2a843a281e0e9c3e80e3e0736c231a129
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := v4_0
def v6_0 : Nat := v5_0
def v7_0 : Nat := 48
def v8_0 : Nat := 10
theorem j0 : covers 63 [v7_0,v6_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 63 [v7_0,v8_0] [v6_0] = true := by decide +kernel
def v11_0 : Nat := 12
def v11_1 : Nat := 48
def v12_0 : Nat := 6
theorem j2 : covers 63 [v11_0,v11_1,v6_0] [v12_0] = true := by decide +kernel
theorem j3 : covers 63 [v11_0,v11_1,v12_0] [v6_0] = true := by decide +kernel
def v15_0 : Nat := (v5_0 ^^^ 10)
theorem j4 : (force 63 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v6_0 ^^^ 10)
theorem j5 : (force 63 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
end S96d6916f81b3f580381e75710f6703e2a843a281e0e9c3e80e3e0736c231a129
namespace Sc944fb1b509763cdcda2cec8eaab88798b2f0996df9b8b4e39deb31823afc816
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 4
def v6_0 : Nat := 2
def v7_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v2_0)))
def v8_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v9_0
def v11_0 : Nat := 2
def v12_0 : Nat := 14
theorem j0 : covers 15 [v11_0,v10_0] [v12_0] = true := by decide +kernel
theorem j1 : covers 15 [v11_0,v12_0] [v10_0] = true := by decide +kernel
def v15_0 : Nat := 4
def v15_1 : Nat := 8
def v16_0 : Nat := 14
theorem j2 : covers 15 [v15_0,v15_1,v10_0] [v16_0] = true := by decide +kernel
theorem j3 : covers 15 [v15_0,v15_1,v16_0] [v10_0] = true := by decide +kernel
def v19_0 : Nat := 2
def v19_1 : Nat := 8
def v20_0 : Nat := 14
theorem j4 : covers 15 [v19_0,v19_1,v10_0] [v20_0] = true := by decide +kernel
theorem j5 : covers 15 [v19_0,v19_1,v20_0] [v10_0] = true := by decide +kernel
def v23_0 : Nat := 2
def v23_1 : Nat := 4
def v24_0 : Nat := 14
theorem j6 : covers 15 [v23_0,v23_1,v10_0] [v24_0] = true := by decide +kernel
theorem j7 : covers 15 [v23_0,v23_1,v24_0] [v10_0] = true := by decide +kernel
def v27_0 : Nat := (v9_0 ^^^ 14)
theorem j8 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v10_0 ^^^ 14)
theorem j9 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
end Sc944fb1b509763cdcda2cec8eaab88798b2f0996df9b8b4e39deb31823afc816
namespace S7c6f9943533e62cb3eac3b2d7619c09d8a992d9131b4b975d6f24a68f9a5dddf
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 16
def v5_0 : Nat := 8
def v6_0 : Nat := 4
def v7_0 : Nat := 2
def v8_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v11_0
def v13_0 : Nat := 2
def v14_0 : Nat := 30
theorem j0 : covers 31 [v13_0,v12_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 31 [v13_0,v14_0] [v12_0] = true := by decide +kernel
def v17_0 : Nat := 20
def v17_1 : Nat := 24
def v18_0 : Nat := 30
theorem j2 : covers 31 [v17_0,v17_1,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 31 [v17_0,v17_1,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := 18
def v21_1 : Nat := 24
def v22_0 : Nat := 30
theorem j4 : covers 31 [v21_0,v21_1,v12_0] [v22_0] = true := by decide +kernel
theorem j5 : covers 31 [v21_0,v21_1,v22_0] [v12_0] = true := by decide +kernel
def v25_0 : Nat := 18
def v25_1 : Nat := 20
def v26_0 : Nat := 30
theorem j6 : covers 31 [v25_0,v25_1,v12_0] [v26_0] = true := by decide +kernel
theorem j7 : covers 31 [v25_0,v25_1,v26_0] [v12_0] = true := by decide +kernel
def v29_0 : Nat := 10
def v29_1 : Nat := 12
def v30_0 : Nat := 30
theorem j8 : covers 31 [v29_0,v29_1,v12_0] [v30_0] = true := by decide +kernel
theorem j9 : covers 31 [v29_0,v29_1,v30_0] [v12_0] = true := by decide +kernel
def v33_0 : Nat := (v11_0 ^^^ 30)
theorem j10 : (force 31 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v12_0 ^^^ 30)
theorem j11 : (force 31 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
end S7c6f9943533e62cb3eac3b2d7619c09d8a992d9131b4b975d6f24a68f9a5dddf
namespace S836a1cfb7f3a91814fa288bd6c21b306aafbd926c15406dda154b9abed75b49e
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 46
def v5_0 : Nat := 48
def v6_0 : Nat := 4
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := v5_0
def v12_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := v11_0
def v15_0 : Nat := 12
def v15_1 : Nat := 48
def v16_0 : Nat := 42
theorem j0 : covers 63 [v15_0,v15_1,v13_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 63 [v15_0,v15_1,v16_0] [v13_0] = true := by decide +kernel
def v19_0 : Nat := 12
def v20_0 : Nat := 60
theorem j2 : covers 63 [v19_0,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 63 [v19_0,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := 46
def v24_0 : Nat := 42
theorem j4 : covers 63 [v23_0,v13_0] [v24_0] = true := by decide +kernel
theorem j5 : covers 63 [v23_0,v24_0] [v13_0] = true := by decide +kernel
def v27_0 : Nat := 4
def v28_0 : Nat := 42
theorem j6 : covers 63 [v27_0,v13_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 63 [v27_0,v28_0] [v13_0] = true := by decide +kernel
def v31_0 : Nat := (v10_0 ^^^ 42)
theorem j8 : (force 63 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v11_0 ^^^ 48)
theorem j9 : (force 63 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v13_0 ^^^ 21)
theorem j10 : (force 63 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v14_0 ^^^ 48)
theorem j11 : (force 63 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
end S836a1cfb7f3a91814fa288bd6c21b306aafbd926c15406dda154b9abed75b49e
namespace S09a6f08b6882258e5e2370d729f97b7742d0a45f9606e54ba477b7eab0526cc9
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v8_0
def v10_0 : Nat := 0
def v11_0 : Nat := 4
theorem j0 : covers 15 [v10_0,v9_0] [v11_0] = true := by decide +kernel
theorem j1 : covers 15 [v10_0,v11_0] [v9_0] = true := by decide +kernel
def v14_0 : Nat := 10
def v15_0 : Nat := 4
theorem j2 : covers 15 [v14_0,v9_0] [v15_0] = true := by decide +kernel
theorem j3 : covers 15 [v14_0,v15_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 12
def v19_0 : Nat := 4
theorem j4 : covers 15 [v18_0,v9_0] [v19_0] = true := by decide +kernel
theorem j5 : covers 15 [v18_0,v19_0] [v9_0] = true := by decide +kernel
def v22_0 : Nat := (v8_0 ^^^ 4)
theorem j6 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 4)
theorem j7 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
end S09a6f08b6882258e5e2370d729f97b7742d0a45f9606e54ba477b7eab0526cc9
namespace Sb14fc021dd6bba20a1125782ad11eae3186fd10fe80c5cce0c192c7199604029
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 24
def v6_0 : Nat := 4
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v11_0 ^^^ (v9_0 &&& (v11_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v11_0 ^^^ (v9_0 &&& (v11_0 ^^^ v3_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := 8
def v16_1 : Nat := 16
def v17_0 : Nat := 6
def v17_1 : Nat := 24
theorem j0 : covers 31 [v16_0,v16_1,v13_0] [v17_0,v17_1] = true := by decide +kernel
theorem j1 : covers 31 [v16_0,v16_1,v17_0,v17_1] [v13_0] = true := by decide +kernel
def v20_0 : Nat := 22
def v20_1 : Nat := 24
def v21_0 : Nat := 10
def v21_1 : Nat := 12
def v21_2 : Nat := 16
theorem j2 : covers 31 [v20_0,v20_1,v15_0] [v21_0,v21_1,v21_2] = true := by decide +kernel
theorem j3 : covers 31 [v20_0,v20_1,v21_0,v21_1,v21_2] [v15_0] = true := by decide +kernel
def v24_0 : Nat := (v9_0 ^^^ 2)
theorem j4 : (force 31 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v11_0 ^^^ 4)
theorem j5 : (force 31 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v13_0 ^^^ 6)
theorem j6 : (force 31 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v15_0 ^^^ 4)
theorem j7 : (force 31 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
end Sb14fc021dd6bba20a1125782ad11eae3186fd10fe80c5cce0c192c7199604029
namespace S59b12b0e687b44e0e75ec3bb320c9122985e0894889599ac07c5581cc2709559
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 170
def v5_0 : Nat := 204
def v6_0 : Nat := 240
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v6_0
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v13_0 : Nat := (v10_0 ^^^ (v9_0 &&& (v10_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 0
def v16_0 : Nat := 240
theorem j0 : covers 255 [v15_0,v11_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 255 [v15_0,v16_0] [v11_0] = true := by decide +kernel
def v19_0 : Nat := 170
def v19_1 : Nat := 204
def v20_0 : Nat := 170
def v20_1 : Nat := 204
def v20_2 : Nat := 240
theorem j2 : covers 255 [v19_0,v19_1,v14_0] [v20_0,v20_1,v20_2] = true := by decide +kernel
theorem j3 : covers 255 [v19_0,v19_1,v20_0,v20_1,v20_2] [v14_0] = true := by decide +kernel
def v23_0 : Nat := 170
def v23_1 : Nat := 240
def v24_0 : Nat := 170
def v24_1 : Nat := 204
def v24_2 : Nat := 240
theorem j4 : covers 255 [v23_0,v23_1,v14_0] [v24_0,v24_1,v24_2] = true := by decide +kernel
theorem j5 : covers 255 [v23_0,v23_1,v24_0,v24_1,v24_2] [v14_0] = true := by decide +kernel
def v27_0 : Nat := 204
def v27_1 : Nat := 240
def v28_0 : Nat := 170
def v28_1 : Nat := 204
def v28_2 : Nat := 240
theorem j6 : covers 255 [v27_0,v27_1,v14_0] [v28_0,v28_1,v28_2] = true := by decide +kernel
theorem j7 : covers 255 [v27_0,v27_1,v28_0,v28_1,v28_2] [v14_0] = true := by decide +kernel
def v31_0 : Nat := (v9_0 ^^^ 102)
theorem j8 : (force 255 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v10_0 ^^^ 240)
theorem j9 : (force 255 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v11_0 ^^^ 240)
theorem j10 : (force 255 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v14_0 ^^^ 150)
theorem j11 : (force 255 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
end S59b12b0e687b44e0e75ec3bb320c9122985e0894889599ac07c5581cc2709559
namespace S619b2b503983bf4526528a90637ad11e5d89eea2e6c1885d39feb9bfe56b7c7e
def v2_0 : Nat := 511
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 146
def v5_0 : Nat := 448
def v6_0 : Nat := 56
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v2_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v7_0
def v11_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := (v9_0 ^^^ (v7_0 &&& (v9_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := 232
def v15_0 : Nat := 146
theorem j0 : covers 511 [v14_0,v10_0] [v15_0] = true := by decide +kernel
theorem j1 : covers 511 [v14_0,v15_0] [v10_0] = true := by decide +kernel
def v18_0 : Nat := 166
def v18_1 : Nat := 232
def v19_0 : Nat := 146
theorem j2 : covers 511 [v18_0,v18_1,v10_0] [v19_0] = true := by decide +kernel
theorem j3 : covers 511 [v18_0,v18_1,v19_0] [v10_0] = true := by decide +kernel
def v22_0 : Nat := 146
def v22_1 : Nat := 292
def v23_0 : Nat := 504
theorem j4 : covers 511 [v22_0,v22_1,v13_0] [v23_0] = true := by decide +kernel
theorem j5 : covers 511 [v22_0,v22_1,v23_0] [v13_0] = true := by decide +kernel
def v26_0 : Nat := 56
def v26_1 : Nat := 448
def v27_0 : Nat := 146
theorem j6 : covers 511 [v26_0,v26_1,v13_0] [v27_0] = true := by decide +kernel
theorem j7 : covers 511 [v26_0,v26_1,v27_0] [v13_0] = true := by decide +kernel
def v30_0 : Nat := (v7_0 ^^^ 146)
theorem j8 : (force 511 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v9_0 ^^^ 504)
theorem j9 : (force 511 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v10_0 ^^^ 146)
theorem j10 : (force 511 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v13_0 ^^^ 362)
theorem j11 : (force 511 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
end S619b2b503983bf4526528a90637ad11e5d89eea2e6c1885d39feb9bfe56b7c7e
namespace S6e7be44da4b88766b80619cf78d7c240287d596dfd44945e08118ec88f85d4dc
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := v5_0
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := v6_0
def v11_0 : Nat := (v9_0 ^^^ (v6_0 &&& (v9_0 ^^^ v3_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := 12
def v14_0 : Nat := 10
theorem j0 : covers 15 [v13_0,v10_0] [v14_0] = true := by decide +kernel
theorem j1 : covers 15 [v13_0,v14_0] [v10_0] = true := by decide +kernel
def v17_0 : Nat := 12
def v18_0 : Nat := 4
theorem j2 : covers 15 [v17_0,v12_0] [v18_0] = true := by decide +kernel
theorem j3 : covers 15 [v17_0,v18_0] [v12_0] = true := by decide +kernel
def v21_0 : Nat := 10
def v22_0 : Nat := 4
theorem j4 : covers 15 [v21_0,v12_0] [v22_0] = true := by decide +kernel
theorem j5 : covers 15 [v21_0,v22_0] [v12_0] = true := by decide +kernel
def v25_0 : Nat := (v6_0 ^^^ 10)
theorem j6 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v9_0 ^^^ 4)
theorem j7 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v10_0 ^^^ 10)
theorem j8 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v12_0 ^^^ 4)
theorem j9 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
end S6e7be44da4b88766b80619cf78d7c240287d596dfd44945e08118ec88f85d4dc
namespace Sd45c962ebcfbdccabe753858bfad24ea732994677609f88bb413bef89fe1bd68
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 6
def v6_0 : Nat := v4_0
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v6_0
def v10_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := 0
def v13_0 : Nat := 2
theorem j0 : covers 7 [v12_0,v9_0] [v13_0] = true := by decide +kernel
theorem j1 : covers 7 [v12_0,v13_0] [v9_0] = true := by decide +kernel
def v16_0 : Nat := 0
def v17_0 : Nat := 6
theorem j2 : covers 7 [v16_0,v11_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 7 [v16_0,v17_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := 2
def v21_0 : Nat := 4
theorem j4 : covers 7 [v20_0,v11_0] [v21_0] = true := by decide +kernel
theorem j5 : covers 7 [v20_0,v21_0] [v11_0] = true := by decide +kernel
def v24_0 : Nat := 6
def v25_0 : Nat := 4
theorem j6 : covers 7 [v24_0,v9_0] [v25_0] = true := by decide +kernel
theorem j7 : covers 7 [v24_0,v25_0] [v9_0] = true := by decide +kernel
def v28_0 : Nat := (v6_0 ^^^ 2)
theorem j8 : (force 7 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v8_0 ^^^ 4)
theorem j9 : (force 7 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v9_0 ^^^ 2)
theorem j10 : (force 7 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v11_0 ^^^ 6)
theorem j11 : (force 7 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
end Sd45c962ebcfbdccabe753858bfad24ea732994677609f88bb413bef89fe1bd68
namespace Sdffcaffb6a6aea356b0426add9a7d86a9c67f545a09bec714729715c583e691c
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v7_0
def v9_0 : Nat := 12
def v10_0 : Nat := 8
theorem j0 : covers 15 [v9_0,v8_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v9_0,v10_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 12
def v14_0 : Nat := 8
theorem j2 : covers 15 [v13_0,v8_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 15 [v13_0,v14_0] [v8_0] = true := by decide +kernel
def v17_0 : Nat := 10
def v18_0 : Nat := 8
theorem j4 : covers 15 [v17_0,v8_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 15 [v17_0,v18_0] [v8_0] = true := by decide +kernel
def v21_0 : Nat := (v7_0 ^^^ 8)
theorem j6 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v8_0 ^^^ 8)
theorem j7 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
end Sdffcaffb6a6aea356b0426add9a7d86a9c67f545a09bec714729715c583e691c
namespace Sc932e3937f59533c521f84548c9bf9165b166963604d0cd1acdaf0931e9a27cd
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 12
def v6_0 : Nat := 4
def v7_0 : Nat := (v4_0 ^^^ (v5_0 &&& (v4_0 ^^^ v3_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := v8_0
def v13_0 : Nat := (v11_0 ^^^ (v8_0 &&& (v11_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := 14
def v16_0 : Nat := 12
theorem j0 : covers 15 [v15_0,v12_0] [v16_0] = true := by decide +kernel
theorem j1 : covers 15 [v15_0,v16_0] [v12_0] = true := by decide +kernel
def v19_0 : Nat := 2
def v19_1 : Nat := 12
def v20_0 : Nat := 4
theorem j2 : covers 15 [v19_0,v19_1,v14_0] [v20_0] = true := by decide +kernel
theorem j3 : covers 15 [v19_0,v19_1,v20_0] [v14_0] = true := by decide +kernel
def v23_0 : Nat := 4
def v23_1 : Nat := 8
def v24_0 : Nat := 14
theorem j4 : covers 15 [v23_0,v23_1,v14_0] [v24_0] = true := by decide +kernel
theorem j5 : covers 15 [v23_0,v23_1,v24_0] [v14_0] = true := by decide +kernel
def v27_0 : Nat := 2
def v27_1 : Nat := 12
def v28_0 : Nat := 4
theorem j6 : covers 15 [v27_0,v27_1,v14_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 15 [v27_0,v27_1,v28_0] [v14_0] = true := by decide +kernel
def v31_0 : Nat := (v8_0 ^^^ 2)
theorem j8 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v11_0 ^^^ 8)
theorem j9 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v12_0 ^^^ 2)
theorem j10 : (force 15 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v14_0 ^^^ 10)
theorem j11 : (force 15 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
end Sc932e3937f59533c521f84548c9bf9165b166963604d0cd1acdaf0931e9a27cd
namespace S134b681cfb56b020dc97cf17951867e5a21d1e225ccce52e7aa0f445cdedca47
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 48
def v6_0 : Nat := 58
def v7_0 : Nat := 4
def v8_0 : Nat := 20
def v9_0 : Nat := 40
def v10_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v10_0)))
def v12_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v13_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v2_0 ^^^ (v16_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v17_0 ^^^ (v14_0 &&& (v17_0 ^^^ v16_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := v16_0
def v21_0 : Nat := 20
def v21_1 : Nat := 24
def v21_2 : Nat := 32
def v22_0 : Nat := 58
def v22_1 : Nat := 4
theorem j0 : covers 63 [v21_0,v21_1,v21_2,v19_0,v20_0] [v22_0,v22_1] = true := by decide +kernel
theorem j1 : covers 63 [v21_0,v21_1,v21_2,v22_0,v22_1] [v19_0,v20_0] = true := by decide +kernel
def v25_0 : Nat := 20
def v25_1 : Nat := 24
def v25_2 : Nat := 32
def v26_0 : Nat := 42
def v26_1 : Nat := 12
def v26_2 : Nat := 48
theorem j2 : covers 63 [v25_0,v25_1,v25_2,v19_0,v20_0] [v26_0,v26_1,v26_2] = true := by decide +kernel
theorem j3 : covers 63 [v25_0,v25_1,v25_2,v26_0,v26_1,v26_2] [v19_0,v20_0] = true := by decide +kernel
def v29_0 : Nat := 58
def v29_1 : Nat := 4
def v30_0 : Nat := 42
def v30_1 : Nat := 12
def v30_2 : Nat := 48
theorem j4 : covers 63 [v29_0,v29_1,v19_0,v20_0] [v30_0,v30_1,v30_2] = true := by decide +kernel
theorem j5 : covers 63 [v29_0,v29_1,v30_0,v30_1,v30_2] [v19_0,v20_0] = true := by decide +kernel
def v33_0 : Nat := (v14_0 ^^^ 38)
theorem j6 : (force 63 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v16_0 ^^^ 48)
theorem j7 : (force 63 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v19_0 ^^^ 41)
theorem j8 : (force 63 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v20_0 ^^^ 48)
theorem j9 : (force 63 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
end S134b681cfb56b020dc97cf17951867e5a21d1e225ccce52e7aa0f445cdedca47
