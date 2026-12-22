import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sc84f70382f78f5d824c9869ade6ba2b1c967f7c1d999c159106f4d3a0d10801e
def v3_0 : Nat := 254
def v4_0 : Nat := 253
def v5_0 : Nat := 251
def v6_0 : Nat := 247
def v7_0 : Nat := 239
def v8_0 : Nat := 223
def v9_0 : Nat := 191
def v10_0 : Nat := 127
def v11_0 : Nat := (v3_0 ^^^ v3_0)
def v12_0 : Nat := 255
theorem j0 : covers 255 [v11_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 255 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 255 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 255 [v8_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 255 [v9_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 255 [v10_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v3_0] = false := by decide +kernel
theorem j10 : covers 255 [v4_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v3_0] = false := by decide +kernel
theorem j11 : covers 255 [v4_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v3_0] = false := by decide +kernel
theorem j12 : covers 255 [v4_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v3_0] = false := by decide +kernel
theorem j13 : covers 255 [v4_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v3_0] = false := by decide +kernel
theorem j14 : covers 255 [v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v3_0] = false := by decide +kernel
theorem j15 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v3_0] = true := by decide +kernel
theorem j16 : covers 255 [v11_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
theorem j18 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 255 [v6_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 255 [v7_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 255 [v8_0] [v4_0] = false := by decide +kernel
theorem j22 : covers 255 [v9_0] [v4_0] = false := by decide +kernel
theorem j23 : covers 255 [v10_0] [v4_0] = false := by decide +kernel
theorem j24 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j25 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v4_0] = false := by decide +kernel
theorem j26 : covers 255 [v3_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v4_0] = false := by decide +kernel
theorem j27 : covers 255 [v3_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v4_0] = false := by decide +kernel
theorem j28 : covers 255 [v3_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v4_0] = false := by decide +kernel
theorem j29 : covers 255 [v3_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v4_0] = false := by decide +kernel
theorem j30 : covers 255 [v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v4_0] = false := by decide +kernel
theorem j31 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 255 [v11_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 255 [v3_0] [v5_0] = false := by decide +kernel
theorem j34 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 255 [v6_0] [v5_0] = false := by decide +kernel
theorem j36 : covers 255 [v7_0] [v5_0] = false := by decide +kernel
theorem j37 : covers 255 [v8_0] [v5_0] = false := by decide +kernel
theorem j38 : covers 255 [v9_0] [v5_0] = false := by decide +kernel
theorem j39 : covers 255 [v10_0] [v5_0] = false := by decide +kernel
theorem j40 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j41 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v10_0] [v5_0] = false := by decide +kernel
theorem j42 : covers 255 [v3_0,v4_0,v6_0,v7_0,v9_0,v10_0] [v5_0] = false := by decide +kernel
theorem j43 : covers 255 [v3_0,v4_0,v6_0,v8_0,v9_0,v10_0] [v5_0] = false := by decide +kernel
theorem j44 : covers 255 [v3_0,v4_0,v7_0,v8_0,v9_0,v10_0] [v5_0] = false := by decide +kernel
theorem j45 : covers 255 [v3_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v5_0] = false := by decide +kernel
theorem j46 : covers 255 [v4_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v5_0] = false := by decide +kernel
theorem j47 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v5_0] = true := by decide +kernel
theorem j48 : covers 255 [v11_0] [v6_0] = false := by decide +kernel
theorem j49 : covers 255 [v3_0] [v6_0] = false := by decide +kernel
theorem j50 : covers 255 [v4_0] [v6_0] = false := by decide +kernel
theorem j51 : covers 255 [v5_0] [v6_0] = false := by decide +kernel
theorem j52 : covers 255 [v7_0] [v6_0] = false := by decide +kernel
theorem j53 : covers 255 [v8_0] [v6_0] = false := by decide +kernel
theorem j54 : covers 255 [v9_0] [v6_0] = false := by decide +kernel
theorem j55 : covers 255 [v10_0] [v6_0] = false := by decide +kernel
theorem j56 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j57 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v10_0] [v6_0] = false := by decide +kernel
theorem j58 : covers 255 [v3_0,v4_0,v5_0,v7_0,v9_0,v10_0] [v6_0] = false := by decide +kernel
theorem j59 : covers 255 [v3_0,v4_0,v5_0,v8_0,v9_0,v10_0] [v6_0] = false := by decide +kernel
theorem j60 : covers 255 [v3_0,v4_0,v7_0,v8_0,v9_0,v10_0] [v6_0] = false := by decide +kernel
theorem j61 : covers 255 [v3_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v6_0] = false := by decide +kernel
theorem j62 : covers 255 [v4_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v6_0] = false := by decide +kernel
theorem j63 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0,v10_0] [v6_0] = true := by decide +kernel
theorem j64 : covers 255 [v11_0] [v7_0] = false := by decide +kernel
theorem j65 : covers 255 [v3_0] [v7_0] = false := by decide +kernel
theorem j66 : covers 255 [v4_0] [v7_0] = false := by decide +kernel
theorem j67 : covers 255 [v5_0] [v7_0] = false := by decide +kernel
theorem j68 : covers 255 [v6_0] [v7_0] = false := by decide +kernel
theorem j69 : covers 255 [v8_0] [v7_0] = false := by decide +kernel
theorem j70 : covers 255 [v9_0] [v7_0] = false := by decide +kernel
theorem j71 : covers 255 [v10_0] [v7_0] = false := by decide +kernel
theorem j72 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0] [v7_0] = false := by decide +kernel
theorem j73 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v10_0] [v7_0] = false := by decide +kernel
theorem j74 : covers 255 [v3_0,v4_0,v5_0,v6_0,v9_0,v10_0] [v7_0] = false := by decide +kernel
theorem j75 : covers 255 [v3_0,v4_0,v5_0,v8_0,v9_0,v10_0] [v7_0] = false := by decide +kernel
theorem j76 : covers 255 [v3_0,v4_0,v6_0,v8_0,v9_0,v10_0] [v7_0] = false := by decide +kernel
theorem j77 : covers 255 [v3_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v7_0] = false := by decide +kernel
theorem j78 : covers 255 [v4_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v7_0] = false := by decide +kernel
theorem j79 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0,v10_0] [v7_0] = true := by decide +kernel
theorem j80 : covers 255 [v11_0] [v8_0] = false := by decide +kernel
theorem j81 : covers 255 [v3_0] [v8_0] = false := by decide +kernel
theorem j82 : covers 255 [v4_0] [v8_0] = false := by decide +kernel
theorem j83 : covers 255 [v5_0] [v8_0] = false := by decide +kernel
theorem j84 : covers 255 [v6_0] [v8_0] = false := by decide +kernel
theorem j85 : covers 255 [v7_0] [v8_0] = false := by decide +kernel
theorem j86 : covers 255 [v9_0] [v8_0] = false := by decide +kernel
theorem j87 : covers 255 [v10_0] [v8_0] = false := by decide +kernel
theorem j88 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0] [v8_0] = false := by decide +kernel
theorem j89 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v10_0] [v8_0] = false := by decide +kernel
theorem j90 : covers 255 [v3_0,v4_0,v5_0,v6_0,v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j91 : covers 255 [v3_0,v4_0,v5_0,v7_0,v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j92 : covers 255 [v3_0,v4_0,v6_0,v7_0,v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j93 : covers 255 [v3_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j94 : covers 255 [v4_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j95 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0,v10_0] [v8_0] = true := by decide +kernel
theorem j96 : covers 255 [v11_0] [v9_0] = false := by decide +kernel
theorem j97 : covers 255 [v3_0] [v9_0] = false := by decide +kernel
theorem j98 : covers 255 [v4_0] [v9_0] = false := by decide +kernel
theorem j99 : covers 255 [v5_0] [v9_0] = false := by decide +kernel
theorem j100 : covers 255 [v6_0] [v9_0] = false := by decide +kernel
theorem j101 : covers 255 [v7_0] [v9_0] = false := by decide +kernel
theorem j102 : covers 255 [v8_0] [v9_0] = false := by decide +kernel
theorem j103 : covers 255 [v10_0] [v9_0] = false := by decide +kernel
theorem j104 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] [v9_0] = false := by decide +kernel
theorem j105 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v10_0] [v9_0] = false := by decide +kernel
theorem j106 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v10_0] [v9_0] = false := by decide +kernel
theorem j107 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v10_0] [v9_0] = false := by decide +kernel
theorem j108 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v10_0] [v9_0] = false := by decide +kernel
theorem j109 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v9_0] = false := by decide +kernel
theorem j110 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v9_0] = false := by decide +kernel
theorem j111 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v9_0] = true := by decide +kernel
theorem j112 : covers 255 [v11_0] [v10_0] = false := by decide +kernel
theorem j113 : covers 255 [v3_0] [v10_0] = false := by decide +kernel
theorem j114 : covers 255 [v4_0] [v10_0] = false := by decide +kernel
theorem j115 : covers 255 [v5_0] [v10_0] = false := by decide +kernel
theorem j116 : covers 255 [v6_0] [v10_0] = false := by decide +kernel
theorem j117 : covers 255 [v7_0] [v10_0] = false := by decide +kernel
theorem j118 : covers 255 [v8_0] [v10_0] = false := by decide +kernel
theorem j119 : covers 255 [v9_0] [v10_0] = false := by decide +kernel
theorem j120 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] [v10_0] = false := by decide +kernel
theorem j121 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0] [v10_0] = false := by decide +kernel
theorem j122 : covers 255 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0] [v10_0] = false := by decide +kernel
theorem j123 : covers 255 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0] [v10_0] = false := by decide +kernel
theorem j124 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = false := by decide +kernel
theorem j125 : covers 255 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = false := by decide +kernel
theorem j126 : covers 255 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = false := by decide +kernel
theorem j127 : covers 255 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = true := by decide +kernel
end Sc84f70382f78f5d824c9869ade6ba2b1c967f7c1d999c159106f4d3a0d10801e
namespace Sc92de63d189ffd281fa3e0490c16fcbbcc642b176ad8ac65537d9bc1a65571a8
def v3_0 : Nat := 165
def v4_0 : Nat := 201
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
end Sc92de63d189ffd281fa3e0490c16fcbbcc642b176ad8ac65537d9bc1a65571a8
namespace Sc9bcd59f167e4765df2984e2b033e8753f7f2421e1629e1dcca291680cac4ed8
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 10
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := (v4_0 ^^^ v5_0)
theorem j5 : (force 15 [v7_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0,v6_0] [v3_0] = true := by decide +kernel
def v18_0 : Nat := (v5_0 ^^^ v6_0)
theorem j8 : (force 15 [v7_0] 0 (v18_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j9 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j10 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v6_0] [v4_0] = true := by decide +kernel
def v25_0 : Nat := v6_0
theorem j14 : (force 15 [v7_0] 0 (v25_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v28_0 : Nat := (v3_0 ^^^ v5_0)
theorem j16 : (force 15 [v7_0] 0 (v28_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v36_0 : Nat := (v3_0 ^^^ v4_0)
theorem j23 : (force 15 [v7_0] 0 (v36_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v6_0] [v5_0] = true := by decide +kernel
def v39_0 : Nat := (v3_0 ^^^ v6_0)
theorem j25 : (force 15 [v7_0] 0 (v39_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j26 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j27 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j28 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 15 [v4_0] [v6_0] = true := by decide +kernel
def v46_0 : Nat := v4_0
theorem j31 : (force 15 [v7_0] 0 (v46_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j32 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j33 : covers 15 [v3_0,v5_0] [v6_0] = true := by decide +kernel
def v50_0 : Nat := (v3_0 ^^^ v5_0)
theorem j34 : (force 15 [v7_0] 0 (v50_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sc9bcd59f167e4765df2984e2b033e8753f7f2421e1629e1dcca291680cac4ed8
namespace Sca63ffb408e8c1bc91e1d9695835f372feb122c378c6406b0c9b8394c095e5ca
def v3_0 : Nat := 6
def v4_0 : Nat := 5
def v5_0 : Nat := 3
def v6_0 : Nat := 0
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := (v4_0 ^^^ v5_0)
theorem j5 : (force 15 [v7_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v24_0 : Nat := (v3_0 ^^^ v5_0)
theorem j14 : (force 15 [v7_0] 0 (v24_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v34_0 : Nat := (v3_0 ^^^ v4_0)
theorem j23 : (force 15 [v7_0] 0 (v34_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j25 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v7_0] [v6_0] = true := by decide +kernel
def v40_0 : Nat := v7_0
theorem j28 : (force 15 [v7_0] 0 (v40_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j29 : covers 15 [v3_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 15 [v4_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 15 [v5_0] [v6_0] = true := by decide +kernel
theorem j32 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sca63ffb408e8c1bc91e1d9695835f372feb122c378c6406b0c9b8394c095e5ca
namespace Scabc060f87ed655c0e2a7586b67e41a9777af8bbc134e8c852dd43b4147ff752
def v3_0 : Nat := 240
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 128
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 255
theorem j0 : covers 255 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 255 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 255 [v4_0,v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 255 [v7_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 255 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 255 [v6_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 255 [v3_0,v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 255 [v7_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 255 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 255 [v6_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 255 [v3_0,v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 255 [v7_0] [v6_0] = false := by decide +kernel
theorem j16 : covers 255 [v3_0] [v6_0] = false := by decide +kernel
theorem j17 : covers 255 [v4_0] [v6_0] = false := by decide +kernel
theorem j18 : covers 255 [v5_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 255 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j20 : covers 255 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j21 : covers 255 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 255 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
def v32_0 : Nat := (v3_0 &&& (v4_0 &&& v5_0))
theorem j23 : (force 255 [v7_0] 0 (v32_0 ^^^ v6_0) == 1) = true := by decide +kernel
end Scabc060f87ed655c0e2a7586b67e41a9777af8bbc134e8c852dd43b4147ff752
namespace Scc0112483fae2a7466f23807b08ae51623ec2c3751f9e369ab299bef1dd6a26c
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 7 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v5_0
theorem j4 : (force 7 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
end Scc0112483fae2a7466f23807b08ae51623ec2c3751f9e369ab299bef1dd6a26c
namespace Sce23121dee37044b9e781d24799983bbffe91d1535b75139f08473d5fb238673
def v3_0 : Nat := 3
def v4_0 : Nat := 0
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v5_0
theorem j4 : (force 3 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end Sce23121dee37044b9e781d24799983bbffe91d1535b75139f08473d5fb238673
namespace Sd260f7bd31d9419ff6a1415ddb560c6a97dcccd1652b6883c6b12b481e457542
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 0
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
end Sd260f7bd31d9419ff6a1415ddb560c6a97dcccd1652b6883c6b12b481e457542
namespace Sd31ee5c30b443b86488655612f8cda392a174d9bf2ddd09f70ec413ef40e62aa
def v3_0 : Nat := 7
def v4_0 : Nat := 31
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 31 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 31 [v3_0] [v4_0] = true := by decide +kernel
end Sd31ee5c30b443b86488655612f8cda392a174d9bf2ddd09f70ec413ef40e62aa
namespace Sd36eb689abb1c93cc8e65cff5307d33c2b22fc7fc617b6c5fcdef9986bee90f4
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 7
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v14_0 : Nat := (v4_0 ^^^ v5_0)
theorem j5 : (force 15 [v7_0] 0 (v14_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 15 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v24_0 : Nat := (v3_0 ^^^ v5_0)
theorem j14 : (force 15 [v7_0] 0 (v24_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j16 : covers 15 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v34_0 : Nat := (v3_0 ^^^ v4_0)
theorem j23 : (force 15 [v7_0] 0 (v34_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j25 : covers 15 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j31 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v44_0 : Nat := (v8_0 ^^^ (v3_0 &&& v4_0))
theorem j32 : (force 15 [v7_0] 0 (v44_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j33 : covers 15 [v3_0,v5_0] [v6_0] = true := by decide +kernel
def v47_0 : Nat := (v8_0 ^^^ (v3_0 ^^^ (v3_0 &&& v5_0)))
theorem j34 : (force 15 [v7_0] 0 (v47_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v50_0 : Nat := (v8_0 ^^^ (v4_0 ^^^ (v4_0 &&& v5_0)))
theorem j36 : (force 15 [v7_0] 0 (v50_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j37 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sd36eb689abb1c93cc8e65cff5307d33c2b22fc7fc617b6c5fcdef9986bee90f4
