import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sb0080a0b7c4287ca2c56a75914530125ccc746eaa377b71d53c256c6d90fa5d0
def v4_0 : Nat := 15
def v5_0 : Nat := 12
def v6_0 : Nat := 10
def v7_0 : Nat := (v4_0 ^^^ v6_0)
def v8_0 : Nat := v7_0
def v9_0 : Nat := v6_0
theorem j0 : (force 15 [v4_0] 1 (v8_0 ^^^ v9_0) == 2) = true := by decide +kernel
def v11_0 : Nat := v6_0
def v12_0 : Nat := (v4_0 ^^^ v6_0)
theorem j1 : (force 15 [v4_0] 1 (v11_0 ^^^ v12_0) == 2) = true := by decide +kernel
def v14_0 : Nat := (v4_0 ^^^ v4_0)
theorem j2 : (force 15 [v4_0] 1 v14_0 == 1) = true := by decide +kernel
end Sb0080a0b7c4287ca2c56a75914530125ccc746eaa377b71d53c256c6d90fa5d0
namespace S0b3cf107183f01f492efbac10def85bccb4c5fb953ad33396a8230a618ff9145
def v3_0 : Nat := 1
def v4_0 : Nat := 2
def v5_0 : Nat := 4
def v6_0 : Nat := 8
def v7_0 : Nat := 16
def v8_0 : Nat := 0
def v9_0 : Nat := 0
def v10_0 : Nat := (v3_0 ^^^ v3_0)
def v11_0 : Nat := 31
theorem j0 : covers 31 [v10_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 31 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 31 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 31 [v8_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 31 [v9_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 31 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 31 [v4_0,v5_0,v6_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 31 [v4_0,v5_0,v7_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j10 : covers 31 [v4_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j11 : covers 31 [v5_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j12 : covers 31 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = true := by decide +kernel
theorem j13 : covers 31 [v10_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 31 [v6_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 31 [v7_0] [v4_0] = false := by decide +kernel
theorem j18 : covers 31 [v8_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 31 [v9_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 31 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j21 : covers 31 [v3_0,v5_0,v6_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j22 : covers 31 [v3_0,v5_0,v7_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j23 : covers 31 [v3_0,v6_0,v7_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j24 : covers 31 [v5_0,v6_0,v7_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j25 : covers 31 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v4_0] = true := by decide +kernel
theorem j26 : covers 31 [v10_0] [v5_0] = false := by decide +kernel
theorem j27 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j28 : covers 31 [v4_0] [v5_0] = false := by decide +kernel
theorem j29 : covers 31 [v6_0] [v5_0] = false := by decide +kernel
theorem j30 : covers 31 [v7_0] [v5_0] = false := by decide +kernel
theorem j31 : covers 31 [v8_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 31 [v9_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 31 [v3_0,v4_0,v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j34 : covers 31 [v3_0,v4_0,v6_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 31 [v3_0,v4_0,v7_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j36 : covers 31 [v3_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j37 : covers 31 [v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j38 : covers 31 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = true := by decide +kernel
theorem j39 : covers 31 [v10_0] [v6_0] = false := by decide +kernel
theorem j40 : covers 31 [v3_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 31 [v4_0] [v6_0] = false := by decide +kernel
theorem j42 : covers 31 [v5_0] [v6_0] = false := by decide +kernel
theorem j43 : covers 31 [v7_0] [v6_0] = false := by decide +kernel
theorem j44 : covers 31 [v8_0] [v6_0] = false := by decide +kernel
theorem j45 : covers 31 [v9_0] [v6_0] = false := by decide +kernel
theorem j46 : covers 31 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j47 : covers 31 [v3_0,v4_0,v5_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j48 : covers 31 [v3_0,v4_0,v7_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j49 : covers 31 [v3_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j50 : covers 31 [v4_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j51 : covers 31 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 31 [v10_0] [v7_0] = false := by decide +kernel
theorem j53 : covers 31 [v3_0] [v7_0] = false := by decide +kernel
theorem j54 : covers 31 [v4_0] [v7_0] = false := by decide +kernel
theorem j55 : covers 31 [v5_0] [v7_0] = false := by decide +kernel
theorem j56 : covers 31 [v6_0] [v7_0] = false := by decide +kernel
theorem j57 : covers 31 [v8_0] [v7_0] = false := by decide +kernel
theorem j58 : covers 31 [v9_0] [v7_0] = false := by decide +kernel
theorem j59 : covers 31 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
theorem j60 : covers 31 [v3_0,v4_0,v5_0,v8_0,v9_0] [v7_0] = false := by decide +kernel
theorem j61 : covers 31 [v3_0,v4_0,v6_0,v8_0,v9_0] [v7_0] = false := by decide +kernel
theorem j62 : covers 31 [v3_0,v5_0,v6_0,v8_0,v9_0] [v7_0] = false := by decide +kernel
theorem j63 : covers 31 [v4_0,v5_0,v6_0,v8_0,v9_0] [v7_0] = false := by decide +kernel
theorem j64 : covers 31 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0] [v7_0] = true := by decide +kernel
theorem j65 : covers 31 [v10_0] [v8_0] = true := by decide +kernel
def v78_0 : Nat := v10_0
theorem j66 : (force 31 [v10_0] 0 (v78_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j67 : covers 31 [v3_0] [v8_0] = true := by decide +kernel
theorem j68 : covers 31 [v4_0] [v8_0] = true := by decide +kernel
theorem j69 : covers 31 [v5_0] [v8_0] = true := by decide +kernel
theorem j70 : covers 31 [v6_0] [v8_0] = true := by decide +kernel
theorem j71 : covers 31 [v7_0] [v8_0] = true := by decide +kernel
theorem j72 : covers 31 [v9_0] [v8_0] = true := by decide +kernel
theorem j73 : covers 31 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0] [v8_0] = true := by decide +kernel
theorem j74 : covers 31 [v10_0] [v9_0] = true := by decide +kernel
def v88_0 : Nat := v10_0
theorem j75 : (force 31 [v10_0] 0 (v88_0 ^^^ v9_0) == 1) = true := by decide +kernel
theorem j76 : covers 31 [v3_0] [v9_0] = true := by decide +kernel
theorem j77 : covers 31 [v4_0] [v9_0] = true := by decide +kernel
theorem j78 : covers 31 [v5_0] [v9_0] = true := by decide +kernel
theorem j79 : covers 31 [v6_0] [v9_0] = true := by decide +kernel
theorem j80 : covers 31 [v7_0] [v9_0] = true := by decide +kernel
theorem j81 : covers 31 [v8_0] [v9_0] = true := by decide +kernel
theorem j82 : covers 31 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] [v9_0] = true := by decide +kernel
end S0b3cf107183f01f492efbac10def85bccb4c5fb953ad33396a8230a618ff9145
namespace S0c12fe1dbd99d6fbb9a535cdd2d2be9e0fde397f0d766c04879a0c2accee1d05
def v3_0 : Nat := 7
def v4_0 : Nat := 7
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 7 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v6_0
theorem j4 : (force 7 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
end S0c12fe1dbd99d6fbb9a535cdd2d2be9e0fde397f0d766c04879a0c2accee1d05
namespace S0ced31b6e21ecbe841004e9fd0f49d25addf04dbc729b2ce1e27e00caeeb7a3e
def v3_0 : Nat := 14
def v4_0 : Nat := 15
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 15 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end S0ced31b6e21ecbe841004e9fd0f49d25addf04dbc729b2ce1e27e00caeeb7a3e
namespace S0ceffdb294f809d84cfb54ce459631a101b94b821195807aa04063aeda8ad123
def v3_0 : Nat := 3
def v4_0 : Nat := 9
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S0ceffdb294f809d84cfb54ce459631a101b94b821195807aa04063aeda8ad123
namespace S0dc3a3489be1b3e282a9198b86ecf119cea73b31ae751eb4702839933cb524ac
def v3_0 : Nat := 7
def v4_0 : Nat := 25
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S0dc3a3489be1b3e282a9198b86ecf119cea73b31ae751eb4702839933cb524ac
namespace S0de5398faa4db24f8a69d4e22ee24c509a6e7fa74121757a704df43d1133469a
def v3_0 : Nat := 14
def v4_0 : Nat := 13
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S0de5398faa4db24f8a69d4e22ee24c509a6e7fa74121757a704df43d1133469a
namespace S0e35f9f02dce7dfbb1fad498a79ea6a5808f8af50eef934696e07ef597b5ef9d
def v3_0 : Nat := 10
def v4_0 : Nat := 6
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S0e35f9f02dce7dfbb1fad498a79ea6a5808f8af50eef934696e07ef597b5ef9d
namespace S1082e179d543372e45c546f29d463f4c5652b21735fd53d8dcb42c1b7d6f5703
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 8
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
def v20_0 : Nat := (v3_0 &&& v4_0)
theorem j12 : (force 15 [v6_0] 0 (v20_0 ^^^ v5_0) == 1) = true := by decide +kernel
end S1082e179d543372e45c546f29d463f4c5652b21735fd53d8dcb42c1b7d6f5703
namespace S120992fea0a9d902fefe5aa737594da02945f9da2b380185de72c5452d212207
def v3_0 : Nat := 15
def v4_0 : Nat := 10
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 15 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end S120992fea0a9d902fefe5aa737594da02945f9da2b380185de72c5452d212207
