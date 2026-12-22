import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sb5ae68675d440a9210f0cee630b00ee2c94f1ba43764ab70a88f25a46d327ec6
def v3_0 : Nat := 3
def v4_0 : Nat := 5
def v5_0 : Nat := 9
def v6_0 : Nat := 6
def v7_0 : Nat := 10
def v8_0 : Nat := 12
def v9_0 : Nat := (v3_0 ^^^ v3_0)
def v10_0 : Nat := 15
theorem j0 : covers 15 [v9_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v8_0] [v3_0] = true := by decide +kernel
def v17_0 : Nat := (v10_0 ^^^ v8_0)
theorem j6 : (force 15 [v9_0] 0 (v17_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j7 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v20_0 : Nat := (v10_0 ^^^ (v4_0 ^^^ v5_0))
theorem j8 : (force 15 [v9_0] 0 (v20_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j9 : covers 15 [v4_0,v6_0] [v3_0] = true := by decide +kernel
def v23_0 : Nat := (v4_0 ^^^ v6_0)
theorem j10 : (force 15 [v9_0] 0 (v23_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j11 : covers 15 [v4_0,v7_0] [v3_0] = false := by decide +kernel
theorem j12 : covers 15 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j13 : covers 15 [v5_0,v7_0] [v3_0] = true := by decide +kernel
def v28_0 : Nat := (v5_0 ^^^ v7_0)
theorem j14 : (force 15 [v9_0] 0 (v28_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j15 : covers 15 [v6_0,v7_0] [v3_0] = true := by decide +kernel
def v31_0 : Nat := (v10_0 ^^^ (v6_0 ^^^ v7_0))
theorem j16 : (force 15 [v9_0] 0 (v31_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j17 : covers 15 [v4_0,v5_0,v6_0,v7_0,v8_0] [v3_0] = true := by decide +kernel
theorem j18 : covers 15 [v9_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j22 : covers 15 [v7_0] [v4_0] = true := by decide +kernel
def v39_0 : Nat := (v10_0 ^^^ v7_0)
theorem j23 : (force 15 [v9_0] 0 (v39_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v8_0] [v4_0] = false := by decide +kernel
theorem j25 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v43_0 : Nat := (v10_0 ^^^ (v3_0 ^^^ v5_0))
theorem j26 : (force 15 [v9_0] 0 (v43_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j27 : covers 15 [v3_0,v6_0] [v4_0] = true := by decide +kernel
def v46_0 : Nat := (v3_0 ^^^ v6_0)
theorem j28 : (force 15 [v9_0] 0 (v46_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j29 : covers 15 [v3_0,v8_0] [v4_0] = false := by decide +kernel
theorem j30 : covers 15 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j31 : covers 15 [v5_0,v8_0] [v4_0] = true := by decide +kernel
def v51_0 : Nat := (v5_0 ^^^ v8_0)
theorem j32 : (force 15 [v9_0] 0 (v51_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j33 : covers 15 [v6_0,v8_0] [v4_0] = true := by decide +kernel
def v54_0 : Nat := (v10_0 ^^^ (v6_0 ^^^ v8_0))
theorem j34 : (force 15 [v9_0] 0 (v54_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v3_0,v5_0,v6_0,v7_0,v8_0] [v4_0] = true := by decide +kernel
theorem j36 : covers 15 [v9_0] [v5_0] = false := by decide +kernel
theorem j37 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j38 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j39 : covers 15 [v6_0] [v5_0] = true := by decide +kernel
def v61_0 : Nat := (v10_0 ^^^ v6_0)
theorem j40 : (force 15 [v9_0] 0 (v61_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j41 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j42 : covers 15 [v8_0] [v5_0] = false := by decide +kernel
theorem j43 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v66_0 : Nat := (v10_0 ^^^ (v3_0 ^^^ v4_0))
theorem j44 : (force 15 [v9_0] 0 (v66_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j45 : covers 15 [v3_0,v7_0] [v5_0] = true := by decide +kernel
def v69_0 : Nat := (v3_0 ^^^ v7_0)
theorem j46 : (force 15 [v9_0] 0 (v69_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j47 : covers 15 [v3_0,v8_0] [v5_0] = false := by decide +kernel
theorem j48 : covers 15 [v4_0,v7_0] [v5_0] = false := by decide +kernel
theorem j49 : covers 15 [v4_0,v8_0] [v5_0] = true := by decide +kernel
def v74_0 : Nat := (v4_0 ^^^ v8_0)
theorem j50 : (force 15 [v9_0] 0 (v74_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j51 : covers 15 [v7_0,v8_0] [v5_0] = true := by decide +kernel
def v77_0 : Nat := (v10_0 ^^^ (v7_0 ^^^ v8_0))
theorem j52 : (force 15 [v9_0] 0 (v77_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j53 : covers 15 [v3_0,v4_0,v6_0,v7_0,v8_0] [v5_0] = true := by decide +kernel
theorem j54 : covers 15 [v9_0] [v6_0] = false := by decide +kernel
theorem j55 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j56 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j57 : covers 15 [v5_0] [v6_0] = true := by decide +kernel
def v84_0 : Nat := (v10_0 ^^^ v5_0)
theorem j58 : (force 15 [v9_0] 0 (v84_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j59 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j60 : covers 15 [v8_0] [v6_0] = false := by decide +kernel
theorem j61 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v89_0 : Nat := (v3_0 ^^^ v4_0)
theorem j62 : (force 15 [v9_0] 0 (v89_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j63 : covers 15 [v3_0,v7_0] [v6_0] = true := by decide +kernel
def v92_0 : Nat := (v10_0 ^^^ (v3_0 ^^^ v7_0))
theorem j64 : (force 15 [v9_0] 0 (v92_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j65 : covers 15 [v3_0,v8_0] [v6_0] = false := by decide +kernel
theorem j66 : covers 15 [v4_0,v7_0] [v6_0] = false := by decide +kernel
theorem j67 : covers 15 [v4_0,v8_0] [v6_0] = true := by decide +kernel
def v97_0 : Nat := (v10_0 ^^^ (v4_0 ^^^ v8_0))
theorem j68 : (force 15 [v9_0] 0 (v97_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j69 : covers 15 [v7_0,v8_0] [v6_0] = true := by decide +kernel
def v100_0 : Nat := (v7_0 ^^^ v8_0)
theorem j70 : (force 15 [v9_0] 0 (v100_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j71 : covers 15 [v3_0,v4_0,v5_0,v7_0,v8_0] [v6_0] = true := by decide +kernel
theorem j72 : covers 15 [v9_0] [v7_0] = false := by decide +kernel
theorem j73 : covers 15 [v3_0] [v7_0] = false := by decide +kernel
theorem j74 : covers 15 [v4_0] [v7_0] = true := by decide +kernel
def v106_0 : Nat := (v10_0 ^^^ v4_0)
theorem j75 : (force 15 [v9_0] 0 (v106_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j76 : covers 15 [v5_0] [v7_0] = false := by decide +kernel
theorem j77 : covers 15 [v6_0] [v7_0] = false := by decide +kernel
theorem j78 : covers 15 [v8_0] [v7_0] = false := by decide +kernel
theorem j79 : covers 15 [v3_0,v5_0] [v7_0] = true := by decide +kernel
def v112_0 : Nat := (v3_0 ^^^ v5_0)
theorem j80 : (force 15 [v9_0] 0 (v112_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j81 : covers 15 [v3_0,v6_0] [v7_0] = true := by decide +kernel
def v115_0 : Nat := (v10_0 ^^^ (v3_0 ^^^ v6_0))
theorem j82 : (force 15 [v9_0] 0 (v115_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j83 : covers 15 [v3_0,v8_0] [v7_0] = false := by decide +kernel
theorem j84 : covers 15 [v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j85 : covers 15 [v5_0,v8_0] [v7_0] = true := by decide +kernel
def v120_0 : Nat := (v10_0 ^^^ (v5_0 ^^^ v8_0))
theorem j86 : (force 15 [v9_0] 0 (v120_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j87 : covers 15 [v6_0,v8_0] [v7_0] = true := by decide +kernel
def v123_0 : Nat := (v6_0 ^^^ v8_0)
theorem j88 : (force 15 [v9_0] 0 (v123_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j89 : covers 15 [v3_0,v4_0,v5_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j90 : covers 15 [v9_0] [v8_0] = false := by decide +kernel
theorem j91 : covers 15 [v3_0] [v8_0] = true := by decide +kernel
def v128_0 : Nat := (v10_0 ^^^ v3_0)
theorem j92 : (force 15 [v9_0] 0 (v128_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j93 : covers 15 [v4_0] [v8_0] = false := by decide +kernel
theorem j94 : covers 15 [v5_0] [v8_0] = false := by decide +kernel
theorem j95 : covers 15 [v6_0] [v8_0] = false := by decide +kernel
theorem j96 : covers 15 [v7_0] [v8_0] = false := by decide +kernel
theorem j97 : covers 15 [v4_0,v5_0] [v8_0] = true := by decide +kernel
def v135_0 : Nat := (v4_0 ^^^ v5_0)
theorem j98 : (force 15 [v9_0] 0 (v135_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j99 : covers 15 [v4_0,v6_0] [v8_0] = true := by decide +kernel
def v138_0 : Nat := (v10_0 ^^^ (v4_0 ^^^ v6_0))
theorem j100 : (force 15 [v9_0] 0 (v138_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j101 : covers 15 [v4_0,v7_0] [v8_0] = false := by decide +kernel
theorem j102 : covers 15 [v5_0,v6_0] [v8_0] = false := by decide +kernel
theorem j103 : covers 15 [v5_0,v7_0] [v8_0] = true := by decide +kernel
def v143_0 : Nat := (v10_0 ^^^ (v5_0 ^^^ v7_0))
theorem j104 : (force 15 [v9_0] 0 (v143_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j105 : covers 15 [v6_0,v7_0] [v8_0] = true := by decide +kernel
def v146_0 : Nat := (v6_0 ^^^ v7_0)
theorem j106 : (force 15 [v9_0] 0 (v146_0 ^^^ v8_0) == 1) = true := by decide +kernel
theorem j107 : covers 15 [v3_0,v4_0,v5_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
end Sb5ae68675d440a9210f0cee630b00ee2c94f1ba43764ab70a88f25a46d327ec6
namespace Sba5f5f4c5e4c42e4f61f68e1f44ba70211dd6d01a68358af3bdbb52ee1063d35
def v3_0 : Nat := 42
def v4_0 : Nat := 0
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 127
theorem j0 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v5_0
theorem j3 : (force 127 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 127 [v3_0] [v4_0] = true := by decide +kernel
end Sba5f5f4c5e4c42e4f61f68e1f44ba70211dd6d01a68358af3bdbb52ee1063d35
namespace Sbab5c3b8e236d285e07152f17924aa2b06ebef8d4094a062c95b89addc14401d
def v3_0 : Nat := 10
def v4_0 : Nat := 5
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := (v6_0 ^^^ v4_0)
theorem j2 : (force 15 [v5_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ v3_0)
theorem j5 : (force 15 [v5_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
end Sbab5c3b8e236d285e07152f17924aa2b06ebef8d4094a062c95b89addc14401d
namespace Sbe62edc4cc58fe26ecdf9d076e981c67a647ad330606aea8613dd65a92f6a670
def v3_0 : Nat := 28
def v4_0 : Nat := 26
def v5_0 : Nat := 22
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 31
theorem j0 : covers 31 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 31 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 31 [v6_0] [v4_0] = false := by decide +kernel
theorem j5 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 31 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 31 [v6_0] [v5_0] = false := by decide +kernel
theorem j9 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 31 [v4_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 31 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end Sbe62edc4cc58fe26ecdf9d076e981c67a647ad330606aea8613dd65a92f6a670
namespace Sbfe5fb26b34919567efb47f18dd40ed292cc463acb2cd077737788c35aad6e1b
def v3_0 : Nat := 0
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v6_0
theorem j1 : (force 15 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 15 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end Sbfe5fb26b34919567efb47f18dd40ed292cc463acb2cd077737788c35aad6e1b
namespace Sc34b3a431c357e159d493b06ccf16e7463003dd550062f4c244145d7d1d82b9d
def v3_0 : Nat := 5
def v4_0 : Nat := 6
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
def v20_0 : Nat := ((v7_0 ^^^ v3_0) ^^^ (v4_0 ^^^ (v3_0 &&& v4_0)))
theorem j12 : (force 15 [v6_0] 0 (v20_0 ^^^ v5_0) == 1) = true := by decide +kernel
end Sc34b3a431c357e159d493b06ccf16e7463003dd550062f4c244145d7d1d82b9d
namespace Sc52caf9425fa3482543a7fee0f95648c7479aca9cc22e63808f0b99d33e725ad
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 8
def v6_0 : Nat := 12
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = true := by decide +kernel
def v13_0 : Nat := v6_0
theorem j4 : (force 15 [v7_0] 0 (v13_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v27_0 : Nat := (v3_0 &&& v4_0)
theorem j17 : (force 15 [v7_0] 0 (v27_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v31_0 : Nat := (v4_0 &&& v6_0)
theorem j20 : (force 15 [v7_0] 0 (v31_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j21 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 15 [v3_0] [v6_0] = true := by decide +kernel
def v36_0 : Nat := v3_0
theorem j24 : (force 15 [v7_0] 0 (v36_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j25 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j27 : covers 15 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j28 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sc52caf9425fa3482543a7fee0f95648c7479aca9cc22e63808f0b99d33e725ad
namespace Sc5dd12675f98340b174e96e41328f8aab5afede42a09de5e276d08ea13a2776a
def v3_0 : Nat := 53
def v4_0 : Nat := 55
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 63
theorem j0 : covers 63 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 63 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
end Sc5dd12675f98340b174e96e41328f8aab5afede42a09de5e276d08ea13a2776a
namespace Sc6468fcee36c846ca047f8e1a605b476c73a335097dfffcff06017e75d6c114a
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 14
def v6_0 : Nat := 6
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v4_0,v6_0] [v3_0] = true := by decide +kernel
def v15_0 : Nat := (v4_0 ^^^ v6_0)
theorem j6 : (force 15 [v7_0] 0 (v15_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j7 : covers 15 [v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j8 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j12 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j14 : covers 15 [v3_0,v6_0] [v4_0] = true := by decide +kernel
def v25_0 : Nat := (v3_0 ^^^ v6_0)
theorem j15 : (force 15 [v7_0] 0 (v25_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j16 : covers 15 [v5_0,v6_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j21 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j22 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v34_0 : Nat := (v3_0 ^^^ (v4_0 ^^^ (v3_0 &&& v4_0)))
theorem j23 : (force 15 [v7_0] 0 (v34_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v6_0] [v5_0] = true := by decide +kernel
def v37_0 : Nat := (v3_0 ^^^ (v6_0 ^^^ (v3_0 &&& v6_0)))
theorem j25 : (force 15 [v7_0] 0 (v37_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j26 : covers 15 [v4_0,v6_0] [v5_0] = true := by decide +kernel
def v40_0 : Nat := (v4_0 ^^^ (v6_0 ^^^ (v4_0 &&& v6_0)))
theorem j27 : (force 15 [v7_0] 0 (v40_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j28 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j29 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j30 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j31 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j32 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j33 : covers 15 [v3_0,v4_0] [v6_0] = true := by decide +kernel
def v48_0 : Nat := (v3_0 ^^^ v4_0)
theorem j34 : (force 15 [v7_0] 0 (v48_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v3_0,v5_0] [v6_0] = false := by decide +kernel
theorem j36 : covers 15 [v4_0,v5_0] [v6_0] = false := by decide +kernel
theorem j37 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sc6468fcee36c846ca047f8e1a605b476c73a335097dfffcff06017e75d6c114a
namespace Sc70d5167d6e1427006c31c377b85e71ff07a9ca365a3b8739c86fc93e1788c0f
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 0
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 255
theorem j0 : covers 255 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v6_0
theorem j1 : (force 255 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 255 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 255 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v6_0] [v4_0] = true := by decide +kernel
def v15_0 : Nat := v6_0
theorem j6 : (force 255 [v6_0] 0 (v15_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j7 : covers 255 [v3_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 255 [v5_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 255 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 255 [v6_0] [v5_0] = true := by decide +kernel
def v21_0 : Nat := v6_0
theorem j11 : (force 255 [v6_0] 0 (v21_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j12 : covers 255 [v3_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 255 [v4_0] [v5_0] = true := by decide +kernel
theorem j14 : covers 255 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end Sc70d5167d6e1427006c31c377b85e71ff07a9ca365a3b8739c86fc93e1788c0f
