import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 8000000
-- This total turn on z,a,b,c swaps b,c, and fixes z,a.
def turn4 (x : Nat) : Nat :=
  (x &&& 3) ||| ((x &&& 4) <<< 1) ||| ((x &&& 8) >>> 1)
def reuse4 (x : Nat) := covers 15 [x] [turn4 x]
def future4 (x : Nat) := covers 15 [x,turn4 x] [10,12]
def span16 (rs : List Nat) : List Nat :=
  rs.foldl (fun acc r => acc ++ acc.map (fun a => a ^^^ r)) [0,65535]
def odd16 (w x : Nat) :=
  (List.range 16).foldl (fun a i => a ^^ (w.testBit i && x.testBit i)) false
def star (r t : List Nat) (w k : Nat) : Bool :=
  match r with
  | [_,_,_,_,y,_,c] =>
     if k == 0 then t.all (span16 r).contains
     else k == 1 && t.all (span16 ((c &&& y)::r)).contains &&
         !(odd16 w 65535) && !(r.any (odd16 w)) && t.any (odd16 w)
  | _ => false

namespace S300c5b58a40a090574a2b598d9ce47cb6e1a08de1846c6d821c1371429417d46
def v4_0 : Nat := 10
def v5_0 : Nat := 10
def v6_0 : Nat := (v4_0 &&& v5_0)
def v7_0 : Nat := 12
theorem j0 : covers 15 [v4_0] [v6_0] = true := by decide +kernel
theorem j1 : covers 15 [v6_0] [v4_0] = true := by decide +kernel
theorem j2 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j3 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
def v12_0 : Nat := (v6_0 ^^^ v7_0)
theorem j4 : covers 15 [v6_0] [v12_0] = false := by decide +kernel
theorem j5 : covers 15 [v7_0] [v12_0] = false := by decide +kernel
theorem j6 : covers 15 [v6_0,v7_0] [v12_0] = true := by decide +kernel
def v16_0 : Nat := 6
theorem j7 : covers 15 [v6_0,v16_0] [v7_0] = true := by decide +kernel
theorem j8 : covers 15 [v7_0,v16_0] [v6_0] = true := by decide +kernel
theorem j9 : covers 15 [v6_0,v16_0] [v12_0] = true := by decide +kernel
theorem j10 : covers 15 [v7_0,v16_0] [v12_0] = true := by decide +kernel
theorem j11 : covers 15 [v6_0,v7_0] [v16_0] = true := by decide +kernel
def v22_0 : Nat := 0
theorem j12 : covers 15 [v6_0,v7_0,v22_0] [v6_0,v12_0,v7_0] = true := by decide +kernel
theorem j13 : covers 15 [v6_0,v7_0,v6_0,v12_0,v7_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 15 [v6_0,v7_0,v22_0] [v16_0] = true := by decide +kernel
end S300c5b58a40a090574a2b598d9ce47cb6e1a08de1846c6d821c1371429417d46
namespace Sbff5a786e59fb4f8aa8a50adbd4f71e6c47823da881d71a8dfe3666ebdde1c4a
def v4_0 : Nat := 240
def v5_0 : Nat := 204
def v6_0 : Nat := 170
def v7_0 : Nat := (v4_0 ^^^ v6_0)
def v8_0 : Nat := (v4_0 &&& v6_0)
def v9_0 : Nat := (v5_0 &&& v7_0)
theorem j0 : covers 255 [v4_0,v5_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0,v5_0] [v9_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0,v5_0,v6_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 255 [v4_0,v5_0,v6_0] [v9_0] = true := by decide +kernel
theorem j4 : covers 255 [v8_0] [v9_0] = false := by decide +kernel
def v16_0 : Nat := 151
theorem j5 : covers 255 [v4_0,v5_0,v16_0] [v8_0] = true := by decide +kernel
theorem j6 : covers 255 [v4_0,v5_0,v16_0] [v9_0] = true := by decide +kernel
theorem j7 : covers 255 [v8_0,v16_0] [v9_0] = true := by decide +kernel
theorem j8 : covers 255 [v4_0,v8_0,v5_0] [v16_0] = false := by decide +kernel
def v21_0 : Nat := 8
theorem j9 : covers 255 [v4_0,v8_0,v5_0,v21_0] [v8_0,v9_0] = true := by decide +kernel
theorem j10 : covers 255 [v4_0,v8_0,v5_0,v8_0,v9_0] [v21_0] = true := by decide +kernel
theorem j11 : covers 255 [v4_0,v8_0,v5_0,v21_0] [v16_0] = true := by decide +kernel
end Sbff5a786e59fb4f8aa8a50adbd4f71e6c47823da881d71a8dfe3666ebdde1c4a
namespace Sea1d04060b1eb9591ef715838360e1531bd67e28b767cb8d8d9b4f75e4865d70
def v2_0 : Nat := 0
def v3_0 : Nat := 15
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := (v6_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v10_0 : Nat := (v9_0 ^^^ (v5_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v3_0 ^^^ v9_0)))
def v12_0 : Nat := (v3_0 ^^^ (v10_0 ^^^ v11_0))
def v13_0 : Nat := (v11_0 ^^^ (v3_0 &&& (v10_0 ^^^ v11_0)))
def v14_0 : Nat := (v10_0 ^^^ (v3_0 &&& (v3_0 ^^^ v11_0)))
def v15_0 : Nat := (v3_0 ^^^ (v13_0 ^^^ v14_0))
theorem j0 : (force 15 [v3_0] 1 (v12_0 ^^^ 9) == 1) = true := by decide +kernel
theorem j1 : (force 15 [v3_0] 1 (v15_0 ^^^ 2) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v2_0] [v12_0] = false := by decide +kernel
theorem j3 : covers 15 [v12_0] [v15_0] = false := by decide +kernel
theorem j4 : covers 15 [v10_0,v11_0] [v15_0] = true := by decide +kernel
def v21_0 : Nat := 4
def v21_1 : Nat := 9
theorem j5 : covers 15 [v2_0,v21_0,v21_1] [v12_0] = true := by decide +kernel
theorem j6 : covers 15 [v12_0,v21_0,v21_1] [v15_0] = true := by decide +kernel
theorem j7 : covers 15 [v12_0,v2_0] [v21_0,v21_1] = false := by decide +kernel
def v25_0 : Nat := 4
theorem j8 : covers 15 [v12_0,v2_0,v25_0] [v12_0,v15_0] = true := by decide +kernel
theorem j9 : covers 15 [v12_0,v2_0,v12_0,v15_0] [v25_0] = true := by decide +kernel
theorem j10 : covers 15 [v12_0,v2_0,v25_0] [v21_0,v21_1] = true := by decide +kernel
end Sea1d04060b1eb9591ef715838360e1531bd67e28b767cb8d8d9b4f75e4865d70
namespace S73f13a1fe579461d16dc854f6006ffab338b034837c1aea07a19c98a95ed2b83
def v2_0 : Nat := 31
def v3_0 : Nat := 16
def v4_0 : Nat := 8
def v5_0 : Nat := 0
def v6_0 : Nat := (v3_0 &&& v4_0)
theorem j0 : (force 31 [v2_0] 1 v3_0 == 3) = true := by decide +kernel
theorem j1 : (force 31 [v2_0] 1 v4_0 == 3) = true := by decide +kernel
theorem j2 : (force 31 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
theorem j3 : (force 31 [v2_0] 1 v5_0 == 1) = true := by decide +kernel
theorem j4 : covers 31 [v2_0] [v6_0] = true := by decide +kernel
theorem j5 : covers 31 [v2_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 31 [v2_0] [v4_0] = false := by decide +kernel
def v14_0 : Nat := 16
def v14_1 : Nat := 7
theorem j7 : covers 31 [v2_0,v14_0,v14_1] [v3_0] = true := by decide +kernel
theorem j8 : covers 31 [v2_0,v14_0,v14_1] [v4_0] = true := by decide +kernel
theorem j9 : covers 31 [v2_0] [v14_0,v14_1] = false := by decide +kernel
def v18_0 : Nat := 8
def v18_1 : Nat := 16
theorem j10 : covers 31 [v2_0,v18_0,v18_1] [v3_0,v4_0] = true := by decide +kernel
theorem j11 : covers 31 [v2_0,v3_0,v4_0] [v18_0,v18_1] = true := by decide +kernel
theorem j12 : covers 31 [v2_0,v18_0,v18_1] [v14_0,v14_1] = true := by decide +kernel
end S73f13a1fe579461d16dc854f6006ffab338b034837c1aea07a19c98a95ed2b83
namespace S97ef27d4ef2c12d86654b3105b8f844d44e62e2f749ad0b9430c1762add56e8e
def v4_0 : Nat := 1
def v5_0 : Nat := 3
def v6_0 : Nat := 7
def v7_0 : Nat := 15
def v8_0 : Nat := 31
def v9_0 : Nat := 63
def v10_0 : Nat := 42
def v11_0 : Nat := 76
def v12_0 : Nat := 112
def v13_0 : Nat := ((v4_0 ^^^ v5_0) ^^^ ((v6_0 ^^^ v7_0) ^^^ (v8_0 ^^^ v9_0)))
theorem j0 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0] [v10_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0] [v11_0] = false := by decide +kernel
theorem j2 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v10_0] = true := by decide +kernel
theorem j3 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v11_0] = true := by decide +kernel
theorem j4 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 127 [v13_0] [v10_0] = true := by decide +kernel
theorem j6 : covers 127 [v10_0] [v11_0] = false := by decide +kernel
def v21_0 : Nat := 51
theorem j7 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v21_0] [v10_0] = true := by decide +kernel
theorem j8 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v21_0] [v11_0] = true := by decide +kernel
theorem j9 : covers 127 [v10_0,v21_0] [v11_0] = true := by decide +kernel
theorem j10 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0] [v21_0] = true := by decide +kernel
def v26_0 : Nat := 0
theorem j11 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0,v26_0] [v10_0,v11_0] = true := by decide +kernel
theorem j12 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0,v10_0,v11_0] [v26_0] = true := by decide +kernel
theorem j13 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0,v26_0] [v21_0] = true := by decide +kernel
end S97ef27d4ef2c12d86654b3105b8f844d44e62e2f749ad0b9430c1762add56e8e
namespace S758977558d89bfb18e06459adbd9e9a43229102e9881b6730e0828902f723f7a
def v2_0 : Nat := 7
def v3_0 : Nat := 24
def v4_0 : Nat := 33
def v5_0 : Nat := 2
def v6_0 : Nat := 12
def v7_0 : Nat := 8
def v8_0 : Nat := 16
theorem j0 : covers 63 [v2_0,v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0,v3_0,v4_0,v5_0] [v7_0] = false := by decide +kernel
def v11_0 : Nat := (v3_0 &&& v6_0)
def v12_0 : Nat := (v3_0 &&& (v3_0 ^^^ v6_0))
theorem j2 : covers 63 [v11_0] [v7_0] = true := by decide +kernel
theorem j3 : covers 63 [v12_0] [v8_0] = true := by decide +kernel
def v15_0 : Nat := 16
theorem j4 : covers 63 [v2_0,v3_0,v4_0,v5_0,v15_0] [v6_0] = true := by decide +kernel
theorem j5 : covers 63 [v2_0,v3_0,v4_0,v5_0,v15_0] [v7_0] = true := by decide +kernel
theorem j6 : covers 63 [v3_0,v5_0,v4_0,v2_0] [v15_0] = false := by decide +kernel
def v19_0 : Nat := 16
theorem j7 : covers 63 [v3_0,v5_0,v4_0,v2_0,v19_0] [v6_0,v7_0] = true := by decide +kernel
theorem j8 : covers 63 [v3_0,v5_0,v4_0,v2_0,v6_0,v7_0] [v19_0] = true := by decide +kernel
theorem j9 : covers 63 [v3_0,v5_0,v4_0,v2_0,v19_0] [v15_0] = true := by decide +kernel
end S758977558d89bfb18e06459adbd9e9a43229102e9881b6730e0828902f723f7a
namespace S05ae30eeb2c46ba5852fe2f5df7df8da8e36578dd6a61f5d74c6441866efa1c4
def v4_0 : Nat := 0xc000
def v5_0 : Nat := 0x3000
def v6_0 : Nat := 0xf00
def v7_0 : Nat := 96
def v8_0 : Nat := 156
def v9_0 : Nat := 3
def v10_0 : Nat := 0xa7b
def v11_0 : Nat := (v10_0 &&& v8_0)
def v12_0 : Nat := (v11_0 ^^^ (v10_0 ^^^ (v9_0 ^^^ v7_0)))
def v13_0 : Nat := (v8_0 ^^^ v11_0)
def v14_0 : Nat := (v5_0 ^^^ (v12_0 ^^^ v13_0))
def v15_0 : Nat := (v4_0 ^^^ v11_0)
def v16_0 : Nat := (v6_0 ^^^ v12_0)
theorem j0 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j2 : star [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v16_0,v15_0,v14_0,v13_0] 780 0 = false := by decide +kernel
theorem j3 : star [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v10_0] [v16_0,v15_0,v14_0,v13_0] 780 1 = true := by decide +kernel
def v21_0 : Nat := 0xa18
theorem j4 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v21_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0] [v21_0] = false := by decide +kernel
def v24_0 : Nat := 0xa18
theorem j6 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0,v24_0] [v7_0,v9_0,v15_0,v16_0,v14_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0,v7_0,v9_0,v15_0,v16_0,v14_0] [v24_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0,v24_0] [v21_0] = true := by decide +kernel
end S05ae30eeb2c46ba5852fe2f5df7df8da8e36578dd6a61f5d74c6441866efa1c4
namespace S9a61bd960121797cb93f8fc96f40ed30535a4f836fb14a91feccfb77ca3e2341
def v10_0 : Nat := 10
def v11_0 : Nat := 15
def v12_0 : Nat := 12
def v13_0 : Nat := (v11_0 ^^^ v12_0)
def v15_0 : Nat := (v10_0 &&& (v11_0 ^^^ v13_0))
def v16_0 : Nat := (v11_0 ^^^ v15_0)
theorem j0 : covers 15 [v11_0,v12_0] [v16_0] = false := by decide +kernel
theorem j1 : covers 15 [v10_0] [v16_0] = false := by decide +kernel
theorem j2 : covers 15 [v11_0,v12_0,v10_0] [v16_0] = true := by decide +kernel
def v20_0 : Nat := 6
theorem j3 : covers 15 [v11_0,v12_0,v20_0] [v16_0] = true := by decide +kernel
theorem j4 : covers 15 [v10_0,v20_0] [v16_0] = true := by decide +kernel
theorem j5 : covers 15 [v11_0,v12_0,v10_0] [v20_0] = true := by decide +kernel
def v24_0 : Nat := 0
theorem j6 : covers 15 [v11_0,v12_0,v10_0,v24_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 15 [v11_0,v12_0,v10_0,v16_0] [v24_0] = true := by decide +kernel
theorem j8 : covers 15 [v11_0,v12_0,v10_0,v24_0] [v20_0] = true := by decide +kernel
end S9a61bd960121797cb93f8fc96f40ed30535a4f836fb14a91feccfb77ca3e2341
namespace S848ec4a2e56212fc36dcd62385bb51f18826207101e4518dfe54313fa2288177
def v4_0 : Nat := 0xf0f0
def v5_0 : Nat := 0xff00
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := 0xcccc
def v8_0 : Nat := 0x8421
def v9_0 : Nat := (v4_0 ^^^ v6_0)
def v10_0 : Nat := (v5_0 ^^^ v7_0)
def v11_0 : Nat := ((v9_0 ^^^ v10_0) ^^^ (v9_0 &&& v10_0))
def v12_0 : Nat := 0xffff
def v13_0 : Nat := (v11_0 ^^^ v12_0)
theorem j0 : (force 0xffff [v13_0] 1 v8_0 == 2) = true := by decide +kernel
theorem j1 : (force 0xffff [v13_0] 0 v8_0 == 1) = true := by decide +kernel
theorem j2 : covers 0xffff [v9_0,v10_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v9_0] [v8_0] = false := by decide +kernel
theorem j4 : covers 0xffff [v10_0] [v8_0] = false := by decide +kernel
theorem j5 : covers 0xffff [v4_0,v5_0] [v8_0] = false := by decide +kernel
theorem j6 : covers 0xffff [v6_0,v7_0] [v8_0] = false := by decide +kernel
def v21_0 : Nat := 0x7bde
theorem j7 : covers 0xffff [v9_0,v21_0] [v8_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v10_0,v21_0] [v8_0] = true := by decide +kernel
theorem j9 : covers 0xffff [v4_0,v5_0,v21_0] [v8_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v6_0,v7_0,v21_0] [v8_0] = true := by decide +kernel
theorem j11 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0] [v21_0] = true := by decide +kernel
def v27_0 : Nat := 0
theorem j12 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0,v27_0] [v8_0] = true := by decide +kernel
theorem j13 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0,v8_0] [v27_0] = true := by decide +kernel
theorem j14 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0,v27_0] [v21_0] = true := by decide +kernel
end S848ec4a2e56212fc36dcd62385bb51f18826207101e4518dfe54313fa2288177
namespace S8c8b9adfdc3f1095bfeee541b54c53e66dd8e4b58e4183ab7a9a6a35f2d56bbd
def v3_0 : Nat := 251
def v4_0 : Nat := 247
def v5_0 : Nat := 239
def v6_0 : Nat := 223
def v7_0 : Nat := 191
def v8_0 : Nat := 253
def v9_0 : Nat := (v3_0 &&& (v4_0 &&& v5_0))
def v10_0 : Nat := (v9_0 &&& (v6_0 &&& v7_0))
def v11_0 : Nat := (v10_0 &&& v8_0)
def v12_0 : Nat := (v10_0 ^^^ v11_0)
def v13_0 : Nat := v3_0
def v13_1 : Nat := v10_0
def v13_2 : Nat := v12_0
def v14_0 : Nat := v3_0
def v14_1 : Nat := v11_0
def v16_0 : Nat := 2
def v17_0 : Nat := 255
def v18_0 : Nat := (v12_0 ^^^ v16_0)
theorem j0 : (force 255 [v17_0] 1 v18_0 == 1) = true := by decide +kernel
theorem j1 : covers 255 [v13_0,v13_1,v13_2] [v14_0,v14_1] = true := by decide +kernel
theorem j2 : covers 255 [v14_0,v14_1] [v13_0,v13_1,v13_2] = false := by decide +kernel
def v23_0 : Nat := ((v3_0 &&& v4_0) &&& (v6_0 &&& (v7_0 &&& v8_0)))
theorem j3 : covers 255 [v13_0,v13_1,v13_2] [v23_0] = false := by decide +kernel
theorem j4 : covers 255 [v3_0,v4_0,v6_0,v7_0,v8_0] [v23_0] = true := by decide +kernel
def v26_0 : Nat := 16
def v26_1 : Nat := 104
theorem j5 : covers 255 [v3_0,v11_0,v26_0,v26_1] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j6 : covers 255 [v3_0,v10_0,v12_0,v26_0,v26_1] [v23_0] = true := by decide +kernel
theorem j7 : covers 255 [v12_0,v10_0,v11_0,v3_0] [v26_0,v26_1] = false := by decide +kernel
def v30_0 : Nat := 16
theorem j8 : covers 255 [v12_0,v10_0,v11_0,v3_0,v30_0] [v12_0,v23_0,v10_0,v3_0] = true := by decide +kernel
theorem j9 : covers 255 [v12_0,v10_0,v11_0,v3_0,v12_0,v23_0,v10_0,v3_0] [v30_0] = true := by decide +kernel
theorem j10 : covers 255 [v12_0,v10_0,v11_0,v3_0,v30_0] [v26_0,v26_1] = true := by decide +kernel
end S8c8b9adfdc3f1095bfeee541b54c53e66dd8e4b58e4183ab7a9a6a35f2d56bbd
namespace S548d5ecbfc8bc4065a3aeeb83a9180adec6710114fd41b1f03bd6ad48b9073d7
def v13_0 : Nat := 6
theorem j0 : reuse4 v13_0 = false := by decide +kernel
theorem j1 : future4 v13_0 = true := by decide +kernel
def v23_0 : Nat := 12
def v24_0 : Nat := 10
def v25_0 : Nat := 7
def v26_0 : Nat := 11
def v27_0 : Nat := ((v23_0 ^^^ v24_0) ^^^ (v23_0 &&& v24_0))
theorem j2 : covers 15 [v25_0,v26_0] [v27_0] = false := by decide +kernel
theorem j3 : covers 15 [v25_0,v26_0,v27_0] [v23_0] = true := by decide +kernel
theorem j4 : covers 15 [v25_0,v26_0,v27_0] [v24_0] = true := by decide +kernel
def v32_0 : Nat := 2
theorem j5 : covers 15 [v25_0,v26_0,v32_0] [v27_0] = true := by decide +kernel
theorem j6 : covers 15 [v25_0,v26_0] [v32_0] = false := by decide +kernel
def v35_0 : Nat := 2
theorem j7 : covers 15 [v25_0,v26_0,v35_0] [v27_0] = true := by decide +kernel
theorem j8 : covers 15 [v25_0,v26_0,v27_0] [v35_0] = true := by decide +kernel
theorem j9 : covers 15 [v25_0,v26_0,v35_0] [v32_0] = true := by decide +kernel
end S548d5ecbfc8bc4065a3aeeb83a9180adec6710114fd41b1f03bd6ad48b9073d7
namespace S4ecef22ca9bd36e2e4514d027c5a52c16d8a1b8fa66fb590d138b212d78af710
def v2_0 : Nat := 15
def v3_0 : Nat := 0
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := 9
def v7_0 : Nat := (v2_0 ^^^ v3_0)
def v8_0 : Nat := (v2_0 ^^^ v4_0)
def v9_0 : Nat := (v8_0 ^^^ v5_0)
theorem j0 : covers 15 [v2_0,v7_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 15 [v8_0,v5_0] [v6_0] = true := by decide +kernel
def v14_0 : Nat := (v9_0 ^^^ v6_0)
theorem j4 : (force 15 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
def v16_0 : Nat := 10
def v16_1 : Nat := 12
theorem j5 : covers 15 [v2_0,v7_0,v16_0,v16_1] [v8_0] = true := by decide +kernel
theorem j6 : covers 15 [v8_0,v16_0,v16_1] [v6_0] = true := by decide +kernel
theorem j7 : covers 15 [v5_0,v16_0,v16_1] [v6_0] = true := by decide +kernel
theorem j8 : covers 15 [v7_0,v8_0,v5_0,v2_0] [v16_0,v16_1] = true := by decide +kernel
def v21_0 : Nat := 0
theorem j9 : covers 15 [v7_0,v8_0,v5_0,v2_0,v21_0] [v8_0,v6_0] = true := by decide +kernel
theorem j10 : covers 15 [v7_0,v8_0,v5_0,v2_0,v8_0,v6_0] [v21_0] = true := by decide +kernel
theorem j11 : covers 15 [v7_0,v8_0,v5_0,v2_0,v21_0] [v16_0,v16_1] = true := by decide +kernel
end S4ecef22ca9bd36e2e4514d027c5a52c16d8a1b8fa66fb590d138b212d78af710
namespace Sbb813d3b11ce535ad5585b68a804bb73c76ceca40c535aadf8e22c4767451c84
def v3_0 : Nat := 15
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := 6
def v7_0 : Nat := (v4_0 ^^^ v5_0)
theorem j0 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0,v7_0] [v6_0] = true := by decide +kernel
theorem j4 : covers 15 [v6_0] [v7_0] = true := by decide +kernel
def v13_0 : Nat := 6
theorem j5 : covers 15 [v3_0,v13_0] [v6_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0,v4_0,v13_0] [v6_0] = true := by decide +kernel
theorem j7 : covers 15 [v3_0,v5_0,v13_0] [v6_0] = true := by decide +kernel
theorem j8 : covers 15 [v3_0,v4_0,v5_0] [v13_0] = true := by decide +kernel
def v18_0 : Nat := 0
theorem j9 : covers 15 [v3_0,v4_0,v5_0,v18_0] [v6_0] = true := by decide +kernel
theorem j10 : covers 15 [v3_0,v4_0,v5_0,v6_0] [v18_0] = true := by decide +kernel
theorem j11 : covers 15 [v3_0,v4_0,v5_0,v18_0] [v13_0] = true := by decide +kernel
end Sbb813d3b11ce535ad5585b68a804bb73c76ceca40c535aadf8e22c4767451c84
namespace S3ff418abcabba2a4a577bd429d3bacfac8b637485605bfee7e08b15eea5c9f00
def v4_0 : Nat := 11
def v5_0 : Nat := 6
def v6_0 : Nat := 12
def v7_0 : Nat := (v4_0 &&& v5_0)
def v8_0 : Nat := ((v4_0 ^^^ v5_0) ^^^ v7_0)
def v9_0 : Nat := (v6_0 ^^^ v8_0)
def v10_0 : Nat := (v4_0 ^^^ v5_0)
def v11_0 : Nat := (v10_0 ^^^ v9_0)
theorem j0 : covers 15 [v4_0,v10_0] [v11_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0,v10_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v10_0,v11_0] [v6_0] = true := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0,v6_0] [v11_0] = true := by decide +kernel
def v16_0 : Nat := 8
theorem j4 : covers 15 [v4_0,v10_0,v16_0] [v11_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v10_0,v16_0] [v6_0] = true := by decide +kernel
theorem j6 : covers 15 [v10_0,v4_0] [v16_0] = false := by decide +kernel
def v20_0 : Nat := 8
theorem j7 : covers 15 [v10_0,v4_0,v20_0] [v11_0,v6_0] = true := by decide +kernel
theorem j8 : covers 15 [v10_0,v4_0,v11_0,v6_0] [v20_0] = true := by decide +kernel
theorem j9 : covers 15 [v10_0,v4_0,v20_0] [v16_0] = true := by decide +kernel
end S3ff418abcabba2a4a577bd429d3bacfac8b637485605bfee7e08b15eea5c9f00
namespace S335858c114d25f12d38dd284852de5ceef13bbbb1e963bdf84fdf7f24cfcde87
def v6_0 : Nat := 3
def v7_0 : Nat := 15
def v8_0 : Nat := 15
def v9_0 : Nat := 5
def v10_0 : Nat := 15
def v11_0 : Nat := (v10_0 ^^^ (v6_0 ^^^ v8_0))
def v12_0 : Nat := (v10_0 ^^^ (v7_0 ^^^ v9_0))
def v13_0 : Nat := (v11_0 &&& v12_0)
def v15_0 : Nat := 12
def v16_0 : Nat := 10
def v17_0 : Nat := (v15_0 ^^^ v16_0)
def v18_0 : Nat := (v15_0 &&& v16_0)
def v19_0 : Nat := (v10_0 ^^^ v13_0)
def v20_0 : Nat := (v19_0 ^^^ v18_0)
theorem j0 : covers 15 [v15_0] [v19_0] = false := by decide +kernel
theorem j1 : covers 15 [v16_0] [v19_0] = false := by decide +kernel
theorem j2 : covers 15 [v17_0] [v19_0] = false := by decide +kernel
theorem j3 : covers 15 [v18_0] [v19_0] = false := by decide +kernel
theorem j4 : covers 15 [v15_0,v16_0] [v19_0] = true := by decide +kernel
theorem j5 : (force 15 [v17_0] 0 v20_0 == 1) = true := by decide +kernel
theorem j6 : (force 15 [v17_0] 1 v19_0 == 2) = true := by decide +kernel
def v29_0 : Nat := 14
theorem j7 : covers 15 [v15_0,v29_0] [v19_0] = true := by decide +kernel
theorem j8 : covers 15 [v16_0,v29_0] [v19_0] = true := by decide +kernel
theorem j9 : covers 15 [v17_0,v29_0] [v19_0] = true := by decide +kernel
theorem j10 : covers 15 [v18_0,v29_0] [v19_0] = true := by decide +kernel
theorem j11 : covers 15 [v17_0,v18_0,v16_0,v15_0] [v29_0] = true := by decide +kernel
def v35_0 : Nat := 0
theorem j12 : covers 15 [v17_0,v18_0,v16_0,v15_0,v35_0] [v19_0] = true := by decide +kernel
theorem j13 : covers 15 [v17_0,v18_0,v16_0,v15_0,v19_0] [v35_0] = true := by decide +kernel
theorem j14 : covers 15 [v17_0,v18_0,v16_0,v15_0,v35_0] [v29_0] = true := by decide +kernel
end S335858c114d25f12d38dd284852de5ceef13bbbb1e963bdf84fdf7f24cfcde87
namespace Sfeab2cbef398acdba77bec23aa85b667df678f2cce63e94a56790e2cf0886e43
def v2_0 : Nat := 127
def v3_0 : Nat := 45
def v3_1 : Nat := 80
def v4_0 : Nat := 125
def v5_0 : Nat := 95
def v6_0 : Nat := 2
def v7_0 : Nat := 32
def v8_0 : Nat := (v6_0 &&& v7_0)
theorem j0 : (force 127 [v3_0,v3_1] 0 v6_0 == 2) = true := by decide +kernel
theorem j1 : (force 127 [v6_0] 1 v4_0 == 1) = true := by decide +kernel
theorem j2 : (force 127 [v5_0] 0 v7_0 == 2) = true := by decide +kernel
theorem j3 : (force 127 [v7_0] 1 v5_0 == 1) = true := by decide +kernel
theorem j4 : (force 127 [v2_0] 1 v6_0 == 1) = false := by decide +kernel
theorem j5 : (force 127 [v2_0] 1 v7_0 == 1) = false := by decide +kernel
theorem j6 : (force 127 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
theorem j7 : (force 127 [v6_0] 1 v8_0 == 2) = false := by decide +kernel
theorem j8 : (force 127 [v7_0] 1 v8_0 == 2) = false := by decide +kernel
theorem j9 : covers 127 [v2_0] [v6_0] = false := by decide +kernel
theorem j10 : covers 127 [v3_0,v3_1] [v6_0] = true := by decide +kernel
theorem j11 : covers 127 [v6_0] [v7_0] = false := by decide +kernel
def v21_0 : Nat := 32
def v21_1 : Nat := 93
theorem j12 : covers 127 [v2_0,v21_0,v21_1] [v6_0] = true := by decide +kernel
theorem j13 : covers 127 [v6_0,v21_0,v21_1] [v7_0] = true := by decide +kernel
theorem j14 : covers 127 [v6_0,v2_0] [v21_0,v21_1] = false := by decide +kernel
def v25_0 : Nat := 32
theorem j15 : covers 127 [v6_0,v2_0,v25_0] [v7_0,v6_0] = true := by decide +kernel
theorem j16 : covers 127 [v6_0,v2_0,v7_0,v6_0] [v25_0] = true := by decide +kernel
theorem j17 : covers 127 [v6_0,v2_0,v25_0] [v21_0,v21_1] = true := by decide +kernel
end Sfeab2cbef398acdba77bec23aa85b667df678f2cce63e94a56790e2cf0886e43
namespace S79086355de1acf84911301900d0d9dca99b6697b785feaa60a2f489ab7489a80
def v2_0 : Nat := 12
def v3_0 : Nat := 2
def v4_0 : Nat := 8
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 &&& v4_0)
def v7_0 : Nat := 3
def v8_0 : Nat := (v7_0 &&& v3_0)
def v9_0 : Nat := (v8_0 ^^^ v6_0)
theorem j0 : covers 15 [v2_0,v3_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0,v4_0] [v5_0] = false := by decide +kernel
theorem j2 : covers 15 [v2_0,v9_0] [v5_0] = true := by decide +kernel
def v13_0 : Nat := 10
theorem j3 : covers 15 [v2_0,v3_0,v13_0] [v5_0] = true := by decide +kernel
theorem j4 : covers 15 [v2_0,v4_0,v13_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v2_0,v3_0] [v13_0] = true := by decide +kernel
def v17_0 : Nat := 0
theorem j6 : covers 15 [v4_0,v2_0,v3_0,v17_0] [v5_0] = true := by decide +kernel
theorem j7 : covers 15 [v4_0,v2_0,v3_0,v5_0] [v17_0] = true := by decide +kernel
theorem j8 : covers 15 [v4_0,v2_0,v3_0,v17_0] [v13_0] = true := by decide +kernel
end S79086355de1acf84911301900d0d9dca99b6697b785feaa60a2f489ab7489a80
namespace S871c20acd6a69715ab9271803ee537525c3725f75491f181fc1e79886fd3b55b
def v4_0 : Nat := 15
def v5_0 : Nat := 15
def v6_0 : Nat := 15
def v7_0 : Nat := 15
def v10_0 : Nat := 2
def v11_0 : Nat := 13
def v12_0 : Nat := 15
def v13_0 : Nat := (v12_0 ^^^ v11_0)
def v14_0 : Nat := (v13_0 ^^^ v10_0)
def v16_0 : Nat := 3
def v17_0 : Nat := 10
def v18_0 : Nat := (v16_0 &&& v17_0)
def v19_0 : Nat := (v18_0 ^^^ v10_0)
theorem j0 : covers 15 [v4_0,v5_0,v6_0,v7_0] [v10_0] = false := by decide +kernel
theorem j1 : covers 15 [v16_0] [v10_0] = false := by decide +kernel
theorem j2 : covers 15 [v17_0] [v10_0] = false := by decide +kernel
theorem j3 : covers 15 [v11_0] [v10_0] = true := by decide +kernel
theorem j4 : covers 15 [v16_0,v17_0] [v10_0] = true := by decide +kernel
theorem j5 : (force 15 [v12_0] 1 v14_0 == 1) = true := by decide +kernel
theorem j6 : (force 15 [v12_0] 1 v19_0 == 1) = true := by decide +kernel
def v28_0 : Nat := 13
theorem j7 : covers 15 [v4_0,v5_0,v6_0,v7_0,v28_0] [v10_0] = true := by decide +kernel
theorem j8 : covers 15 [v16_0,v28_0] [v10_0] = true := by decide +kernel
theorem j9 : covers 15 [v17_0,v28_0] [v10_0] = true := by decide +kernel
theorem j10 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0] [v28_0] = true := by decide +kernel
def v33_0 : Nat := 0
theorem j11 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0,v33_0] [v10_0] = true := by decide +kernel
theorem j12 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0,v10_0] [v33_0] = true := by decide +kernel
theorem j13 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0,v33_0] [v28_0] = true := by decide +kernel
end S871c20acd6a69715ab9271803ee537525c3725f75491f181fc1e79886fd3b55b
namespace S4e8641c43948593a70cdb6a3e0caffd91ae1ee81667b491408ac95518fe9ea45
def v3_0 : Nat := 90
def v4_0 : Nat := 108
def v5_0 : Nat := 80
def v6_0 : Nat := 96
def v8_0 : Nat := (v3_0 &&& v4_0)
def v9_0 : Nat := (v3_0 ^^^ v4_0)
def v10_0 : Nat := (v8_0 ^^^ v9_0)
def v11_0 : Nat := (v5_0 &&& v6_0)
def v12_0 : Nat := (v5_0 ^^^ v6_0)
def v13_0 : Nat := (v11_0 ^^^ v12_0)
def v14_0 : Nat := (v13_0 &&& v3_0)
def v15_0 : Nat := (v13_0 &&& v4_0)
theorem j0 : covers 127 [v10_0,v13_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v10_0,v13_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 127 [v10_0,v13_0,v3_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 127 [v10_0,v13_0,v4_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 127 [v10_0,v13_0,v3_0,v4_0] [v3_0,v5_0,v4_0,v6_0] = true := by decide +kernel
theorem j5 : covers 127 [v14_0] [v5_0] = true := by decide +kernel
theorem j6 : covers 127 [v15_0] [v6_0] = true := by decide +kernel
def v24_0 : Nat := 36
def v24_1 : Nat := 72
theorem j7 : covers 127 [v10_0,v13_0,v24_0,v24_1] [v3_0] = true := by decide +kernel
theorem j8 : covers 127 [v10_0,v13_0,v24_0,v24_1] [v4_0] = true := by decide +kernel
theorem j9 : covers 127 [v10_0,v13_0,v3_0,v24_0,v24_1] [v4_0] = true := by decide +kernel
theorem j10 : covers 127 [v10_0,v13_0,v4_0,v24_0,v24_1] [v3_0] = true := by decide +kernel
theorem j11 : covers 127 [v3_0,v4_0,v10_0,v13_0] [v24_0,v24_1] = true := by decide +kernel
def v30_0 : Nat := 0
theorem j12 : covers 127 [v3_0,v4_0,v10_0,v13_0,v30_0] [v3_0,v4_0] = true := by decide +kernel
theorem j13 : covers 127 [v3_0,v4_0,v10_0,v13_0,v3_0,v4_0] [v30_0] = true := by decide +kernel
theorem j14 : covers 127 [v3_0,v4_0,v10_0,v13_0,v30_0] [v24_0,v24_1] = true := by decide +kernel
end S4e8641c43948593a70cdb6a3e0caffd91ae1ee81667b491408ac95518fe9ea45
namespace Sefba16d323ffea21ee1f9d80764ac442e303bbbbf69c95c6ce1561db904ace85
def v2_0 : Nat := 10
def v3_0 : Nat := 12
def v4_0 : Nat := 8
def v5_0 : Nat := (v2_0 &&& v3_0)
theorem j0 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j3 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
def v10_0 : Nat := 6
theorem j4 : covers 15 [v2_0,v10_0] [v4_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0,v10_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0,v2_0] [v10_0] = true := by decide +kernel
def v14_0 : Nat := 0
theorem j7 : covers 15 [v3_0,v2_0,v14_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 15 [v3_0,v2_0,v4_0] [v14_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0,v2_0,v14_0] [v10_0] = true := by decide +kernel
end Sefba16d323ffea21ee1f9d80764ac442e303bbbbf69c95c6ce1561db904ace85
namespace Sd74811a0dca7d620b788875e5693fdaff652d5dbfe0d5c1c83640992e0c9dfad
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 6
def v5_0 : Nat := (v2_0 ^^^ v3_0)
theorem j0 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 15 [v2_0,v3_0] [v4_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
def v11_0 : Nat := 6
theorem j5 : covers 15 [v2_0,v11_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0,v11_0] [v4_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0,v3_0] [v11_0] = true := by decide +kernel
def v15_0 : Nat := 0
theorem j8 : covers 15 [v2_0,v3_0,v15_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 15 [v2_0,v3_0,v4_0] [v15_0] = true := by decide +kernel
theorem j10 : covers 15 [v2_0,v3_0,v15_0] [v11_0] = true := by decide +kernel
end Sd74811a0dca7d620b788875e5693fdaff652d5dbfe0d5c1c83640992e0c9dfad
namespace S1bc1951051a52c02c43da9fb6fe97702d3080bdc682d3ccd501eba65b8db5bfe
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 15
def v5_0 : Nat := (v3_0 ^^^ v4_0)
def v6_0 : Nat := (v3_0 ^^^ v5_0)
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := (v3_0 ^^^ (v2_0 &&& v6_0))
def v9_0 : Nat := (v3_0 ^^^ (v2_0 &&& v7_0))
def v10_0 : Nat := (v3_0 ^^^ (v8_0 &&& v6_0))
def v11_0 : Nat := (v3_0 ^^^ (v9_0 &&& v7_0))
theorem j0 : covers 15 [v2_0] [v10_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v11_0] = false := by decide +kernel
theorem j2 : covers 15 [v2_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v9_0] = false := by decide +kernel
theorem j4 : covers 15 [v9_0] [v11_0] = true := by decide +kernel
theorem j5 : covers 15 [v8_0] [v10_0] = false := by decide +kernel
def v18_0 : Nat := 10
theorem j6 : covers 15 [v2_0,v18_0] [v11_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0,v18_0] [v8_0] = true := by decide +kernel
theorem j8 : covers 15 [v2_0,v18_0] [v9_0] = true := by decide +kernel
theorem j9 : covers 15 [v8_0,v18_0] [v10_0] = true := by decide +kernel
theorem j10 : covers 15 [v2_0,v8_0] [v18_0] = true := by decide +kernel
def v24_0 : Nat := 0
theorem j11 : covers 15 [v2_0,v8_0,v24_0] [v9_0,v11_0,v8_0,v10_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v8_0,v9_0,v11_0,v8_0,v10_0] [v24_0] = true := by decide +kernel
theorem j13 : covers 15 [v2_0,v8_0,v24_0] [v18_0] = true := by decide +kernel
end S1bc1951051a52c02c43da9fb6fe97702d3080bdc682d3ccd501eba65b8db5bfe
namespace Sb56691118a761aeaa669d2bab8f0b324e73d46645f07f2cc8cfc33bb508da1e5
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0xf0f0
def v4_0 : Nat := 0xcccc
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0x9696
def v7_0 : Nat := 0x9966
def v8_0 : Nat := 0xa55a
def v9_0 : Nat := (v2_0 ^^^ v3_0)
def v10_0 : Nat := (v9_0 ^^^ v4_0)
def v11_0 : Nat := (v6_0 ^^^ v7_0)
def v12_0 : Nat := (v11_0 ^^^ v8_0)
theorem j0 : covers 0xffff [v12_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v5_0] [v12_0] = true := by decide +kernel
theorem j2 : covers 0xffff [v6_0,v7_0,v8_0] [v10_0] = false := by decide +kernel
theorem j3 : covers 0xffff [v10_0] [v2_0] = false := by decide +kernel
theorem j4 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v2_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v4_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v5_0] = true := by decide +kernel
def v21_0 : Nat := 0xff00
theorem j8 : covers 0xffff [v6_0,v7_0,v8_0,v21_0] [v10_0] = true := by decide +kernel
theorem j9 : covers 0xffff [v10_0,v21_0] [v2_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v10_0,v6_0,v7_0,v8_0] [v21_0] = true := by decide +kernel
def v25_0 : Nat := 0
theorem j11 : covers 0xffff [v10_0,v6_0,v7_0,v8_0,v25_0] [v10_0,v2_0] = true := by decide +kernel
theorem j12 : covers 0xffff [v10_0,v6_0,v7_0,v8_0,v10_0,v2_0] [v25_0] = true := by decide +kernel
theorem j13 : covers 0xffff [v10_0,v6_0,v7_0,v8_0,v25_0] [v21_0] = true := by decide +kernel
end Sb56691118a761aeaa669d2bab8f0b324e73d46645f07f2cc8cfc33bb508da1e5
namespace Sf3bfda3620e1259079a25efa991d2ed808b19ad55fefa2a74dd0a810249cb67f
def v2_0 : Nat := 0
def v2_1 : Nat := 7
def v2_2 : Nat := 7
def v3_0 : Nat := 7
def v3_1 : Nat := 0
def v3_2 : Nat := 4
def v3_3 : Nat := 2
def v4_0 : Nat := 6
def v5_0 : Nat := 2
theorem j0 : covers 7 [v2_0,v2_1,v2_2] [v3_0,v3_1,v3_2,v3_3] = false := by decide +kernel
theorem j1 : covers 7 [v2_0,v2_1,v2_2,v4_0] [v3_0,v3_1,v3_2,v3_3] = false := by decide +kernel
theorem j2 : covers 7 [v2_0,v2_1,v2_2,v5_0] [v3_0,v3_1,v3_2,v3_3] = false := by decide +kernel
theorem j3 : covers 7 [v4_0,v5_0] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
def v10_0 : Nat := 2
def v10_1 : Nat := 4
theorem j4 : covers 7 [v2_0,v2_1,v2_2,v10_0,v10_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j5 : covers 7 [v2_0,v2_1,v2_2,v4_0,v10_0,v10_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j6 : covers 7 [v2_0,v2_1,v2_2,v5_0,v10_0,v10_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j7 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2] [v10_0,v10_1] = true := by decide +kernel
def v15_0 : Nat := 0
theorem j8 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2,v15_0] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j9 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2,v3_0,v3_1,v3_2,v3_3] [v15_0] = true := by decide +kernel
theorem j10 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2,v15_0] [v10_0,v10_1] = true := by decide +kernel
end Sf3bfda3620e1259079a25efa991d2ed808b19ad55fefa2a74dd0a810249cb67f
namespace S518866ffdc88f8a7a376d6c70f07c2d5e3081f3be4b7ad45909dc10be2e36d56
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 8
def v5_0 : Nat := (v2_0 &&& v3_0)
def v6_0 : Nat := (v2_0 ^^^ v3_0)
theorem j0 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0,v3_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
def v13_0 : Nat := 7
theorem j6 : covers 15 [v2_0,v13_0] [v4_0] = true := by decide +kernel
theorem j7 : covers 15 [v3_0,v13_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 15 [v6_0,v13_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 15 [v6_0,v3_0,v2_0] [v13_0] = true := by decide +kernel
def v18_0 : Nat := 0
theorem j10 : covers 15 [v6_0,v3_0,v2_0,v18_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 15 [v6_0,v3_0,v2_0,v4_0] [v18_0] = true := by decide +kernel
theorem j12 : covers 15 [v6_0,v3_0,v2_0,v18_0] [v13_0] = true := by decide +kernel
end S518866ffdc88f8a7a376d6c70f07c2d5e3081f3be4b7ad45909dc10be2e36d56
namespace S2aa695efd5467822593db8a806597e5662fb692a25fa6ab97b88dd874a4b1b58
def v4_0 : Nat := 0
def v5_0 : Nat := 0xffff
def v5_1 : Nat := 0xffff
def v5_2 : Nat := 0xffff
def v5_3 : Nat := 0
def v5_4 : Nat := 0xaaaa
def v5_5 : Nat := 0xcccc
def v5_6 : Nat := 0xf0f0
def v5_7 : Nat := 0xff00
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := 0xcccc
def v8_0 : Nat := 0xf0f0
def v9_0 : Nat := 0xff00
theorem j0 : covers 0xffff [v4_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j1 : covers 0xffff [v4_0,v7_0,v8_0,v9_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j2 : covers 0xffff [v4_0,v6_0,v8_0,v9_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j3 : covers 0xffff [v4_0,v6_0,v7_0,v9_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j4 : covers 0xffff [v4_0,v6_0,v7_0,v8_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = false := by decide +kernel
theorem j5 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
def v16_0 : Nat := 0xaaaa
def v16_1 : Nat := 0xcccc
def v16_2 : Nat := 0xf0f0
def v16_3 : Nat := 0xff00
theorem j6 : covers 0xffff [v4_0,v16_0,v16_1,v16_2,v16_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j7 : covers 0xffff [v4_0,v7_0,v8_0,v9_0,v16_0,v16_1,v16_2,v16_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j8 : covers 0xffff [v4_0,v6_0,v8_0,v9_0,v16_0,v16_1,v16_2,v16_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j9 : covers 0xffff [v4_0,v6_0,v7_0,v9_0,v16_0,v16_1,v16_2,v16_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j10 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v16_0,v16_1,v16_2,v16_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j11 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0] [v16_0,v16_1,v16_2,v16_3] = true := by decide +kernel
def v23_0 : Nat := 0
theorem j12 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0,v23_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j13 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v23_0] = true := by decide +kernel
theorem j14 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0,v23_0] [v16_0,v16_1,v16_2,v16_3] = true := by decide +kernel
end S2aa695efd5467822593db8a806597e5662fb692a25fa6ab97b88dd874a4b1b58
namespace S8e410a126a56e232c22adb2b5bd84c893ff3e44d69ebb50b6e796d9a1cf7d985
def v2_0 : Nat := 9
def v3_0 : Nat := 18
def v4_0 : Nat := 18
def v5_0 : Nat := (v2_0 ^^^ v4_0)
def v6_0 : Nat := 56
def v7_0 : Nat := (v5_0 &&& v6_0)
theorem j0 : covers 63 [v2_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0,v3_0] [v5_0] = true := by decide +kernel
theorem j2 : covers 63 [v2_0,v3_0] [v7_0] = false := by decide +kernel
theorem j3 : covers 63 [v6_0] [v7_0] = false := by decide +kernel
theorem j4 : covers 63 [v5_0,v6_0] [v7_0] = true := by decide +kernel
def v13_0 : Nat := 17
def v13_1 : Nat := 36
theorem j5 : covers 63 [v2_0,v13_0,v13_1] [v5_0] = true := by decide +kernel
theorem j6 : covers 63 [v2_0,v3_0,v13_0,v13_1] [v7_0] = true := by decide +kernel
theorem j7 : covers 63 [v6_0,v13_0,v13_1] [v7_0] = true := by decide +kernel
theorem j8 : covers 63 [v6_0,v2_0,v3_0] [v13_0,v13_1] = true := by decide +kernel
def v18_0 : Nat := 0
theorem j9 : covers 63 [v6_0,v2_0,v3_0,v18_0] [v5_0,v7_0] = true := by decide +kernel
theorem j10 : covers 63 [v6_0,v2_0,v3_0,v5_0,v7_0] [v18_0] = true := by decide +kernel
theorem j11 : covers 63 [v6_0,v2_0,v3_0,v18_0] [v13_0,v13_1] = true := by decide +kernel
end S8e410a126a56e232c22adb2b5bd84c893ff3e44d69ebb50b6e796d9a1cf7d985
namespace S72e346af3ed4e82fdbcc5fa4177b8d12b6d3ba4c82c8848a9ddb004c3cafd4df
def v2_0 : Nat := 240
def v3_0 : Nat := 204
def v4_0 : Nat := 170
def v5_0 : Nat := (v2_0 ^^^ v3_0)
def v6_0 : Nat := (v2_0 &&& v3_0)
def v7_0 : Nat := (v5_0 ^^^ v6_0)
def v8_0 : Nat := (v2_0 ^^^ v4_0)
def v9_0 : Nat := (v2_0 &&& v4_0)
def v10_0 : Nat := (v8_0 ^^^ v9_0)
def v11_0 : Nat := (v7_0 &&& v10_0)
def v12_0 : Nat := 240
theorem j0 : covers 255 [v7_0,v10_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v7_0] [v11_0] = false := by decide +kernel
theorem j2 : covers 255 [v10_0] [v11_0] = false := by decide +kernel
theorem j3 : covers 255 [v7_0,v10_0] [v11_0] = true := by decide +kernel
theorem j4 : covers 255 [v12_0] [v2_0] = true := by decide +kernel
def v18_0 : Nat := 6
def v18_1 : Nat := 240
theorem j5 : covers 255 [v7_0,v10_0,v18_0,v18_1] [v2_0] = true := by decide +kernel
theorem j6 : covers 255 [v7_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j7 : covers 255 [v10_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j8 : covers 255 [v7_0,v10_0] [v18_0,v18_1] = false := by decide +kernel
def v23_0 : Nat := 240
theorem j9 : covers 255 [v7_0,v10_0,v23_0] [v11_0,v2_0] = true := by decide +kernel
theorem j10 : covers 255 [v7_0,v10_0,v11_0,v2_0] [v23_0] = true := by decide +kernel
theorem j11 : covers 255 [v7_0,v10_0,v23_0] [v18_0,v18_1] = true := by decide +kernel
end S72e346af3ed4e82fdbcc5fa4177b8d12b6d3ba4c82c8848a9ddb004c3cafd4df
namespace Sde7cc4cb49f1f5fd686becfdc7269fa61467b33b6d694bda0fb9fdb3ae381d3d
def v4_0 : Nat := 0
def v5_0 : Nat := 6
def v6_0 : Nat := 8
def v7_0 : Nat := 5
def v8_0 : Nat := (v5_0 &&& v7_0)
def v9_0 : Nat := (v5_0 ^^^ v7_0)
def v10_0 : Nat := (v6_0 ^^^ v8_0)
theorem j0 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v6_0] [v9_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0,v6_0,v7_0] [v9_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0,v6_0,v7_0] [v10_0] = true := by decide +kernel
theorem j4 : covers 15 [v5_0,v9_0] [v7_0] = true := by decide +kernel
def v16_0 : Nat := 4
def v16_1 : Nat := 9
theorem j5 : covers 15 [v4_0,v16_0,v16_1] [v5_0] = true := by decide +kernel
theorem j6 : covers 15 [v5_0,v6_0,v16_0,v16_1] [v9_0] = true := by decide +kernel
theorem j7 : covers 15 [v6_0,v5_0,v4_0] [v16_0,v16_1] = false := by decide +kernel
def v20_0 : Nat := 4
theorem j8 : covers 15 [v6_0,v5_0,v4_0,v20_0] [v9_0,v5_0] = true := by decide +kernel
theorem j9 : covers 15 [v6_0,v5_0,v4_0,v9_0,v5_0] [v20_0] = true := by decide +kernel
theorem j10 : covers 15 [v6_0,v5_0,v4_0,v20_0] [v16_0,v16_1] = true := by decide +kernel
end Sde7cc4cb49f1f5fd686becfdc7269fa61467b33b6d694bda0fb9fdb3ae381d3d
namespace Sc870cbf372913990d72bfe6eb0e5ad6e0a025d5452548712abc8f72b9e782fd3
def v2_0 : Nat := 0xf0f0
def v3_0 : Nat := 0xcccc
def v4_0 : Nat := 0xc33c
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0x5a5a
def v7_0 : Nat := 0x9966
def v8_0 : Nat := 0xff00
def v9_0 : Nat := ((v2_0 ^^^ v3_0) ^^^ v5_0)
def v10_0 : Nat := ((v3_0 ^^^ v4_0) ^^^ v7_0)
def v11_0 : Nat := ((v3_0 ^^^ v5_0) ^^^ (v6_0 ^^^ v4_0))
def v12_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : covers 0xffff [v12_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v9_0,v10_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 0xffff [v6_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 0xffff [v11_0] [v8_0] = true := by decide +kernel
theorem j4 : covers 0xffff [v8_0] [v11_0] = true := by decide +kernel
def v18_0 : Nat := 0xff00
theorem j5 : covers 0xffff [v12_0,v18_0] [v8_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v9_0,v10_0,v18_0] [v8_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v6_0,v18_0] [v8_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v6_0,v12_0,v9_0,v10_0] [v18_0] = false := by decide +kernel
def v23_0 : Nat := 0xff00
theorem j9 : covers 0xffff [v6_0,v12_0,v9_0,v10_0,v23_0] [v8_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v6_0,v12_0,v9_0,v10_0,v8_0] [v23_0] = true := by decide +kernel
theorem j11 : covers 0xffff [v6_0,v12_0,v9_0,v10_0,v23_0] [v18_0] = true := by decide +kernel
end Sc870cbf372913990d72bfe6eb0e5ad6e0a025d5452548712abc8f72b9e782fd3
namespace S4fe5b43cd29e800889583744a4227015071740b91d66aa333291347704157083
def v2_0 : Nat := 14
def v3_0 : Nat := 13
def v4_0 : Nat := 3
def v5_0 : Nat := 3
def v6_0 : Nat := 5
def v7_0 : Nat := (v2_0 ^^^ v3_0)
def v8_0 : Nat := (v2_0 ^^^ v4_0)
theorem j0 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 15 [v7_0] [v5_0] = true := by decide +kernel
theorem j2 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0,v4_0] [v6_0] = false := by decide +kernel
def v13_0 : Nat := 3
def v13_1 : Nat := 4
theorem j4 : covers 15 [v2_0,v13_0,v13_1] [v5_0] = true := by decide +kernel
theorem j5 : covers 15 [v8_0,v13_0,v13_1] [v6_0] = true := by decide +kernel
theorem j6 : covers 15 [v2_0,v4_0,v13_0,v13_1] [v6_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0,v4_0,v8_0] [v13_0,v13_1] = false := by decide +kernel
def v18_0 : Nat := 8
theorem j8 : covers 15 [v2_0,v4_0,v8_0,v18_0] [v5_0,v6_0] = true := by decide +kernel
theorem j9 : covers 15 [v2_0,v4_0,v8_0,v5_0,v6_0] [v18_0] = true := by decide +kernel
theorem j10 : covers 15 [v2_0,v4_0,v8_0,v18_0] [v13_0,v13_1] = true := by decide +kernel
end S4fe5b43cd29e800889583744a4227015071740b91d66aa333291347704157083
namespace S1348dac3279d9007a8c285997d94cac1d97d99934be1a4db78f53c955c68917a
def v2_0 : Nat := 3
def v3_0 : Nat := 12
def v4_0 : Nat := 15
def v5_0 : Nat := 1
def v6_0 : Nat := 8
def v7_0 : Nat := (v2_0 ^^^ v3_0)
theorem j0 : covers 31 [v2_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 31 [v2_0,v3_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 31 [v2_0,v3_0] [v6_0] = false := by decide +kernel
theorem j4 : covers 31 [v2_0,v3_0] [v4_0] = true := by decide +kernel
theorem j5 : covers 31 [v7_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 31 [v4_0] [v7_0] = true := by decide +kernel
def v15_0 : Nat := 5
def v15_1 : Nat := 10
theorem j7 : covers 31 [v2_0,v15_0,v15_1] [v4_0] = true := by decide +kernel
theorem j8 : covers 31 [v3_0,v15_0,v15_1] [v4_0] = true := by decide +kernel
theorem j9 : covers 31 [v2_0,v3_0,v15_0,v15_1] [v5_0] = true := by decide +kernel
theorem j10 : covers 31 [v2_0,v3_0,v15_0,v15_1] [v6_0] = true := by decide +kernel
theorem j11 : covers 31 [v2_0,v3_0] [v15_0,v15_1] = false := by decide +kernel
def v21_0 : Nat := 10
theorem j12 : covers 31 [v2_0,v3_0,v21_0] [v4_0,v6_0,v5_0] = true := by decide +kernel
theorem j13 : covers 31 [v2_0,v3_0,v4_0,v6_0,v5_0] [v21_0] = true := by decide +kernel
theorem j14 : covers 31 [v2_0,v3_0,v21_0] [v15_0,v15_1] = true := by decide +kernel
end S1348dac3279d9007a8c285997d94cac1d97d99934be1a4db78f53c955c68917a
namespace Sfde0e34a0c949e6ee974c496e885d00b7cdf4165ae9ba47eb31397be8e46a856
def v2_0 : Nat := 14
def v3_0 : Nat := 13
def v4_0 : Nat := (v2_0 ^^^ v3_0)
def v5_0 : Nat := 7
def v6_0 : Nat := (v4_0 ^^^ v5_0)
theorem j0 : covers 15 [v2_0,v3_0] [v4_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0,v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v2_0,v3_0,v5_0] [v6_0] = true := by decide +kernel
def v10_0 : Nat := 8
theorem j3 : covers 15 [v2_0,v3_0,v4_0,v10_0] [v6_0] = true := by decide +kernel
theorem j4 : covers 15 [v2_0,v3_0,v4_0] [v10_0] = false := by decide +kernel
def v13_0 : Nat := 8
theorem j5 : covers 15 [v2_0,v3_0,v4_0,v13_0] [v6_0] = true := by decide +kernel
theorem j6 : covers 15 [v2_0,v3_0,v4_0,v6_0] [v13_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0,v3_0,v4_0,v13_0] [v10_0] = true := by decide +kernel
end Sfde0e34a0c949e6ee974c496e885d00b7cdf4165ae9ba47eb31397be8e46a856
namespace Sc6fa46bffc6be0cdbe48641b3b2c1d3124f88719648f6e7251118b85d435d790
def v2_0 : Nat := 4
def v3_0 : Nat := 22
def v3_1 : Nat := 24
def v4_0 : Nat := 4
def v5_0 : Nat := 22
theorem j0 : covers 31 [v2_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 31 [v3_0,v3_1] [v4_0] = false := by decide +kernel
theorem j2 : covers 31 [v2_0,v3_0,v3_1] [v4_0] = true := by decide +kernel
theorem j3 : covers 31 [v2_0,v3_0,v3_1] [v5_0] = true := by decide +kernel
def v10_0 : Nat := 13
theorem j4 : covers 31 [v2_0,v10_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 31 [v3_0,v3_1,v10_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 31 [v3_0,v3_1,v2_0] [v10_0] = true := by decide +kernel
def v14_0 : Nat := 0
theorem j7 : covers 31 [v3_0,v3_1,v2_0,v14_0] [v4_0,v5_0] = true := by decide +kernel
theorem j8 : covers 31 [v3_0,v3_1,v2_0,v4_0,v5_0] [v14_0] = true := by decide +kernel
theorem j9 : covers 31 [v3_0,v3_1,v2_0,v14_0] [v10_0] = true := by decide +kernel
end Sc6fa46bffc6be0cdbe48641b3b2c1d3124f88719648f6e7251118b85d435d790
namespace S00dc9a8638ec91dc7cc0be5ea743937fd3e4866dc33cc7a526bacf01343109a8
def v2_0 : Nat := 0xffff0000
def v3_0 : Nat := 0xff00ff00
def v4_0 : Nat := 0x990066ff
def v5_0 : Nat := 0x4d0fe833
def v6_0 : Nat := 0xca63f95
def v7_0 : Nat := 0xc072cf1b
def v8_0 : Nat := 0x2b174d8e
def v9_0 : Nat := 0x5aa5a55a
def v10_0 : Nat := 0xf0f0f0f0
def v11_0 : Nat := 0xffff0000
def v12_0 : Nat := 0xff00ff00
def v13_0 : Nat := 0xf0f0f0f0
def v14_0 : Nat := 0xcccccccc
def v15_0 : Nat := 0xaaaaaaaa
def v16_0 : Nat := 0x3cc3c33c
def v17_0 : Nat := (v2_0 ^^^ v3_0)
def v18_0 : Nat := (v3_0 ^^^ v4_0)
def v19_0 : Nat := (v18_0 ^^^ v5_0)
def v20_0 : Nat := (v19_0 ^^^ v6_0)
def v21_0 : Nat := (v20_0 ^^^ v7_0)
def v22_0 : Nat := (v21_0 ^^^ v8_0)
def v23_0 : Nat := (v9_0 ^^^ v10_0)
def v24_0 : Nat := (v17_0 ^^^ v23_0)
def v25_0 : Nat := (v2_0 ^^^ v3_0)
def v26_0 : Nat := (v10_0 ^^^ v22_0)
def v27_0 : Nat := (v25_0 ^^^ v26_0)
theorem j0 : covers 0xffffffff [v17_0] [v15_0] = false := by decide +kernel
theorem j1 : covers 0xffffffff [v23_0] [v15_0] = false := by decide +kernel
theorem j2 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0] [v15_0] = false := by decide +kernel
theorem j3 : covers 0xffffffff [v2_0] [v11_0] = true := by decide +kernel
theorem j4 : covers 0xffffffff [v3_0] [v12_0] = true := by decide +kernel
theorem j5 : covers 0xffffffff [v10_0] [v13_0] = true := by decide +kernel
theorem j6 : covers 0xffffffff [v22_0] [v14_0] = true := by decide +kernel
theorem j7 : covers 0xffffffff [v24_0] [v15_0] = true := by decide +kernel
theorem j8 : covers 0xffffffff [v27_0] [v16_0] = true := by decide +kernel
theorem j9 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0] [v16_0] = true := by decide +kernel
def v38_0 : Nat := 0xaaaaaaaa
theorem j10 : covers 0xffffffff [v17_0,v38_0] [v15_0] = true := by decide +kernel
theorem j11 : covers 0xffffffff [v23_0,v38_0] [v15_0] = true := by decide +kernel
theorem j12 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0,v38_0] [v15_0] = true := by decide +kernel
theorem j13 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0] [v38_0] = true := by decide +kernel
def v43_0 : Nat := 0
theorem j14 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0,v43_0] [v15_0] = true := by decide +kernel
theorem j15 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0,v15_0] [v43_0] = true := by decide +kernel
theorem j16 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0,v43_0] [v38_0] = true := by decide +kernel
end S00dc9a8638ec91dc7cc0be5ea743937fd3e4866dc33cc7a526bacf01343109a8
namespace S0845a46d4ddf05626de4b45ebd12fc7eaa35cecc17dfcddda45cd3532239ea46
def v4_0 : Nat := 2
def v5_0 : Nat := 6
def v6_0 : Nat := 10
def v7_0 : Nat := 2
def v8_0 : Nat := 18
def v9_0 : Nat := 34
def v10_0 : Nat := (v4_0 ^^^ v7_0)
def v11_0 : Nat := (v5_0 ^^^ v7_0)
def v12_0 : Nat := (v6_0 ^^^ v7_0)
def v13_0 : Nat := (v4_0 ^^^ v8_0)
def v14_0 : Nat := (v4_0 ^^^ v9_0)
def v15_0 : Nat := v10_0
def v15_1 : Nat := v11_0
def v15_2 : Nat := v12_0
def v15_3 : Nat := v13_0
def v15_4 : Nat := v14_0
def v16_0 : Nat := (v5_0 ^^^ v8_0)
def v17_0 : Nat := (v5_0 ^^^ v9_0)
def v18_0 : Nat := (v6_0 ^^^ v8_0)
def v19_0 : Nat := (v6_0 ^^^ v9_0)
def v20_0 : Nat := v16_0
def v20_1 : Nat := v17_0
def v20_2 : Nat := v18_0
def v20_3 : Nat := v19_0
def v21_0 : Nat := 3
theorem j0 : covers 63 [v10_0] [v21_0] = false := by decide +kernel
theorem j1 : covers 63 [v15_0,v15_1,v15_2,v15_3,v15_4] [v21_0] = true := by decide +kernel
theorem j2 : covers 63 [v15_0,v15_1,v15_2,v15_3,v15_4] [v20_0,v20_1,v20_2,v20_3] = true := by decide +kernel
theorem j3 : covers 63 [v15_0,v15_1,v15_2,v15_3,v15_4] [v4_0] = false := by decide +kernel
def v26_0 : Nat := 2
def v26_1 : Nat := 60
theorem j4 : covers 63 [v10_0,v26_0,v26_1] [v21_0] = true := by decide +kernel
theorem j5 : covers 63 [v10_0,v11_0,v12_0,v13_0,v14_0,v26_0,v26_1] [v4_0] = true := by decide +kernel
theorem j6 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0] [v26_0,v26_1] = false := by decide +kernel
def v30_0 : Nat := 2
theorem j7 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0,v30_0] [v4_0,v21_0] = true := by decide +kernel
theorem j8 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0,v4_0,v21_0] [v30_0] = true := by decide +kernel
theorem j9 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0,v30_0] [v26_0,v26_1] = true := by decide +kernel
end S0845a46d4ddf05626de4b45ebd12fc7eaa35cecc17dfcddda45cd3532239ea46
namespace Sa48041acf746ef68db9e38034915d021fc7459d257012ef0d0cc9efb5e015f25
def v4_0 : Nat := 60
def v5_0 : Nat := 204
def v6_0 : Nat := 240
def v7_0 : Nat := 170
def v8_0 : Nat := 255
def v10_0 : Nat := (v4_0 &&& v5_0)
def v11_0 : Nat := (v4_0 ^^^ v8_0)
def v12_0 : Nat := (v5_0 ^^^ v8_0)
def v13_0 : Nat := (v4_0 ^^^ v8_0)
def v14_0 : Nat := (v5_0 ^^^ v8_0)
def v15_0 : Nat := (v11_0 &&& v12_0)
def v16_0 : Nat := (v13_0 &&& v5_0)
def v17_0 : Nat := (v4_0 &&& v14_0)
theorem j0 : covers 255 [v10_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 255 [v10_0,v15_0,v16_0,v17_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 255 [v10_0,v15_0,v16_0,v17_0] [v4_0] = true := by decide +kernel
theorem j3 : covers 255 [v10_0,v15_0,v16_0,v17_0] [v5_0] = true := by decide +kernel
theorem j4 : covers 255 [v10_0,v15_0,v16_0,v17_0] [v6_0] = true := by decide +kernel
theorem j5 : covers 255 [v4_0,v5_0,v6_0] [v15_0] = true := by decide +kernel
theorem j6 : covers 255 [v4_0,v5_0,v6_0] [v16_0] = true := by decide +kernel
theorem j7 : covers 255 [v4_0,v5_0,v6_0] [v17_0] = true := by decide +kernel
def v27_0 : Nat := 170
def v27_1 : Nat := 195
theorem j8 : covers 255 [v10_0,v27_0,v27_1] [v4_0] = true := by decide +kernel
theorem j9 : covers 255 [v10_0,v15_0,v16_0,v17_0,v27_0,v27_1] [v7_0] = true := by decide +kernel
theorem j10 : covers 255 [v17_0,v16_0,v15_0,v10_0] [v27_0,v27_1] = false := by decide +kernel
def v31_0 : Nat := 170
theorem j11 : covers 255 [v17_0,v16_0,v15_0,v10_0,v31_0] [v4_0,v7_0] = true := by decide +kernel
theorem j12 : covers 255 [v17_0,v16_0,v15_0,v10_0,v4_0,v7_0] [v31_0] = true := by decide +kernel
theorem j13 : covers 255 [v17_0,v16_0,v15_0,v10_0,v31_0] [v27_0,v27_1] = true := by decide +kernel
end Sa48041acf746ef68db9e38034915d021fc7459d257012ef0d0cc9efb5e015f25
namespace S4a95ee5ed0e3501185cc1db6eaabcdfde839ad7128467be6e4015ab9f4bbc74e
def v4_0 : Nat := 0
def v5_0 : Nat := 62
def v6_0 : Nat := 2
def v7_0 : Nat := 4
def v8_0 : Nat := 8
def v9_0 : Nat := 16
def v10_0 : Nat := 32
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : covers 63 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 63 [v5_0] [v11_0] = false := by decide +kernel
theorem j2 : covers 63 [v6_0,v7_0,v8_0,v11_0] [v5_0] = true := by decide +kernel
theorem j3 : covers 63 [v6_0,v7_0,v8_0,v11_0] [v9_0] = false := by decide +kernel
theorem j4 : covers 63 [v6_0,v7_0,v8_0,v9_0,v10_0] [v11_0] = true := by decide +kernel
theorem j5 : covers 63 [v11_0,v9_0] [v10_0] = true := by decide +kernel
def v18_0 : Nat := 30
def v18_1 : Nat := 46
theorem j6 : covers 63 [v4_0,v18_0,v18_1] [v5_0] = true := by decide +kernel
theorem j7 : covers 63 [v5_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j8 : covers 63 [v6_0,v7_0,v8_0,v11_0,v18_0,v18_1] [v9_0] = true := by decide +kernel
theorem j9 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0] [v18_0,v18_1] = false := by decide +kernel
def v23_0 : Nat := 32
theorem j10 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0,v23_0] [v11_0,v9_0,v5_0] = true := by decide +kernel
theorem j11 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0,v11_0,v9_0,v5_0] [v23_0] = true := by decide +kernel
theorem j12 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0,v23_0] [v18_0,v18_1] = true := by decide +kernel
end S4a95ee5ed0e3501185cc1db6eaabcdfde839ad7128467be6e4015ab9f4bbc74e
namespace Sad0c5adb33ac0a4dbce121b1442b2056ee3fbfe9e9bb7d3f8a7c473162c6362c
def v2_0 : Nat := 12
def v3_0 : Nat := 3
def v4_0 : Nat := 3
def v5_0 : Nat := 12
def v6_0 : Nat := 8
def v7_0 : Nat := 2
def v8_0 : Nat := 0
def v9_0 : Nat := 10
def v11_0 : Nat := (v2_0 &&& v5_0)
def v12_0 : Nat := (v3_0 &&& v4_0)
def v13_0 : Nat := (v11_0 ^^^ v12_0)
def v14_0 : Nat := (v2_0 &&& v7_0)
def v15_0 : Nat := (v3_0 &&& v6_0)
def v16_0 : Nat := (v14_0 ^^^ v15_0)
def v17_0 : Nat := v8_0
def v18_0 : Nat := v8_0
def v19_0 : Nat := v8_0
def v20_0 : Nat := v8_0
theorem j0 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0] [v9_0] = false := by decide +kernel
def v23_0 : Nat := (v2_0 ^^^ v4_0)
def v24_0 : Nat := (v3_0 ^^^ v5_0)
def v25_0 : Nat := (v13_0 &&& v23_0)
def v26_0 : Nat := (v13_0 &&& v24_0)
def v27_0 : Nat := (v25_0 &&& v7_0)
def v28_0 : Nat := (v26_0 &&& v6_0)
def v29_0 : Nat := (v27_0 ^^^ v28_0)
def v30_0 : Nat := (v25_0 ^^^ v6_0)
def v31_0 : Nat := (v26_0 ^^^ v7_0)
def v32_0 : Nat := (v29_0 &&& v30_0)
def v33_0 : Nat := (v29_0 &&& v31_0)
def v34_0 : Nat := (v25_0 ^^^ v25_0)
def v35_0 : Nat := (v26_0 ^^^ v26_0)
theorem j1 : covers 15 [v32_0,v33_0] [v9_0] = true := by decide +kernel
theorem j2 : covers 15 [v34_0,v35_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 15 [v34_0,v35_0] [v9_0] = false := by decide +kernel
theorem j4 : covers 15 [v9_0] [v32_0,v33_0] = false := by decide +kernel
def v40_0 : Nat := 8
def v40_1 : Nat := 5
theorem j5 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0,v40_0,v40_1] [v9_0] = true := by decide +kernel
theorem j6 : covers 15 [v34_0,v35_0,v40_0,v40_1] [v9_0] = true := by decide +kernel
theorem j7 : covers 15 [v9_0,v40_0,v40_1] [v32_0,v33_0] = true := by decide +kernel
theorem j8 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0] [v40_0,v40_1] = false := by decide +kernel
def v45_0 : Nat := 8
theorem j9 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0,v45_0] [v32_0,v33_0,v9_0] = true := by decide +kernel
theorem j10 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0,v32_0,v33_0,v9_0] [v45_0] = true := by decide +kernel
theorem j11 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0,v45_0] [v40_0,v40_1] = true := by decide +kernel
end Sad0c5adb33ac0a4dbce121b1442b2056ee3fbfe9e9bb7d3f8a7c473162c6362c
namespace S0c94bd28c9ee8dcaa6ec7c638a89a1ca797fa99a6b6098888205e627f3068caa
def v2_0 : Nat := 5
def v3_0 : Nat := 3
def v4_0 : Nat := 12
def v5_0 : Nat := (v2_0 &&& v3_0)
theorem j0 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0,v4_0] [v5_0] = true := by decide +kernel
def v10_0 : Nat := 6
theorem j4 : covers 15 [v2_0,v10_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v10_0] [v5_0] = true := by decide +kernel
theorem j6 : covers 15 [v4_0,v2_0] [v10_0] = true := by decide +kernel
def v14_0 : Nat := 0
theorem j7 : covers 15 [v4_0,v2_0,v14_0] [v5_0,v3_0] = true := by decide +kernel
theorem j8 : covers 15 [v4_0,v2_0,v5_0,v3_0] [v14_0] = true := by decide +kernel
theorem j9 : covers 15 [v4_0,v2_0,v14_0] [v10_0] = true := by decide +kernel
end S0c94bd28c9ee8dcaa6ec7c638a89a1ca797fa99a6b6098888205e627f3068caa
namespace Se3259ba1883e0e68195a54e673dc9c751dd247abe9a05ed319e6e4e190bc3b1a
def v2_0 : Nat := 204
def v3_0 : Nat := 170
def v4_0 : Nat := 138
def v5_0 : Nat := 137
def v6_0 : Nat := 137
def v7_0 : Nat := 252
def v8_0 : Nat := (v4_0 ^^^ v6_0)
def v9_0 : Nat := (v5_0 ^^^ v7_0)
def v10_0 : Nat := (v8_0 &&& v9_0)
def v11_0 : Nat := (v8_0 ^^^ v9_0)
def v12_0 : Nat := (v11_0 ^^^ v10_0)
def v13_0 : Nat := 15
def v14_0 : Nat := 240
theorem j0 : covers 255 [v2_0,v3_0] [v12_0] = true := by decide +kernel
theorem j1 : covers 255 [v12_0] [v13_0] = false := by decide +kernel
theorem j2 : covers 255 [v2_0,v3_0,v12_0] [v13_0] = false := by decide +kernel
theorem j3 : covers 255 [v12_0,v14_0] [v13_0] = true := by decide +kernel
def v19_0 : Nat := 240
theorem j4 : covers 255 [v12_0,v19_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 255 [v2_0,v3_0,v12_0,v19_0] [v13_0] = true := by decide +kernel
theorem j6 : covers 255 [v12_0,v2_0,v3_0] [v19_0] = false := by decide +kernel
def v23_0 : Nat := 240
theorem j7 : covers 255 [v12_0,v2_0,v3_0,v23_0] [v13_0] = true := by decide +kernel
theorem j8 : covers 255 [v12_0,v2_0,v3_0,v13_0] [v23_0] = true := by decide +kernel
theorem j9 : covers 255 [v12_0,v2_0,v3_0,v23_0] [v19_0] = true := by decide +kernel
end Se3259ba1883e0e68195a54e673dc9c751dd247abe9a05ed319e6e4e190bc3b1a
namespace S5818c9d808f50f036bdb46511fef76032674e589ab8ed5dc9d6e947d26955818
def v2_0 : Nat := 238
def v3_0 : Nat := 119
def v4_0 : Nat := 187
def v5_0 : Nat := 1
def v6_0 : Nat := 255
def v7_0 : Nat := (v6_0 ^^^ v2_0)
def v8_0 : Nat := (v7_0 ^^^ v5_0)
theorem j0 : covers 255 [v2_0,v3_0,v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 255 [v5_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 255 [v2_0,v5_0] [v8_0] = true := by decide +kernel
def v13_0 : Nat := 239
theorem j4 : covers 255 [v2_0,v3_0,v4_0,v13_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 255 [v2_0,v13_0] [v8_0] = true := by decide +kernel
theorem j6 : covers 255 [v5_0,v13_0] [v8_0] = true := by decide +kernel
theorem j7 : covers 255 [v2_0,v4_0,v5_0,v3_0] [v13_0] = true := by decide +kernel
def v18_0 : Nat := 0
theorem j8 : covers 255 [v2_0,v4_0,v5_0,v3_0,v18_0] [v8_0,v5_0] = true := by decide +kernel
theorem j9 : covers 255 [v2_0,v4_0,v5_0,v3_0,v8_0,v5_0] [v18_0] = true := by decide +kernel
theorem j10 : covers 255 [v2_0,v4_0,v5_0,v3_0,v18_0] [v13_0] = true := by decide +kernel
end S5818c9d808f50f036bdb46511fef76032674e589ab8ed5dc9d6e947d26955818
namespace Sa5fbaee1d333296cf18142effb42f6f5a461d49b6def9843d1206c3172dabfeb
def v2_0 : Nat := 204
def v3_0 : Nat := 170
def v4_0 : Nat := 150
def v5_0 : Nat := (v2_0 ^^^ v3_0)
def v6_0 : Nat := (v5_0 ^^^ v4_0)
def v7_0 : Nat := (v2_0 &&& v3_0)
def v8_0 : Nat := (v7_0 &&& v4_0)
theorem j0 : covers 255 [v2_0,v3_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0,v4_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 255 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 255 [v2_0,v3_0] [v8_0] = false := by decide +kernel
theorem j4 : covers 255 [v2_0,v3_0,v4_0] [v6_0] = true := by decide +kernel
theorem j5 : covers 255 [v2_0,v3_0,v6_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 255 [v2_0,v3_0,v6_0] [v8_0] = true := by decide +kernel
def v16_0 : Nat := 240
theorem j7 : covers 255 [v2_0,v3_0,v16_0] [v6_0] = true := by decide +kernel
theorem j8 : covers 255 [v2_0,v4_0,v16_0] [v6_0] = true := by decide +kernel
theorem j9 : covers 255 [v3_0,v4_0,v16_0] [v6_0] = true := by decide +kernel
theorem j10 : covers 255 [v2_0,v3_0,v16_0] [v8_0] = true := by decide +kernel
theorem j11 : covers 255 [v2_0,v3_0,v4_0] [v16_0] = true := by decide +kernel
def v22_0 : Nat := 0
theorem j12 : covers 255 [v2_0,v3_0,v4_0,v22_0] [v8_0,v6_0] = true := by decide +kernel
theorem j13 : covers 255 [v2_0,v3_0,v4_0,v8_0,v6_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 255 [v2_0,v3_0,v4_0,v22_0] [v16_0] = true := by decide +kernel
end Sa5fbaee1d333296cf18142effb42f6f5a461d49b6def9843d1206c3172dabfeb
namespace Sd5edd36684310eb445929955b027900d84389772f0c48a085f9b246f85392b46
def v5_0 : Nat := 42
def v6_0 : Nat := 12
def v7_0 : Nat := 15
def v8_0 : Nat := (v7_0 &&& (v5_0 ^^^ v6_0))
theorem j0 : covers 63 [v5_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 63 [v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
theorem j2 : covers 63 [v6_0,v7_0,v8_0] [v5_0] = false := by decide +kernel
def v13_0 : Nat := 44
theorem j3 : covers 63 [v5_0,v13_0] [v8_0] = true := by decide +kernel
theorem j4 : covers 63 [v6_0,v7_0,v8_0,v13_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 63 [v6_0,v8_0,v7_0,v5_0] [v13_0] = true := by decide +kernel
def v17_0 : Nat := 0
theorem j6 : covers 63 [v6_0,v8_0,v7_0,v5_0,v17_0] [v8_0,v5_0] = true := by decide +kernel
theorem j7 : covers 63 [v6_0,v8_0,v7_0,v5_0,v8_0,v5_0] [v17_0] = true := by decide +kernel
theorem j8 : covers 63 [v6_0,v8_0,v7_0,v5_0,v17_0] [v13_0] = true := by decide +kernel
end Sd5edd36684310eb445929955b027900d84389772f0c48a085f9b246f85392b46
namespace S15ada7e4a46474ecb7db41b847c50c08a81496a16c5a6ca57a2d5680c78c867a
def v4_0 : Nat := 12
def v5_0 : Nat := 24
def v6_0 : Nat := 8
def v7_0 : Nat := ((v4_0 ^^^ v5_0) ^^^ (v4_0 &&& v5_0))
def v8_0 : Nat := ((v6_0 ^^^ v5_0) ^^^ (v6_0 &&& v5_0))
def v9_0 : Nat := (v7_0 ^^^ v8_0)
def v10_0 : Nat := 4
theorem j0 : covers 31 [v4_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 31 [v5_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 31 [v4_0,v5_0] [v7_0] = true := by decide +kernel
theorem j3 : covers 31 [v7_0] [v9_0] = false := by decide +kernel
theorem j4 : covers 31 [v8_0] [v9_0] = false := by decide +kernel
theorem j5 : covers 31 [v7_0,v8_0] [v9_0] = true := by decide +kernel
theorem j6 : covers 31 [v9_0] [v10_0] = true := by decide +kernel
theorem j7 : covers 31 [v10_0] [v9_0] = true := by decide +kernel
def v19_0 : Nat := 24
def v19_1 : Nat := 3
theorem j8 : covers 31 [v4_0,v19_0,v19_1] [v7_0] = true := by decide +kernel
theorem j9 : covers 31 [v5_0,v19_0,v19_1] [v7_0] = true := by decide +kernel
theorem j10 : covers 31 [v7_0,v19_0,v19_1] [v9_0] = true := by decide +kernel
theorem j11 : covers 31 [v8_0,v19_0,v19_1] [v9_0] = true := by decide +kernel
theorem j12 : covers 31 [v8_0,v7_0,v4_0,v5_0] [v19_0,v19_1] = true := by decide +kernel
def v25_0 : Nat := 0
theorem j13 : covers 31 [v8_0,v7_0,v4_0,v5_0,v25_0] [v9_0,v7_0] = true := by decide +kernel
theorem j14 : covers 31 [v8_0,v7_0,v4_0,v5_0,v9_0,v7_0] [v25_0] = true := by decide +kernel
theorem j15 : covers 31 [v8_0,v7_0,v4_0,v5_0,v25_0] [v19_0,v19_1] = true := by decide +kernel
end S15ada7e4a46474ecb7db41b847c50c08a81496a16c5a6ca57a2d5680c78c867a
namespace S1c603c7d619e0e5955cbd432c8a5d6a4522c39954f066fd7b8cdd3532f271787
def v4_0 : Nat := 240
def v5_0 : Nat := 204
def v6_0 : Nat := 170
def v7_0 : Nat := (v4_0 ^^^ v5_0)
def v8_0 : Nat := (v4_0 ^^^ v6_0)
def v9_0 : Nat := (v7_0 &&& v8_0)
def v10_0 : Nat := (v8_0 ^^^ v9_0)
def v11_0 : Nat := (v4_0 ^^^ v10_0)
def v12_0 : Nat := 255
def v13_0 : Nat := (v7_0 &&& v12_0)
theorem j0 : covers 255 [v4_0,v5_0,v11_0] [v9_0] = false := by decide +kernel
theorem j1 : covers 255 [v11_0] [v13_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0,v5_0,v11_0] [v13_0] = true := by decide +kernel
theorem j3 : covers 255 [v4_0,v5_0,v6_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 40
def v18_1 : Nat := 195
theorem j4 : covers 255 [v4_0,v5_0,v11_0,v18_0,v18_1] [v9_0] = true := by decide +kernel
theorem j5 : covers 255 [v11_0,v18_0,v18_1] [v13_0] = true := by decide +kernel
theorem j6 : covers 255 [v4_0,v5_0,v11_0] [v18_0,v18_1] = false := by decide +kernel
def v22_0 : Nat := 40
theorem j7 : covers 255 [v4_0,v5_0,v11_0,v22_0] [v9_0,v13_0] = true := by decide +kernel
theorem j8 : covers 255 [v4_0,v5_0,v11_0,v9_0,v13_0] [v22_0] = true := by decide +kernel
theorem j9 : covers 255 [v4_0,v5_0,v11_0,v22_0] [v18_0,v18_1] = true := by decide +kernel
end S1c603c7d619e0e5955cbd432c8a5d6a4522c39954f066fd7b8cdd3532f271787
namespace S5ce1956f8b8b29cf11c09872fa921c012829a4e815167b58ffa91435175b0d20
def v4_0 : Nat := 0xaaaa
def v5_0 : Nat := 0xcccc
def v6_0 : Nat := 0xf0f0
def v7_0 : Nat := 0xff00
def v8_0 : Nat := (v4_0 &&& v5_0)
def v9_0 : Nat := ((v6_0 &&& v4_0) ^^^ (v7_0 &&& v5_0))
def v10_0 : Nat := (v8_0 ^^^ v9_0)
def v11_0 : Nat := 0xffff
def v12_0 : Nat := (v4_0 ^^^ v11_0)
def v13_0 : Nat := (v5_0 ^^^ v11_0)
def v14_0 : Nat := ((v12_0 &&& v5_0) ^^^ ((v6_0 &&& v12_0) ^^^ (v7_0 &&& v5_0)))
def v15_0 : Nat := ((v4_0 &&& v13_0) ^^^ ((v6_0 &&& v4_0) ^^^ (v7_0 &&& v13_0)))
def v16_0 : Nat := ((v10_0 ^^^ v14_0) ^^^ v6_0)
def v17_0 : Nat := ((v10_0 ^^^ v15_0) ^^^ v7_0)
theorem j0 : covers 0xffff [v16_0] [v8_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v16_0,v17_0] [v10_0] = false := by decide +kernel
theorem j2 : covers 0xffff [v16_0,v17_0] [v8_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v16_0,v17_0,v6_0,v7_0] [v10_0] = true := by decide +kernel
def v22_0 : Nat := 0xe428
def v22_1 : Nat := 0x4c80
theorem j4 : covers 0xffff [v16_0,v22_0,v22_1] [v8_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v16_0,v17_0,v22_0,v22_1] [v10_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v16_0,v17_0] [v22_0,v22_1] = false := by decide +kernel
def v26_0 : Nat := 0x6ca0
theorem j7 : covers 0xffff [v16_0,v17_0,v26_0] [v8_0,v10_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v16_0,v17_0,v8_0,v10_0] [v26_0] = true := by decide +kernel
theorem j9 : covers 0xffff [v16_0,v17_0,v26_0] [v22_0,v22_1] = true := by decide +kernel
end S5ce1956f8b8b29cf11c09872fa921c012829a4e815167b58ffa91435175b0d20
namespace S4f1467c4cec93282c3f84ef381bf23f4871637b5056b23e84e03a92e44bb7f14
def v2_0 : Nat := 240
def v3_0 : Nat := 204
def v4_0 : Nat := 170
def v5_0 : Nat := (v2_0 ^^^ v3_0)
def v6_0 : Nat := (v4_0 ^^^ v5_0)
def v7_0 : Nat := (v4_0 ^^^ v6_0)
theorem j0 : covers 255 [v6_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
theorem j2 : covers 255 [v7_0] [v5_0] = true := by decide +kernel
theorem j3 : covers 255 [v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j4 : covers 255 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v13_0 : Nat := 60
theorem j5 : covers 255 [v6_0,v13_0] [v5_0] = true := by decide +kernel
theorem j6 : covers 255 [v4_0,v13_0] [v5_0] = true := by decide +kernel
theorem j7 : covers 255 [v6_0,v4_0] [v13_0] = true := by decide +kernel
def v17_0 : Nat := 0
theorem j8 : covers 255 [v6_0,v4_0,v17_0] [v5_0] = true := by decide +kernel
theorem j9 : covers 255 [v6_0,v4_0,v5_0] [v17_0] = true := by decide +kernel
theorem j10 : covers 255 [v6_0,v4_0,v17_0] [v13_0] = true := by decide +kernel
end S4f1467c4cec93282c3f84ef381bf23f4871637b5056b23e84e03a92e44bb7f14
namespace Se552098720192021d354e570b930b76e851ea45507d865edcb708f516fa3e1ac
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 14
def v4_1 : Nat := 0
def v4_2 : Nat := 0
def v4_3 : Nat := 14
def v4_4 : Nat := 11
def v4_5 : Nat := 15
def v4_6 : Nat := 0
def v4_7 : Nat := 10
def v4_8 : Nat := 10
def v5_0 : Nat := 13
def v5_1 : Nat := 14
def v5_2 : Nat := 0
def v5_3 : Nat := 0
def v5_4 : Nat := 14
def v5_5 : Nat := 11
def v6_0 : Nat := (v2_0 &&& v3_0)
def v7_0 : Nat := (v2_0 ^^^ v3_0)
def v8_0 : Nat := (v2_0 ^^^ v7_0)
def v9_0 : Nat := (v3_0 ^^^ v7_0)
theorem j0 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8] [v6_0] = false := by decide +kernel
theorem j1 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0] [v6_0] = true := by decide +kernel
theorem j3 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8] [v9_0] = false := by decide +kernel
theorem j4 : covers 15 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v8_0] = true := by decide +kernel
theorem j5 : covers 15 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v9_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0] [v8_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0] [v9_0] = true := by decide +kernel
def v18_0 : Nat := 3
theorem j8 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v18_0] [v6_0] = true := by decide +kernel
theorem j9 : covers 15 [v7_0,v18_0] [v6_0] = true := by decide +kernel
theorem j10 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v18_0] [v9_0] = true := by decide +kernel
theorem j11 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0] [v18_0] = true := by decide +kernel
def v23_0 : Nat := 0
theorem j12 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0,v23_0] [v6_0,v9_0] = true := by decide +kernel
theorem j13 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0,v6_0,v9_0] [v23_0] = true := by decide +kernel
theorem j14 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0,v23_0] [v18_0] = true := by decide +kernel
end Se552098720192021d354e570b930b76e851ea45507d865edcb708f516fa3e1ac
namespace S79e1ad500d0d0699a7be24eb12a53895539d02eb0834211e8dd5b7f352054762
def v4_0 : Nat := 12
def v5_0 : Nat := 3
def v6_0 : Nat := 42
def v8_0 : Nat := (v4_0 ^^^ v5_0)
def v9_0 : Nat := (v8_0 &&& v6_0)
def v10_0 : Nat := (v4_0 ^^^ v9_0)
def v11_0 : Nat := (v5_0 ^^^ v9_0)
def v12_0 : Nat := (v10_0 ^^^ v11_0)
theorem j0 : covers 63 [v8_0] [v12_0] = true := by decide +kernel
theorem j1 : covers 63 [v12_0] [v8_0] = true := by decide +kernel
theorem j2 : covers 63 [v8_0] [v9_0] = false := by decide +kernel
theorem j3 : covers 63 [v8_0,v4_0] [v10_0] = false := by decide +kernel
theorem j4 : covers 63 [v8_0,v6_0,v4_0] [v10_0] = true := by decide +kernel
theorem j5 : covers 63 [v4_0,v10_0] [v9_0] = true := by decide +kernel
def v20_0 : Nat := 10
theorem j6 : covers 63 [v8_0,v20_0] [v9_0] = true := by decide +kernel
theorem j7 : covers 63 [v8_0,v4_0,v20_0] [v10_0] = true := by decide +kernel
theorem j8 : covers 63 [v4_0,v8_0] [v20_0] = false := by decide +kernel
def v24_0 : Nat := 10
theorem j9 : covers 63 [v4_0,v8_0,v24_0] [v10_0,v9_0] = true := by decide +kernel
theorem j10 : covers 63 [v4_0,v8_0,v10_0,v9_0] [v24_0] = true := by decide +kernel
theorem j11 : covers 63 [v4_0,v8_0,v24_0] [v20_0] = true := by decide +kernel
end S79e1ad500d0d0699a7be24eb12a53895539d02eb0834211e8dd5b7f352054762
namespace S857b448b3b28ea89652530d09732d715764da17d690677d9e2372083ff032abe
def v4_0 : Nat := 13
def v5_0 : Nat := 4
def v6_0 : Nat := 8
def v7_0 : Nat := 1
def v8_0 : Nat := 15
def v9_0 : Nat := (v5_0 ^^^ v6_0)
def v10_0 : Nat := (v4_0 &&& (v9_0 ^^^ v8_0))
theorem j0 : covers 15 [v4_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 15 [v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0,v6_0] [v7_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v7_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
theorem j5 : covers 15 [v10_0] [v7_0] = true := by decide +kernel
def v17_0 : Nat := 14
theorem j6 : covers 15 [v4_0,v17_0] [v7_0] = true := by decide +kernel
theorem j7 : covers 15 [v5_0,v6_0,v17_0] [v7_0] = true := by decide +kernel
theorem j8 : covers 15 [v4_0,v6_0,v17_0] [v7_0] = true := by decide +kernel
theorem j9 : covers 15 [v4_0,v5_0,v17_0] [v7_0] = true := by decide +kernel
theorem j10 : covers 15 [v6_0,v5_0,v4_0] [v17_0] = true := by decide +kernel
def v23_0 : Nat := 0
theorem j11 : covers 15 [v6_0,v5_0,v4_0,v23_0] [v7_0] = true := by decide +kernel
theorem j12 : covers 15 [v6_0,v5_0,v4_0,v7_0] [v23_0] = true := by decide +kernel
theorem j13 : covers 15 [v6_0,v5_0,v4_0,v23_0] [v17_0] = true := by decide +kernel
end S857b448b3b28ea89652530d09732d715764da17d690677d9e2372083ff032abe
namespace Sc50123151544451f3bb38344ef1f48b043cf8d33577f8c7e2f28446e5ee10ac3
def v2_0 : Nat := 2
def v3_0 : Nat := 27
def v4_0 : Nat := 23
def v5_0 : Nat := 15
def v6_0 : Nat := 1
theorem j0 : covers 31 [v2_0] [v6_0] = false := by decide +kernel
theorem j1 : covers 31 [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j2 : covers 31 [v2_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j3 : covers 31 [v2_0,v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j4 : covers 31 [v2_0,v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j5 : covers 31 [v2_0,v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
def v13_0 : Nat := 30
theorem j6 : covers 31 [v2_0,v13_0] [v6_0] = true := by decide +kernel
theorem j7 : covers 31 [v3_0,v4_0,v5_0,v13_0] [v6_0] = true := by decide +kernel
theorem j8 : covers 31 [v2_0,v4_0,v5_0,v13_0] [v6_0] = true := by decide +kernel
theorem j9 : covers 31 [v2_0,v3_0,v5_0,v13_0] [v6_0] = true := by decide +kernel
theorem j10 : covers 31 [v2_0,v3_0,v4_0,v13_0] [v6_0] = true := by decide +kernel
theorem j11 : covers 31 [v5_0,v4_0,v3_0,v2_0] [v13_0] = true := by decide +kernel
def v20_0 : Nat := 0
theorem j12 : covers 31 [v5_0,v4_0,v3_0,v2_0,v20_0] [v6_0] = true := by decide +kernel
theorem j13 : covers 31 [v5_0,v4_0,v3_0,v2_0,v6_0] [v20_0] = true := by decide +kernel
theorem j14 : covers 31 [v5_0,v4_0,v3_0,v2_0,v20_0] [v13_0] = true := by decide +kernel
end Sc50123151544451f3bb38344ef1f48b043cf8d33577f8c7e2f28446e5ee10ac3
namespace Se52ccf688076f4d8c2a241eb9c792ad470ed3bdcdfbd602fc4d6d9efcf0bce9a
def v4_0 : Nat := 0
def v5_0 : Nat := 0
def v6_0 : Nat := 12
def v7_0 : Nat := 48
def v8_0 : Nat := 17
def v9_0 : Nat := 59
def v10_0 : Nat := (v6_0 ^^^ v7_0)
def v11_0 : Nat := (v8_0 ^^^ v9_0)
theorem j0 : covers 63 [v4_0,v5_0,v6_0,v7_0] [v11_0] = false := by decide +kernel
theorem j1 : covers 63 [v6_0] [v10_0] = false := by decide +kernel
theorem j2 : covers 63 [v6_0,v7_0] [v10_0] = true := by decide +kernel
theorem j3 : covers 63 [v8_0] [v11_0] = false := by decide +kernel
theorem j4 : covers 63 [v9_0] [v11_0] = false := by decide +kernel
theorem j5 : covers 63 [v8_0,v9_0] [v11_0] = true := by decide +kernel
def v18_0 : Nat := 42
def v18_1 : Nat := 48
theorem j6 : covers 63 [v4_0,v5_0,v6_0,v7_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j7 : covers 63 [v6_0,v18_0,v18_1] [v10_0] = true := by decide +kernel
theorem j8 : covers 63 [v8_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j9 : covers 63 [v9_0,v18_0,v18_1] [v11_0] = true := by decide +kernel
theorem j10 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0] [v18_0,v18_1] = true := by decide +kernel
def v24_0 : Nat := 0
theorem j11 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0,v24_0] [v11_0,v10_0] = true := by decide +kernel
theorem j12 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0,v11_0,v10_0] [v24_0] = true := by decide +kernel
theorem j13 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0,v24_0] [v18_0,v18_1] = true := by decide +kernel
end Se52ccf688076f4d8c2a241eb9c792ad470ed3bdcdfbd602fc4d6d9efcf0bce9a
namespace S671be9ea4408f6d330aafe114c28bb52a8253d9ff3d6caa6e77e61b4d2a9b875
def v2_0 : Nat := 5
def v3_0 : Nat := 12
def v4_0 : Nat := 15
def v5_0 : Nat := (v2_0 &&& v3_0)
theorem j0 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j2 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0,v3_0] [v5_0] = true := by decide +kernel
def v10_0 : Nat := 11
theorem j4 : covers 15 [v4_0,v10_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 15 [v2_0,v10_0] [v5_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0,v10_0] [v5_0] = true := by decide +kernel
theorem j7 : covers 15 [v3_0,v2_0,v4_0] [v10_0] = true := by decide +kernel
def v15_0 : Nat := 0
theorem j8 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v5_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0,v2_0,v4_0,v5_0] [v15_0] = true := by decide +kernel
theorem j10 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v10_0] = true := by decide +kernel
end S671be9ea4408f6d330aafe114c28bb52a8253d9ff3d6caa6e77e61b4d2a9b875
namespace S56b9190cc92921875a06e547630826bfdab3c4db3afd5209d915ecccb5e8be2a
def v2_0 : Nat := 31
def v2_1 : Nat := 0
def v2_2 : Nat := 24
def v2_3 : Nat := 0
def v2_4 : Nat := 0
def v2_5 : Nat := 0
def v2_6 : Nat := 8
def v2_7 : Nat := 16
def v3_0 : Nat := 6
def v3_1 : Nat := 24
def v4_0 : Nat := 0
def v5_0 : Nat := 27
def v5_1 : Nat := 4
def v6_0 : Nat := 21
def v6_1 : Nat := 25
def v6_2 : Nat := 21
def v6_3 : Nat := 5
def v6_4 : Nat := 18
def v6_5 : Nat := 28
def v6_6 : Nat := 4
def v6_7 : Nat := 24
def v6_8 : Nat := 16
def v6_9 : Nat := 16
def v6_10 : Nat := 0
def v6_11 : Nat := 8
def v6_12 : Nat := 24
def v6_13 : Nat := 24
def v6_14 : Nat := 16
theorem j0 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7] [v3_0,v3_1] = false := by decide +kernel
theorem j1 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = false := by decide +kernel
theorem j2 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v5_0,v5_1] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j3 : covers 31 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7] = true := by decide +kernel
def v11_0 : Nat := 2
def v11_1 : Nat := 4
theorem j4 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v11_0,v11_1] [v3_0,v3_1] = true := by decide +kernel
theorem j5 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v11_0,v11_1] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j6 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0] [v11_0,v11_1] = false := by decide +kernel
def v15_0 : Nat := 4
theorem j7 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v15_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v3_0,v3_1] = true := by decide +kernel
theorem j8 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v3_0,v3_1] [v15_0] = true := by decide +kernel
theorem j9 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v15_0] [v11_0,v11_1] = true := by decide +kernel
end S56b9190cc92921875a06e547630826bfdab3c4db3afd5209d915ecccb5e8be2a
namespace Seab04da0877900e4739d8b2300f9053df1da16c0d6466246592b193494c1ed81
def v4_0 : Nat := 0
def v5_0 : Nat := 240
def v5_1 : Nat := 240
def v5_2 : Nat := 0
def v5_3 : Nat := 15
def v5_4 : Nat := 15
def v5_5 : Nat := 15
def v6_0 : Nat := 255
def v6_1 : Nat := 0
def v6_2 : Nat := 204
def v6_3 : Nat := 0
def v6_4 : Nat := 204
def v7_0 : Nat := 170
def v8_0 : Nat := 185
def v8_1 : Nat := 126
def v8_2 : Nat := 143
def v8_3 : Nat := 29
def v8_4 : Nat := 108
def v8_5 : Nat := 8
def v8_6 : Nat := 0
def v8_7 : Nat := 238
def v8_8 : Nat := 130
def v8_9 : Nat := 12
def v8_10 : Nat := 12
def v8_11 : Nat := 0
def v8_12 : Nat := 204
theorem j0 : covers 255 [v4_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = false := by decide +kernel
theorem j1 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j2 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j3 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j4 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
def v14_0 : Nat := 102
def v14_1 : Nat := 240
theorem j5 : covers 255 [v4_0,v14_0,v14_1] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j6 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v14_0,v14_1] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j7 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0,v14_0,v14_1] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j8 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v14_0,v14_1] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j9 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v14_0,v14_1] = true := by decide +kernel
def v20_0 : Nat := 0
theorem j10 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v20_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j11 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v20_0] = true := by decide +kernel
theorem j12 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v20_0] [v14_0,v14_1] = true := by decide +kernel
end Seab04da0877900e4739d8b2300f9053df1da16c0d6466246592b193494c1ed81
namespace S8a4a7524f4c386e62ae16312735c6fd5216faf4d66af799605f166ecab710f64
def v2_0 : Nat := 279
def v3_0 : Nat := 345
def v4_0 : Nat := 146
def v5_0 : Nat := 219
def v6_0 : Nat := 455
def v7_0 : Nat := 448
def v8_0 : Nat := 7
def v9_0 : Nat := 448
def v10_0 : Nat := 73
def v11_0 : Nat := 146
theorem j0 : covers 511 [v2_0] [v4_0] = false := by decide +kernel
theorem j1 : covers 511 [v2_0,v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 511 [v4_0,v5_0] [v8_0] = false := by decide +kernel
theorem j3 : covers 511 [v6_0,v7_0] [v11_0] = false := by decide +kernel
theorem j4 : covers 511 [v6_0,v7_0] [v8_0] = true := by decide +kernel
theorem j5 : covers 511 [v7_0] [v9_0] = true := by decide +kernel
theorem j6 : covers 511 [v4_0,v5_0] [v10_0] = true := by decide +kernel
theorem j7 : covers 511 [v4_0] [v11_0] = true := by decide +kernel
def v20_0 : Nat := 362
def v20_1 : Nat := 261
theorem j8 : covers 511 [v2_0,v20_0,v20_1] [v4_0] = true := by decide +kernel
theorem j9 : covers 511 [v2_0,v3_0,v20_0,v20_1] [v4_0] = true := by decide +kernel
theorem j10 : covers 511 [v4_0,v5_0,v20_0,v20_1] [v8_0] = true := by decide +kernel
theorem j11 : covers 511 [v6_0,v7_0,v20_0,v20_1] [v11_0] = true := by decide +kernel
theorem j12 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0] [v20_0,v20_1] = true := by decide +kernel
def v26_0 : Nat := 0
theorem j13 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0,v26_0] [v8_0,v4_0,v11_0] = true := by decide +kernel
theorem j14 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0,v8_0,v4_0,v11_0] [v26_0] = true := by decide +kernel
theorem j15 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0,v26_0] [v20_0,v20_1] = true := by decide +kernel
end S8a4a7524f4c386e62ae16312735c6fd5216faf4d66af799605f166ecab710f64
namespace Sdfde2d46b162c77a44005bb0e851ab0a197f8889ec332ee3be6513fe6e5747f3
def v2_0 : Nat := 12
def v3_0 : Nat := 3
def v4_0 : Nat := (v2_0 ^^^ v3_0)
def v5_0 : Nat := 5
def v6_0 : Nat := (v2_0 &&& v5_0)
theorem j0 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j2 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v6_0] = false := by decide +kernel
theorem j4 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j5 : covers 15 [v2_0,v5_0] [v6_0] = true := by decide +kernel
def v13_0 : Nat := 6
theorem j6 : covers 15 [v2_0,v13_0] [v5_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0,v13_0] [v6_0] = true := by decide +kernel
theorem j8 : covers 15 [v5_0,v13_0] [v6_0] = true := by decide +kernel
theorem j9 : covers 15 [v2_0,v5_0] [v13_0] = true := by decide +kernel
def v18_0 : Nat := 0
theorem j10 : covers 15 [v2_0,v5_0,v18_0] [v6_0,v5_0] = true := by decide +kernel
theorem j11 : covers 15 [v2_0,v5_0,v6_0,v5_0] [v18_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v5_0,v18_0] [v13_0] = true := by decide +kernel
end Sdfde2d46b162c77a44005bb0e851ab0a197f8889ec332ee3be6513fe6e5747f3
namespace S4ab9da32cd504a0e5af1e7f363ffe96f40c41adaf5f3d0f25ecb3cca16a108ab
def v2_0 : Nat := 7
def v3_0 : Nat := 5
def v4_0 : Nat := 6
def v5_0 : Nat := (v3_0 &&& v4_0)
theorem j0 : covers 7 [v3_0,v4_0] [v5_0] = true := by decide +kernel
theorem j1 : covers 7 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v2_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j4 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
def v11_0 : Nat := 2
def v11_1 : Nat := 4
theorem j5 : covers 7 [v2_0,v11_0,v11_1] [v3_0] = true := by decide +kernel
theorem j6 : covers 7 [v2_0,v11_0,v11_1] [v4_0] = true := by decide +kernel
theorem j7 : covers 7 [v3_0,v11_0,v11_1] [v5_0] = true := by decide +kernel
theorem j8 : covers 7 [v4_0,v11_0,v11_1] [v5_0] = true := by decide +kernel
theorem j9 : covers 7 [v3_0,v2_0,v4_0] [v11_0,v11_1] = true := by decide +kernel
def v17_0 : Nat := 0
theorem j10 : covers 7 [v3_0,v2_0,v4_0,v17_0] [v5_0,v3_0,v4_0] = true := by decide +kernel
theorem j11 : covers 7 [v3_0,v2_0,v4_0,v5_0,v3_0,v4_0] [v17_0] = true := by decide +kernel
theorem j12 : covers 7 [v3_0,v2_0,v4_0,v17_0] [v11_0,v11_1] = true := by decide +kernel
end S4ab9da32cd504a0e5af1e7f363ffe96f40c41adaf5f3d0f25ecb3cca16a108ab
namespace S60ebd46b2567f03dbd6d862ecc35336e0d5f288d58484dabeeb631e424187ed4
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 0
def v5_0 : Nat := (v2_0 &&& v3_0)
theorem j0 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0,v4_0] [v5_0] = false := by decide +kernel
theorem j2 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0,v3_0] [v5_0] = true := by decide +kernel
def v10_0 : Nat := 6
theorem j4 : covers 15 [v2_0,v10_0] [v5_0] = true := by decide +kernel
theorem j5 : covers 15 [v2_0,v4_0,v10_0] [v5_0] = true := by decide +kernel
theorem j6 : covers 15 [v3_0,v10_0] [v5_0] = true := by decide +kernel
theorem j7 : covers 15 [v3_0,v2_0,v4_0] [v10_0] = true := by decide +kernel
def v15_0 : Nat := 0
theorem j8 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v5_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0,v2_0,v4_0,v5_0] [v15_0] = true := by decide +kernel
theorem j10 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v10_0] = true := by decide +kernel
end S60ebd46b2567f03dbd6d862ecc35336e0d5f288d58484dabeeb631e424187ed4
namespace S740a5032c617e54df6ed9da93cd727793a102acebec2c4917d7609940add006b
def v2_0 : Nat := 14
def v3_0 : Nat := 12
def v4_0 : Nat := 11
def v5_0 : Nat := (v2_0 &&& v3_0)
def v6_0 : Nat := (v3_0 &&& v4_0)
theorem j0 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0,v3_0] [v4_0] = false := by decide +kernel
theorem j2 : covers 15 [v3_0,v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v12_0 : Nat := (v2_0 &&& (v2_0 ^^^ v3_0))
theorem j5 : covers 15 [v2_0,v3_0] [v12_0] = true := by decide +kernel
def v14_0 : Nat := (v3_0 &&& (v3_0 ^^^ v6_0))
theorem j6 : covers 15 [v2_0,v3_0] [v14_0] = false := by decide +kernel
theorem j7 : covers 15 [v2_0,v3_0,v4_0] [v14_0] = true := by decide +kernel
def v17_0 : Nat := 5
def v17_1 : Nat := 8
theorem j8 : covers 15 [v2_0,v17_0,v17_1] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v2_0,v3_0,v17_0,v17_1] [v4_0] = true := by decide +kernel
theorem j10 : covers 15 [v3_0,v4_0,v17_0,v17_1] [v2_0] = true := by decide +kernel
theorem j11 : covers 15 [v2_0,v3_0,v17_0,v17_1] [v14_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v3_0,v4_0] [v17_0,v17_1] = true := by decide +kernel
def v23_0 : Nat := 0
theorem j13 : covers 15 [v2_0,v3_0,v4_0,v23_0] [v2_0,v14_0,v3_0,v4_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v3_0,v4_0,v2_0,v14_0,v3_0,v4_0] [v23_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v3_0,v4_0,v23_0] [v17_0,v17_1] = true := by decide +kernel
end S740a5032c617e54df6ed9da93cd727793a102acebec2c4917d7609940add006b
namespace Se5832e08b17cf091c6b223c0c6d3de4d81313bf6873d517c066d209d9f138fb3
def v2_0 : Nat := 3
def v2_1 : Nat := 12
def v3_0 : Nat := 3
def v3_1 : Nat := 20
def v4_0 : Nat := 3
def v4_1 : Nat := 0
def v4_2 : Nat := 4
def v5_0 : Nat := 1
def v5_1 : Nat := 4
def v6_0 : Nat := 42
def v6_1 : Nat := 12
def v6_2 : Nat := 48
theorem j0 : covers 63 [v2_0,v2_1,v3_0,v3_1] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j1 : covers 63 [v2_0,v2_1,v3_0,v3_1] [v5_0,v5_1] = false := by decide +kernel
theorem j2 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2] [v6_0,v6_1,v6_2] = false := by decide +kernel
theorem j3 : covers 63 [v5_0,v5_1] [v6_0,v6_1,v6_2] = false := by decide +kernel
theorem j4 : covers 63 [v2_0,v2_1,v3_0,v3_1,v5_0,v5_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
def v12_0 : Nat := 41
def v12_1 : Nat := 48
theorem j5 : covers 63 [v2_0,v2_1,v3_0,v3_1,v12_0,v12_1] [v5_0,v5_1] = true := by decide +kernel
theorem j6 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2,v12_0,v12_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j7 : covers 63 [v5_0,v5_1,v12_0,v12_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j8 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2] [v12_0,v12_1] = true := by decide +kernel
def v17_0 : Nat := 0
theorem j9 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2,v17_0] [v5_0,v5_1,v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j10 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2,v5_0,v5_1,v6_0,v6_1,v6_2] [v17_0] = true := by decide +kernel
theorem j11 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2,v17_0] [v12_0,v12_1] = true := by decide +kernel
end Se5832e08b17cf091c6b223c0c6d3de4d81313bf6873d517c066d209d9f138fb3
