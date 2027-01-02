import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace S6cb46b07e288ae0cdbf3d9112f9a4732d31a4ddb7c46044b60d5e68bf8d968a2
def v4_0 : Nat := 255
def v5_0 : Nat := 240
def v6_0 : Nat := 204
def v7_0 : Nat := 170
def v8_0 : Nat := 0
def v8_1 : Nat := 255
def v9_0 : Nat := 255
def v9_1 : Nat := 240
def v10_0 : Nat := (v5_0 ^^^ v4_0)
def v11_0 : Nat := (v6_0 &&& v7_0)
def v12_0 : Nat := (v11_0 &&& v10_0)
def v13_0 : Nat := (v11_0 ^^^ v4_0)
def v14_0 : Nat := (v4_0 ^^^ (v12_0 ^^^ v10_0))
theorem j0 : covers 255 [v8_0,v8_1] [v10_0] = false := by decide +kernel
theorem j1 : covers 255 [v8_0,v8_1,v9_0,v9_1] [v10_0] = true := by decide +kernel
theorem j2 : covers 255 [v10_0] [v5_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v6_0,v9_0,v9_1] [v11_0] = false := by decide +kernel
theorem j4 : covers 255 [v6_0,v7_0] [v11_0] = true := by decide +kernel
theorem j5 : (force 255 [v11_0] 1 v14_0 == 2) = true := by decide +kernel
theorem j6 : (force 255 [v13_0] 1 v10_0 == 3) = true := by decide +kernel
theorem j7 : covers 255 [v12_0] [v11_0] = false := by decide +kernel
theorem j8 : covers 255 [v12_0,v11_0] [v10_0] = false := by decide +kernel
theorem j9 : covers 255 [v8_0,v8_1,v10_0] [v11_0] = false := by decide +kernel
theorem j10 : covers 255 [v10_0,v11_0] [v12_0] = true := by decide +kernel
end S6cb46b07e288ae0cdbf3d9112f9a4732d31a4ddb7c46044b60d5e68bf8d968a2
namespace S2629c7ecd3f6e80ebb088d06b3bd5cabe7b29ab51733a4693425f978dead9dc4
def v2_0 : Nat := 0xf0f0f0f0f0f0f0f0
def v2_1 : Nat := 0xff00ff00ff00ff00
def v2_2 : Nat := 0xffff0000ffff0000
def v2_3 : Nat := 0xffffffff00000000
def v3_0 : Nat := 0xaaaaaaaaaaaaaaaa
def v3_1 : Nat := 0xcccccccccccccccc
def v4_0 : Nat := 0xfedcba9876543210
def v4_1 : Nat := 0xaaaaaaaaaaaaaaaa
def v4_2 : Nat := 0xcccccccccccccccc
def v5_0 : Nat := 0
def v5_1 : Nat := 0xff00ff00ff00ff0
def v5_2 : Nat := 0xf0ff0f00f0ff0f0
def v5_3 : Nat := 0xf0f0f0ff0f0f0f0
def v6_0 : Nat := 0xf0f0f0f0f0f0f0f0
def v7_0 : Nat := 0xfedcba9876543210
def v7_1 : Nat := 0x9999999999999999
def v7_2 : Nat := 0xcccccccccccccccc
def v8_0 : Nat := 0xfedcba9876543210
def v8_1 : Nat := 0xcccccccccccccccc
def v8_2 : Nat := 0xaaaaaaaaaaaaaaaa
def v9_0 : Nat := 0xfedcba9876543210
def v9_1 : Nat := 0x6666666666666666
def v9_2 : Nat := 0xcccccccccccccccc
def v10_0 : Nat := 0xefcdab8967452301
def v10_1 : Nat := 0xaaaaaaaaaaaaaaaa
def v10_2 : Nat := 0xcccccccccccccccc
def v11_0 : Nat := 0xdcfe98ba54761032
def v11_1 : Nat := 0xaaaaaaaaaaaaaaaa
def v11_2 : Nat := 0xcccccccccccccccc
def v12_0 : Nat := 0xba98fedc32107654
def v12_1 : Nat := 0xaaaaaaaaaaaaaaaa
def v12_2 : Nat := 0xcccccccccccccccc
def v13_0 : Nat := 0x76543210fedcba98
def v13_1 : Nat := 0xaaaaaaaaaaaaaaaa
def v13_2 : Nat := 0xcccccccccccccccc
theorem j0 : covers 0xffffffffffffffff [v5_0,v5_1,v5_2,v5_3,v4_0,v4_1,v4_2] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
theorem j1 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v2_0,v2_1,v2_2,v2_3] = false := by decide +kernel
theorem j2 : covers 0xffffffffffffffff [v5_0,v5_1,v5_2,v5_3] [v6_0] = false := by decide +kernel
theorem j3 : covers 0xffffffffffffffff [v5_0,v5_1,v5_2,v5_3,v4_0,v4_1,v4_2] [v6_0] = true := by decide +kernel
theorem j4 : covers 0xffffffffffffffff [v2_0,v2_1,v2_2,v2_3] [v4_0,v4_1,v4_2] = false := by decide +kernel
theorem j5 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v7_0,v7_1,v7_2] = true := by decide +kernel
theorem j6 : covers 0xffffffffffffffff [v7_0,v7_1,v7_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j7 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v8_0,v8_1,v8_2] = true := by decide +kernel
theorem j8 : covers 0xffffffffffffffff [v8_0,v8_1,v8_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j9 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v9_0,v9_1,v9_2] = true := by decide +kernel
theorem j10 : covers 0xffffffffffffffff [v9_0,v9_1,v9_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j11 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v10_0,v10_1,v10_2] = true := by decide +kernel
theorem j12 : covers 0xffffffffffffffff [v10_0,v10_1,v10_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j13 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v11_0,v11_1,v11_2] = true := by decide +kernel
theorem j14 : covers 0xffffffffffffffff [v11_0,v11_1,v11_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j15 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v12_0,v12_1,v12_2] = true := by decide +kernel
theorem j16 : covers 0xffffffffffffffff [v12_0,v12_1,v12_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j17 : covers 0xffffffffffffffff [v4_0,v4_1,v4_2] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j18 : covers 0xffffffffffffffff [v13_0,v13_1,v13_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
end S2629c7ecd3f6e80ebb088d06b3bd5cabe7b29ab51733a4693425f978dead9dc4
namespace S9713cf495aad756b7446c8aa7b999db9713c8b755c72f4cde95efe77c71a3c6d
def v2_0 : Nat := 0xf0f0f0f0
def v2_1 : Nat := 0xff00ff00
def v2_2 : Nat := 0xffff0000
def v3_0 : Nat := 0xcccccccc
def v4_0 : Nat := 0xaaaaaaaa
def v5_0 : Nat := 0x55555555
def v6_0 : Nat := 0xffffffff
def v7_0 : Nat := v3_0
def v7_1 : Nat := v5_0
def v8_0 : Nat := (v4_0 ^^^ v5_0)
theorem j0 : (force 0xffffffff [v6_0] 1 v8_0 == 2) = true := by decide +kernel
theorem j1 : (force 0xffffffff [v4_0] 1 v5_0 == 1) = true := by decide +kernel
theorem j2 : (force 0xffffffff [v4_0] 0 v5_0 == 2) = true := by decide +kernel
theorem j3 : (force 0xffffffff [v3_0] 1 v5_0 == 3) = true := by decide +kernel
theorem j4 : (force 0xffffffff [v3_0] 2 v5_0 == 0) = true := by decide +kernel
theorem j5 : covers 0xffffffff [v2_0,v2_1,v2_2] [v7_0,v7_1] = false := by decide +kernel
theorem j6 : covers 0xffffffff [v2_0,v2_1,v2_2,v3_0] [v7_0,v7_1] = false := by decide +kernel
theorem j7 : covers 0xffffffff [v2_0,v2_1,v2_2,v4_0] [v7_0,v7_1] = false := by decide +kernel
theorem j8 : covers 0xffffffff [v3_0,v4_0] [v7_0,v7_1] = true := by decide +kernel
theorem j9 : covers 0xffffffff [v7_0,v7_1] [v3_0,v4_0] = true := by decide +kernel
end S9713cf495aad756b7446c8aa7b999db9713c8b755c72f4cde95efe77c71a3c6d
namespace S68facab7eb21f03e17281c1ff0f6d60b376cac7a6bb3a268c01e281e97d9aac6
def v176_0 : Nat := 2
def v177_0 : Nat := 0
def v178_0 : Nat := 2
theorem j0 : covers 3 [v177_0] [v178_0] = false := by decide +kernel
theorem j1 : covers 3 [v176_0] [v178_0] = true := by decide +kernel
theorem j2 : (force 3 [v176_0] 0 v178_0 == 1) = true := by decide +kernel
theorem j3 : (force 3 [v176_0] 1 v178_0 == 2) = true := by decide +kernel
end S68facab7eb21f03e17281c1ff0f6d60b376cac7a6bb3a268c01e281e97d9aac6
namespace S8f04689de5992b07153a89b88c612549d1548854307ba144c4a4e04b2c42db6d
def v2_0 : Nat := 0x96696996
def v2_1 : Nat := 0x177e7ee8
def v2_2 : Nat := 0xe8808000
def v3_0 : Nat := 0x96696996
def v3_1 : Nat := 0x177e7ee8
def v3_2 : Nat := 0xe8808000
def v4_0 : Nat := 0
def v5_0 : Nat := 0
theorem j0 : covers 0xffffffff [v2_0,v2_1,v2_2] [v3_0,v3_1,v3_2] = true := by decide +kernel
theorem j1 : covers 0xffffffff [v3_0,v3_1,v3_2] [v2_0,v2_1,v2_2] = true := by decide +kernel
theorem j2 : covers 0xffffffff [v4_0] [v5_0] = true := by decide +kernel
theorem j3 : covers 0xffffffff [v5_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 0xffffffff [v4_0] [v2_0,v2_1,v2_2] = false := by decide +kernel
def v11_0 : Nat := 0x96696996
theorem j5 : (force 0xffffffff [v3_0,v3_1,v3_2] 3 v11_0 == 2) = true := by decide +kernel
theorem j6 : (force 0xffffffff [v4_0] 0 v11_0 == 3) = true := by decide +kernel
end S8f04689de5992b07153a89b88c612549d1548854307ba144c4a4e04b2c42db6d
