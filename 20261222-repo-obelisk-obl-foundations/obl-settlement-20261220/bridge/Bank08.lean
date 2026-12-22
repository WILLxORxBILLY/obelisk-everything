import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S12de88609886fc78bc0699e9bd6203de39c1f7db361b87ff0e62a7104b2b77ff
def v3_0 : Nat := 2
def v4_0 : Nat := 2
def v5_0 : Nat := 2
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 3
theorem j0 : covers 3 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := v4_0
theorem j2 : (force 3 [v6_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := v5_0
theorem j4 : (force 3 [v6_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 3 [v6_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := v3_0
theorem j8 : (force 3 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v21_0 : Nat := v5_0
theorem j10 : (force 3 [v6_0] 0 (v21_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j11 : covers 3 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
def v26_0 : Nat := v3_0
theorem j14 : (force 3 [v6_0] 0 (v26_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j15 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
def v29_0 : Nat := v4_0
theorem j16 : (force 3 [v6_0] 0 (v29_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j17 : covers 3 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S12de88609886fc78bc0699e9bd6203de39c1f7db361b87ff0e62a7104b2b77ff
namespace S15975f904f45e28b3d13ab7ff3473ebf104a6738ff11c6c8a0c3562681acbb78
def v3_0 : Nat := 7
def v4_0 : Nat := 7
def v5_0 : Nat := 7
def v6_0 : Nat := 4
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 7
theorem j0 : covers 7 [v7_0] [v3_0] = true := by decide +kernel
def v10_0 : Nat := v8_0
theorem j1 : (force 7 [v7_0] 0 (v10_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 7 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 7 [v7_0] [v4_0] = true := by decide +kernel
def v17_0 : Nat := v8_0
theorem j7 : (force 7 [v7_0] 0 (v17_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j8 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 7 [v6_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 7 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 7 [v7_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := v8_0
theorem j13 : (force 7 [v7_0] 0 (v24_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j14 : covers 7 [v3_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 7 [v4_0] [v5_0] = true := by decide +kernel
theorem j16 : covers 7 [v6_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 7 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j18 : covers 7 [v7_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 7 [v3_0] [v6_0] = false := by decide +kernel
theorem j20 : covers 7 [v4_0] [v6_0] = false := by decide +kernel
theorem j21 : covers 7 [v5_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 7 [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
end S15975f904f45e28b3d13ab7ff3473ebf104a6738ff11c6c8a0c3562681acbb78
namespace S15df37a9ae6998c45a2491e7628335e67793b9ec473a85a8fad3fa9e0505cbb9
def v3_0 : Nat := 170
def v4_0 : Nat := 204
def v5_0 : Nat := 240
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
end S15df37a9ae6998c45a2491e7628335e67793b9ec473a85a8fad3fa9e0505cbb9
namespace S16c0f8be388e646330e35b6485d6cc056b00f124f771d3e716faba05691a8ee5
def v3_0 : Nat := 6
def v4_0 : Nat := 5
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S16c0f8be388e646330e35b6485d6cc056b00f124f771d3e716faba05691a8ee5
namespace S1dc1d82d116aff6a2f22cff31a5b63f0f464d36bbd52cc645384fabff7e10f46
def v3_0 : Nat := 5
def v4_0 : Nat := 7
def v5_0 : Nat := 4
def v6_0 : Nat := 6
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 7
theorem j0 : covers 7 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 7 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 7 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 7 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 7 [v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 7 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 7 [v7_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := v8_0
theorem j9 : (force 7 [v7_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 7 [v6_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 7 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 7 [v7_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 7 [v3_0,v4_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 7 [v3_0,v6_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 7 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 7 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 7 [v7_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 7 [v3_0] [v6_0] = false := by decide +kernel
theorem j24 : covers 7 [v4_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 7 [v5_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 7 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 7 [v3_0,v5_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 7 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 7 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S1dc1d82d116aff6a2f22cff31a5b63f0f464d36bbd52cc645384fabff7e10f46
namespace S1ed15db900a8de9a815427ab049ced5d94d515d55986ea0de4ee53ead1d61d05
def v3_0 : Nat := 28
def v4_0 : Nat := 22
def v5_0 : Nat := 26
def v6_0 : Nat := 16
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
end S1ed15db900a8de9a815427ab049ced5d94d515d55986ea0de4ee53ead1d61d05
namespace S21805c145285bc9d886a5cc6d9038b67e3cf27fa612bcdad2791ceab318b4aac
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 8
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := 8
def v9_0 : Nat := (v3_0 ^^^ v3_0)
def v10_0 : Nat := 15
theorem j0 : covers 15 [v9_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v15_0 : Nat := v6_0
theorem j4 : (force 15 [v9_0] 0 (v15_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v8_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 15 [v4_0,v5_0,v7_0,v8_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 15 [v4_0,v5_0,v6_0,v7_0,v8_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v9_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v7_0] [v4_0] = true := by decide +kernel
def v26_0 : Nat := v7_0
theorem j14 : (force 15 [v9_0] 0 (v26_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j15 : covers 15 [v8_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v3_0,v5_0,v6_0,v8_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0,v6_0,v7_0,v8_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 15 [v9_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j23 : covers 15 [v8_0] [v5_0] = true := by decide +kernel
def v37_0 : Nat := v8_0
theorem j24 : (force 15 [v9_0] 0 (v37_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j25 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v40_0 : Nat := (v3_0 &&& v4_0)
theorem j26 : (force 15 [v9_0] 0 (v40_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j27 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j28 : covers 15 [v3_0,v7_0] [v5_0] = true := by decide +kernel
def v44_0 : Nat := (v3_0 &&& v7_0)
theorem j29 : (force 15 [v9_0] 0 (v44_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j30 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v47_0 : Nat := (v4_0 &&& v6_0)
theorem j31 : (force 15 [v9_0] 0 (v47_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j32 : covers 15 [v4_0,v7_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 15 [v6_0,v7_0] [v5_0] = true := by decide +kernel
def v51_0 : Nat := (v6_0 &&& v7_0)
theorem j34 : (force 15 [v9_0] 0 (v51_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v3_0,v4_0,v6_0,v7_0,v8_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 15 [v9_0] [v6_0] = false := by decide +kernel
theorem j37 : covers 15 [v3_0] [v6_0] = true := by decide +kernel
def v56_0 : Nat := v3_0
theorem j38 : (force 15 [v9_0] 0 (v56_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j39 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j40 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j42 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j43 : covers 15 [v4_0,v5_0,v7_0,v8_0] [v6_0] = false := by decide +kernel
theorem j44 : covers 15 [v3_0,v4_0,v5_0,v7_0,v8_0] [v6_0] = true := by decide +kernel
theorem j45 : covers 15 [v9_0] [v7_0] = false := by decide +kernel
theorem j46 : covers 15 [v3_0] [v7_0] = false := by decide +kernel
theorem j47 : covers 15 [v4_0] [v7_0] = true := by decide +kernel
def v67_0 : Nat := v4_0
theorem j48 : (force 15 [v9_0] 0 (v67_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j49 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j50 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j51 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j52 : covers 15 [v3_0,v5_0,v6_0,v8_0] [v7_0] = false := by decide +kernel
theorem j53 : covers 15 [v3_0,v4_0,v5_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j54 : covers 15 [v9_0] [v8_0] = false := by decide +kernel
theorem j55 : covers 15 [v3_0] [v8_0] = false := by decide +kernel
theorem j56 : covers 15 [v4_0] [v8_0] = false := by decide +kernel
theorem j57 : covers 15 [v5_0] [v8_0] = true := by decide +kernel
def v78_0 : Nat := v5_0
theorem j58 : (force 15 [v9_0] 0 (v78_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j59 : covers 15 [v6_0] [v8_0] = false := by decide +kernel
theorem j60 : covers 15 [v7_0] [v8_0] = false := by decide +kernel
theorem j61 : covers 15 [v3_0,v4_0] [v8_0] = true := by decide +kernel
def v83_0 : Nat := (v3_0 &&& v4_0)
theorem j62 : (force 15 [v9_0] 0 (v83_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j63 : covers 15 [v3_0,v6_0] [v8_0] = false := by decide +kernel
theorem j64 : covers 15 [v3_0,v7_0] [v8_0] = true := by decide +kernel
def v87_0 : Nat := (v3_0 &&& v7_0)
theorem j65 : (force 15 [v9_0] 0 (v87_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j66 : covers 15 [v4_0,v6_0] [v8_0] = true := by decide +kernel
def v90_0 : Nat := (v4_0 &&& v6_0)
theorem j67 : (force 15 [v9_0] 0 (v90_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j68 : covers 15 [v4_0,v7_0] [v8_0] = false := by decide +kernel
theorem j69 : covers 15 [v6_0,v7_0] [v8_0] = true := by decide +kernel
def v94_0 : Nat := (v6_0 &&& v7_0)
theorem j70 : (force 15 [v9_0] 0 (v94_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j71 : covers 15 [v3_0,v4_0,v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end S21805c145285bc9d886a5cc6d9038b67e3cf27fa612bcdad2791ceab318b4aac
namespace S24e13680614fc1f5a17c39a4b1ba11c923d08a6cef4945d265a0ee7ac44b0f24
def v3_0 : Nat := 0
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = false := by decide +kernel
end S24e13680614fc1f5a17c39a4b1ba11c923d08a6cef4945d265a0ee7ac44b0f24
namespace S27933655a6da9aef3887e6704eb73b83a1626f9f0c4903ee07b9949c1b2bb74a
def v3_0 : Nat := 24
def v4_0 : Nat := 20
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S27933655a6da9aef3887e6704eb73b83a1626f9f0c4903ee07b9949c1b2bb74a
namespace S28466f749ba11808dcc1ac60dac1ae8d16d64d4a5a446f4e50e859bc40e371b3
def v3_0 : Nat := 124
def v4_0 : Nat := 127
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 127
theorem j0 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 127 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 127 [v3_0] [v4_0] = true := by decide +kernel
end S28466f749ba11808dcc1ac60dac1ae8d16d64d4a5a446f4e50e859bc40e371b3
