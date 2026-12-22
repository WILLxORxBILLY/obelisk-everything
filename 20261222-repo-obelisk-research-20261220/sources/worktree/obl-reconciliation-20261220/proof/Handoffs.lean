import Kernel
open OblStudy
set_option maxRecDepth 8000
namespace S4cd8cf8ec1852951a574c5df921501e82a150cbc5bca11d35229850310e6ce65
def v2_0 : Nat := 6
def v3_0 : Nat := 10
def v4_0 : Nat := 12
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 10
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 10
def v12_0 : Nat := 6
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 12
def v16_0 : Nat := 6
theorem j6 : covers 15 [v15_0,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 15 [v15_0,v16_0] [v2_0] = true := by decide +kernel
end S4cd8cf8ec1852951a574c5df921501e82a150cbc5bca11d35229850310e6ce65
namespace S0c6cfbdb0326602de05b2a073f525ba225472420d4798e676fc4fae02075675f
def v2_0 : Nat := 160
def v3_0 : Nat := 72
def v4_0 : Nat := 204
def v4_1 : Nat := 240
def v5_0 : Nat := 160
theorem j0 : covers 255 [v4_0,v4_1,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v4_1,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 204
def v8_1 : Nat := 240
def v9_0 : Nat := 72
theorem j2 : covers 255 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 160
def v13_0 : Nat := 72
theorem j4 : covers 255 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 255 [v12_0,v13_0] [v3_0] = true := by decide +kernel
end S0c6cfbdb0326602de05b2a073f525ba225472420d4798e676fc4fae02075675f
namespace Se22eecc7b4e5351127a39790f922b50952efef352a1605f5b556b691ab8d644e
def v2_0 : Nat := 6
def v3_0 : Nat := 4
def v4_0 : Nat := 0
def v5_0 : Nat := 6
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 6
def v9_0 : Nat := 2
theorem j2 : covers 15 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v9_0] [v3_0] = true := by decide +kernel
end Se22eecc7b4e5351127a39790f922b50952efef352a1605f5b556b691ab8d644e
namespace S951ba6ee1e61583456141827b862154f06f0f5ccc043b16c193ca935ceea1912
def v2_0 : Nat := 16
def v3_0 : Nat := 8
def v4_0 : Nat := 0
def v5_0 : Nat := 16
theorem j0 : covers 31 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 31 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 0
def v9_0 : Nat := 8
theorem j2 : covers 31 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 31 [v8_0,v9_0] [v3_0] = true := by decide +kernel
end S951ba6ee1e61583456141827b862154f06f0f5ccc043b16c193ca935ceea1912
namespace S18d2eb0f9350661c098270f34d5266e86b067ccee083bf3fff66b657496767c2
def v2_0 : Nat := 76
def v3_0 : Nat := 106
def v3_1 : Nat := 12
def v3_2 : Nat := 112
def v4_0 : Nat := 42
theorem j0 : covers 127 [v3_0,v3_1,v3_2,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 127 [v3_0,v3_1,v3_2,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 106
def v7_1 : Nat := 12
def v7_2 : Nat := 112
def v8_0 : Nat := 76
theorem j2 : covers 127 [v7_0,v7_1,v7_2,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 127 [v7_0,v7_1,v7_2,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 42
def v12_0 : Nat := 76
theorem j4 : covers 127 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 127 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end S18d2eb0f9350661c098270f34d5266e86b067ccee083bf3fff66b657496767c2
namespace Sb0f8db1ee952dcdfcca97eda7e452714f61b31c188f63def5bf890a77d8b283e
def v2_0 : Nat := 16
def v3_0 : Nat := 26
def v3_1 : Nat := 28
def v3_2 : Nat := 32
def v4_0 : Nat := 12
theorem j0 : covers 63 [v3_0,v3_1,v3_2,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 63 [v3_0,v3_1,v3_2,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 26
def v7_1 : Nat := 28
def v7_2 : Nat := 32
def v8_0 : Nat := 8
theorem j2 : covers 63 [v7_0,v7_1,v7_2,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 63 [v7_0,v7_1,v7_2,v8_0] [v2_0] = true := by decide +kernel
end Sb0f8db1ee952dcdfcca97eda7e452714f61b31c188f63def5bf890a77d8b283e
namespace Sa9fc42fbf2ed7dba4a210a78460cc9e6a9e9fc57ab5f3b81d140c796c483b1bf
def v2_0 : Nat := 0xa18
def v3_0 : Nat := 0xcf9c
def v3_1 : Nat := 0xf60
def v3_2 : Nat := 0xf000
def v4_0 : Nat := 0x3ae4
def v4_1 : Nat := 0xc078
def v4_2 : Nat := 0x500
theorem j0 : covers 0xffff [v3_0,v3_1,v3_2,v2_0] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v3_1,v3_2,v4_0,v4_1,v4_2] [v2_0] = true := by decide +kernel
end Sa9fc42fbf2ed7dba4a210a78460cc9e6a9e9fc57ab5f3b81d140c796c483b1bf
namespace S6ee139644b9db95c0f52fa67462ae58401aeae6f46d1a470f5160f77d9e76902
def v2_0 : Nat := 8
def v3_0 : Nat := 12
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v8_0 : Nat := 8
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
end S6ee139644b9db95c0f52fa67462ae58401aeae6f46d1a470f5160f77d9e76902
namespace S515df5ae2c0a5e16950b4f7f752ba9733e3cb3234c73467f94f73695650448ba
def v2_0 : Nat := 0x7bde
def v3_0 : Nat := 0x5a5a
def v4_0 : Nat := 0x7bde
theorem j0 : covers 0xffff [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 0x33cc
def v8_0 : Nat := 0x7bde
theorem j2 : covers 0xffff [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 0xf0f0
def v11_1 : Nat := 0xff00
def v12_0 : Nat := 0x7bde
theorem j4 : covers 0xffff [v11_0,v11_1,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v11_0,v11_1,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 0xaaaa
def v15_1 : Nat := 0xcccc
def v16_0 : Nat := 0x7bde
theorem j6 : covers 0xffff [v15_0,v15_1,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v15_0,v15_1,v16_0] [v2_0] = true := by decide +kernel
end S515df5ae2c0a5e16950b4f7f752ba9733e3cb3234c73467f94f73695650448ba
namespace S8febd6c6895e228064a78195d76a64ce7eed0d13528511aba954fd03887e4b3f
def v2_0 : Nat := 120
def v3_0 : Nat := 16
def v4_0 : Nat := 122
def v4_1 : Nat := 4
def v5_0 : Nat := 122
def v5_1 : Nat := 124
theorem j0 : covers 255 [v4_0,v4_1,v2_0] [v5_0,v5_1] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v4_1,v5_0,v5_1] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 122
def v8_1 : Nat := 124
def v9_0 : Nat := 110
theorem j2 : covers 255 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
end S8febd6c6895e228064a78195d76a64ce7eed0d13528511aba954fd03887e4b3f
namespace S7f39146ca3e3390888b17186dab865bada405cb0a5c87bf2e2d514080f60389d
def v2_0 : Nat := 2
def v3_0 : Nat := 4
def v3_1 : Nat := 8
def v4_0 : Nat := 14
theorem j0 : covers 15 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
end S7f39146ca3e3390888b17186dab865bada405cb0a5c87bf2e2d514080f60389d
namespace Sa5a51792b3c4ef24a4e01d23517d4096adfa142184038f86d1042f6595169c17
def v2_0 : Nat := 10
def v3_0 : Nat := 6
def v4_0 : Nat := 0
def v5_0 : Nat := 10
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 10
def v9_0 : Nat := 6
theorem j2 : covers 15 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 12
def v13_0 : Nat := 6
theorem j4 : covers 15 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 15 [v12_0,v13_0] [v3_0] = true := by decide +kernel
end Sa5a51792b3c4ef24a4e01d23517d4096adfa142184038f86d1042f6595169c17
namespace Sa5bd8ffa20e268f648c4a04d24a6dccfe91e31d4613a35c7525aefddae77e09f
def v2_0 : Nat := 6
def v3_0 : Nat := 0
def v4_0 : Nat := 6
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 6
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 10
def v12_0 : Nat := 6
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end Sa5bd8ffa20e268f648c4a04d24a6dccfe91e31d4613a35c7525aefddae77e09f
namespace S65c2639e72985777ab169dad7bf4c46d9fb80788cbdc13cfab7bf50abcf69f8c
def v2_0 : Nat := 8
def v3_0 : Nat := 2
def v3_1 : Nat := 4
def v4_0 : Nat := 14
theorem j0 : covers 15 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 2
def v7_1 : Nat := 4
def v8_0 : Nat := 12
theorem j2 : covers 15 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
end S65c2639e72985777ab169dad7bf4c46d9fb80788cbdc13cfab7bf50abcf69f8c
namespace S24df89b7ed739befa2cd0e287ffe037de557bd3e5eabad07aa2086d3f74d2984
def v2_0 : Nat := 14
def v3_0 : Nat := 12
def v4_0 : Nat := 14
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v8_0 : Nat := 14
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 6
def v12_0 : Nat := 14
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 8
def v16_0 : Nat := 14
theorem j6 : covers 15 [v15_0,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 15 [v15_0,v16_0] [v2_0] = true := by decide +kernel
end S24df89b7ed739befa2cd0e287ffe037de557bd3e5eabad07aa2086d3f74d2984
namespace Sdef7d0d29218618ad40e80c3fecefc099ac7bd31ed6729605fdfccda726b9f0f
def v2_0 : Nat := 2
def v3_0 : Nat := 32
def v4_0 : Nat := 0
def v5_0 : Nat := 2
theorem j0 : covers 127 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 127 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 2
def v9_0 : Nat := 32
theorem j2 : covers 127 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 127 [v8_0,v9_0] [v3_0] = true := by decide +kernel
end Sdef7d0d29218618ad40e80c3fecefc099ac7bd31ed6729605fdfccda726b9f0f
namespace Sa00e1d5e93d87f6f6ea1989c958143e5d2580780f3d4b91105400d2b30487a22
def v2_0 : Nat := 10
def v3_0 : Nat := 2
def v3_1 : Nat := 12
def v4_0 : Nat := 10
theorem j0 : covers 15 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 4
def v7_1 : Nat := 8
def v8_0 : Nat := 10
theorem j2 : covers 15 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
end Sa00e1d5e93d87f6f6ea1989c958143e5d2580780f3d4b91105400d2b30487a22
namespace S712488acac1dc6ec4f423b0966d1309b48e85f9e8080256a45c098731034db91
def v2_0 : Nat := 2
def v3_0 : Nat := 0
def v4_0 : Nat := 2
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 2
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 10
def v12_0 : Nat := 2
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end S712488acac1dc6ec4f423b0966d1309b48e85f9e8080256a45c098731034db91
namespace S6a9ffb9db194b2ad53b2e0c365e0e9598f9039f97aba7aef94371d86acb12dfa
def v2_0 : Nat := 36
def v3_0 : Nat := 108
def v4_0 : Nat := 14
def v4_1 : Nat := 112
def v5_0 : Nat := 90
theorem j0 : covers 127 [v4_0,v4_1,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 127 [v4_0,v4_1,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 14
def v8_1 : Nat := 112
def v9_0 : Nat := 108
theorem j2 : covers 127 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 127 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 90
def v12_1 : Nat := 84
def v12_2 : Nat := 32
def v13_0 : Nat := 108
theorem j4 : covers 127 [v12_0,v12_1,v12_2,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 127 [v12_0,v12_1,v12_2,v13_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 18
def v16_1 : Nat := 28
def v16_2 : Nat := 96
def v17_0 : Nat := 90
theorem j6 : covers 127 [v16_0,v16_1,v16_2,v2_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 127 [v16_0,v16_1,v16_2,v17_0] [v2_0] = true := by decide +kernel
end S6a9ffb9db194b2ad53b2e0c365e0e9598f9039f97aba7aef94371d86acb12dfa
namespace S155dc1ea9eac2b91ace02d399fef54687c4d3c5e4764a125a9b985d01a65ef17
def v2_0 : Nat := 8
def v3_0 : Nat := 10
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 8
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
end S155dc1ea9eac2b91ace02d399fef54687c4d3c5e4764a125a9b985d01a65ef17
namespace S9ef570e83f5309a809135419072ec057d7f9cb60c6f1cb97cb4f490021a00023
def v2_0 : Nat := 6
def v3_0 : Nat := 12
def v4_0 : Nat := 6
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v8_0 : Nat := 6
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
end S9ef570e83f5309a809135419072ec057d7f9cb60c6f1cb97cb4f490021a00023
namespace S81f4af66c57b6a80dc28aaadcc0486c54220614601274f4ecb88e7576c2c423f
def v2_0 : Nat := 10
def v3_0 : Nat := 12
def v4_0 : Nat := 10
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 6
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 12
def v12_0 : Nat := 10
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 6
def v16_0 : Nat := 12
theorem j6 : covers 15 [v15_0,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 15 [v15_0,v16_0] [v2_0] = true := by decide +kernel
end S81f4af66c57b6a80dc28aaadcc0486c54220614601274f4ecb88e7576c2c423f
namespace S5b96cea3f6350d8b5d1092fd1e8693e8a31178cb30164e475b655073d6a506be
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0xaaaa
def v3_1 : Nat := 0x33cc
def v3_2 : Nat := 0xff0
def v4_0 : Nat := 0xc33c
theorem j0 : covers 0xffff [v3_0,v3_1,v3_2,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v3_1,v3_2,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 0xc33c
def v8_0 : Nat := 0xff00
theorem j2 : covers 0xffff [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v7_0,v8_0] [v2_0] = true := by decide +kernel
end S5b96cea3f6350d8b5d1092fd1e8693e8a31178cb30164e475b655073d6a506be
namespace S83a54fa4dbcb2e9ba395f7251a8582cf160a78355c72c8fc110430dee529fc67
def v2_0 : Nat := 2
def v2_1 : Nat := 4
def v3_0 : Nat := 0
def v4_0 : Nat := 2
def v4_1 : Nat := 4
theorem j0 : covers 7 [v3_0,v2_0,v2_1] [v4_0,v4_1] = true := by decide +kernel
theorem j1 : covers 7 [v3_0,v4_0,v4_1] [v2_0,v2_1] = true := by decide +kernel
def v7_0 : Nat := 6
def v8_0 : Nat := 2
def v8_1 : Nat := 4
theorem j2 : covers 7 [v7_0,v2_0,v2_1] [v8_0,v8_1] = true := by decide +kernel
theorem j3 : covers 7 [v7_0,v8_0,v8_1] [v2_0,v2_1] = true := by decide +kernel
def v11_0 : Nat := 2
def v12_0 : Nat := 2
def v12_1 : Nat := 4
theorem j4 : covers 7 [v11_0,v2_0,v2_1] [v12_0,v12_1] = true := by decide +kernel
theorem j5 : covers 7 [v11_0,v12_0,v12_1] [v2_0,v2_1] = true := by decide +kernel
end S83a54fa4dbcb2e9ba395f7251a8582cf160a78355c72c8fc110430dee529fc67
namespace S5dc8e5f33c2ed4f4bfa40e03b48c252f46fa850abeb591d727c2acfe8c11f346
def v2_0 : Nat := 8
def v3_0 : Nat := 12
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v8_0 : Nat := 8
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 6
def v12_0 : Nat := 8
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end S5dc8e5f33c2ed4f4bfa40e03b48c252f46fa850abeb591d727c2acfe8c11f346
namespace Sc9368480092997a5a637e79aef3b7c85e0d2011096a7d001bced4b88591af272
def v2_0 : Nat := 0xaaaa
def v2_1 : Nat := 0xcccc
def v2_2 : Nat := 0xf0f0
def v2_3 : Nat := 0xff00
def v3_0 : Nat := 0
def v4_0 : Nat := 0xaaaa
def v4_1 : Nat := 0xcccc
def v4_2 : Nat := 0xf0f0
def v4_3 : Nat := 0xff00
theorem j0 : covers 0xffff [v3_0,v2_0,v2_1,v2_2,v2_3] [v4_0,v4_1,v4_2,v4_3] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v4_0,v4_1,v4_2,v4_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
def v7_0 : Nat := 0xcccc
def v7_1 : Nat := 0xf0f0
def v7_2 : Nat := 0xff00
def v8_0 : Nat := 0xaaaa
def v8_1 : Nat := 0xcccc
def v8_2 : Nat := 0xf0f0
def v8_3 : Nat := 0xff00
theorem j2 : covers 0xffff [v7_0,v7_1,v7_2,v2_0,v2_1,v2_2,v2_3] [v8_0,v8_1,v8_2,v8_3] = true := by decide +kernel
theorem j3 : covers 0xffff [v7_0,v7_1,v7_2,v8_0,v8_1,v8_2,v8_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
def v11_0 : Nat := 0xaaaa
def v11_1 : Nat := 0xf0f0
def v11_2 : Nat := 0xff00
def v12_0 : Nat := 0xaaaa
def v12_1 : Nat := 0xcccc
def v12_2 : Nat := 0xf0f0
def v12_3 : Nat := 0xff00
theorem j4 : covers 0xffff [v11_0,v11_1,v11_2,v2_0,v2_1,v2_2,v2_3] [v12_0,v12_1,v12_2,v12_3] = true := by decide +kernel
theorem j5 : covers 0xffff [v11_0,v11_1,v11_2,v12_0,v12_1,v12_2,v12_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
def v15_0 : Nat := 0xaaaa
def v15_1 : Nat := 0xcccc
def v15_2 : Nat := 0xff00
def v16_0 : Nat := 0xaaaa
def v16_1 : Nat := 0xcccc
def v16_2 : Nat := 0xf0f0
def v16_3 : Nat := 0xff00
theorem j6 : covers 0xffff [v15_0,v15_1,v15_2,v2_0,v2_1,v2_2,v2_3] [v16_0,v16_1,v16_2,v16_3] = true := by decide +kernel
theorem j7 : covers 0xffff [v15_0,v15_1,v15_2,v16_0,v16_1,v16_2,v16_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
def v19_0 : Nat := 0xaaaa
def v19_1 : Nat := 0xcccc
def v19_2 : Nat := 0xf0f0
def v20_0 : Nat := 0xaaaa
def v20_1 : Nat := 0xcccc
def v20_2 : Nat := 0xf0f0
def v20_3 : Nat := 0xff00
theorem j8 : covers 0xffff [v19_0,v19_1,v19_2,v2_0,v2_1,v2_2,v2_3] [v20_0,v20_1,v20_2,v20_3] = true := by decide +kernel
theorem j9 : covers 0xffff [v19_0,v19_1,v19_2,v20_0,v20_1,v20_2,v20_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
end Sc9368480092997a5a637e79aef3b7c85e0d2011096a7d001bced4b88591af272
namespace S5ad32821afd72e059ca9fd7a3d0400a548e488f1998f89ea4db1e14bdb2946e3
def v2_0 : Nat := 36
def v3_0 : Nat := 24
def v4_0 : Nat := 54
def v5_0 : Nat := 36
theorem j0 : covers 63 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 63 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 18
def v8_1 : Nat := 36
def v9_0 : Nat := 24
theorem j2 : covers 63 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 63 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 56
def v13_0 : Nat := 24
theorem j4 : covers 63 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 63 [v12_0,v13_0] [v3_0] = true := by decide +kernel
end S5ad32821afd72e059ca9fd7a3d0400a548e488f1998f89ea4db1e14bdb2946e3
namespace Se41afaf2e28df468d3f79e584d682c3bb16363872dd8a35007c60cb75428a6ad
def v2_0 : Nat := 240
def v3_0 : Nat := 248
def v4_0 : Nat := 250
def v4_1 : Nat := 252
def v5_0 : Nat := 240
theorem j0 : covers 255 [v4_0,v4_1,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v4_1,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 252
def v9_0 : Nat := 248
theorem j2 : covers 255 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 250
def v13_0 : Nat := 248
theorem j4 : covers 255 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 255 [v12_0,v13_0] [v3_0] = true := by decide +kernel
end Se41afaf2e28df468d3f79e584d682c3bb16363872dd8a35007c60cb75428a6ad
namespace S3882e5210f9b6cd9f79029cfc29f81d1160864464587e5a586156e7d3380ae1f
def v2_0 : Nat := 6
def v3_0 : Nat := 4
def v4_0 : Nat := 0
def v5_0 : Nat := 6
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 6
def v8_1 : Nat := 8
def v9_0 : Nat := 12
theorem j2 : covers 15 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
end S3882e5210f9b6cd9f79029cfc29f81d1160864464587e5a586156e7d3380ae1f
namespace Sb7be1de8e62e2709a35844bb05ef92eaf74cf0dc15ccd5c93226da3ba7c379d1
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0
def v4_0 : Nat := 0xff00
theorem j0 : covers 0xffff [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 0x9696
def v8_0 : Nat := 0xff00
theorem j2 : covers 0xffff [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 0x5a5a
def v12_0 : Nat := 0xff00
theorem j4 : covers 0xffff [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v11_0,v12_0] [v2_0] = true := by decide +kernel
end Sb7be1de8e62e2709a35844bb05ef92eaf74cf0dc15ccd5c93226da3ba7c379d1
namespace Sdb6d95013bc0b9fd6266a2d4f6b96c6340d6b27993bdc0406ae1c58301e83ee8
def v2_0 : Nat := 12
def v3_0 : Nat := 8
def v4_0 : Nat := 14
def v5_0 : Nat := 12
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 2
def v9_0 : Nat := 10
theorem j2 : covers 15 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 2
def v12_1 : Nat := 12
def v13_0 : Nat := 10
theorem j4 : covers 15 [v12_0,v12_1,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 15 [v12_0,v12_1,v13_0] [v3_0] = true := by decide +kernel
end Sdb6d95013bc0b9fd6266a2d4f6b96c6340d6b27993bdc0406ae1c58301e83ee8
namespace S77d772a841cd0f7c5e2a56d140031350e67c95cdcb82ddc5c0181a70cec64f2b
def v2_0 : Nat := 15
def v3_0 : Nat := 2
def v4_0 : Nat := 8
def v5_0 : Nat := 28
def v6_0 : Nat := 16
theorem j0 : covers 31 [v5_0,v2_0] [v6_0] = true := by decide +kernel
theorem j1 : covers 31 [v5_0,v6_0] [v2_0] = true := by decide +kernel
def v9_0 : Nat := 12
def v10_0 : Nat := 16
theorem j2 : covers 31 [v9_0,v2_0] [v10_0] = true := by decide +kernel
theorem j3 : covers 31 [v9_0,v10_0] [v2_0] = true := by decide +kernel
def v13_0 : Nat := 12
def v13_1 : Nat := 16
def v14_0 : Nat := 30
theorem j4 : covers 31 [v13_0,v13_1,v3_0] [v14_0] = true := by decide +kernel
theorem j5 : covers 31 [v13_0,v13_1,v14_0] [v3_0] = true := by decide +kernel
def v17_0 : Nat := 12
def v17_1 : Nat := 16
def v18_0 : Nat := 8
theorem j6 : covers 31 [v17_0,v17_1,v4_0] [v18_0] = true := by decide +kernel
theorem j7 : covers 31 [v17_0,v17_1,v18_0] [v4_0] = true := by decide +kernel
end S77d772a841cd0f7c5e2a56d140031350e67c95cdcb82ddc5c0181a70cec64f2b
namespace S4f71e10265d9bc12b0cd95eefdc960b2204554414bebe75df53ad28824480144
def v2_0 : Nat := 8
def v3_0 : Nat := 2
def v3_1 : Nat := 12
def v4_0 : Nat := 4
theorem j0 : covers 15 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
end S4f71e10265d9bc12b0cd95eefdc960b2204554414bebe75df53ad28824480144
namespace S9c299733e66d32a6164d99bedf8b9b514ad31e14071020129bdbbb5ee0820a55
def v2_0 : Nat := 13
def v3_0 : Nat := 4
def v4_0 : Nat := 22
theorem j0 : covers 31 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 31 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 22
def v7_1 : Nat := 24
def v8_0 : Nat := 4
theorem j2 : covers 31 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 31 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
end S9c299733e66d32a6164d99bedf8b9b514ad31e14071020129bdbbb5ee0820a55
namespace S888951c2f025e5440f0c0bb5a8bc2e70ce107f2f2e82289028e4a3e2109d0dad
def v2_0 : Nat := 0xaaaaaaaa
def v3_0 : Nat := 0xffff00
def v4_0 : Nat := 0xaaaaaaaa
theorem j0 : covers 0xffffffff [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 0xffffffff [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 0xaa5555aa
def v8_0 : Nat := 0xaaaaaaaa
theorem j2 : covers 0xffffffff [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffffffff [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 0xcccccccc
def v11_1 : Nat := 0xf0f0f0f0
def v11_2 : Nat := 0xff00ff00
def v11_3 : Nat := 0xffff0000
def v12_0 : Nat := 0xaaaaaaaa
theorem j4 : covers 0xffffffff [v11_0,v11_1,v11_2,v11_3,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 0xffffffff [v11_0,v11_1,v11_2,v11_3,v12_0] [v2_0] = true := by decide +kernel
end S888951c2f025e5440f0c0bb5a8bc2e70ce107f2f2e82289028e4a3e2109d0dad
namespace Sf1b9335c16cf5e423a8b7f45eb2b3a77b63a9f231aa654daeedea94b6539c522
def v2_0 : Nat := 60
def v3_0 : Nat := 2
def v4_0 : Nat := 0
def v5_0 : Nat := 60
theorem j0 : covers 63 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 63 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 20
def v8_1 : Nat := 24
def v8_2 : Nat := 32
def v9_0 : Nat := 2
theorem j2 : covers 63 [v8_0,v8_1,v8_2,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 63 [v8_0,v8_1,v8_2,v9_0] [v3_0] = true := by decide +kernel
end Sf1b9335c16cf5e423a8b7f45eb2b3a77b63a9f231aa654daeedea94b6539c522
namespace S8fc201c82c667cd5c63915105b36e0c7d5ff709fe61bd939a3b9982bbc058b8f
def v2_0 : Nat := 48
def v3_0 : Nat := 170
def v4_0 : Nat := 12
def v5_0 : Nat := 60
theorem j0 : covers 255 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 204
def v8_1 : Nat := 240
def v9_0 : Nat := 170
theorem j2 : covers 255 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
end S8fc201c82c667cd5c63915105b36e0c7d5ff709fe61bd939a3b9982bbc058b8f
namespace Sb6ce712afc49e93ff6af56071883cf1745b08a46cefdb5e95fef8908a6b1a491
def v2_0 : Nat := 62
def v3_0 : Nat := 48
def v4_0 : Nat := 32
def v5_0 : Nat := 0
def v6_0 : Nat := 62
theorem j0 : covers 63 [v5_0,v2_0] [v6_0] = true := by decide +kernel
theorem j1 : covers 63 [v5_0,v6_0] [v2_0] = true := by decide +kernel
def v9_0 : Nat := 62
def v10_0 : Nat := 48
theorem j2 : covers 63 [v9_0,v3_0] [v10_0] = true := by decide +kernel
theorem j3 : covers 63 [v9_0,v10_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := 10
def v13_1 : Nat := 12
def v13_2 : Nat := 48
def v14_0 : Nat := 16
theorem j4 : covers 63 [v13_0,v13_1,v13_2,v4_0] [v14_0] = true := by decide +kernel
theorem j5 : covers 63 [v13_0,v13_1,v13_2,v14_0] [v4_0] = true := by decide +kernel
end Sb6ce712afc49e93ff6af56071883cf1745b08a46cefdb5e95fef8908a6b1a491
namespace S68bdb4dbb8c31bd549e5394cfc5c10308c7cf52bff69f970d2a3ec17ebc6d8ce
def v2_0 : Nat := 10
def v3_0 : Nat := 8
def v4_0 : Nat := 0
def v5_0 : Nat := 10
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 0
def v9_0 : Nat := 10
theorem j2 : covers 15 [v8_0,v2_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v9_0] [v2_0] = true := by decide +kernel
def v12_0 : Nat := 10
def v13_0 : Nat := 2
def v13_1 : Nat := 8
theorem j4 : covers 15 [v12_0,v3_0] [v13_0,v13_1] = true := by decide +kernel
theorem j5 : covers 15 [v12_0,v13_0,v13_1] [v3_0] = true := by decide +kernel
end S68bdb4dbb8c31bd549e5394cfc5c10308c7cf52bff69f970d2a3ec17ebc6d8ce
namespace S386879f0e1cd679971a1c93ad0311cd261cf634f20e0f5aa10c23e7b3200342c
def v2_0 : Nat := 2
def v2_1 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 12
theorem j0 : covers 15 [v3_0,v2_0,v2_1] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0,v2_1] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 14
theorem j2 : covers 15 [v7_0,v2_0,v2_1] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0,v2_1] = true := by decide +kernel
end S386879f0e1cd679971a1c93ad0311cd261cf634f20e0f5aa10c23e7b3200342c
namespace Sb15cb982cc73516a3e6e570ea198f2d0286bf599ff77a482166f37beba80c292
def v2_0 : Nat := 240
def v3_0 : Nat := 136
def v4_0 : Nat := 240
theorem j0 : covers 255 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 255 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 170
def v7_1 : Nat := 204
def v8_0 : Nat := 240
theorem j2 : covers 255 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 255 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
end Sb15cb982cc73516a3e6e570ea198f2d0286bf599ff77a482166f37beba80c292
namespace Sff1003f4a52cb1248d2e75d6ed220007341e8f00540476b956ab510a809564b2
def v2_0 : Nat := 239
def v3_0 : Nat := 170
def v3_1 : Nat := 204
def v4_0 : Nat := 254
theorem j0 : covers 255 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 255 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 238
def v8_0 : Nat := 16
theorem j2 : covers 255 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 255 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 254
def v12_0 : Nat := 16
theorem j4 : covers 255 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 255 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end Sff1003f4a52cb1248d2e75d6ed220007341e8f00540476b956ab510a809564b2
namespace S0bc084782783e7f320a8e19a178d2e9c1dc0f72c4d3c67bf6d229f685886f0eb
def v2_0 : Nat := 240
def v3_0 : Nat := 128
def v4_0 : Nat := 170
def v4_1 : Nat := 204
def v5_0 : Nat := 240
theorem j0 : covers 255 [v4_0,v4_1,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v4_1,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 90
def v8_1 : Nat := 204
def v9_0 : Nat := 240
theorem j2 : covers 255 [v8_0,v8_1,v2_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v9_0] [v2_0] = true := by decide +kernel
def v12_0 : Nat := 170
def v12_1 : Nat := 60
def v13_0 : Nat := 240
theorem j4 : covers 255 [v12_0,v12_1,v2_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 255 [v12_0,v12_1,v13_0] [v2_0] = true := by decide +kernel
def v16_0 : Nat := 170
def v16_1 : Nat := 204
def v17_0 : Nat := 128
theorem j6 : covers 255 [v16_0,v16_1,v3_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 255 [v16_0,v16_1,v17_0] [v3_0] = true := by decide +kernel
end S0bc084782783e7f320a8e19a178d2e9c1dc0f72c4d3c67bf6d229f685886f0eb
namespace Sfd09658b80619af6d0c4fe926f13ca775f8f3e9ae0e2f055a2cce9a936efcd41
def v2_0 : Nat := 44
def v3_0 : Nat := 42
def v4_0 : Nat := 6
theorem j0 : covers 63 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 63 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v7_1 : Nat := 12
def v7_2 : Nat := 48
def v8_0 : Nat := 42
theorem j2 : covers 63 [v7_0,v7_1,v7_2,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 63 [v7_0,v7_1,v7_2,v8_0] [v2_0] = true := by decide +kernel
end Sfd09658b80619af6d0c4fe926f13ca775f8f3e9ae0e2f055a2cce9a936efcd41
namespace S36db030f78e5353bcd55b35ffb024537313d101b22a9dcc4cacc8ca5b13c0fef
def v2_0 : Nat := 16
def v3_0 : Nat := 27
def v4_0 : Nat := 12
def v5_0 : Nat := 28
theorem j0 : covers 31 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 31 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 24
def v9_0 : Nat := 28
theorem j2 : covers 31 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 31 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 28
def v13_0 : Nat := 4
theorem j4 : covers 31 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 31 [v12_0,v13_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 24
def v17_0 : Nat := 4
theorem j6 : covers 31 [v16_0,v3_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 31 [v16_0,v17_0] [v3_0] = true := by decide +kernel
end S36db030f78e5353bcd55b35ffb024537313d101b22a9dcc4cacc8ca5b13c0fef
namespace S9a32a5d59b96b9b5eecf93a03da5d5c23cc1251618b1a39139f31e1f051ff804
def v2_0 : Nat := 40
def v3_0 : Nat := 60
def v4_0 : Nat := 178
def v4_1 : Nat := 60
def v4_2 : Nat := 192
def v5_0 : Nat := 24
theorem j0 : covers 255 [v4_0,v4_1,v4_2,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v4_1,v4_2,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 178
def v9_0 : Nat := 60
theorem j2 : covers 255 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v9_0] [v3_0] = true := by decide +kernel
end S9a32a5d59b96b9b5eecf93a03da5d5c23cc1251618b1a39139f31e1f051ff804
namespace S01354033f0e6a66ca587605474a9f243fa21efa03a0e76a23e375f369311d0ea
def v2_0 : Nat := 0x8888
def v3_0 : Nat := 0x6ca0
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0x8888
theorem j0 : covers 0xffff [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 0xaaaa
def v8_1 : Nat := 0xcccc
def v9_0 : Nat := 0xe428
theorem j2 : covers 0xffff [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
end S01354033f0e6a66ca587605474a9f243fa21efa03a0e76a23e375f369311d0ea
namespace Sd6ca05712d63a0e73b4e48658cc059f9ec1013503de83e25c63cfab3a8ee39ad
def v2_0 : Nat := 60
def v3_0 : Nat := 150
def v4_0 : Nat := 60
theorem j0 : covers 255 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 255 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 170
def v8_0 : Nat := 60
theorem j2 : covers 255 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 255 [v7_0,v8_0] [v2_0] = true := by decide +kernel
end Sd6ca05712d63a0e73b4e48658cc059f9ec1013503de83e25c63cfab3a8ee39ad
namespace S8a980ae5bcb6483a164e1275a0c52c747bd244d3aca07ace42de738f04941e36
def v2_0 : Nat := 7
def v3_0 : Nat := 10
def v3_1 : Nat := 4
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0,v3_1,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v3_1,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 6
def v8_0 : Nat := 8
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 10
def v11_1 : Nat := 4
def v12_0 : Nat := 12
theorem j4 : covers 15 [v11_0,v11_1,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v11_1,v12_0] [v2_0] = true := by decide +kernel
end S8a980ae5bcb6483a164e1275a0c52c747bd244d3aca07ace42de738f04941e36
namespace S5fd48fb3029fa7ef373455c2a29c8400e6d5792ba32ffc6bc87641f18bf99055
def v2_0 : Nat := 10
def v3_0 : Nat := 48
def v4_0 : Nat := 10
theorem j0 : covers 63 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 63 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v7_1 : Nat := 48
def v8_0 : Nat := 6
theorem j2 : covers 63 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 63 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
end S5fd48fb3029fa7ef373455c2a29c8400e6d5792ba32ffc6bc87641f18bf99055
namespace Sc7b51f819b50d9700320b3cc689a3683ba4a31f8f718c9be72d4252242da08b9
def v2_0 : Nat := 14
def v3_0 : Nat := 2
def v4_0 : Nat := 14
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 4
def v7_1 : Nat := 8
def v8_0 : Nat := 14
theorem j2 : covers 15 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 2
def v11_1 : Nat := 8
def v12_0 : Nat := 14
theorem j4 : covers 15 [v11_0,v11_1,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v11_1,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 2
def v15_1 : Nat := 4
def v16_0 : Nat := 14
theorem j6 : covers 15 [v15_0,v15_1,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 15 [v15_0,v15_1,v16_0] [v2_0] = true := by decide +kernel
end Sc7b51f819b50d9700320b3cc689a3683ba4a31f8f718c9be72d4252242da08b9
namespace S1adfccfddcc99a59ee2b413f89bbee24cd2af8809f929a573afe32ea845a94ce
def v2_0 : Nat := 30
def v3_0 : Nat := 2
def v4_0 : Nat := 30
theorem j0 : covers 31 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 31 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 20
def v7_1 : Nat := 24
def v8_0 : Nat := 30
theorem j2 : covers 31 [v7_0,v7_1,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 31 [v7_0,v7_1,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 18
def v11_1 : Nat := 24
def v12_0 : Nat := 30
theorem j4 : covers 31 [v11_0,v11_1,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 31 [v11_0,v11_1,v12_0] [v2_0] = true := by decide +kernel
def v15_0 : Nat := 18
def v15_1 : Nat := 20
def v16_0 : Nat := 30
theorem j6 : covers 31 [v15_0,v15_1,v2_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 31 [v15_0,v15_1,v16_0] [v2_0] = true := by decide +kernel
def v19_0 : Nat := 10
def v19_1 : Nat := 12
def v20_0 : Nat := 30
theorem j8 : covers 31 [v19_0,v19_1,v2_0] [v20_0] = true := by decide +kernel
theorem j9 : covers 31 [v19_0,v19_1,v20_0] [v2_0] = true := by decide +kernel
end S1adfccfddcc99a59ee2b413f89bbee24cd2af8809f929a573afe32ea845a94ce
namespace S0d8899915985d007a559a8c72d268ed17b5a3d5b50d49fb05eebe2dc5a8c7f0e
def v2_0 : Nat := 21
def v3_0 : Nat := 48
def v4_0 : Nat := 12
def v4_1 : Nat := 48
def v5_0 : Nat := 42
theorem j0 : covers 63 [v4_0,v4_1,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 63 [v4_0,v4_1,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 12
def v9_0 : Nat := 60
theorem j2 : covers 63 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 63 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 46
def v13_0 : Nat := 42
theorem j4 : covers 63 [v12_0,v2_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 63 [v12_0,v13_0] [v2_0] = true := by decide +kernel
def v16_0 : Nat := 4
def v17_0 : Nat := 42
theorem j6 : covers 63 [v16_0,v2_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 63 [v16_0,v17_0] [v2_0] = true := by decide +kernel
end S0d8899915985d007a559a8c72d268ed17b5a3d5b50d49fb05eebe2dc5a8c7f0e
namespace Sf8eea9377b7b03d1cdc8af3a6d983f628c09a977cd3c9e0a8c7adc192bd3fbc8
def v2_0 : Nat := 4
def v3_0 : Nat := 0
def v4_0 : Nat := 4
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 10
def v8_0 : Nat := 4
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 12
def v12_0 : Nat := 4
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end Sf8eea9377b7b03d1cdc8af3a6d983f628c09a977cd3c9e0a8c7adc192bd3fbc8
namespace S712a9bb7410ba1e866daa1a8085aa32f42ac03455eb0d7a9f2631ec57f7206de
def v2_0 : Nat := 6
def v3_0 : Nat := 4
def v4_0 : Nat := 8
def v4_1 : Nat := 16
def v5_0 : Nat := 6
def v5_1 : Nat := 24
theorem j0 : covers 31 [v4_0,v4_1,v2_0] [v5_0,v5_1] = true := by decide +kernel
theorem j1 : covers 31 [v4_0,v4_1,v5_0,v5_1] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 22
def v8_1 : Nat := 24
def v9_0 : Nat := 10
def v9_1 : Nat := 12
def v9_2 : Nat := 16
theorem j2 : covers 31 [v8_0,v8_1,v3_0] [v9_0,v9_1,v9_2] = true := by decide +kernel
theorem j3 : covers 31 [v8_0,v8_1,v9_0,v9_1,v9_2] [v3_0] = true := by decide +kernel
end S712a9bb7410ba1e866daa1a8085aa32f42ac03455eb0d7a9f2631ec57f7206de
namespace S53dbfdb5301696f0d8f176d901caf57fd152b96b8f329ed5cc96297bd39c640b
def v2_0 : Nat := 240
def v3_0 : Nat := 150
def v4_0 : Nat := 0
def v5_0 : Nat := 240
theorem j0 : covers 255 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 255 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 170
def v8_1 : Nat := 204
def v9_0 : Nat := 170
def v9_1 : Nat := 204
def v9_2 : Nat := 240
theorem j2 : covers 255 [v8_0,v8_1,v3_0] [v9_0,v9_1,v9_2] = true := by decide +kernel
theorem j3 : covers 255 [v8_0,v8_1,v9_0,v9_1,v9_2] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 170
def v12_1 : Nat := 240
def v13_0 : Nat := 170
def v13_1 : Nat := 204
def v13_2 : Nat := 240
theorem j4 : covers 255 [v12_0,v12_1,v3_0] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j5 : covers 255 [v12_0,v12_1,v13_0,v13_1,v13_2] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 204
def v16_1 : Nat := 240
def v17_0 : Nat := 170
def v17_1 : Nat := 204
def v17_2 : Nat := 240
theorem j6 : covers 255 [v16_0,v16_1,v3_0] [v17_0,v17_1,v17_2] = true := by decide +kernel
theorem j7 : covers 255 [v16_0,v16_1,v17_0,v17_1,v17_2] [v3_0] = true := by decide +kernel
end S53dbfdb5301696f0d8f176d901caf57fd152b96b8f329ed5cc96297bd39c640b
namespace Sd20f51ee4039a339f9fdb3df1ff9d2524b389ef03930c83e9ef633cb07e33e89
def v2_0 : Nat := 146
def v3_0 : Nat := 362
def v4_0 : Nat := 232
def v5_0 : Nat := 146
theorem j0 : covers 511 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 511 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 166
def v8_1 : Nat := 232
def v9_0 : Nat := 146
theorem j2 : covers 511 [v8_0,v8_1,v2_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 511 [v8_0,v8_1,v9_0] [v2_0] = true := by decide +kernel
def v12_0 : Nat := 146
def v12_1 : Nat := 292
def v13_0 : Nat := 504
theorem j4 : covers 511 [v12_0,v12_1,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 511 [v12_0,v12_1,v13_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 56
def v16_1 : Nat := 448
def v17_0 : Nat := 146
theorem j6 : covers 511 [v16_0,v16_1,v3_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 511 [v16_0,v16_1,v17_0] [v3_0] = true := by decide +kernel
end Sd20f51ee4039a339f9fdb3df1ff9d2524b389ef03930c83e9ef633cb07e33e89
namespace Sc09ec43b38e3f64870c6b63d61f931a25430f982685bff6ce21f83074ae0c9a3
def v2_0 : Nat := 10
def v3_0 : Nat := 4
def v4_0 : Nat := 12
def v5_0 : Nat := 10
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 12
def v9_0 : Nat := 4
theorem j2 : covers 15 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 10
def v13_0 : Nat := 4
theorem j4 : covers 15 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 15 [v12_0,v13_0] [v3_0] = true := by decide +kernel
end Sc09ec43b38e3f64870c6b63d61f931a25430f982685bff6ce21f83074ae0c9a3
namespace Sc9714d66735bace85ff2cbfb0e88181d3c2d69078fc54e9a3130cc7fba1772c1
def v2_0 : Nat := 2
def v3_0 : Nat := 6
def v4_0 : Nat := 0
def v5_0 : Nat := 2
theorem j0 : covers 7 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 7 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 0
def v9_0 : Nat := 6
theorem j2 : covers 7 [v8_0,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 7 [v8_0,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 2
def v13_0 : Nat := 4
theorem j4 : covers 7 [v12_0,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 7 [v12_0,v13_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 6
def v17_0 : Nat := 4
theorem j6 : covers 7 [v16_0,v2_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 7 [v16_0,v17_0] [v2_0] = true := by decide +kernel
end Sc9714d66735bace85ff2cbfb0e88181d3c2d69078fc54e9a3130cc7fba1772c1
namespace S5e777d4d345a0efe4051b9bf9f7938e29c48f3d2307fd13a59d69f01ffa77a17
def v2_0 : Nat := 8
def v3_0 : Nat := 12
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0,v2_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v2_0] = true := by decide +kernel
def v7_0 : Nat := 12
def v8_0 : Nat := 8
theorem j2 : covers 15 [v7_0,v2_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v7_0,v8_0] [v2_0] = true := by decide +kernel
def v11_0 : Nat := 10
def v12_0 : Nat := 8
theorem j4 : covers 15 [v11_0,v2_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0] [v2_0] = true := by decide +kernel
end S5e777d4d345a0efe4051b9bf9f7938e29c48f3d2307fd13a59d69f01ffa77a17
namespace S86fb582155120751e0b3b8b62ea9d07014f9b1d893f2044f1f641dce1fd802d8
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 14
def v5_0 : Nat := 12
theorem j0 : covers 15 [v4_0,v2_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 15 [v4_0,v5_0] [v2_0] = true := by decide +kernel
def v8_0 : Nat := 2
def v8_1 : Nat := 12
def v9_0 : Nat := 4
theorem j2 : covers 15 [v8_0,v8_1,v3_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v8_0,v8_1,v9_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := 4
def v12_1 : Nat := 8
def v13_0 : Nat := 14
theorem j4 : covers 15 [v12_0,v12_1,v3_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 15 [v12_0,v12_1,v13_0] [v3_0] = true := by decide +kernel
def v16_0 : Nat := 2
def v16_1 : Nat := 12
def v17_0 : Nat := 4
theorem j6 : covers 15 [v16_0,v16_1,v3_0] [v17_0] = true := by decide +kernel
theorem j7 : covers 15 [v16_0,v16_1,v17_0] [v3_0] = true := by decide +kernel
end S86fb582155120751e0b3b8b62ea9d07014f9b1d893f2044f1f641dce1fd802d8
namespace Sd6e8e6baf458593a07d19c6724466a64d0e2c04eec2dae62856dcf621736f18b
def v2_0 : Nat := 41
def v2_1 : Nat := 48
def v3_0 : Nat := 20
def v3_1 : Nat := 24
def v3_2 : Nat := 32
def v4_0 : Nat := 58
def v4_1 : Nat := 4
theorem j0 : covers 63 [v3_0,v3_1,v3_2,v2_0,v2_1] [v4_0,v4_1] = true := by decide +kernel
theorem j1 : covers 63 [v3_0,v3_1,v3_2,v4_0,v4_1] [v2_0,v2_1] = true := by decide +kernel
def v7_0 : Nat := 20
def v7_1 : Nat := 24
def v7_2 : Nat := 32
def v8_0 : Nat := 42
def v8_1 : Nat := 12
def v8_2 : Nat := 48
theorem j2 : covers 63 [v7_0,v7_1,v7_2,v2_0,v2_1] [v8_0,v8_1,v8_2] = true := by decide +kernel
theorem j3 : covers 63 [v7_0,v7_1,v7_2,v8_0,v8_1,v8_2] [v2_0,v2_1] = true := by decide +kernel
def v11_0 : Nat := 58
def v11_1 : Nat := 4
def v12_0 : Nat := 42
def v12_1 : Nat := 12
def v12_2 : Nat := 48
theorem j4 : covers 63 [v11_0,v11_1,v2_0,v2_1] [v12_0,v12_1,v12_2] = true := by decide +kernel
theorem j5 : covers 63 [v11_0,v11_1,v12_0,v12_1,v12_2] [v2_0,v2_1] = true := by decide +kernel
end Sd6e8e6baf458593a07d19c6724466a64d0e2c04eec2dae62856dcf621736f18b
