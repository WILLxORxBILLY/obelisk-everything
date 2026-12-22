import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sf81b964314387e7ec202d7b25f62d1be74473244cddcc3917ac799ed259e26da
def v3_0 : Nat := 5
def v4_0 : Nat := 6
def v5_0 : Nat := 3
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 7 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 7 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 7 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end Sf81b964314387e7ec202d7b25f62d1be74473244cddcc3917ac799ed259e26da
namespace Sfe0ffbf37b6083f1065513de14d2e1f924761b9d5b8169c5645a3d4512977a5d
def v3_0 : Nat := 15
def v4_0 : Nat := 7
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 15 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sfe0ffbf37b6083f1065513de14d2e1f924761b9d5b8169c5645a3d4512977a5d
namespace Sff578c5278f9328991461cc0ce761847867a35e70f2e0d4ddf7d696578c7fed6
def v3_0 : Nat := 12
def v4_0 : Nat := 6
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end Sff578c5278f9328991461cc0ce761847867a35e70f2e0d4ddf7d696578c7fed6
namespace Sff591193497e1d3e8e0a021790faf0d78f0e177ec55b24fe23a60ff7f1718e72
def v3_0 : Nat := 42
def v4_0 : Nat := 22
def v5_0 : Nat := 25
def v6_0 : Nat := 37
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 63
theorem j0 : covers 63 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 63 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 63 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 63 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 63 [v4_0,v6_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 63 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 63 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 63 [v7_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 63 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 63 [v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 63 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 63 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 63 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j15 : covers 63 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 63 [v7_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 63 [v3_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 63 [v4_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 63 [v6_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 63 [v3_0,v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 63 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 63 [v4_0,v6_0] [v5_0] = false := by decide +kernel
theorem j23 : covers 63 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 63 [v7_0] [v6_0] = false := by decide +kernel
theorem j25 : covers 63 [v3_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 63 [v4_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 63 [v5_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 63 [v3_0,v4_0] [v6_0] = false := by decide +kernel
theorem j29 : covers 63 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 63 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j31 : covers 63 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sff591193497e1d3e8e0a021790faf0d78f0e177ec55b24fe23a60ff7f1718e72
namespace Sf24a5728fff80648298bd612a7b819ba114451aee3e007f056f375537adfd325
def v6_0 : Nat := 448
def v7_0 : Nat := 146
def v7_1 : Nat := 292
def v8_0 : Nat := 292
def v9_0 : Nat := 169
def v9_1 : Nat := 338
def v10_0 : Nat := 507
def v11_0 : Nat := 338
def v12_0 : Nat := 56
def v12_1 : Nat := 448
theorem j0 : covers 511 [v6_0,v7_0,v7_1] [v11_0] = true := by decide +kernel
theorem j1 : covers 511 [v6_0,v7_0,v7_1] [v10_0] = false := by decide +kernel
theorem j2 : covers 511 [v6_0,v7_0,v7_1] [v9_0,v9_1] = false := by decide +kernel
theorem j3 : covers 511 [v12_0,v12_1,v7_0,v7_1] [v9_0,v9_1] = true := by decide +kernel
theorem j4 : covers 511 [v12_0,v12_1,v8_0] [v9_0,v9_1] = false := by decide +kernel
theorem j5 : covers 511 [v9_0,v9_1] [v10_0,v11_0] = true := by decide +kernel
theorem j6 : covers 511 [v11_0] [v9_0,v9_1] = false := by decide +kernel
end Sf24a5728fff80648298bd612a7b819ba114451aee3e007f056f375537adfd325
namespace S9dfa1d5b47d4c18cdc4d1df040a992e12db2079737192953244d7dca4d1e85f6
def v6_0 : Nat := 0x6ac3a9
def v6_1 : Nat := 0xc6a59c
def v7_0 : Nat := 0xbddeee
def v8_0 : Nat := 0x77b7bd
def v9_0 : Nat := 0xffffff
def v10_0 : Nat := 0xffffff
def v11_0 : Nat := 0xca6953
def v12_0 : Nat := (v10_0 ^^^ (v9_0 ^^^ (v8_0 ^^^ v7_0)))
def v13_0 : Nat := (v12_0 ^^^ v11_0)
def v14_0 : Nat := (v11_0 ^^^ v11_0)
theorem j0 : (force 0xffffff [v14_0] 0 v13_0 == 1) = true := by decide +kernel
theorem j1 : covers 0xffffff [v6_0,v6_1] [v11_0] = false := by decide +kernel
theorem j2 : covers 0xffffff [v6_0,v6_1,v8_0] [v11_0] = false := by decide +kernel
theorem j3 : covers 0xffffff [v6_0,v6_1,v7_0] [v11_0] = false := by decide +kernel
theorem j4 : covers 0xffffff [v6_0,v6_1,v12_0] [v11_0] = true := by decide +kernel
theorem j5 : covers 0xffffff [v8_0,v7_0] [v11_0] = true := by decide +kernel
theorem j6 : (force 0xffffff [v6_0,v6_1] 1 v11_0 == 3) = true := by decide +kernel
end S9dfa1d5b47d4c18cdc4d1df040a992e12db2079737192953244d7dca4d1e85f6
namespace S009ba2d542e3dd363e447175327988e806d1bcb5c2577bcb01a2af38d137d82b
def v5_0 : Nat := 28
def v5_1 : Nat := 32
def v6_0 : Nat := 40
def v7_0 : Nat := 8
def v8_0 : Nat := 0
theorem j0 : covers 63 [v5_0,v5_1] [v8_0] = true := by decide +kernel
theorem j1 : covers 63 [v5_0,v5_1] [v6_0] = false := by decide +kernel
theorem j2 : covers 63 [v5_0,v5_1,v7_0] [v6_0] = true := by decide +kernel
theorem j3 : (force 63 [v5_0,v5_1] 0 v6_0 == 1) = true := by decide +kernel
theorem j4 : (force 63 [v5_0,v5_1] 1 v6_0 == 3) = true := by decide +kernel
theorem j5 : (force 63 [v5_0,v5_1] 2 v6_0 == 2) = true := by decide +kernel
theorem j6 : (force 63 [v5_0,v5_1] 3 v6_0 == 0) = true := by decide +kernel
theorem j7 : (force 63 [v5_0,v5_1] 3 v6_0 == 1) = false := by decide +kernel
theorem j8 : (force 63 [v5_0,v5_1] 3 v6_0 == 2) = false := by decide +kernel
end S009ba2d542e3dd363e447175327988e806d1bcb5c2577bcb01a2af38d137d82b
namespace S54623d69cb2a073b6182a38de7ee22486c3af742133530694d03ce1f706dca52
def v7_0 : Nat := 2
def v8_0 : Nat := 5
def v9_0 : Nat := 2
def v10_0 : Nat := (v7_0 ^^^ v7_0)
def v11_0 : Nat := (v7_0 ^^^ v9_0)
def v12_0 : Nat := (v7_0 ^^^ v8_0)
def v13_0 : Nat := (v12_0 ^^^ v8_0)
def v14_0 : Nat := (v7_0 ^^^ v13_0)
def v15_0 : Nat := 2
def v15_1 : Nat := 4
theorem j0 : (force 7 [v10_0] 0 v11_0 == 1) = true := by decide +kernel
theorem j1 : (force 7 [v10_0] 0 v14_0 == 1) = true := by decide +kernel
theorem j2 : (force 7 [v10_0] 0 v12_0 == 2) = true := by decide +kernel
theorem j3 : covers 7 [v12_0] [v13_0] = false := by decide +kernel
theorem j4 : covers 7 [v12_0,v8_0] [v13_0] = true := by decide +kernel
theorem j5 : covers 7 [v7_0,v8_0,v9_0] [v15_0,v15_1] = false := by decide +kernel
theorem j6 : covers 7 [v7_0,v8_0,v9_0] [v12_0] = true := by decide +kernel
end S54623d69cb2a073b6182a38de7ee22486c3af742133530694d03ce1f706dca52
namespace S08f093480fc4c518b5b4e66afa20074cd71d06fbce7c5581dbb751c682e033b3
def v13_0 : Nat := 3
def v14_0 : Nat := 2
def v15_0 : Nat := 3
def v16_0 : Nat := 1
def v17_0 : Nat := 2
theorem j0 : (force 3 [v13_0] 1 v17_0 == 3) = true := by decide +kernel
theorem j1 : covers 3 [v13_0] [v14_0] = false := by decide +kernel
theorem j2 : covers 3 [v15_0,v16_0] [v14_0] = true := by decide +kernel
def v24_0 : Nat := 0
def v25_0 : Nat := 3
theorem j3 : covers 3 [v24_0,v25_0] [v17_0] = false := by decide +kernel
end S08f093480fc4c518b5b4e66afa20074cd71d06fbce7c5581dbb751c682e033b3
namespace S38125c43ffc00751331005949a629f8581fa978370e7d4e79bbce12aada8d25f
def v5_0 : Nat := 240
def v6_0 : Nat := 204
def v7_0 : Nat := 170
def v8_0 : Nat := (v5_0 ^^^ v7_0)
def v9_0 : Nat := (v5_0 ^^^ v6_0)
def v10_0 : Nat := 255
def v11_0 : Nat := (v10_0 &&& (v5_0 ^^^ v8_0))
theorem j0 : covers 255 [v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j1 : covers 255 [v5_0,v8_0] [v7_0] = true := by decide +kernel
theorem j2 : covers 255 [v9_0] [v11_0] = false := by decide +kernel
theorem j3 : (force 255 [v7_0] 0 v11_0 == 1) = true := by decide +kernel
theorem j4 : (force 255 [v7_0] 1 v11_0 == 2) = true := by decide +kernel
theorem j5 : (force 255 [v9_0] 0 v7_0 == 3) = true := by decide +kernel
theorem j6 : (force 255 [v9_0] 1 v7_0 == 3) = true := by decide +kernel
end S38125c43ffc00751331005949a629f8581fa978370e7d4e79bbce12aada8d25f
