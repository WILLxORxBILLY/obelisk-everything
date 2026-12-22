import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace U1S0bb657be58a3b7aded413633d4022f322bca408d3e2c69bd7dfbab282f7c75ea
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v13_0 ^^^ (v8_0 &&& (v13_0 ^^^ v14_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v2_0 ^^^ (v12_0 &&& (v2_0 ^^^ v3_0)))
def v21_0 : Nat := (v19_0 ^^^ (v8_0 &&& (v19_0 ^^^ v20_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v2_0 ^^^ (v12_0 &&& (v2_0 ^^^ v3_0)))
def v25_0 : Nat := (v23_0 ^^^ (v8_0 &&& (v23_0 ^^^ v24_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v8_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v12_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v16_0 ^^^ 12)
theorem j2 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v18_0 ^^^ 10)
theorem j3 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v22_0 ^^^ 6)
theorem j4 : (force 15 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v26_0 ^^^ 6)
theorem j5 : (force 15 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := 12
theorem j6 : covers 15 [v16_0] [v39_0] = true := by decide +kernel
theorem j7 : covers 15 [v39_0] [v16_0] = true := by decide +kernel
def v42_0 : Nat := 10
theorem j8 : covers 15 [v18_0] [v42_0] = true := by decide +kernel
theorem j9 : covers 15 [v42_0] [v18_0] = true := by decide +kernel
def v45_0 : Nat := 6
theorem j10 : covers 15 [v22_0] [v45_0] = true := by decide +kernel
theorem j11 : covers 15 [v45_0] [v22_0] = true := by decide +kernel
def v48_0 : Nat := 6
theorem j12 : covers 15 [v26_0] [v48_0] = true := by decide +kernel
theorem j13 : covers 15 [v48_0] [v26_0] = true := by decide +kernel
end U1S0bb657be58a3b7aded413633d4022f322bca408d3e2c69bd7dfbab282f7c75ea
namespace U2Sac99128a362103f8c6fd06ab5dfbebb79a05eea09115ef591c5371c2373d21a1
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := 160
def v6_0 : Nat := 204
def v7_0 : Nat := 8
def v8_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v14_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v13_0 &&& (v17_0 ^^^ v3_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v13_0 ^^^ 72)
theorem j0 : (force 255 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v16_0 ^^^ 160)
theorem j1 : (force 255 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 160)
theorem j2 : (force 255 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v21_0 ^^^ 72)
theorem j3 : (force 255 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v23_0 ^^^ 72)
theorem j4 : (force 255 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := 160
theorem j5 : covers 255 [v19_0] [v34_0] = true := by decide +kernel
theorem j6 : covers 255 [v34_0] [v19_0] = true := by decide +kernel
def v37_0 : Nat := 72
theorem j7 : covers 255 [v21_0] [v37_0] = true := by decide +kernel
theorem j8 : covers 255 [v37_0] [v21_0] = true := by decide +kernel
def v40_0 : Nat := 72
theorem j9 : covers 255 [v23_0] [v40_0] = true := by decide +kernel
theorem j10 : covers 255 [v40_0] [v23_0] = true := by decide +kernel
end U2Sac99128a362103f8c6fd06ab5dfbebb79a05eea09115ef591c5371c2373d21a1
namespace U3S8122d3afa49838d71249ae567fb2065d090790502d8cee8cd1e7680513054110
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 9
def v5_0 : Nat := 0
def v6_0 : Nat := 4
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v3_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v10_0 ^^^ (v4_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v13_0 ^^^ (v9_0 &&& (v13_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v9_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v12_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v15_0 ^^^ 6)
theorem j2 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v17_0 ^^^ 2)
theorem j3 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := 6
theorem j4 : covers 15 [v15_0] [v26_0] = true := by decide +kernel
theorem j5 : covers 15 [v26_0] [v15_0] = true := by decide +kernel
def v29_0 : Nat := 2
theorem j6 : covers 15 [v17_0] [v29_0] = true := by decide +kernel
theorem j7 : covers 15 [v29_0] [v17_0] = true := by decide +kernel
end U3S8122d3afa49838d71249ae567fb2065d090790502d8cee8cd1e7680513054110
namespace U4S4b9d74ccccf306baafb2331d304ee3d740e12035eb0d29a91b3494a607694be4
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 31
def v5_0 : Nat := 8
def v6_0 : Nat := 16
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v5_0 &&& (v9_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v12_0 ^^^ (v8_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v8_0 ^^^ 8)
theorem j0 : (force 31 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v11_0 ^^^ 16)
theorem j1 : (force 31 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v14_0 ^^^ 16)
theorem j2 : (force 31 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 8)
theorem j3 : (force 31 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 16
theorem j4 : covers 31 [v14_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 31 [v25_0] [v14_0] = true := by decide +kernel
def v28_0 : Nat := 8
theorem j6 : covers 31 [v16_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 31 [v28_0] [v16_0] = true := by decide +kernel
end U4S4b9d74ccccf306baafb2331d304ee3d740e12035eb0d29a91b3494a607694be4
namespace U5S8ed3c24e8288adbabbd99e90f4c11195ef82b874a23aa4172d07ecece3e55355
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 31
def v5_0 : Nat := 3
def v6_0 : Nat := 15
def v7_0 : Nat := 7
def v8_0 : Nat := 1
def v9_0 : Nat := 42
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v3_0)))
def v13_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v13_0 ^^^ (v5_0 &&& (v13_0 ^^^ v14_0)))
def v16_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v15_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v3_0)))
def v19_0 : Nat := (v18_0 ^^^ (v4_0 &&& (v18_0 ^^^ v3_0)))
def v20_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v21_0 : Nat := (v19_0 ^^^ (v6_0 &&& (v19_0 ^^^ v20_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v17_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := (v25_0 ^^^ (v17_0 &&& (v25_0 ^^^ v26_0)))
def v28_0 : Nat := v27_0
def v29_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v31_0 : Nat := (v29_0 ^^^ (v17_0 &&& (v29_0 ^^^ v30_0)))
def v32_0 : Nat := v31_0
def v33_0 : Nat := (v17_0 ^^^ 42)
theorem j0 : (force 127 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v22_0 ^^^ 76)
theorem j1 : (force 127 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v24_0 ^^^ 42)
theorem j2 : (force 127 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v28_0 ^^^ 76)
theorem j3 : (force 127 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v32_0 ^^^ 76)
theorem j4 : (force 127 [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := 42
theorem j5 : covers 127 [v24_0] [v43_0] = true := by decide +kernel
theorem j6 : covers 127 [v43_0] [v24_0] = true := by decide +kernel
def v46_0 : Nat := 76
theorem j7 : covers 127 [v28_0] [v46_0] = true := by decide +kernel
theorem j8 : covers 127 [v46_0] [v28_0] = true := by decide +kernel
def v49_0 : Nat := 76
theorem j9 : covers 127 [v32_0] [v49_0] = true := by decide +kernel
theorem j10 : covers 127 [v49_0] [v32_0] = true := by decide +kernel
end U5S8ed3c24e8288adbabbd99e90f4c11195ef82b874a23aa4172d07ecece3e55355
namespace U6Sa5a73f4eb7675f8227bbfdc78729960934da22155e48d8586cacac1de9c2226a
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 24
def v5_0 : Nat := 2
def v6_0 : Nat := 33
def v7_0 : Nat := 7
def v8_0 : Nat := 16
def v9_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v9_0 ^^^ (v5_0 &&& (v9_0 ^^^ v3_0)))
def v11_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v13_0)))
def v15_0 : Nat := (v14_0 ^^^ (v7_0 &&& (v14_0 ^^^ v3_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v12_0 &&& (v17_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v12_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v12_0 ^^^ 4)
theorem j0 : (force 63 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v16_0 ^^^ 8)
theorem j1 : (force 63 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v19_0 ^^^ 12)
theorem j2 : (force 63 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v22_0 ^^^ 8)
theorem j3 : (force 63 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := 12
theorem j4 : covers 63 [v19_0] [v31_0] = true := by decide +kernel
theorem j5 : covers 63 [v31_0] [v19_0] = true := by decide +kernel
def v34_0 : Nat := 8
theorem j6 : covers 63 [v22_0] [v34_0] = true := by decide +kernel
theorem j7 : covers 63 [v34_0] [v22_0] = true := by decide +kernel
end U6Sa5a73f4eb7675f8227bbfdc78729960934da22155e48d8586cacac1de9c2226a
namespace U7Sd5d8b056bf258334f8d76dc84f5bfa3a8193e81645ef16b2926578f4a153b6ed
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xf00
def v5_0 : Nat := 0xc000
def v6_0 : Nat := 0x3000
def v7_0 : Nat := 156
def v8_0 : Nat := 96
def v9_0 : Nat := 3
def v10_0 : Nat := 0xa18
def v11_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v11_0 ^^^ (v6_0 &&& (v11_0 ^^^ v2_0)))
def v13_0 : Nat := (v12_0 ^^^ (v5_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v13_0 ^^^ (v7_0 &&& (v13_0 ^^^ v14_0)))
def v16_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v15_0 ^^^ (v4_0 &&& (v15_0 ^^^ v16_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v19_0 ^^^ (v6_0 &&& (v19_0 ^^^ v3_0)))
def v21_0 : Nat := (v20_0 ^^^ (v5_0 &&& (v20_0 ^^^ v2_0)))
def v22_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v21_0 ^^^ (v7_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := (v23_0 ^^^ (v4_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v27_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v26_0)))
def v28_0 : Nat := v27_0
def v29_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v32_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v33_0 : Nat := (v31_0 ^^^ (v18_0 &&& (v31_0 ^^^ v32_0)))
def v34_0 : Nat := v33_0
def v35_0 : Nat := (v3_0 ^^^ (v28_0 &&& (v3_0 ^^^ v2_0)))
def v36_0 : Nat := (v35_0 ^^^ (v25_0 &&& (v35_0 ^^^ v3_0)))
def v37_0 : Nat := (v36_0 ^^^ (v18_0 &&& (v36_0 ^^^ v3_0)))
def v38_0 : Nat := v37_0
def v39_0 : Nat := (v18_0 ^^^ 0x3ae4)
theorem j0 : (force 0xffff [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v25_0 ^^^ 0xc078)
theorem j1 : (force 0xffff [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := (v28_0 ^^^ 0x500)
theorem j2 : (force 0xffff [v2_0] 1 v43_0 == 1) = true := by decide +kernel
def v45_0 : Nat := (v30_0 ^^^ 0x3ae4)
theorem j3 : (force 0xffff [v2_0] 1 v45_0 == 1) = true := by decide +kernel
def v47_0 : Nat := (v34_0 ^^^ 0xc078)
theorem j4 : (force 0xffff [v2_0] 1 v47_0 == 1) = true := by decide +kernel
def v49_0 : Nat := (v38_0 ^^^ 0x500)
theorem j5 : (force 0xffff [v2_0] 1 v49_0 == 1) = true := by decide +kernel
def v51_0 : Nat := 0x3ae4
def v51_1 : Nat := 0xc078
def v51_2 : Nat := 0x500
theorem j6 : covers 0xffff [v30_0,v34_0,v38_0] [v51_0,v51_1,v51_2] = true := by decide +kernel
theorem j7 : covers 0xffff [v51_0,v51_1,v51_2] [v30_0,v34_0,v38_0] = true := by decide +kernel
end U7Sd5d8b056bf258334f8d76dc84f5bfa3a8193e81645ef16b2926578f4a153b6ed
namespace U8S9444e946b049df20fc57772631608f96e49f7e3902f65b2aad92e8f7e03d1a70
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 15
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v10_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v12_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v14_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := 8
theorem j3 : covers 15 [v12_0] [v21_0] = true := by decide +kernel
theorem j4 : covers 15 [v21_0] [v12_0] = true := by decide +kernel
def v24_0 : Nat := 8
theorem j5 : covers 15 [v14_0] [v24_0] = true := by decide +kernel
theorem j6 : covers 15 [v24_0] [v14_0] = true := by decide +kernel
end U8S9444e946b049df20fc57772631608f96e49f7e3902f65b2aad92e8f7e03d1a70
namespace U9Sf4f4e9a2e693584a5c09a58c30e4d0145dd7da76906ea446039ee79ecbecb38f
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0x33cc
def v5_0 : Nat := 0xff00
def v6_0 : Nat := 0xf0f0
def v7_0 : Nat := 0x5a5a
def v8_0 : Nat := 0xcccc
def v9_0 : Nat := 0xaaaa
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v6_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v14_0 ^^^ (v6_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := (v13_0 ^^^ (v5_0 &&& (v13_0 ^^^ v16_0)))
def v18_0 : Nat := (v17_0 ^^^ (v4_0 &&& (v17_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v19_0 ^^^ 0x7bde)
theorem j0 : (force 0xffff [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v21_0 ^^^ 0x7bde)
theorem j1 : (force 0xffff [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v23_0 ^^^ 0x7bde)
theorem j2 : (force 0xffff [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v25_0 ^^^ 0x7bde)
theorem j3 : (force 0xffff [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v27_0 ^^^ 0x7bde)
theorem j4 : (force 0xffff [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := 0x7bde
theorem j5 : covers 0xffff [v21_0] [v38_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v38_0] [v21_0] = true := by decide +kernel
def v41_0 : Nat := 0x7bde
theorem j7 : covers 0xffff [v23_0] [v41_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v41_0] [v23_0] = true := by decide +kernel
def v44_0 : Nat := 0x7bde
theorem j9 : covers 0xffff [v25_0] [v44_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v44_0] [v25_0] = true := by decide +kernel
def v47_0 : Nat := 0x7bde
theorem j11 : covers 0xffff [v27_0] [v47_0] = true := by decide +kernel
theorem j12 : covers 0xffff [v47_0] [v27_0] = true := by decide +kernel
end U9Sf4f4e9a2e693584a5c09a58c30e4d0145dd7da76906ea446039ee79ecbecb38f
namespace U10Sbcc5235be339dc06b83df4dbfabd2537b2790d51e08a0dcac4164ca49d76431f
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 131
def v6_0 : Nat := 129
def v7_0 : Nat := 251
def v8_0 : Nat := 16
def v9_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v9_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v14_0)))
def v16_0 : Nat := (v15_0 ^^^ (v5_0 &&& (v15_0 ^^^ v3_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v18_0)))
def v20_0 : Nat := (v19_0 ^^^ (v5_0 &&& (v19_0 ^^^ v3_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v22_0 ^^^ (v17_0 &&& (v22_0 ^^^ v3_0)))
def v24_0 : Nat := (v23_0 ^^^ (v13_0 &&& (v23_0 ^^^ v2_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := (v26_0 ^^^ (v17_0 &&& (v26_0 ^^^ v2_0)))
def v28_0 : Nat := (v3_0 ^^^ (v17_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v27_0 ^^^ (v13_0 &&& (v27_0 ^^^ v28_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v3_0 ^^^ (v17_0 &&& (v3_0 ^^^ v2_0)))
def v32_0 : Nat := (v31_0 ^^^ (v13_0 &&& (v31_0 ^^^ v2_0)))
def v33_0 : Nat := v32_0
def v34_0 : Nat := (v13_0 ^^^ 106)
theorem j0 : (force 255 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v17_0 ^^^ 108)
theorem j1 : (force 255 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v21_0 ^^^ 16)
theorem j2 : (force 255 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := (v25_0 ^^^ 122)
theorem j3 : (force 255 [v2_0] 1 v40_0 == 1) = true := by decide +kernel
def v42_0 : Nat := (v30_0 ^^^ 124)
theorem j4 : (force 255 [v2_0] 1 v42_0 == 1) = true := by decide +kernel
def v44_0 : Nat := (v33_0 ^^^ 110)
theorem j5 : (force 255 [v2_0] 1 v44_0 == 1) = true := by decide +kernel
def v46_0 : Nat := 122
def v46_1 : Nat := 124
theorem j6 : covers 255 [v25_0,v30_0] [v46_0,v46_1] = true := by decide +kernel
theorem j7 : covers 255 [v46_0,v46_1] [v25_0,v30_0] = true := by decide +kernel
def v49_0 : Nat := 110
theorem j8 : covers 255 [v33_0] [v49_0] = true := by decide +kernel
theorem j9 : covers 255 [v49_0] [v33_0] = true := by decide +kernel
end U10Sbcc5235be339dc06b83df4dbfabd2537b2790d51e08a0dcac4164ca49d76431f
namespace U11S21ce4a023a8e9ed63c4129694091f8de0b37751e27f5726287fcceacfcf00c7d
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 7
def v5_0 : Nat := 11
def v6_0 : Nat := 2
def v7_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v7_0)))
def v9_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ 14)
theorem j0 : (force 15 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 14)
theorem j1 : (force 15 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := 14
theorem j2 : covers 15 [v12_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 15 [v17_0] [v12_0] = true := by decide +kernel
end U11S21ce4a023a8e9ed63c4129694091f8de0b37751e27f5726287fcceacfcf00c7d
namespace U12S5b61a0c3c068eb3fae4bd612a863cddcdd2c0878efac9fac27a33d2e71a31f91
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 15
def v5_0 : Nat := 5
def v6_0 : Nat := 12
def v7_0 : Nat := 15
def v8_0 : Nat := 0
def v9_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v5_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v2_0 ^^^ (v14_0 &&& (v2_0 ^^^ v3_0)))
def v19_0 : Nat := (v17_0 ^^^ (v10_0 &&& (v17_0 ^^^ v18_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v2_0 ^^^ (v14_0 &&& (v2_0 ^^^ v3_0)))
def v23_0 : Nat := (v21_0 ^^^ (v10_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v10_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v14_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v16_0 ^^^ 10)
theorem j2 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v20_0 ^^^ 6)
theorem j3 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v24_0 ^^^ 6)
theorem j4 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := 10
theorem j5 : covers 15 [v16_0] [v35_0] = true := by decide +kernel
theorem j6 : covers 15 [v35_0] [v16_0] = true := by decide +kernel
def v38_0 : Nat := 6
theorem j7 : covers 15 [v20_0] [v38_0] = true := by decide +kernel
theorem j8 : covers 15 [v38_0] [v20_0] = true := by decide +kernel
def v41_0 : Nat := 6
theorem j9 : covers 15 [v24_0] [v41_0] = true := by decide +kernel
theorem j10 : covers 15 [v41_0] [v24_0] = true := by decide +kernel
end U12S5b61a0c3c068eb3fae4bd612a863cddcdd2c0878efac9fac27a33d2e71a31f91
namespace U13S398d4c59ee8d8d1ef77869043d2ec0bbe36b5e46d7932566cd95db598fa8a91c
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 15
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v11_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v13_0 ^^^ 6)
theorem j1 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v15_0 ^^^ 6)
theorem j2 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v17_0 ^^^ 6)
theorem j3 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := 6
theorem j4 : covers 15 [v13_0] [v26_0] = true := by decide +kernel
theorem j5 : covers 15 [v26_0] [v13_0] = true := by decide +kernel
def v29_0 : Nat := 6
theorem j6 : covers 15 [v15_0] [v29_0] = true := by decide +kernel
theorem j7 : covers 15 [v29_0] [v15_0] = true := by decide +kernel
def v32_0 : Nat := 6
theorem j8 : covers 15 [v17_0] [v32_0] = true := by decide +kernel
theorem j9 : covers 15 [v32_0] [v17_0] = true := by decide +kernel
end U13S398d4c59ee8d8d1ef77869043d2ec0bbe36b5e46d7932566cd95db598fa8a91c
namespace U14S96c6f2802eb6418f3bc4d136daa038d85845dd7ff03130acd6da482ef0317c9f
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 13
def v5_0 : Nat := 11
def v6_0 : Nat := 8
def v7_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v9_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v13_0 ^^^ (v12_0 &&& (v13_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v8_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v12_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v15_0 ^^^ 14)
theorem j2 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v17_0 ^^^ 12)
theorem j3 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := 14
theorem j4 : covers 15 [v15_0] [v26_0] = true := by decide +kernel
theorem j5 : covers 15 [v26_0] [v15_0] = true := by decide +kernel
def v29_0 : Nat := 12
theorem j6 : covers 15 [v17_0] [v29_0] = true := by decide +kernel
theorem j7 : covers 15 [v29_0] [v17_0] = true := by decide +kernel
end U14S96c6f2802eb6418f3bc4d136daa038d85845dd7ff03130acd6da482ef0317c9f
namespace U15S2b40ebfd54886e5e1a4254fbdce5168ec1330ca42bbe8b2eb1202fbd3539bbd2
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 8
def v6_0 : Nat := 10
def v7_0 : Nat := 12
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v11_0 ^^^ 14)
theorem j0 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v13_0 ^^^ 14)
theorem j1 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v15_0 ^^^ 14)
theorem j2 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v17_0 ^^^ 14)
theorem j3 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 14)
theorem j4 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := 14
theorem j5 : covers 15 [v13_0] [v30_0] = true := by decide +kernel
theorem j6 : covers 15 [v30_0] [v13_0] = true := by decide +kernel
def v33_0 : Nat := 14
theorem j7 : covers 15 [v15_0] [v33_0] = true := by decide +kernel
theorem j8 : covers 15 [v33_0] [v15_0] = true := by decide +kernel
def v36_0 : Nat := 14
theorem j9 : covers 15 [v17_0] [v36_0] = true := by decide +kernel
theorem j10 : covers 15 [v36_0] [v17_0] = true := by decide +kernel
def v39_0 : Nat := 14
theorem j11 : covers 15 [v19_0] [v39_0] = true := by decide +kernel
theorem j12 : covers 15 [v39_0] [v19_0] = true := by decide +kernel
end U15S2b40ebfd54886e5e1a4254fbdce5168ec1330ca42bbe8b2eb1202fbd3539bbd2
namespace U16S69068d7a7dcbbc31e4649762d5652947045291324611d534f131d4d314e5eeb5
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 127
def v6_0 : Nat := 32
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v14_0 ^^^ (v8_0 &&& (v14_0 ^^^ v3_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v8_0 ^^^ 2)
theorem j0 : (force 127 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v11_0 ^^^ 32)
theorem j1 : (force 127 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v13_0 ^^^ 2)
theorem j2 : (force 127 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 32)
theorem j3 : (force 127 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 2
theorem j4 : covers 127 [v13_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 127 [v25_0] [v13_0] = true := by decide +kernel
def v28_0 : Nat := 32
theorem j6 : covers 127 [v16_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 127 [v28_0] [v16_0] = true := by decide +kernel
end U16S69068d7a7dcbbc31e4649762d5652947045291324611d534f131d4d314e5eeb5
namespace U17S5185545dd7eb5b237535ff34235586020584b4740434c772f77fe087bc87be89
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 12
def v6_0 : Nat := 2
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v11_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v16_0 == 1) = true := by decide +kernel
def v18_0 : Nat := (v13_0 ^^^ 10)
theorem j1 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := (v15_0 ^^^ 10)
theorem j2 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := 10
theorem j3 : covers 15 [v13_0] [v22_0] = true := by decide +kernel
theorem j4 : covers 15 [v22_0] [v13_0] = true := by decide +kernel
def v25_0 : Nat := 10
theorem j5 : covers 15 [v15_0] [v25_0] = true := by decide +kernel
theorem j6 : covers 15 [v25_0] [v15_0] = true := by decide +kernel
end U17S5185545dd7eb5b237535ff34235586020584b4740434c772f77fe087bc87be89
namespace U18Se2b070e7b33e9359c34b7e628420e286790ad71fef6d8be1696f8409cb09733c
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 3
def v5_0 : Nat := 10
def v6_0 : Nat := 15
def v7_0 : Nat := 15
def v8_0 : Nat := 15
def v9_0 : Nat := 15
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v13_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v15_0 ^^^ 2)
theorem j1 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v17_0 ^^^ 2)
theorem j2 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v19_0 ^^^ 2)
theorem j3 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := 2
theorem j4 : covers 15 [v15_0] [v28_0] = true := by decide +kernel
theorem j5 : covers 15 [v28_0] [v15_0] = true := by decide +kernel
def v31_0 : Nat := 2
theorem j6 : covers 15 [v17_0] [v31_0] = true := by decide +kernel
theorem j7 : covers 15 [v31_0] [v17_0] = true := by decide +kernel
def v34_0 : Nat := 2
theorem j8 : covers 15 [v19_0] [v34_0] = true := by decide +kernel
theorem j9 : covers 15 [v34_0] [v19_0] = true := by decide +kernel
end U18Se2b070e7b33e9359c34b7e628420e286790ad71fef6d8be1696f8409cb09733c
namespace U19S1feb0769cba9c8ef202c52a6185ec51e9fa85044912b4c3eaec7a719ba6380a2
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 90
def v5_0 : Nat := 108
def v6_0 : Nat := 126
def v7_0 : Nat := 112
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v17_0 ^^^ (v10_0 &&& (v17_0 ^^^ v18_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v21_0 ^^^ (v10_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v10_0 ^^^ 90)
theorem j0 : (force 127 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v14_0 ^^^ 108)
theorem j1 : (force 127 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v16_0 ^^^ 90)
theorem j2 : (force 127 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v20_0 ^^^ 108)
theorem j3 : (force 127 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v24_0 ^^^ 108)
theorem j4 : (force 127 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v26_0 ^^^ 90)
theorem j5 : (force 127 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := 90
theorem j6 : covers 127 [v16_0] [v39_0] = true := by decide +kernel
theorem j7 : covers 127 [v39_0] [v16_0] = true := by decide +kernel
def v42_0 : Nat := 108
theorem j8 : covers 127 [v20_0] [v42_0] = true := by decide +kernel
theorem j9 : covers 127 [v42_0] [v20_0] = true := by decide +kernel
def v45_0 : Nat := 108
theorem j10 : covers 127 [v24_0] [v45_0] = true := by decide +kernel
theorem j11 : covers 127 [v45_0] [v24_0] = true := by decide +kernel
def v48_0 : Nat := 90
theorem j12 : covers 127 [v26_0] [v48_0] = true := by decide +kernel
theorem j13 : covers 127 [v48_0] [v26_0] = true := by decide +kernel
end U19S1feb0769cba9c8ef202c52a6185ec51e9fa85044912b4c3eaec7a719ba6380a2
namespace U20S1172867dd29c3e030509ab98dc2a4bc051373cd50ac01c24c628442b12353749
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v9_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
def v16_0 : Nat := (v11_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v16_0 == 1) = true := by decide +kernel
def v18_0 : Nat := (v13_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
def v20_0 : Nat := 8
theorem j3 : covers 15 [v11_0] [v20_0] = true := by decide +kernel
theorem j4 : covers 15 [v20_0] [v11_0] = true := by decide +kernel
def v23_0 : Nat := 8
theorem j5 : covers 15 [v13_0] [v23_0] = true := by decide +kernel
theorem j6 : covers 15 [v23_0] [v13_0] = true := by decide +kernel
end U20S1172867dd29c3e030509ab98dc2a4bc051373cd50ac01c24c628442b12353749
namespace U21S68e285280751db6e32a9f908d9e8f05ea0f2daa365eb24400dfab79b73d51a10
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v10_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v12_0 ^^^ 6)
theorem j1 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v14_0 ^^^ 6)
theorem j2 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := 6
theorem j3 : covers 15 [v12_0] [v21_0] = true := by decide +kernel
theorem j4 : covers 15 [v21_0] [v12_0] = true := by decide +kernel
def v24_0 : Nat := 6
theorem j5 : covers 15 [v14_0] [v24_0] = true := by decide +kernel
theorem j6 : covers 15 [v24_0] [v14_0] = true := by decide +kernel
end U21S68e285280751db6e32a9f908d9e8f05ea0f2daa365eb24400dfab79b73d51a10
namespace U22S9e1e0030f9d1f24057736ab033a5feee440c52b30a86c9c734907a5ae19fb84a
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 6
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v2_0 ^^^ (v12_0 &&& (v2_0 ^^^ v3_0)))
def v17_0 : Nat := (v15_0 ^^^ (v10_0 &&& (v15_0 ^^^ v16_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v21_0 ^^^ (v10_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v10_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v12_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v14_0 ^^^ 10)
theorem j2 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v18_0 ^^^ 6)
theorem j3 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v20_0 ^^^ 10)
theorem j4 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v24_0 ^^^ 12)
theorem j5 : (force 15 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := 10
theorem j6 : covers 15 [v14_0] [v37_0] = true := by decide +kernel
theorem j7 : covers 15 [v37_0] [v14_0] = true := by decide +kernel
def v40_0 : Nat := 6
theorem j8 : covers 15 [v18_0] [v40_0] = true := by decide +kernel
theorem j9 : covers 15 [v40_0] [v18_0] = true := by decide +kernel
def v43_0 : Nat := 10
theorem j10 : covers 15 [v20_0] [v43_0] = true := by decide +kernel
theorem j11 : covers 15 [v43_0] [v20_0] = true := by decide +kernel
def v46_0 : Nat := 12
theorem j12 : covers 15 [v24_0] [v46_0] = true := by decide +kernel
theorem j13 : covers 15 [v46_0] [v24_0] = true := by decide +kernel
end U22S9e1e0030f9d1f24057736ab033a5feee440c52b30a86c9c734907a5ae19fb84a
namespace U23S55df4c69480d40268efb326b3358d894e7cd5a28e60f71d405c2fc9e0b3b3bbf
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xc33c
def v5_0 : Nat := 0x9696
def v6_0 : Nat := 0x9966
def v7_0 : Nat := 0xa55a
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v9_0 ^^^ (v6_0 &&& (v9_0 ^^^ v10_0)))
def v12_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v13_0)))
def v15_0 : Nat := (v11_0 ^^^ (v5_0 &&& (v11_0 ^^^ v14_0)))
def v16_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v16_0 ^^^ (v6_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v21_0 : Nat := (v19_0 ^^^ (v6_0 &&& (v19_0 ^^^ v20_0)))
def v22_0 : Nat := (v18_0 ^^^ (v5_0 &&& (v18_0 ^^^ v21_0)))
def v23_0 : Nat := (v15_0 ^^^ (v4_0 &&& (v15_0 ^^^ v22_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v27_0 : Nat := (v25_0 ^^^ (v6_0 &&& (v25_0 ^^^ v26_0)))
def v28_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v30_0 : Nat := (v28_0 ^^^ (v6_0 &&& (v28_0 ^^^ v29_0)))
def v31_0 : Nat := (v27_0 ^^^ (v5_0 &&& (v27_0 ^^^ v30_0)))
def v32_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v33_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v34_0 : Nat := (v32_0 ^^^ (v6_0 &&& (v32_0 ^^^ v33_0)))
def v35_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v36_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v37_0 : Nat := (v35_0 ^^^ (v6_0 &&& (v35_0 ^^^ v36_0)))
def v38_0 : Nat := (v34_0 ^^^ (v5_0 &&& (v34_0 ^^^ v37_0)))
def v39_0 : Nat := (v31_0 ^^^ (v4_0 &&& (v31_0 ^^^ v38_0)))
def v40_0 : Nat := v39_0
def v41_0 : Nat := (v3_0 ^^^ (v40_0 &&& (v3_0 ^^^ v2_0)))
def v42_0 : Nat := (v2_0 ^^^ (v40_0 &&& (v2_0 ^^^ v3_0)))
def v43_0 : Nat := (v41_0 ^^^ (v24_0 &&& (v41_0 ^^^ v42_0)))
def v44_0 : Nat := v43_0
def v45_0 : Nat := (v3_0 ^^^ (v40_0 &&& (v3_0 ^^^ v2_0)))
def v46_0 : Nat := (v3_0 ^^^ (v40_0 &&& (v3_0 ^^^ v2_0)))
def v47_0 : Nat := (v45_0 ^^^ (v24_0 &&& (v45_0 ^^^ v46_0)))
def v48_0 : Nat := v47_0
def v49_0 : Nat := (v24_0 ^^^ 0x3c3c)
theorem j0 : (force 0xffff [v2_0] 1 v49_0 == 1) = true := by decide +kernel
def v51_0 : Nat := (v40_0 ^^^ 0xff00)
theorem j1 : (force 0xffff [v2_0] 1 v51_0 == 1) = true := by decide +kernel
def v53_0 : Nat := (v44_0 ^^^ 0xc33c)
theorem j2 : (force 0xffff [v2_0] 1 v53_0 == 1) = true := by decide +kernel
def v55_0 : Nat := (v48_0 ^^^ 0xff00)
theorem j3 : (force 0xffff [v2_0] 1 v55_0 == 1) = true := by decide +kernel
def v57_0 : Nat := 0xc33c
theorem j4 : covers 0xffff [v44_0] [v57_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v57_0] [v44_0] = true := by decide +kernel
def v60_0 : Nat := 0xff00
theorem j6 : covers 0xffff [v48_0] [v60_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v60_0] [v48_0] = true := by decide +kernel
end U23S55df4c69480d40268efb326b3358d894e7cd5a28e60f71d405c2fc9e0b3b3bbf
namespace U24Sf38b92626dbdfdfc4035ccecb54e552e26c0d48ae0b64501a3e691d514b36a24
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 2
def v6_0 : Nat := 0
def v7_0 : Nat := 7
def v8_0 : Nat := 7
def v9_0 : Nat := 0
def v10_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v14_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v18_0 ^^^ (v12_0 &&& (v18_0 ^^^ v3_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v12_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v28_0 ^^^ (v12_0 &&& (v28_0 ^^^ v3_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v12_0 ^^^ 2)
theorem j0 : (force 7 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v15_0 ^^^ 4)
theorem j1 : (force 7 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v17_0 ^^^ 2)
theorem j2 : (force 7 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v20_0 ^^^ 4)
theorem j3 : (force 7 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v22_0 ^^^ 2)
theorem j4 : (force 7 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v25_0 ^^^ 4)
theorem j5 : (force 7 [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := (v27_0 ^^^ 2)
theorem j6 : (force 7 [v2_0] 1 v43_0 == 1) = true := by decide +kernel
def v45_0 : Nat := (v30_0 ^^^ 4)
theorem j7 : (force 7 [v2_0] 1 v45_0 == 1) = true := by decide +kernel
def v47_0 : Nat := 2
def v47_1 : Nat := 4
theorem j8 : covers 7 [v17_0,v20_0] [v47_0,v47_1] = true := by decide +kernel
theorem j9 : covers 7 [v47_0,v47_1] [v17_0,v20_0] = true := by decide +kernel
def v50_0 : Nat := 2
def v50_1 : Nat := 4
theorem j10 : covers 7 [v22_0,v25_0] [v50_0,v50_1] = true := by decide +kernel
theorem j11 : covers 7 [v50_0,v50_1] [v22_0,v25_0] = true := by decide +kernel
def v53_0 : Nat := 2
def v53_1 : Nat := 4
theorem j12 : covers 7 [v27_0,v30_0] [v53_0,v53_1] = true := by decide +kernel
theorem j13 : covers 7 [v53_0,v53_1] [v27_0,v30_0] = true := by decide +kernel
end U24Sf38b92626dbdfdfc4035ccecb54e552e26c0d48ae0b64501a3e691d514b36a24
namespace U25S2e4f6ecb214c8353ea3ae408e966a4ff3870d556ea3b9392e95b6c1e6969d9f3
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 10
def v6_0 : Nat := 12
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v10_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v12_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v14_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 8)
theorem j3 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 8
theorem j4 : covers 15 [v12_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 15 [v25_0] [v12_0] = true := by decide +kernel
def v28_0 : Nat := 8
theorem j6 : covers 15 [v14_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 15 [v28_0] [v14_0] = true := by decide +kernel
def v31_0 : Nat := 8
theorem j8 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
theorem j9 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
end U25S2e4f6ecb214c8353ea3ae408e966a4ff3870d556ea3b9392e95b6c1e6969d9f3
namespace U26S5f4900c4370299f836eb7fa5e5076a1c3b3b2011a99119ac07793766f8802e8e
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0
def v5_0 : Nat := 0xff00
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := 0xcccc
def v8_0 : Nat := 0xf0f0
def v9_0 : Nat := 0
def v10_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v14_0 ^^^ (v6_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v17_0 ^^^ (v6_0 &&& (v17_0 ^^^ v18_0)))
def v20_0 : Nat := (v16_0 ^^^ (v5_0 &&& (v16_0 ^^^ v19_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v22_0 ^^^ (v7_0 &&& (v22_0 ^^^ v23_0)))
def v25_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := (v25_0 ^^^ (v7_0 &&& (v25_0 ^^^ v26_0)))
def v28_0 : Nat := (v24_0 ^^^ (v6_0 &&& (v24_0 ^^^ v27_0)))
def v29_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v31_0 : Nat := (v29_0 ^^^ (v7_0 &&& (v29_0 ^^^ v30_0)))
def v32_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v33_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v34_0 : Nat := (v32_0 ^^^ (v7_0 &&& (v32_0 ^^^ v33_0)))
def v35_0 : Nat := (v31_0 ^^^ (v6_0 &&& (v31_0 ^^^ v34_0)))
def v36_0 : Nat := (v28_0 ^^^ (v5_0 &&& (v28_0 ^^^ v35_0)))
def v37_0 : Nat := v36_0
def v38_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v39_0 : Nat := v38_0
def v40_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v41_0 : Nat := v40_0
def v42_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v43_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v44_0 : Nat := (v42_0 ^^^ (v13_0 &&& (v42_0 ^^^ v43_0)))
def v45_0 : Nat := v44_0
def v46_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v47_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v48_0 : Nat := (v46_0 ^^^ (v21_0 &&& (v46_0 ^^^ v47_0)))
def v49_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v50_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v51_0 : Nat := (v49_0 ^^^ (v21_0 &&& (v49_0 ^^^ v50_0)))
def v52_0 : Nat := (v48_0 ^^^ (v13_0 &&& (v48_0 ^^^ v51_0)))
def v53_0 : Nat := v52_0
def v54_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v55_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v56_0 : Nat := (v54_0 ^^^ (v37_0 &&& (v54_0 ^^^ v55_0)))
def v57_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v58_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v59_0 : Nat := (v57_0 ^^^ (v37_0 &&& (v57_0 ^^^ v58_0)))
def v60_0 : Nat := (v56_0 ^^^ (v21_0 &&& (v56_0 ^^^ v59_0)))
def v61_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v62_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v63_0 : Nat := (v61_0 ^^^ (v37_0 &&& (v61_0 ^^^ v62_0)))
def v64_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v65_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v66_0 : Nat := (v64_0 ^^^ (v37_0 &&& (v64_0 ^^^ v65_0)))
def v67_0 : Nat := (v63_0 ^^^ (v21_0 &&& (v63_0 ^^^ v66_0)))
def v68_0 : Nat := (v60_0 ^^^ (v13_0 &&& (v60_0 ^^^ v67_0)))
def v69_0 : Nat := v68_0
def v70_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v71_0 : Nat := v70_0
def v72_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v73_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v74_0 : Nat := (v72_0 ^^^ (v13_0 &&& (v72_0 ^^^ v73_0)))
def v75_0 : Nat := v74_0
def v76_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v77_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v78_0 : Nat := (v76_0 ^^^ (v21_0 &&& (v76_0 ^^^ v77_0)))
def v79_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v80_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v81_0 : Nat := (v79_0 ^^^ (v21_0 &&& (v79_0 ^^^ v80_0)))
def v82_0 : Nat := (v78_0 ^^^ (v13_0 &&& (v78_0 ^^^ v81_0)))
def v83_0 : Nat := v82_0
def v84_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v85_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v86_0 : Nat := (v84_0 ^^^ (v37_0 &&& (v84_0 ^^^ v85_0)))
def v87_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v88_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v89_0 : Nat := (v87_0 ^^^ (v37_0 &&& (v87_0 ^^^ v88_0)))
def v90_0 : Nat := (v86_0 ^^^ (v21_0 &&& (v86_0 ^^^ v89_0)))
def v91_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v92_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v93_0 : Nat := (v91_0 ^^^ (v37_0 &&& (v91_0 ^^^ v92_0)))
def v94_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v95_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v96_0 : Nat := (v94_0 ^^^ (v37_0 &&& (v94_0 ^^^ v95_0)))
def v97_0 : Nat := (v93_0 ^^^ (v21_0 &&& (v93_0 ^^^ v96_0)))
def v98_0 : Nat := (v90_0 ^^^ (v13_0 &&& (v90_0 ^^^ v97_0)))
def v99_0 : Nat := v98_0
def v100_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v101_0 : Nat := v100_0
def v102_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v103_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v104_0 : Nat := (v102_0 ^^^ (v13_0 &&& (v102_0 ^^^ v103_0)))
def v105_0 : Nat := v104_0
def v106_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v107_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v108_0 : Nat := (v106_0 ^^^ (v21_0 &&& (v106_0 ^^^ v107_0)))
def v109_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v110_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v111_0 : Nat := (v109_0 ^^^ (v21_0 &&& (v109_0 ^^^ v110_0)))
def v112_0 : Nat := (v108_0 ^^^ (v13_0 &&& (v108_0 ^^^ v111_0)))
def v113_0 : Nat := v112_0
def v114_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v115_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v116_0 : Nat := (v114_0 ^^^ (v37_0 &&& (v114_0 ^^^ v115_0)))
def v117_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v118_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v119_0 : Nat := (v117_0 ^^^ (v37_0 &&& (v117_0 ^^^ v118_0)))
def v120_0 : Nat := (v116_0 ^^^ (v21_0 &&& (v116_0 ^^^ v119_0)))
def v121_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v122_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v123_0 : Nat := (v121_0 ^^^ (v37_0 &&& (v121_0 ^^^ v122_0)))
def v124_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v125_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v126_0 : Nat := (v124_0 ^^^ (v37_0 &&& (v124_0 ^^^ v125_0)))
def v127_0 : Nat := (v123_0 ^^^ (v21_0 &&& (v123_0 ^^^ v126_0)))
def v128_0 : Nat := (v120_0 ^^^ (v13_0 &&& (v120_0 ^^^ v127_0)))
def v129_0 : Nat := v128_0
def v130_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v131_0 : Nat := v130_0
def v132_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v133_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v134_0 : Nat := (v132_0 ^^^ (v13_0 &&& (v132_0 ^^^ v133_0)))
def v135_0 : Nat := v134_0
def v136_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v137_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v138_0 : Nat := (v136_0 ^^^ (v21_0 &&& (v136_0 ^^^ v137_0)))
def v139_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v140_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v141_0 : Nat := (v139_0 ^^^ (v21_0 &&& (v139_0 ^^^ v140_0)))
def v142_0 : Nat := (v138_0 ^^^ (v13_0 &&& (v138_0 ^^^ v141_0)))
def v143_0 : Nat := v142_0
def v144_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v145_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v146_0 : Nat := (v144_0 ^^^ (v37_0 &&& (v144_0 ^^^ v145_0)))
def v147_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v148_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v149_0 : Nat := (v147_0 ^^^ (v37_0 &&& (v147_0 ^^^ v148_0)))
def v150_0 : Nat := (v146_0 ^^^ (v21_0 &&& (v146_0 ^^^ v149_0)))
def v151_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v152_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v153_0 : Nat := (v151_0 ^^^ (v37_0 &&& (v151_0 ^^^ v152_0)))
def v154_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v155_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v156_0 : Nat := (v154_0 ^^^ (v37_0 &&& (v154_0 ^^^ v155_0)))
def v157_0 : Nat := (v153_0 ^^^ (v21_0 &&& (v153_0 ^^^ v156_0)))
def v158_0 : Nat := (v150_0 ^^^ (v13_0 &&& (v150_0 ^^^ v157_0)))
def v159_0 : Nat := v158_0
def v160_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v161_0 : Nat := v160_0
def v162_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v163_0 : Nat := (v3_0 ^^^ (v21_0 &&& (v3_0 ^^^ v2_0)))
def v164_0 : Nat := (v162_0 ^^^ (v13_0 &&& (v162_0 ^^^ v163_0)))
def v165_0 : Nat := v164_0
def v166_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v167_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v168_0 : Nat := (v166_0 ^^^ (v21_0 &&& (v166_0 ^^^ v167_0)))
def v169_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v170_0 : Nat := (v3_0 ^^^ (v37_0 &&& (v3_0 ^^^ v2_0)))
def v171_0 : Nat := (v169_0 ^^^ (v21_0 &&& (v169_0 ^^^ v170_0)))
def v172_0 : Nat := (v168_0 ^^^ (v13_0 &&& (v168_0 ^^^ v171_0)))
def v173_0 : Nat := v172_0
def v174_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v175_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v176_0 : Nat := (v174_0 ^^^ (v37_0 &&& (v174_0 ^^^ v175_0)))
def v177_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v178_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v179_0 : Nat := (v177_0 ^^^ (v37_0 &&& (v177_0 ^^^ v178_0)))
def v180_0 : Nat := (v176_0 ^^^ (v21_0 &&& (v176_0 ^^^ v179_0)))
def v181_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v182_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v183_0 : Nat := (v181_0 ^^^ (v37_0 &&& (v181_0 ^^^ v182_0)))
def v184_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v185_0 : Nat := (v3_0 ^^^ (v39_0 &&& (v3_0 ^^^ v2_0)))
def v186_0 : Nat := (v184_0 ^^^ (v37_0 &&& (v184_0 ^^^ v185_0)))
def v187_0 : Nat := (v183_0 ^^^ (v21_0 &&& (v183_0 ^^^ v186_0)))
def v188_0 : Nat := (v180_0 ^^^ (v13_0 &&& (v180_0 ^^^ v187_0)))
def v189_0 : Nat := v188_0
def v190_0 : Nat := (v13_0 ^^^ 0xaaaa)
theorem j0 : (force 0xffff [v2_0] 1 v190_0 == 1) = true := by decide +kernel
def v192_0 : Nat := (v21_0 ^^^ 0xcccc)
theorem j1 : (force 0xffff [v2_0] 1 v192_0 == 1) = true := by decide +kernel
def v194_0 : Nat := (v37_0 ^^^ 0xf0f0)
theorem j2 : (force 0xffff [v2_0] 1 v194_0 == 1) = true := by decide +kernel
def v196_0 : Nat := (v39_0 ^^^ 0xff00)
theorem j3 : (force 0xffff [v2_0] 1 v196_0 == 1) = true := by decide +kernel
def v198_0 : Nat := (v41_0 ^^^ 0xaaaa)
theorem j4 : (force 0xffff [v2_0] 1 v198_0 == 1) = true := by decide +kernel
def v200_0 : Nat := (v45_0 ^^^ 0xcccc)
theorem j5 : (force 0xffff [v2_0] 1 v200_0 == 1) = true := by decide +kernel
def v202_0 : Nat := (v53_0 ^^^ 0xf0f0)
theorem j6 : (force 0xffff [v2_0] 1 v202_0 == 1) = true := by decide +kernel
def v204_0 : Nat := (v69_0 ^^^ 0xff00)
theorem j7 : (force 0xffff [v2_0] 1 v204_0 == 1) = true := by decide +kernel
def v206_0 : Nat := (v71_0 ^^^ 0xaaaa)
theorem j8 : (force 0xffff [v2_0] 1 v206_0 == 1) = true := by decide +kernel
def v208_0 : Nat := (v75_0 ^^^ 0xcccc)
theorem j9 : (force 0xffff [v2_0] 1 v208_0 == 1) = true := by decide +kernel
def v210_0 : Nat := (v83_0 ^^^ 0xf0f0)
theorem j10 : (force 0xffff [v2_0] 1 v210_0 == 1) = true := by decide +kernel
def v212_0 : Nat := (v99_0 ^^^ 0xff00)
theorem j11 : (force 0xffff [v2_0] 1 v212_0 == 1) = true := by decide +kernel
def v214_0 : Nat := (v101_0 ^^^ 0xaaaa)
theorem j12 : (force 0xffff [v2_0] 1 v214_0 == 1) = true := by decide +kernel
def v216_0 : Nat := (v105_0 ^^^ 0xcccc)
theorem j13 : (force 0xffff [v2_0] 1 v216_0 == 1) = true := by decide +kernel
def v218_0 : Nat := (v113_0 ^^^ 0xf0f0)
theorem j14 : (force 0xffff [v2_0] 1 v218_0 == 1) = true := by decide +kernel
def v220_0 : Nat := (v129_0 ^^^ 0xff00)
theorem j15 : (force 0xffff [v2_0] 1 v220_0 == 1) = true := by decide +kernel
def v222_0 : Nat := (v131_0 ^^^ 0xaaaa)
theorem j16 : (force 0xffff [v2_0] 1 v222_0 == 1) = true := by decide +kernel
def v224_0 : Nat := (v135_0 ^^^ 0xcccc)
theorem j17 : (force 0xffff [v2_0] 1 v224_0 == 1) = true := by decide +kernel
def v226_0 : Nat := (v143_0 ^^^ 0xf0f0)
theorem j18 : (force 0xffff [v2_0] 1 v226_0 == 1) = true := by decide +kernel
def v228_0 : Nat := (v159_0 ^^^ 0xff00)
theorem j19 : (force 0xffff [v2_0] 1 v228_0 == 1) = true := by decide +kernel
def v230_0 : Nat := (v161_0 ^^^ 0xaaaa)
theorem j20 : (force 0xffff [v2_0] 1 v230_0 == 1) = true := by decide +kernel
def v232_0 : Nat := (v165_0 ^^^ 0xcccc)
theorem j21 : (force 0xffff [v2_0] 1 v232_0 == 1) = true := by decide +kernel
def v234_0 : Nat := (v173_0 ^^^ 0xf0f0)
theorem j22 : (force 0xffff [v2_0] 1 v234_0 == 1) = true := by decide +kernel
def v236_0 : Nat := (v189_0 ^^^ 0xff00)
theorem j23 : (force 0xffff [v2_0] 1 v236_0 == 1) = true := by decide +kernel
def v238_0 : Nat := 0xaaaa
def v238_1 : Nat := 0xcccc
def v238_2 : Nat := 0xf0f0
def v238_3 : Nat := 0xff00
theorem j24 : covers 0xffff [v41_0,v45_0,v53_0,v69_0] [v238_0,v238_1,v238_2,v238_3] = true := by decide +kernel
theorem j25 : covers 0xffff [v238_0,v238_1,v238_2,v238_3] [v41_0,v45_0,v53_0,v69_0] = true := by decide +kernel
def v241_0 : Nat := 0xaaaa
def v241_1 : Nat := 0xcccc
def v241_2 : Nat := 0xf0f0
def v241_3 : Nat := 0xff00
theorem j26 : covers 0xffff [v71_0,v75_0,v83_0,v99_0] [v241_0,v241_1,v241_2,v241_3] = true := by decide +kernel
theorem j27 : covers 0xffff [v241_0,v241_1,v241_2,v241_3] [v71_0,v75_0,v83_0,v99_0] = true := by decide +kernel
def v244_0 : Nat := 0xaaaa
def v244_1 : Nat := 0xcccc
def v244_2 : Nat := 0xf0f0
def v244_3 : Nat := 0xff00
theorem j28 : covers 0xffff [v101_0,v105_0,v113_0,v129_0] [v244_0,v244_1,v244_2,v244_3] = true := by decide +kernel
theorem j29 : covers 0xffff [v244_0,v244_1,v244_2,v244_3] [v101_0,v105_0,v113_0,v129_0] = true := by decide +kernel
def v247_0 : Nat := 0xaaaa
def v247_1 : Nat := 0xcccc
def v247_2 : Nat := 0xf0f0
def v247_3 : Nat := 0xff00
theorem j30 : covers 0xffff [v131_0,v135_0,v143_0,v159_0] [v247_0,v247_1,v247_2,v247_3] = true := by decide +kernel
theorem j31 : covers 0xffff [v247_0,v247_1,v247_2,v247_3] [v131_0,v135_0,v143_0,v159_0] = true := by decide +kernel
def v250_0 : Nat := 0xaaaa
def v250_1 : Nat := 0xcccc
def v250_2 : Nat := 0xf0f0
def v250_3 : Nat := 0xff00
theorem j32 : covers 0xffff [v161_0,v165_0,v173_0,v189_0] [v250_0,v250_1,v250_2,v250_3] = true := by decide +kernel
theorem j33 : covers 0xffff [v250_0,v250_1,v250_2,v250_3] [v161_0,v165_0,v173_0,v189_0] = true := by decide +kernel
end U26S5f4900c4370299f836eb7fa5e5076a1c3b3b2011a99119ac07793766f8802e8e
namespace U27Sf95810484bc694e8939a86d32ab218613698c7f63dd1538195efa1c898d9f485
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 56
def v5_0 : Nat := 9
def v6_0 : Nat := 18
def v7_0 : Nat := 0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v14_0 ^^^ (v5_0 &&& (v14_0 ^^^ v2_0)))
def v16_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v15_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v17_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v13_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v17_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v13_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v13_0 ^^^ 36)
theorem j0 : (force 63 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v17_0 ^^^ 24)
theorem j1 : (force 63 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v19_0 ^^^ 36)
theorem j2 : (force 63 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v22_0 ^^^ 24)
theorem j3 : (force 63 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v25_0 ^^^ 24)
theorem j4 : (force 63 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := 36
theorem j5 : covers 63 [v19_0] [v36_0] = true := by decide +kernel
theorem j6 : covers 63 [v36_0] [v19_0] = true := by decide +kernel
def v39_0 : Nat := 24
theorem j7 : covers 63 [v22_0] [v39_0] = true := by decide +kernel
theorem j8 : covers 63 [v39_0] [v22_0] = true := by decide +kernel
def v42_0 : Nat := 24
theorem j9 : covers 63 [v25_0] [v42_0] = true := by decide +kernel
theorem j10 : covers 63 [v42_0] [v25_0] = true := by decide +kernel
end U27Sf95810484bc694e8939a86d32ab218613698c7f63dd1538195efa1c898d9f485
namespace U28Sd7bf73bad8b4662876c0a1aa470378f8311a3f455c0b2a26de01c8200727352d
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 252
def v5_0 : Nat := 250
def v6_0 : Nat := 240
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v15_0 ^^^ (v12_0 &&& (v15_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v18_0 ^^^ (v12_0 &&& (v18_0 ^^^ v2_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v10_0 ^^^ 8)
theorem j0 : (force 255 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v12_0 ^^^ 240)
theorem j1 : (force 255 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v14_0 ^^^ 240)
theorem j2 : (force 255 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v17_0 ^^^ 248)
theorem j3 : (force 255 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v20_0 ^^^ 248)
theorem j4 : (force 255 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := 240
theorem j5 : covers 255 [v14_0] [v31_0] = true := by decide +kernel
theorem j6 : covers 255 [v31_0] [v14_0] = true := by decide +kernel
def v34_0 : Nat := 248
theorem j7 : covers 255 [v17_0] [v34_0] = true := by decide +kernel
theorem j8 : covers 255 [v34_0] [v17_0] = true := by decide +kernel
def v37_0 : Nat := 248
theorem j9 : covers 255 [v20_0] [v37_0] = true := by decide +kernel
theorem j10 : covers 255 [v37_0] [v20_0] = true := by decide +kernel
end U28Sd7bf73bad8b4662876c0a1aa470378f8311a3f455c0b2a26de01c8200727352d
namespace U29S166d5fecc87a4c995556ee920e9396befd36181f732ab972cb6684ee177ac363
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 6
def v6_0 : Nat := 0
def v7_0 : Nat := 4
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v12_0 ^^^ (v5_0 &&& (v12_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v2_0 ^^^ (v15_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v16_0 ^^^ (v11_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v20_0 ^^^ (v11_0 &&& (v20_0 ^^^ v21_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v11_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v15_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 6)
theorem j2 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v23_0 ^^^ 12)
theorem j3 : (force 15 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := 6
theorem j4 : covers 15 [v19_0] [v32_0] = true := by decide +kernel
theorem j5 : covers 15 [v32_0] [v19_0] = true := by decide +kernel
def v35_0 : Nat := 12
theorem j6 : covers 15 [v23_0] [v35_0] = true := by decide +kernel
theorem j7 : covers 15 [v35_0] [v23_0] = true := by decide +kernel
end U29S166d5fecc87a4c995556ee920e9396befd36181f732ab972cb6684ee177ac363
namespace U30S0bb3d49152970e36c5b27922c99e73f7aeca4ae38cbabf7ac78b61faafa12d64
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0x5a5a
def v5_0 : Nat := 0
def v6_0 : Nat := 0x9696
def v7_0 : Nat := 0x9696
def v8_0 : Nat := 0xff00
def v9_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v9_0 ^^^ (v6_0 &&& (v9_0 ^^^ v10_0)))
def v12_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v13_0)))
def v15_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v14_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v16_0 ^^^ 0xff00)
theorem j0 : (force 0xffff [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v18_0 ^^^ 0xff00)
theorem j1 : (force 0xffff [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v20_0 ^^^ 0xff00)
theorem j2 : (force 0xffff [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v22_0 ^^^ 0xff00)
theorem j3 : (force 0xffff [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := 0xff00
theorem j4 : covers 0xffff [v18_0] [v31_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v31_0] [v18_0] = true := by decide +kernel
def v34_0 : Nat := 0xff00
theorem j6 : covers 0xffff [v20_0] [v34_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v34_0] [v20_0] = true := by decide +kernel
def v37_0 : Nat := 0xff00
theorem j8 : covers 0xffff [v22_0] [v37_0] = true := by decide +kernel
theorem j9 : covers 0xffff [v37_0] [v22_0] = true := by decide +kernel
end U30S0bb3d49152970e36c5b27922c99e73f7aeca4ae38cbabf7ac78b61faafa12d64
namespace U31S50ef21c72bf557afd53628645e663b5d397abe60257e6988b9c398a5b78d65ff
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 3
def v6_0 : Nat := 13
def v7_0 : Nat := 8
def v8_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v14_0 ^^^ (v11_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v11_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v13_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v17_0 ^^^ 12)
theorem j2 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 10)
theorem j3 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v21_0 ^^^ 10)
theorem j4 : (force 15 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := 12
theorem j5 : covers 15 [v17_0] [v32_0] = true := by decide +kernel
theorem j6 : covers 15 [v32_0] [v17_0] = true := by decide +kernel
def v35_0 : Nat := 10
theorem j7 : covers 15 [v19_0] [v35_0] = true := by decide +kernel
theorem j8 : covers 15 [v35_0] [v19_0] = true := by decide +kernel
def v38_0 : Nat := 10
theorem j9 : covers 15 [v21_0] [v38_0] = true := by decide +kernel
theorem j10 : covers 15 [v38_0] [v21_0] = true := by decide +kernel
end U31S50ef21c72bf557afd53628645e663b5d397abe60257e6988b9c398a5b78d65ff
namespace U32S3bd050aa94df78348bc740102e80f1417cde6d6ff9905bb2315b51afc9ee342d
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 3
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v7_0)))
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v12_0)))
def v14_0 : Nat := (v13_0 ^^^ (v4_0 &&& (v13_0 ^^^ v3_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v16_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v19_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v22_0 ^^^ (v11_0 &&& (v22_0 ^^^ v2_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v25_0 ^^^ (v11_0 &&& (v25_0 ^^^ v3_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v11_0 ^^^ 22)
theorem j0 : (force 31 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v15_0 ^^^ 24)
theorem j1 : (force 31 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v18_0 ^^^ 16)
theorem j2 : (force 31 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v21_0 ^^^ 16)
theorem j3 : (force 31 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v24_0 ^^^ 30)
theorem j4 : (force 31 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v27_0 ^^^ 8)
theorem j5 : (force 31 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := 16
theorem j6 : covers 31 [v18_0] [v40_0] = true := by decide +kernel
theorem j7 : covers 31 [v40_0] [v18_0] = true := by decide +kernel
def v43_0 : Nat := 16
theorem j8 : covers 31 [v21_0] [v43_0] = true := by decide +kernel
theorem j9 : covers 31 [v43_0] [v21_0] = true := by decide +kernel
def v46_0 : Nat := 30
theorem j10 : covers 31 [v24_0] [v46_0] = true := by decide +kernel
theorem j11 : covers 31 [v46_0] [v24_0] = true := by decide +kernel
def v49_0 : Nat := 8
theorem j12 : covers 31 [v27_0] [v49_0] = true := by decide +kernel
theorem j13 : covers 31 [v49_0] [v27_0] = true := by decide +kernel
end U32S3bd050aa94df78348bc740102e80f1417cde6d6ff9905bb2315b51afc9ee342d
namespace U33S7129dd31b9034375eb8ef4728340fec81776db7fcff903bd7e57986ae1c8ac80
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 13
def v6_0 : Nat := 3
def v7_0 : Nat := 8
def v8_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v3_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v10_0 ^^^ 4)
theorem j0 : (force 15 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := 4
theorem j2 : covers 15 [v12_0] [v17_0] = true := by decide +kernel
theorem j3 : covers 15 [v17_0] [v12_0] = true := by decide +kernel
end U33S7129dd31b9034375eb8ef4728340fec81776db7fcff903bd7e57986ae1c8ac80
namespace U34Sb5ad170a161abb264234b682260c3d1722628f5872c61b061e19c5a2c6de2e97
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 22
def v5_0 : Nat := 24
def v6_0 : Nat := 4
def v7_0 : Nat := 0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v2_0)))
def v10_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v12_0 ^^^ (v5_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v16_0 ^^^ (v11_0 &&& (v16_0 ^^^ v2_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v19_0 ^^^ (v11_0 &&& (v19_0 ^^^ v3_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v11_0 ^^^ 18)
theorem j0 : (force 31 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v15_0 ^^^ 4)
theorem j1 : (force 31 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v18_0 ^^^ 22)
theorem j2 : (force 31 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v21_0 ^^^ 4)
theorem j3 : (force 31 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := 22
theorem j4 : covers 31 [v18_0] [v30_0] = true := by decide +kernel
theorem j5 : covers 31 [v30_0] [v18_0] = true := by decide +kernel
def v33_0 : Nat := 4
theorem j6 : covers 31 [v21_0] [v33_0] = true := by decide +kernel
theorem j7 : covers 31 [v33_0] [v21_0] = true := by decide +kernel
end U34Sb5ad170a161abb264234b682260c3d1722628f5872c61b061e19c5a2c6de2e97
namespace U35S5c3fa0072ce558d92eff093b1828b03b1cd00b6f1096f63ee6cdc32038b29682
def v2_0 : Nat := 0xffffffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xffff00
def v5_0 : Nat := 0xf0f0f0f0
def v6_0 : Nat := 0xcccccccc
def v7_0 : Nat := 0xaa5555aa
def v8_0 : Nat := 0xffff0000
def v9_0 : Nat := 0xff00ff00
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v6_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v14_0 ^^^ (v6_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := (v13_0 ^^^ (v5_0 &&& (v13_0 ^^^ v16_0)))
def v18_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v19_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v20_0 : Nat := (v18_0 ^^^ (v6_0 &&& (v18_0 ^^^ v19_0)))
def v21_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v22_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v23_0 : Nat := (v21_0 ^^^ (v6_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := (v20_0 ^^^ (v5_0 &&& (v20_0 ^^^ v23_0)))
def v25_0 : Nat := (v17_0 ^^^ (v4_0 &&& (v17_0 ^^^ v24_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v3_0 ^^^ (v26_0 &&& (v3_0 ^^^ v2_0)))
def v28_0 : Nat := v27_0
def v29_0 : Nat := (v3_0 ^^^ (v26_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v3_0 ^^^ (v26_0 &&& (v3_0 ^^^ v2_0)))
def v32_0 : Nat := v31_0
def v33_0 : Nat := (v26_0 ^^^ 0xaaaaaaaa)
theorem j0 : (force 0xffffffff [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v28_0 ^^^ 0xaaaaaaaa)
theorem j1 : (force 0xffffffff [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v30_0 ^^^ 0xaaaaaaaa)
theorem j2 : (force 0xffffffff [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v32_0 ^^^ 0xaaaaaaaa)
theorem j3 : (force 0xffffffff [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := 0xaaaaaaaa
theorem j4 : covers 0xffffffff [v28_0] [v41_0] = true := by decide +kernel
theorem j5 : covers 0xffffffff [v41_0] [v28_0] = true := by decide +kernel
def v44_0 : Nat := 0xaaaaaaaa
theorem j6 : covers 0xffffffff [v30_0] [v44_0] = true := by decide +kernel
theorem j7 : covers 0xffffffff [v44_0] [v30_0] = true := by decide +kernel
def v47_0 : Nat := 0xaaaaaaaa
theorem j8 : covers 0xffffffff [v32_0] [v47_0] = true := by decide +kernel
theorem j9 : covers 0xffffffff [v47_0] [v32_0] = true := by decide +kernel
end U35S5c3fa0072ce558d92eff093b1828b03b1cd00b6f1096f63ee6cdc32038b29682
namespace U36Seb33def2315f784867b0f01ce569ba8ab3d54f6c6716c19f8b7844b08d5618a9
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0
def v5_0 : Nat := 4
def v6_0 : Nat := 16
def v7_0 : Nat := 8
def v8_0 : Nat := 32
def v9_0 : Nat := 2
def v10_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v10_0 ^^^ (v8_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := (v11_0 ^^^ (v7_0 &&& (v11_0 ^^^ v3_0)))
def v13_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := (v13_0 ^^^ (v5_0 &&& (v13_0 ^^^ v3_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v16_0 ^^^ (v7_0 &&& (v16_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v6_0 &&& (v17_0 ^^^ v2_0)))
def v19_0 : Nat := (v18_0 ^^^ (v5_0 &&& (v18_0 ^^^ v2_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v20_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v20_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v15_0 ^^^ 2)
theorem j0 : (force 63 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v20_0 ^^^ 60)
theorem j1 : (force 63 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v22_0 ^^^ 60)
theorem j2 : (force 63 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v25_0 ^^^ 2)
theorem j3 : (force 63 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := 60
theorem j4 : covers 63 [v22_0] [v34_0] = true := by decide +kernel
theorem j5 : covers 63 [v34_0] [v22_0] = true := by decide +kernel
def v37_0 : Nat := 2
theorem j6 : covers 63 [v25_0] [v37_0] = true := by decide +kernel
theorem j7 : covers 63 [v37_0] [v25_0] = true := by decide +kernel
end U36Seb33def2315f784867b0f01ce569ba8ab3d54f6c6716c19f8b7844b08d5618a9
namespace U37S08c53ddd78451102989a76365715ecbd1096a3eb1c99f026d94b024630883356
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 48
def v5_0 : Nat := 192
def v6_0 : Nat := 3
def v7_0 : Nat := 12
def v8_0 : Nat := 170
def v9_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := (v11_0 ^^^ (v5_0 &&& (v11_0 ^^^ v3_0)))
def v13_0 : Nat := (v12_0 ^^^ (v4_0 &&& (v12_0 ^^^ v2_0)))
def v14_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v14_0 ^^^ (v5_0 &&& (v14_0 ^^^ v3_0)))
def v16_0 : Nat := (v15_0 ^^^ (v4_0 &&& (v15_0 ^^^ v2_0)))
def v17_0 : Nat := (v13_0 ^^^ (v8_0 &&& (v13_0 ^^^ v16_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v19_0 ^^^ (v10_0 &&& (v19_0 ^^^ v20_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v10_0 ^^^ 170)
theorem j0 : (force 255 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v18_0 ^^^ 60)
theorem j1 : (force 255 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v22_0 ^^^ 60)
theorem j2 : (force 255 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v24_0 ^^^ 170)
theorem j3 : (force 255 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := 60
theorem j4 : covers 255 [v22_0] [v33_0] = true := by decide +kernel
theorem j5 : covers 255 [v33_0] [v22_0] = true := by decide +kernel
def v36_0 : Nat := 170
theorem j6 : covers 255 [v24_0] [v36_0] = true := by decide +kernel
theorem j7 : covers 255 [v36_0] [v24_0] = true := by decide +kernel
end U37S08c53ddd78451102989a76365715ecbd1096a3eb1c99f026d94b024630883356
namespace U38S62f143b51923fbf9c4c26b90cc2ea371d89fe81ea93a4daaac65a1760b0fce65
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 48
def v5_0 : Nat := 62
def v6_0 : Nat := 0
def v7_0 : Nat := 2
def v8_0 : Nat := 4
def v9_0 : Nat := 8
def v10_0 : Nat := 32
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v14_0 &&& (v17_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v20_0 ^^^ (v14_0 &&& (v20_0 ^^^ v21_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := (v24_0 ^^^ (v14_0 &&& (v24_0 ^^^ v3_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v14_0 ^^^ 46)
theorem j0 : (force 63 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v16_0 ^^^ 48)
theorem j1 : (force 63 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v19_0 ^^^ 62)
theorem j2 : (force 63 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v23_0 ^^^ 48)
theorem j3 : (force 63 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v26_0 ^^^ 16)
theorem j4 : (force 63 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := 62
theorem j5 : covers 63 [v19_0] [v37_0] = true := by decide +kernel
theorem j6 : covers 63 [v37_0] [v19_0] = true := by decide +kernel
def v40_0 : Nat := 48
theorem j7 : covers 63 [v23_0] [v40_0] = true := by decide +kernel
theorem j8 : covers 63 [v40_0] [v23_0] = true := by decide +kernel
def v43_0 : Nat := 16
theorem j9 : covers 63 [v26_0] [v43_0] = true := by decide +kernel
theorem j10 : covers 63 [v43_0] [v26_0] = true := by decide +kernel
end U38S62f143b51923fbf9c4c26b90cc2ea371d89fe81ea93a4daaac65a1760b0fce65
namespace U39S08bc4cc0dc360cd494e10cae8345f00aee18b78840df3e617658b01a7cbfbe27
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0
def v5_0 : Nat := 0
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := 0
def v9_0 : Nat := 0
def v10_0 : Nat := 10
def v11_0 : Nat := 0
def v12_0 : Nat := 15
def v13_0 : Nat := 8
def v14_0 : Nat := (v2_0 ^^^ (v13_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v14_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v16_0 &&& (v20_0 ^^^ v2_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v16_0 &&& (v23_0 ^^^ v2_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v16_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v28_0 ^^^ (v16_0 &&& (v28_0 ^^^ v3_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v16_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v19_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v22_0 ^^^ 10)
theorem j2 : (force 15 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v25_0 ^^^ 10)
theorem j3 : (force 15 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v27_0 ^^^ 2)
theorem j4 : (force 15 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v30_0 ^^^ 8)
theorem j5 : (force 15 [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := 10
theorem j6 : covers 15 [v22_0] [v43_0] = true := by decide +kernel
theorem j7 : covers 15 [v43_0] [v22_0] = true := by decide +kernel
def v46_0 : Nat := 10
theorem j8 : covers 15 [v25_0] [v46_0] = true := by decide +kernel
theorem j9 : covers 15 [v46_0] [v25_0] = true := by decide +kernel
def v49_0 : Nat := 2
def v49_1 : Nat := 8
theorem j10 : covers 15 [v27_0,v30_0] [v49_0,v49_1] = true := by decide +kernel
theorem j11 : covers 15 [v49_0,v49_1] [v27_0,v30_0] = true := by decide +kernel
end U39S08bc4cc0dc360cd494e10cae8345f00aee18b78840df3e617658b01a7cbfbe27
namespace U40Sb0e88c47152c768411131fd71dfa8f99639737f4cbecbbbbf870c46d544fc8c8
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 5
def v6_0 : Nat := 0
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v3_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v14_0 ^^^ (v11_0 &&& (v14_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v9_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v11_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v13_0 ^^^ 12)
theorem j2 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 14)
theorem j3 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 12
theorem j4 : covers 15 [v13_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 15 [v25_0] [v13_0] = true := by decide +kernel
def v28_0 : Nat := 14
theorem j6 : covers 15 [v16_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 15 [v28_0] [v16_0] = true := by decide +kernel
end U40Sb0e88c47152c768411131fd71dfa8f99639737f4cbecbbbbf870c46d544fc8c8
namespace U41S13fd22f7054dd1b544c2d9d67c847753b83dbc76e6727a1eed6dd94c198970f8
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 119
def v5_0 : Nat := 204
def v6_0 : Nat := 170
def v7_0 : Nat := 240
def v8_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v6_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v12_0)))
def v14_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v15_0 ^^^ 240)
theorem j0 : (force 255 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v17_0 ^^^ 240)
theorem j1 : (force 255 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v19_0 ^^^ 240)
theorem j2 : (force 255 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := 240
theorem j3 : covers 255 [v17_0] [v26_0] = true := by decide +kernel
theorem j4 : covers 255 [v26_0] [v17_0] = true := by decide +kernel
def v29_0 : Nat := 240
theorem j5 : covers 255 [v19_0] [v29_0] = true := by decide +kernel
theorem j6 : covers 255 [v29_0] [v19_0] = true := by decide +kernel
end U41S13fd22f7054dd1b544c2d9d67c847753b83dbc76e6727a1eed6dd94c198970f8
namespace U42S6dafd843164b3c420c9103b814a9a7a8e9aa8a58f8e3c63ed6c21e0292ac27f4
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 238
def v5_0 : Nat := 187
def v6_0 : Nat := 1
def v7_0 : Nat := 119
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v3_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v14_0 ^^^ (v10_0 &&& (v14_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v10_0 &&& (v17_0 ^^^ v3_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v10_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v10_0 ^^^ 238)
theorem j0 : (force 255 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := (v13_0 ^^^ 16)
theorem j1 : (force 255 [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v16_0 ^^^ 254)
theorem j2 : (force 255 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v19_0 ^^^ 16)
theorem j3 : (force 255 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v22_0 ^^^ 16)
theorem j4 : (force 255 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := 254
theorem j5 : covers 255 [v16_0] [v33_0] = true := by decide +kernel
theorem j6 : covers 255 [v33_0] [v16_0] = true := by decide +kernel
def v36_0 : Nat := 16
theorem j7 : covers 255 [v19_0] [v36_0] = true := by decide +kernel
theorem j8 : covers 255 [v36_0] [v19_0] = true := by decide +kernel
def v39_0 : Nat := 16
theorem j9 : covers 255 [v22_0] [v39_0] = true := by decide +kernel
theorem j10 : covers 255 [v39_0] [v22_0] = true := by decide +kernel
end U42S6dafd843164b3c420c9103b814a9a7a8e9aa8a58f8e3c63ed6c21e0292ac27f4
namespace U43S4c01567988bb977695690da55a8f4aaefde60425b60c554e247ea3309a8c2a05
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 150
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := (v11_0 ^^^ (v5_0 &&& (v11_0 ^^^ v3_0)))
def v13_0 : Nat := (v10_0 ^^^ (v4_0 &&& (v10_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v15_0)))
def v17_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v16_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v19_0 ^^^ (v14_0 &&& (v19_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v22_0 ^^^ (v14_0 &&& (v22_0 ^^^ v2_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v25_0 ^^^ (v14_0 &&& (v25_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v3_0 ^^^ (v18_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v28_0 ^^^ (v14_0 &&& (v28_0 ^^^ v3_0)))
def v30_0 : Nat := v29_0
def v31_0 : Nat := (v14_0 ^^^ 112)
theorem j0 : (force 255 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v18_0 ^^^ 128)
theorem j1 : (force 255 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v21_0 ^^^ 240)
theorem j2 : (force 255 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v24_0 ^^^ 240)
theorem j3 : (force 255 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := (v27_0 ^^^ 240)
theorem j4 : (force 255 [v2_0] 1 v39_0 == 1) = true := by decide +kernel
def v41_0 : Nat := (v30_0 ^^^ 128)
theorem j5 : (force 255 [v2_0] 1 v41_0 == 1) = true := by decide +kernel
def v43_0 : Nat := 240
theorem j6 : covers 255 [v21_0] [v43_0] = true := by decide +kernel
theorem j7 : covers 255 [v43_0] [v21_0] = true := by decide +kernel
def v46_0 : Nat := 240
theorem j8 : covers 255 [v24_0] [v46_0] = true := by decide +kernel
theorem j9 : covers 255 [v46_0] [v24_0] = true := by decide +kernel
def v49_0 : Nat := 240
theorem j10 : covers 255 [v27_0] [v49_0] = true := by decide +kernel
theorem j11 : covers 255 [v49_0] [v27_0] = true := by decide +kernel
def v52_0 : Nat := 128
theorem j12 : covers 255 [v30_0] [v52_0] = true := by decide +kernel
theorem j13 : covers 255 [v52_0] [v30_0] = true := by decide +kernel
end U43S4c01567988bb977695690da55a8f4aaefde60425b60c554e247ea3309a8c2a05
namespace U44S68196e6b029c9147f3343324914c12ee79f07f0e5f63a8a708fb2ac95a432178
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 6
def v6_0 : Nat := 15
def v7_0 : Nat := 42
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v13_0 : Nat := (v12_0 ^^^ (v4_0 &&& (v12_0 ^^^ v2_0)))
def v14_0 : Nat := (v11_0 ^^^ (v7_0 &&& (v11_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v2_0 ^^^ (v15_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v16_0 ^^^ (v10_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v10_0 ^^^ 42)
theorem j0 : (force 63 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v15_0 ^^^ 44)
theorem j1 : (force 63 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v19_0 ^^^ 6)
theorem j2 : (force 63 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v21_0 ^^^ 42)
theorem j3 : (force 63 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := 6
theorem j4 : covers 63 [v19_0] [v30_0] = true := by decide +kernel
theorem j5 : covers 63 [v30_0] [v19_0] = true := by decide +kernel
def v33_0 : Nat := 42
theorem j6 : covers 63 [v21_0] [v33_0] = true := by decide +kernel
theorem j7 : covers 63 [v33_0] [v21_0] = true := by decide +kernel
end U44S68196e6b029c9147f3343324914c12ee79f07f0e5f63a8a708fb2ac95a432178
namespace U45Sca88e5d2086c4be6cb9c9f09a26014d41a8ec57cda6b35e09056f01e74b63faa
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 24
def v5_0 : Nat := 28
def v6_0 : Nat := 12
def v7_0 : Nat := 24
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v3_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v14_0 ^^^ (v13_0 &&& (v14_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v17_0 ^^^ (v13_0 &&& (v17_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v13_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v13_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v11_0 ^^^ 4)
theorem j0 : (force 31 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v13_0 ^^^ 24)
theorem j1 : (force 31 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v16_0 ^^^ 28)
theorem j2 : (force 31 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v19_0 ^^^ 28)
theorem j3 : (force 31 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v22_0 ^^^ 4)
theorem j4 : (force 31 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v25_0 ^^^ 4)
theorem j5 : (force 31 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := 28
theorem j6 : covers 31 [v16_0] [v38_0] = true := by decide +kernel
theorem j7 : covers 31 [v38_0] [v16_0] = true := by decide +kernel
def v41_0 : Nat := 28
theorem j8 : covers 31 [v19_0] [v41_0] = true := by decide +kernel
theorem j9 : covers 31 [v41_0] [v19_0] = true := by decide +kernel
def v44_0 : Nat := 4
theorem j10 : covers 31 [v22_0] [v44_0] = true := by decide +kernel
theorem j11 : covers 31 [v44_0] [v22_0] = true := by decide +kernel
def v47_0 : Nat := 4
theorem j12 : covers 31 [v25_0] [v47_0] = true := by decide +kernel
theorem j13 : covers 31 [v47_0] [v25_0] = true := by decide +kernel
end U45Sca88e5d2086c4be6cb9c9f09a26014d41a8ec57cda6b35e09056f01e74b63faa
namespace U46S6f6e9087c2797c02c948a0a599ee1f6205270436c9ddf5c3d778369c81cc3b54
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := 204
def v6_0 : Nat := 178
def v7_0 : Nat := 40
def v8_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v3_0)))
def v12_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v14_0)))
def v16_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v17_0 : Nat := (v16_0 ^^^ (v5_0 &&& (v16_0 ^^^ v3_0)))
def v18_0 : Nat := (v15_0 ^^^ (v4_0 &&& (v15_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v13_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v23_0 ^^^ (v13_0 &&& (v23_0 ^^^ v2_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v13_0 ^^^ 36)
theorem j0 : (force 255 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 24)
theorem j1 : (force 255 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v22_0 ^^^ 24)
theorem j2 : (force 255 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v25_0 ^^^ 60)
theorem j3 : (force 255 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := 24
theorem j4 : covers 255 [v22_0] [v34_0] = true := by decide +kernel
theorem j5 : covers 255 [v34_0] [v22_0] = true := by decide +kernel
def v37_0 : Nat := 60
theorem j6 : covers 255 [v25_0] [v37_0] = true := by decide +kernel
theorem j7 : covers 255 [v37_0] [v25_0] = true := by decide +kernel
end U46S6f6e9087c2797c02c948a0a599ee1f6205270436c9ddf5c3d778369c81cc3b54
namespace U47S7cdebc8911635c3ebac4566b13e4176aa6b0dad4afaa8026acd72a00e4a2cee8
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0x6ca0
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := (v12_0 ^^^ (v5_0 &&& (v12_0 ^^^ v13_0)))
def v15_0 : Nat := (v11_0 ^^^ (v4_0 &&& (v11_0 ^^^ v14_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v17_0 ^^^ (v16_0 &&& (v17_0 ^^^ v18_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v3_0)))
def v23_0 : Nat := (v21_0 ^^^ (v16_0 &&& (v21_0 ^^^ v22_0)))
def v24_0 : Nat := v23_0
def v25_0 : Nat := (v9_0 ^^^ 0x8888)
theorem j0 : (force 0xffff [v2_0] 1 v25_0 == 1) = true := by decide +kernel
def v27_0 : Nat := (v16_0 ^^^ 0x6ca0)
theorem j1 : (force 0xffff [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v20_0 ^^^ 0x8888)
theorem j2 : (force 0xffff [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v24_0 ^^^ 0xe428)
theorem j3 : (force 0xffff [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := 0x8888
theorem j4 : covers 0xffff [v20_0] [v33_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v33_0] [v20_0] = true := by decide +kernel
def v36_0 : Nat := 0xe428
theorem j6 : covers 0xffff [v24_0] [v36_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v36_0] [v24_0] = true := by decide +kernel
end U47S7cdebc8911635c3ebac4566b13e4176aa6b0dad4afaa8026acd72a00e4a2cee8
namespace U48Sdc9ac843861517ce7a2def777f7f1ab72799ae6503e39a5f187db674cfa4f9bc
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 150
def v5_0 : Nat := 170
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v10_0 ^^^ 60)
theorem j0 : (force 255 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v12_0 ^^^ 60)
theorem j1 : (force 255 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v14_0 ^^^ 60)
theorem j2 : (force 255 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := 60
theorem j3 : covers 255 [v12_0] [v21_0] = true := by decide +kernel
theorem j4 : covers 255 [v21_0] [v12_0] = true := by decide +kernel
def v24_0 : Nat := 60
theorem j5 : covers 255 [v14_0] [v24_0] = true := by decide +kernel
theorem j6 : covers 255 [v24_0] [v14_0] = true := by decide +kernel
end U48Sdc9ac843861517ce7a2def777f7f1ab72799ae6503e39a5f187db674cfa4f9bc
namespace U49S26a058ce230ffc4ae2174bc77f285e53ed76be9f8450c7683b40944c26c794d3
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 0
def v6_0 : Nat := 0
def v7_0 : Nat := 14
def v8_0 : Nat := 11
def v9_0 : Nat := 15
def v10_0 : Nat := 0
def v11_0 : Nat := 10
def v12_0 : Nat := 10
def v13_0 : Nat := 6
def v14_0 : Nat := 0
def v15_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v15_0 ^^^ (v11_0 &&& (v15_0 ^^^ v3_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v2_0 ^^^ (v13_0 &&& (v2_0 ^^^ v3_0)))
def v19_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v18_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v20_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v21_0 ^^^ (v17_0 &&& (v21_0 ^^^ v3_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v20_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := (v24_0 ^^^ (v17_0 &&& (v24_0 ^^^ v3_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v3_0 ^^^ (v20_0 &&& (v3_0 ^^^ v2_0)))
def v28_0 : Nat := (v27_0 ^^^ (v17_0 &&& (v27_0 ^^^ v2_0)))
def v29_0 : Nat := v28_0
def v30_0 : Nat := (v17_0 ^^^ 4)
theorem j0 : (force 15 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v20_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v23_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v26_0 ^^^ 8)
theorem j3 : (force 15 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v29_0 ^^^ 12)
theorem j4 : (force 15 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := 8
theorem j5 : covers 15 [v23_0] [v40_0] = true := by decide +kernel
theorem j6 : covers 15 [v40_0] [v23_0] = true := by decide +kernel
def v43_0 : Nat := 8
theorem j7 : covers 15 [v26_0] [v43_0] = true := by decide +kernel
theorem j8 : covers 15 [v43_0] [v26_0] = true := by decide +kernel
def v46_0 : Nat := 12
theorem j9 : covers 15 [v29_0] [v46_0] = true := by decide +kernel
theorem j10 : covers 15 [v46_0] [v29_0] = true := by decide +kernel
end U49S26a058ce230ffc4ae2174bc77f285e53ed76be9f8450c7683b40944c26c794d3
namespace U50S79feff89aa63a44d5a26af24d3ae6f16a05b2054e1de04fee52af8bb557e1b1b
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 15
def v6_0 : Nat := 10
def v7_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v2_0 ^^^ (v13_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v16_0 ^^^ (v11_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v11_0 ^^^ 10)
theorem j0 : (force 63 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v13_0 ^^^ 12)
theorem j1 : (force 63 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v15_0 ^^^ 10)
theorem j2 : (force 63 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v19_0 ^^^ 6)
theorem j3 : (force 63 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := 10
theorem j4 : covers 63 [v15_0] [v28_0] = true := by decide +kernel
theorem j5 : covers 63 [v28_0] [v15_0] = true := by decide +kernel
def v31_0 : Nat := 6
theorem j6 : covers 63 [v19_0] [v31_0] = true := by decide +kernel
theorem j7 : covers 63 [v31_0] [v19_0] = true := by decide +kernel
end U50S79feff89aa63a44d5a26af24d3ae6f16a05b2054e1de04fee52af8bb557e1b1b
namespace U51S7d1ec0eb47e2ccbb68fe26cdd8b1ebcb18f048b95cc7c833b320fd6efe233448
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 4
def v6_0 : Nat := 13
def v7_0 : Nat := 0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v11_0 ^^^ 14)
theorem j0 : (force 15 [v2_0] 1 v20_0 == 1) = true := by decide +kernel
def v22_0 : Nat := (v13_0 ^^^ 14)
theorem j1 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v15_0 ^^^ 14)
theorem j2 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v17_0 ^^^ 14)
theorem j3 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v19_0 ^^^ 14)
theorem j4 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := 14
theorem j5 : covers 15 [v13_0] [v30_0] = true := by decide +kernel
theorem j6 : covers 15 [v30_0] [v13_0] = true := by decide +kernel
def v33_0 : Nat := 14
theorem j7 : covers 15 [v15_0] [v33_0] = true := by decide +kernel
theorem j8 : covers 15 [v33_0] [v15_0] = true := by decide +kernel
def v36_0 : Nat := 14
theorem j9 : covers 15 [v17_0] [v36_0] = true := by decide +kernel
theorem j10 : covers 15 [v36_0] [v17_0] = true := by decide +kernel
def v39_0 : Nat := 14
theorem j11 : covers 15 [v19_0] [v39_0] = true := by decide +kernel
theorem j12 : covers 15 [v39_0] [v19_0] = true := by decide +kernel
end U51S7d1ec0eb47e2ccbb68fe26cdd8b1ebcb18f048b95cc7c833b320fd6efe233448
namespace U52S5c067ab8f50982bfcfe2ec6f6b932004680d58443432276f692b92bcabc2c791
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 15
def v5_0 : Nat := 23
def v6_0 : Nat := 27
def v7_0 : Nat := 2
def v8_0 : Nat := 0
def v9_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v9_0)))
def v11_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v10_0)))
def v12_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v13_0 ^^^ 30)
theorem j0 : (force 31 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v15_0 ^^^ 30)
theorem j1 : (force 31 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v17_0 ^^^ 30)
theorem j2 : (force 31 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v19_0 ^^^ 30)
theorem j3 : (force 31 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v21_0 ^^^ 30)
theorem j4 : (force 31 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v23_0 ^^^ 30)
theorem j5 : (force 31 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := 30
theorem j6 : covers 31 [v15_0] [v36_0] = true := by decide +kernel
theorem j7 : covers 31 [v36_0] [v15_0] = true := by decide +kernel
def v39_0 : Nat := 30
theorem j8 : covers 31 [v17_0] [v39_0] = true := by decide +kernel
theorem j9 : covers 31 [v39_0] [v17_0] = true := by decide +kernel
def v42_0 : Nat := 30
theorem j10 : covers 31 [v19_0] [v42_0] = true := by decide +kernel
theorem j11 : covers 31 [v42_0] [v19_0] = true := by decide +kernel
def v45_0 : Nat := 30
theorem j12 : covers 31 [v21_0] [v45_0] = true := by decide +kernel
theorem j13 : covers 31 [v45_0] [v21_0] = true := by decide +kernel
def v48_0 : Nat := 30
theorem j14 : covers 31 [v23_0] [v48_0] = true := by decide +kernel
theorem j15 : covers 31 [v48_0] [v23_0] = true := by decide +kernel
end U52S5c067ab8f50982bfcfe2ec6f6b932004680d58443432276f692b92bcabc2c791
namespace U53Sdbadc9b25607df551a62c3287ab41904c494903b398d0d057ee5b1687d7e858f
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0
def v5_0 : Nat := 0
def v6_0 : Nat := 17
def v7_0 : Nat := 12
def v8_0 : Nat := 48
def v9_0 : Nat := 59
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v11_0)))
def v13_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v15_0 ^^^ (v7_0 &&& (v15_0 ^^^ v2_0)))
def v17_0 : Nat := (v3_0 ^^^ (v8_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v16_0 ^^^ (v6_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v23_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v22_0 ^^^ (v14_0 &&& (v22_0 ^^^ v23_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v3_0 ^^^ (v14_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := v28_0
def v30_0 : Nat := (v14_0 ^^^ 42)
theorem j0 : (force 63 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v19_0 ^^^ 60)
theorem j1 : (force 63 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v21_0 ^^^ 42)
theorem j2 : (force 63 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v25_0 ^^^ 60)
theorem j3 : (force 63 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v27_0 ^^^ 42)
theorem j4 : (force 63 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := (v29_0 ^^^ 42)
theorem j5 : (force 63 [v2_0] 1 v40_0 == 1) = true := by decide +kernel
def v42_0 : Nat := 42
theorem j6 : covers 63 [v21_0] [v42_0] = true := by decide +kernel
theorem j7 : covers 63 [v42_0] [v21_0] = true := by decide +kernel
def v45_0 : Nat := 60
theorem j8 : covers 63 [v25_0] [v45_0] = true := by decide +kernel
theorem j9 : covers 63 [v45_0] [v25_0] = true := by decide +kernel
def v48_0 : Nat := 42
theorem j10 : covers 63 [v27_0] [v48_0] = true := by decide +kernel
theorem j11 : covers 63 [v48_0] [v27_0] = true := by decide +kernel
def v51_0 : Nat := 42
theorem j12 : covers 63 [v29_0] [v51_0] = true := by decide +kernel
theorem j13 : covers 63 [v51_0] [v29_0] = true := by decide +kernel
end U53Sdbadc9b25607df551a62c3287ab41904c494903b398d0d057ee5b1687d7e858f
namespace U54Sebdc3bd9edab78fd225d437c3cca6df8e207d6ed16d8c865fd34bd30ab383a5a
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 5
def v6_0 : Nat := 15
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v10_0 ^^^ 4)
theorem j0 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v12_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v14_0 ^^^ 4)
theorem j2 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 4)
theorem j3 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 4
theorem j4 : covers 15 [v12_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 15 [v25_0] [v12_0] = true := by decide +kernel
def v28_0 : Nat := 4
theorem j6 : covers 15 [v14_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 15 [v28_0] [v14_0] = true := by decide +kernel
def v31_0 : Nat := 4
theorem j8 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
theorem j9 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
end U54Sebdc3bd9edab78fd225d437c3cca6df8e207d6ed16d8c865fd34bd30ab383a5a
namespace U55S382a4eeedd1d30f7862ad05551af305bc536020d8af7b2c14818746aae13f727
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 31
def v5_0 : Nat := 0
def v6_0 : Nat := 24
def v7_0 : Nat := 0
def v8_0 : Nat := 0
def v9_0 : Nat := 0
def v10_0 : Nat := 8
def v11_0 : Nat := 16
def v12_0 : Nat := 6
def v13_0 : Nat := 24
def v14_0 : Nat := 0
def v15_0 : Nat := 4
def v16_0 : Nat := (v2_0 ^^^ (v15_0 &&& (v2_0 ^^^ v3_0)))
def v17_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v16_0)))
def v18_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v17_0 ^^^ (v6_0 &&& (v17_0 ^^^ v18_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v21_0)))
def v23_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v24_0 : Nat := (v22_0 ^^^ (v6_0 &&& (v22_0 ^^^ v23_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v2_0 ^^^ (v10_0 &&& (v2_0 ^^^ v3_0)))
def v27_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v26_0)))
def v28_0 : Nat := v27_0
def v29_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := (v2_0 ^^^ (v25_0 &&& (v2_0 ^^^ v3_0)))
def v31_0 : Nat := (v29_0 ^^^ (v20_0 &&& (v29_0 ^^^ v30_0)))
def v32_0 : Nat := v31_0
def v33_0 : Nat := (v3_0 ^^^ (v28_0 &&& (v3_0 ^^^ v2_0)))
def v34_0 : Nat := (v33_0 ^^^ (v25_0 &&& (v33_0 ^^^ v3_0)))
def v35_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v36_0 : Nat := (v34_0 ^^^ (v20_0 &&& (v34_0 ^^^ v35_0)))
def v37_0 : Nat := v36_0
def v38_0 : Nat := (v3_0 ^^^ (v20_0 &&& (v3_0 ^^^ v2_0)))
def v39_0 : Nat := v38_0
def v40_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v41_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v42_0 : Nat := (v40_0 ^^^ (v20_0 &&& (v40_0 ^^^ v41_0)))
def v43_0 : Nat := v42_0
def v44_0 : Nat := (v3_0 ^^^ (v28_0 &&& (v3_0 ^^^ v2_0)))
def v45_0 : Nat := (v44_0 ^^^ (v25_0 &&& (v44_0 ^^^ v3_0)))
def v46_0 : Nat := (v45_0 ^^^ (v20_0 &&& (v45_0 ^^^ v3_0)))
def v47_0 : Nat := v46_0
def v48_0 : Nat := (v20_0 ^^^ 10)
theorem j0 : (force 31 [v2_0] 1 v48_0 == 1) = true := by decide +kernel
def v50_0 : Nat := (v25_0 ^^^ 12)
theorem j1 : (force 31 [v2_0] 1 v50_0 == 1) = true := by decide +kernel
def v52_0 : Nat := (v28_0 ^^^ 16)
theorem j2 : (force 31 [v2_0] 1 v52_0 == 1) = true := by decide +kernel
def v54_0 : Nat := (v32_0 ^^^ 6)
theorem j3 : (force 31 [v2_0] 1 v54_0 == 1) = true := by decide +kernel
def v56_0 : Nat := (v37_0 ^^^ 24)
theorem j4 : (force 31 [v2_0] 1 v56_0 == 1) = true := by decide +kernel
def v58_0 : Nat := (v39_0 ^^^ 10)
theorem j5 : (force 31 [v2_0] 1 v58_0 == 1) = true := by decide +kernel
def v60_0 : Nat := (v43_0 ^^^ 12)
theorem j6 : (force 31 [v2_0] 1 v60_0 == 1) = true := by decide +kernel
def v62_0 : Nat := (v47_0 ^^^ 16)
theorem j7 : (force 31 [v2_0] 1 v62_0 == 1) = true := by decide +kernel
def v64_0 : Nat := 6
def v64_1 : Nat := 24
theorem j8 : covers 31 [v32_0,v37_0] [v64_0,v64_1] = true := by decide +kernel
theorem j9 : covers 31 [v64_0,v64_1] [v32_0,v37_0] = true := by decide +kernel
def v67_0 : Nat := 10
def v67_1 : Nat := 12
def v67_2 : Nat := 16
theorem j10 : covers 31 [v39_0,v43_0,v47_0] [v67_0,v67_1,v67_2] = true := by decide +kernel
theorem j11 : covers 31 [v67_0,v67_1,v67_2] [v39_0,v43_0,v47_0] = true := by decide +kernel
end U55S382a4eeedd1d30f7862ad05551af305bc536020d8af7b2c14818746aae13f727
namespace U56Sae81b633668c242de0c8527e57b03338162c0f88071f82673c7ec5232593c535
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 170
def v5_0 : Nat := 255
def v6_0 : Nat := 0
def v7_0 : Nat := 204
def v8_0 : Nat := 0
def v9_0 : Nat := 204
def v10_0 : Nat := 0
def v11_0 : Nat := 240
def v12_0 : Nat := 240
def v13_0 : Nat := 0
def v14_0 : Nat := 15
def v15_0 : Nat := 15
def v16_0 : Nat := 15
def v17_0 : Nat := 0
def v18_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v20_0 ^^^ (v4_0 &&& (v20_0 ^^^ v21_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v26_0 : Nat := (v24_0 ^^^ (v7_0 &&& (v24_0 ^^^ v25_0)))
def v27_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v28_0 : Nat := (v3_0 ^^^ (v11_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v27_0 ^^^ (v7_0 &&& (v27_0 ^^^ v28_0)))
def v30_0 : Nat := (v26_0 ^^^ (v4_0 &&& (v26_0 ^^^ v29_0)))
def v31_0 : Nat := v30_0
def v32_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v33_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v34_0 : Nat := (v32_0 ^^^ (v23_0 &&& (v32_0 ^^^ v33_0)))
def v35_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v36_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v37_0 : Nat := (v35_0 ^^^ (v23_0 &&& (v35_0 ^^^ v36_0)))
def v38_0 : Nat := (v34_0 ^^^ (v19_0 &&& (v34_0 ^^^ v37_0)))
def v39_0 : Nat := v38_0
def v40_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v41_0 : Nat := v40_0
def v42_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v43_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v44_0 : Nat := (v42_0 ^^^ (v19_0 &&& (v42_0 ^^^ v43_0)))
def v45_0 : Nat := v44_0
def v46_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v47_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v48_0 : Nat := (v46_0 ^^^ (v23_0 &&& (v46_0 ^^^ v47_0)))
def v49_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v50_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v51_0 : Nat := (v49_0 ^^^ (v23_0 &&& (v49_0 ^^^ v50_0)))
def v52_0 : Nat := (v48_0 ^^^ (v19_0 &&& (v48_0 ^^^ v51_0)))
def v53_0 : Nat := v52_0
def v54_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v55_0 : Nat := v54_0
def v56_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v57_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v58_0 : Nat := (v56_0 ^^^ (v19_0 &&& (v56_0 ^^^ v57_0)))
def v59_0 : Nat := v58_0
def v60_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v61_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v62_0 : Nat := (v60_0 ^^^ (v23_0 &&& (v60_0 ^^^ v61_0)))
def v63_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v64_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v65_0 : Nat := (v63_0 ^^^ (v23_0 &&& (v63_0 ^^^ v64_0)))
def v66_0 : Nat := (v62_0 ^^^ (v19_0 &&& (v62_0 ^^^ v65_0)))
def v67_0 : Nat := v66_0
def v68_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v69_0 : Nat := v68_0
def v70_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v71_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v72_0 : Nat := (v70_0 ^^^ (v19_0 &&& (v70_0 ^^^ v71_0)))
def v73_0 : Nat := v72_0
def v74_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v75_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v76_0 : Nat := (v74_0 ^^^ (v23_0 &&& (v74_0 ^^^ v75_0)))
def v77_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v78_0 : Nat := (v3_0 ^^^ (v31_0 &&& (v3_0 ^^^ v2_0)))
def v79_0 : Nat := (v77_0 ^^^ (v23_0 &&& (v77_0 ^^^ v78_0)))
def v80_0 : Nat := (v76_0 ^^^ (v19_0 &&& (v76_0 ^^^ v79_0)))
def v81_0 : Nat := v80_0
def v82_0 : Nat := (v19_0 ^^^ 170)
theorem j0 : (force 255 [v2_0] 1 v82_0 == 1) = true := by decide +kernel
def v84_0 : Nat := (v23_0 ^^^ 204)
theorem j1 : (force 255 [v2_0] 1 v84_0 == 1) = true := by decide +kernel
def v86_0 : Nat := (v31_0 ^^^ 240)
theorem j2 : (force 255 [v2_0] 1 v86_0 == 1) = true := by decide +kernel
def v88_0 : Nat := (v39_0 ^^^ 240)
theorem j3 : (force 255 [v2_0] 1 v88_0 == 1) = true := by decide +kernel
def v90_0 : Nat := (v41_0 ^^^ 170)
theorem j4 : (force 255 [v2_0] 1 v90_0 == 1) = true := by decide +kernel
def v92_0 : Nat := (v45_0 ^^^ 204)
theorem j5 : (force 255 [v2_0] 1 v92_0 == 1) = true := by decide +kernel
def v94_0 : Nat := (v53_0 ^^^ 240)
theorem j6 : (force 255 [v2_0] 1 v94_0 == 1) = true := by decide +kernel
def v96_0 : Nat := (v55_0 ^^^ 170)
theorem j7 : (force 255 [v2_0] 1 v96_0 == 1) = true := by decide +kernel
def v98_0 : Nat := (v59_0 ^^^ 204)
theorem j8 : (force 255 [v2_0] 1 v98_0 == 1) = true := by decide +kernel
def v100_0 : Nat := (v67_0 ^^^ 240)
theorem j9 : (force 255 [v2_0] 1 v100_0 == 1) = true := by decide +kernel
def v102_0 : Nat := (v69_0 ^^^ 170)
theorem j10 : (force 255 [v2_0] 1 v102_0 == 1) = true := by decide +kernel
def v104_0 : Nat := (v73_0 ^^^ 204)
theorem j11 : (force 255 [v2_0] 1 v104_0 == 1) = true := by decide +kernel
def v106_0 : Nat := (v81_0 ^^^ 240)
theorem j12 : (force 255 [v2_0] 1 v106_0 == 1) = true := by decide +kernel
def v108_0 : Nat := 240
theorem j13 : covers 255 [v39_0] [v108_0] = true := by decide +kernel
theorem j14 : covers 255 [v108_0] [v39_0] = true := by decide +kernel
def v111_0 : Nat := 170
def v111_1 : Nat := 204
def v111_2 : Nat := 240
theorem j15 : covers 255 [v41_0,v45_0,v53_0] [v111_0,v111_1,v111_2] = true := by decide +kernel
theorem j16 : covers 255 [v111_0,v111_1,v111_2] [v41_0,v45_0,v53_0] = true := by decide +kernel
def v114_0 : Nat := 170
def v114_1 : Nat := 204
def v114_2 : Nat := 240
theorem j17 : covers 255 [v55_0,v59_0,v67_0] [v114_0,v114_1,v114_2] = true := by decide +kernel
theorem j18 : covers 255 [v114_0,v114_1,v114_2] [v55_0,v59_0,v67_0] = true := by decide +kernel
def v117_0 : Nat := 170
def v117_1 : Nat := 204
def v117_2 : Nat := 240
theorem j19 : covers 255 [v69_0,v73_0,v81_0] [v117_0,v117_1,v117_2] = true := by decide +kernel
theorem j20 : covers 255 [v117_0,v117_1,v117_2] [v69_0,v73_0,v81_0] = true := by decide +kernel
end U56Sae81b633668c242de0c8527e57b03338162c0f88071f82673c7ec5232593c535
namespace U57S463b68463342b6d517d024ee993edaeb86860aed7a0254f71ab4988952a3b9f6
def v2_0 : Nat := 511
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 219
def v5_0 : Nat := 146
def v6_0 : Nat := 448
def v7_0 : Nat := 455
def v8_0 : Nat := 345
def v9_0 : Nat := 279
def v10_0 : Nat := 0
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := (v12_0 ^^^ (v6_0 &&& (v12_0 ^^^ v3_0)))
def v14_0 : Nat := (v11_0 ^^^ (v8_0 &&& (v11_0 ^^^ v13_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v17_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v18_0 : Nat := (v16_0 ^^^ (v4_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v20_0 : Nat := (v19_0 ^^^ (v5_0 &&& (v19_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v6_0 &&& (v20_0 ^^^ v2_0)))
def v22_0 : Nat := (v18_0 ^^^ (v8_0 &&& (v18_0 ^^^ v21_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := v26_0
def v28_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v29_0 : Nat := (v3_0 ^^^ (v23_0 &&& (v3_0 ^^^ v2_0)))
def v30_0 : Nat := (v28_0 ^^^ (v15_0 &&& (v28_0 ^^^ v29_0)))
def v31_0 : Nat := v30_0
def v32_0 : Nat := (v3_0 ^^^ (v15_0 &&& (v3_0 ^^^ v2_0)))
def v33_0 : Nat := v32_0
def v34_0 : Nat := (v15_0 ^^^ 146)
theorem j0 : (force 511 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := (v23_0 ^^^ 504)
theorem j1 : (force 511 [v2_0] 1 v36_0 == 1) = true := by decide +kernel
def v38_0 : Nat := (v25_0 ^^^ 146)
theorem j2 : (force 511 [v2_0] 1 v38_0 == 1) = true := by decide +kernel
def v40_0 : Nat := (v27_0 ^^^ 146)
theorem j3 : (force 511 [v2_0] 1 v40_0 == 1) = true := by decide +kernel
def v42_0 : Nat := (v31_0 ^^^ 504)
theorem j4 : (force 511 [v2_0] 1 v42_0 == 1) = true := by decide +kernel
def v44_0 : Nat := (v33_0 ^^^ 146)
theorem j5 : (force 511 [v2_0] 1 v44_0 == 1) = true := by decide +kernel
def v46_0 : Nat := 146
theorem j6 : covers 511 [v25_0] [v46_0] = true := by decide +kernel
theorem j7 : covers 511 [v46_0] [v25_0] = true := by decide +kernel
def v49_0 : Nat := 146
theorem j8 : covers 511 [v27_0] [v49_0] = true := by decide +kernel
theorem j9 : covers 511 [v49_0] [v27_0] = true := by decide +kernel
def v52_0 : Nat := 504
theorem j10 : covers 511 [v31_0] [v52_0] = true := by decide +kernel
theorem j11 : covers 511 [v52_0] [v31_0] = true := by decide +kernel
def v55_0 : Nat := 146
theorem j12 : covers 511 [v33_0] [v55_0] = true := by decide +kernel
theorem j13 : covers 511 [v55_0] [v33_0] = true := by decide +kernel
end U57S463b68463342b6d517d024ee993edaeb86860aed7a0254f71ab4988952a3b9f6
namespace U58Se0f7d5702294447de6032b78e7254abded9b66ba28cb121c66a25df3206dec48
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 5
def v6_0 : Nat := 0
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := v14_0
def v16_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v17_0 : Nat := (v16_0 ^^^ (v10_0 &&& (v16_0 ^^^ v3_0)))
def v18_0 : Nat := v17_0
def v19_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v20_0 : Nat := (v19_0 ^^^ (v10_0 &&& (v19_0 ^^^ v3_0)))
def v21_0 : Nat := v20_0
def v22_0 : Nat := (v10_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v22_0 == 1) = true := by decide +kernel
def v24_0 : Nat := (v13_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v15_0 ^^^ 10)
theorem j2 : (force 15 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v18_0 ^^^ 4)
theorem j3 : (force 15 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v21_0 ^^^ 4)
theorem j4 : (force 15 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := 10
theorem j5 : covers 15 [v15_0] [v32_0] = true := by decide +kernel
theorem j6 : covers 15 [v32_0] [v15_0] = true := by decide +kernel
def v35_0 : Nat := 4
theorem j7 : covers 15 [v18_0] [v35_0] = true := by decide +kernel
theorem j8 : covers 15 [v35_0] [v18_0] = true := by decide +kernel
def v38_0 : Nat := 4
theorem j9 : covers 15 [v21_0] [v38_0] = true := by decide +kernel
theorem j10 : covers 15 [v38_0] [v21_0] = true := by decide +kernel
end U58Se0f7d5702294447de6032b78e7254abded9b66ba28cb121c66a25df3206dec48
namespace U59S2283391d3b73a9c17edb1778ac4d596c8400d179e78d5fa734f9922e74c041b2
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 5
def v5_0 : Nat := 7
def v6_0 : Nat := 6
def v7_0 : Nat := 0
def v8_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v9_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v15_0 ^^^ (v9_0 &&& (v15_0 ^^^ v2_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v18_0 ^^^ (v9_0 &&& (v18_0 ^^^ v3_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v12_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v21_0 ^^^ (v9_0 &&& (v21_0 ^^^ v3_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v9_0 ^^^ 2)
theorem j0 : (force 7 [v2_0] 1 v24_0 == 1) = true := by decide +kernel
def v26_0 : Nat := (v12_0 ^^^ 4)
theorem j1 : (force 7 [v2_0] 1 v26_0 == 1) = true := by decide +kernel
def v28_0 : Nat := (v14_0 ^^^ 2)
theorem j2 : (force 7 [v2_0] 1 v28_0 == 1) = true := by decide +kernel
def v30_0 : Nat := (v17_0 ^^^ 6)
theorem j3 : (force 7 [v2_0] 1 v30_0 == 1) = true := by decide +kernel
def v32_0 : Nat := (v20_0 ^^^ 4)
theorem j4 : (force 7 [v2_0] 1 v32_0 == 1) = true := by decide +kernel
def v34_0 : Nat := (v23_0 ^^^ 4)
theorem j5 : (force 7 [v2_0] 1 v34_0 == 1) = true := by decide +kernel
def v36_0 : Nat := 2
theorem j6 : covers 7 [v14_0] [v36_0] = true := by decide +kernel
theorem j7 : covers 7 [v36_0] [v14_0] = true := by decide +kernel
def v39_0 : Nat := 6
theorem j8 : covers 7 [v17_0] [v39_0] = true := by decide +kernel
theorem j9 : covers 7 [v39_0] [v17_0] = true := by decide +kernel
def v42_0 : Nat := 4
theorem j10 : covers 7 [v20_0] [v42_0] = true := by decide +kernel
theorem j11 : covers 7 [v42_0] [v20_0] = true := by decide +kernel
def v45_0 : Nat := 4
theorem j12 : covers 7 [v23_0] [v45_0] = true := by decide +kernel
theorem j13 : covers 7 [v45_0] [v23_0] = true := by decide +kernel
end U59S2283391d3b73a9c17edb1778ac4d596c8400d179e78d5fa734f9922e74c041b2
namespace U60S2cfb78c0ef807ff335cc50524f27768eb08e6c9552c939016a6a8f5a81ff7c94
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v3_0 ^^^ (v10_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v10_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v12_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
def v21_0 : Nat := (v14_0 ^^^ 8)
theorem j2 : (force 15 [v2_0] 1 v21_0 == 1) = true := by decide +kernel
def v23_0 : Nat := (v16_0 ^^^ 8)
theorem j3 : (force 15 [v2_0] 1 v23_0 == 1) = true := by decide +kernel
def v25_0 : Nat := 8
theorem j4 : covers 15 [v12_0] [v25_0] = true := by decide +kernel
theorem j5 : covers 15 [v25_0] [v12_0] = true := by decide +kernel
def v28_0 : Nat := 8
theorem j6 : covers 15 [v14_0] [v28_0] = true := by decide +kernel
theorem j7 : covers 15 [v28_0] [v14_0] = true := by decide +kernel
def v31_0 : Nat := 8
theorem j8 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
theorem j9 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
end U60S2cfb78c0ef807ff335cc50524f27768eb08e6c9552c939016a6a8f5a81ff7c94
namespace U61S152d63fd4688756e1e75d714a72a9b7661cfe5d5378ee516cff1b6a3994dc80f
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 12
def v6_0 : Nat := 11
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v2_0)))
def v9_0 : Nat := (v3_0 ^^^ (v6_0 &&& (v3_0 ^^^ v2_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v15_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v16_0 : Nat := (v14_0 ^^^ (v11_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := v16_0
def v18_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v19_0 : Nat := (v18_0 ^^^ (v11_0 &&& (v18_0 ^^^ v3_0)))
def v20_0 : Nat := v19_0
def v21_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v22_0 : Nat := (v21_0 ^^^ (v11_0 &&& (v21_0 ^^^ v2_0)))
def v23_0 : Nat := v22_0
def v24_0 : Nat := (v3_0 ^^^ (v13_0 &&& (v3_0 ^^^ v2_0)))
def v25_0 : Nat := (v24_0 ^^^ (v11_0 &&& (v24_0 ^^^ v3_0)))
def v26_0 : Nat := v25_0
def v27_0 : Nat := (v11_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v27_0 == 1) = true := by decide +kernel
def v29_0 : Nat := (v13_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v29_0 == 1) = true := by decide +kernel
def v31_0 : Nat := (v17_0 ^^^ 12)
theorem j2 : (force 15 [v2_0] 1 v31_0 == 1) = true := by decide +kernel
def v33_0 : Nat := (v20_0 ^^^ 4)
theorem j3 : (force 15 [v2_0] 1 v33_0 == 1) = true := by decide +kernel
def v35_0 : Nat := (v23_0 ^^^ 14)
theorem j4 : (force 15 [v2_0] 1 v35_0 == 1) = true := by decide +kernel
def v37_0 : Nat := (v26_0 ^^^ 4)
theorem j5 : (force 15 [v2_0] 1 v37_0 == 1) = true := by decide +kernel
def v39_0 : Nat := 12
theorem j6 : covers 15 [v17_0] [v39_0] = true := by decide +kernel
theorem j7 : covers 15 [v39_0] [v17_0] = true := by decide +kernel
def v42_0 : Nat := 4
theorem j8 : covers 15 [v20_0] [v42_0] = true := by decide +kernel
theorem j9 : covers 15 [v42_0] [v20_0] = true := by decide +kernel
def v45_0 : Nat := 14
theorem j10 : covers 15 [v23_0] [v45_0] = true := by decide +kernel
theorem j11 : covers 15 [v45_0] [v23_0] = true := by decide +kernel
def v48_0 : Nat := 4
theorem j12 : covers 15 [v26_0] [v48_0] = true := by decide +kernel
theorem j13 : covers 15 [v48_0] [v26_0] = true := by decide +kernel
end U61S152d63fd4688756e1e75d714a72a9b7661cfe5d5378ee516cff1b6a3994dc80f
namespace U62Sb8e4788ed06fa930c65d4c7857c2de4a9acbe7890efa47e95baa80c56864fc1d
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 3
def v5_0 : Nat := 12
def v6_0 : Nat := 1
def v7_0 : Nat := 4
def v8_0 : Nat := 3
def v9_0 : Nat := 20
def v10_0 : Nat := 3
def v11_0 : Nat := 0
def v12_0 : Nat := 4
def v13_0 : Nat := 0
def v14_0 : Nat := (v2_0 ^^^ (v9_0 &&& (v2_0 ^^^ v3_0)))
def v15_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v16_0 : Nat := (v14_0 ^^^ (v5_0 &&& (v14_0 ^^^ v15_0)))
def v17_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v18_0 : Nat := (v16_0 ^^^ (v4_0 &&& (v16_0 ^^^ v17_0)))
def v19_0 : Nat := v18_0
def v20_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v2_0)))
def v21_0 : Nat := (v20_0 ^^^ (v4_0 &&& (v20_0 ^^^ v3_0)))
def v22_0 : Nat := v21_0
def v23_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v24_0 : Nat := (v23_0 ^^^ (v4_0 &&& (v23_0 ^^^ v3_0)))
def v25_0 : Nat := v24_0
def v26_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v27_0 : Nat := (v26_0 ^^^ (v22_0 &&& (v26_0 ^^^ v3_0)))
def v28_0 : Nat := (v27_0 ^^^ (v19_0 &&& (v27_0 ^^^ v2_0)))
def v29_0 : Nat := v28_0
def v30_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v31_0 : Nat := (v30_0 ^^^ (v19_0 &&& (v30_0 ^^^ v3_0)))
def v32_0 : Nat := v31_0
def v33_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v34_0 : Nat := v33_0
def v35_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v36_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v37_0 : Nat := (v35_0 ^^^ (v19_0 &&& (v35_0 ^^^ v36_0)))
def v38_0 : Nat := v37_0
def v39_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v40_0 : Nat := (v39_0 ^^^ (v22_0 &&& (v39_0 ^^^ v3_0)))
def v41_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v42_0 : Nat := (v41_0 ^^^ (v22_0 &&& (v41_0 ^^^ v3_0)))
def v43_0 : Nat := (v40_0 ^^^ (v19_0 &&& (v40_0 ^^^ v42_0)))
def v44_0 : Nat := v43_0
def v45_0 : Nat := (v3_0 ^^^ (v19_0 &&& (v3_0 ^^^ v2_0)))
def v46_0 : Nat := v45_0
def v47_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v48_0 : Nat := (v3_0 ^^^ (v22_0 &&& (v3_0 ^^^ v2_0)))
def v49_0 : Nat := (v47_0 ^^^ (v19_0 &&& (v47_0 ^^^ v48_0)))
def v50_0 : Nat := v49_0
def v51_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v52_0 : Nat := (v51_0 ^^^ (v22_0 &&& (v51_0 ^^^ v3_0)))
def v53_0 : Nat := (v3_0 ^^^ (v25_0 &&& (v3_0 ^^^ v2_0)))
def v54_0 : Nat := (v53_0 ^^^ (v22_0 &&& (v53_0 ^^^ v3_0)))
def v55_0 : Nat := (v52_0 ^^^ (v19_0 &&& (v52_0 ^^^ v54_0)))
def v56_0 : Nat := v55_0
def v57_0 : Nat := (v19_0 ^^^ 42)
theorem j0 : (force 63 [v2_0] 1 v57_0 == 1) = true := by decide +kernel
def v59_0 : Nat := (v22_0 ^^^ 12)
theorem j1 : (force 63 [v2_0] 1 v59_0 == 1) = true := by decide +kernel
def v61_0 : Nat := (v25_0 ^^^ 48)
theorem j2 : (force 63 [v2_0] 1 v61_0 == 1) = true := by decide +kernel
def v63_0 : Nat := (v29_0 ^^^ 58)
theorem j3 : (force 63 [v2_0] 1 v63_0 == 1) = true := by decide +kernel
def v65_0 : Nat := (v32_0 ^^^ 4)
theorem j4 : (force 63 [v2_0] 1 v65_0 == 1) = true := by decide +kernel
def v67_0 : Nat := (v34_0 ^^^ 42)
theorem j5 : (force 63 [v2_0] 1 v67_0 == 1) = true := by decide +kernel
def v69_0 : Nat := (v38_0 ^^^ 12)
theorem j6 : (force 63 [v2_0] 1 v69_0 == 1) = true := by decide +kernel
def v71_0 : Nat := (v44_0 ^^^ 48)
theorem j7 : (force 63 [v2_0] 1 v71_0 == 1) = true := by decide +kernel
def v73_0 : Nat := (v46_0 ^^^ 42)
theorem j8 : (force 63 [v2_0] 1 v73_0 == 1) = true := by decide +kernel
def v75_0 : Nat := (v50_0 ^^^ 12)
theorem j9 : (force 63 [v2_0] 1 v75_0 == 1) = true := by decide +kernel
def v77_0 : Nat := (v56_0 ^^^ 48)
theorem j10 : (force 63 [v2_0] 1 v77_0 == 1) = true := by decide +kernel
def v79_0 : Nat := 58
def v79_1 : Nat := 4
theorem j11 : covers 63 [v29_0,v32_0] [v79_0,v79_1] = true := by decide +kernel
theorem j12 : covers 63 [v79_0,v79_1] [v29_0,v32_0] = true := by decide +kernel
def v82_0 : Nat := 42
def v82_1 : Nat := 12
def v82_2 : Nat := 48
theorem j13 : covers 63 [v34_0,v38_0,v44_0] [v82_0,v82_1,v82_2] = true := by decide +kernel
theorem j14 : covers 63 [v82_0,v82_1,v82_2] [v34_0,v38_0,v44_0] = true := by decide +kernel
def v85_0 : Nat := 42
def v85_1 : Nat := 12
def v85_2 : Nat := 48
theorem j15 : covers 63 [v46_0,v50_0,v56_0] [v85_0,v85_1,v85_2] = true := by decide +kernel
theorem j16 : covers 63 [v85_0,v85_1,v85_2] [v46_0,v50_0,v56_0] = true := by decide +kernel
end U62Sb8e4788ed06fa930c65d4c7857c2de4a9acbe7890efa47e95baa80c56864fc1d
