import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S75b27b13e83217fadb6b4cb33de2e9a0cdcdb0d0ca5105f98f9452d63c26fd4f
def v3_0 : Nat := 23
def v4_0 : Nat := 29
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S75b27b13e83217fadb6b4cb33de2e9a0cdcdb0d0ca5105f98f9452d63c26fd4f
namespace S77f055dc565f846412c59fead51533859270bd2ef7507a30c2d7c35ac7ec6ea6
def v3_0 : Nat := 3
def v4_0 : Nat := 1
def v5_0 : Nat := 3
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 3
theorem j0 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v7_0
theorem j1 : (force 3 [v6_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 3 [v4_0,v5_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 3 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 3 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 3 [v3_0,v5_0] [v4_0] = false := by decide +kernel
theorem j9 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
def v19_0 : Nat := v7_0
theorem j10 : (force 3 [v6_0] 0 (v19_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j11 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
theorem j12 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 3 [v3_0,v4_0] [v5_0] = true := by decide +kernel
end S77f055dc565f846412c59fead51533859270bd2ef7507a30c2d7c35ac7ec6ea6
namespace S797295cb510e85e4b5d43e4f9698a8a179717f207bf9a64b9f98b4908013e194
def v3_0 : Nat := 2
def v4_0 : Nat := 5
def v5_0 : Nat := 10
def v6_0 : Nat := 4
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 15
theorem j0 : covers 15 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v7_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
def v17_0 : Nat := (v8_0 ^^^ v5_0)
theorem j8 : (force 15 [v7_0] 0 (v17_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j10 : covers 15 [v3_0,v6_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 15 [v7_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
def v25_0 : Nat := (v8_0 ^^^ v4_0)
theorem j15 : (force 15 [v7_0] 0 (v25_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j16 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 15 [v3_0,v6_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 15 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 15 [v7_0] [v6_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0] [v6_0] = false := by decide +kernel
theorem j21 : covers 15 [v4_0] [v6_0] = false := by decide +kernel
theorem j22 : covers 15 [v5_0] [v6_0] = false := by decide +kernel
theorem j23 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = false := by decide +kernel
end S797295cb510e85e4b5d43e4f9698a8a179717f207bf9a64b9f98b4908013e194
namespace S7b8c547547c9444440e5c7d7da541098afb77e60255230c889d6c03940f4e6b4
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 6
def v6_0 : Nat := 0
def v7_0 : Nat := 0
def v8_0 : Nat := (v3_0 ^^^ v3_0)
def v9_0 : Nat := 7
theorem j0 : covers 7 [v8_0] [v3_0] = true := by decide +kernel
def v11_0 : Nat := v8_0
theorem j1 : (force 7 [v8_0] 0 (v11_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 7 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 7 [v5_0] [v3_0] = true := by decide +kernel
theorem j4 : covers 7 [v6_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 7 [v7_0] [v3_0] = true := by decide +kernel
theorem j6 : covers 7 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 7 [v8_0] [v4_0] = true := by decide +kernel
def v19_0 : Nat := v8_0
theorem j8 : (force 7 [v8_0] 0 (v19_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 7 [v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 7 [v7_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 7 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 7 [v8_0] [v5_0] = false := by decide +kernel
theorem j15 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j16 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j18 : covers 7 [v7_0] [v5_0] = false := by decide +kernel
theorem j19 : covers 7 [v3_0,v4_0,v6_0,v7_0] [v5_0] = false := by decide +kernel
theorem j20 : covers 7 [v8_0] [v6_0] = true := by decide +kernel
def v33_0 : Nat := v8_0
theorem j21 : (force 7 [v8_0] 0 (v33_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j22 : covers 7 [v3_0] [v6_0] = true := by decide +kernel
theorem j23 : covers 7 [v4_0] [v6_0] = true := by decide +kernel
theorem j24 : covers 7 [v5_0] [v6_0] = true := by decide +kernel
theorem j25 : covers 7 [v7_0] [v6_0] = true := by decide +kernel
theorem j26 : covers 7 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 7 [v8_0] [v7_0] = true := by decide +kernel
def v41_0 : Nat := v8_0
theorem j28 : (force 7 [v8_0] 0 (v41_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j29 : covers 7 [v3_0] [v7_0] = true := by decide +kernel
theorem j30 : covers 7 [v4_0] [v7_0] = true := by decide +kernel
theorem j31 : covers 7 [v5_0] [v7_0] = true := by decide +kernel
theorem j32 : covers 7 [v6_0] [v7_0] = true := by decide +kernel
theorem j33 : covers 7 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end S7b8c547547c9444440e5c7d7da541098afb77e60255230c889d6c03940f4e6b4
namespace S7cf8995fa236f6c197fa7c6262305558867713e2066bf06e3773e88c57081dd5
def v3_0 : Nat := 0
def v4_0 : Nat := 12
def v5_0 : Nat := 6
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
end S7cf8995fa236f6c197fa7c6262305558867713e2066bf06e3773e88c57081dd5
namespace S7cfe95644de1042c31bdebbc0e36c441a0415b406f0cd3c60d21d1ef51a45bf0
def v3_0 : Nat := 31
def v4_0 : Nat := 16
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 31
theorem j0 : covers 31 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v6_0
theorem j1 : (force 31 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
end S7cfe95644de1042c31bdebbc0e36c441a0415b406f0cd3c60d21d1ef51a45bf0
namespace S7d26d38dcbf83769e0c8f4c9d3e98f346dddc5bd811a0c53ee20a1055bf4b936
def v3_0 : Nat := 86
def v4_0 : Nat := 89
def v5_0 : Nat := 105
def v6_0 : Nat := 102
def v7_0 : Nat := 99
def v8_0 : Nat := 92
def v9_0 : Nat := 63
def v10_0 : Nat := (v3_0 ^^^ v3_0)
def v11_0 : Nat := 127
theorem j0 : covers 127 [v10_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 127 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 127 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 127 [v7_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 127 [v8_0] [v3_0] = false := by decide +kernel
theorem j6 : covers 127 [v9_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 127 [v5_0,v9_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 127 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 127 [v4_0,v5_0,v7_0] [v3_0] = false := by decide +kernel
theorem j10 : covers 127 [v4_0,v5_0,v8_0] [v3_0] = false := by decide +kernel
theorem j11 : covers 127 [v5_0,v6_0,v7_0] [v3_0] = false := by decide +kernel
theorem j12 : covers 127 [v5_0,v6_0,v8_0] [v3_0] = true := by decide +kernel
theorem j13 : covers 127 [v5_0,v7_0,v8_0] [v3_0] = true := by decide +kernel
theorem j14 : covers 127 [v4_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = false := by decide +kernel
theorem j15 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v3_0] = true := by decide +kernel
theorem j16 : covers 127 [v10_0] [v4_0] = false := by decide +kernel
theorem j17 : covers 127 [v3_0] [v4_0] = false := by decide +kernel
theorem j18 : covers 127 [v5_0] [v4_0] = false := by decide +kernel
theorem j19 : covers 127 [v6_0] [v4_0] = false := by decide +kernel
theorem j20 : covers 127 [v7_0] [v4_0] = false := by decide +kernel
theorem j21 : covers 127 [v8_0] [v4_0] = false := by decide +kernel
theorem j22 : covers 127 [v9_0] [v4_0] = false := by decide +kernel
theorem j23 : covers 127 [v6_0,v9_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 127 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j25 : covers 127 [v3_0,v6_0,v7_0] [v4_0] = false := by decide +kernel
theorem j26 : covers 127 [v3_0,v6_0,v8_0] [v4_0] = false := by decide +kernel
theorem j27 : covers 127 [v5_0,v6_0,v7_0] [v4_0] = false := by decide +kernel
theorem j28 : covers 127 [v5_0,v6_0,v8_0] [v4_0] = true := by decide +kernel
theorem j29 : covers 127 [v6_0,v7_0,v8_0] [v4_0] = true := by decide +kernel
theorem j30 : covers 127 [v3_0,v5_0,v7_0,v8_0,v9_0] [v4_0] = false := by decide +kernel
theorem j31 : covers 127 [v3_0,v5_0,v6_0,v7_0,v8_0,v9_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 127 [v10_0] [v5_0] = false := by decide +kernel
theorem j33 : covers 127 [v3_0] [v5_0] = false := by decide +kernel
theorem j34 : covers 127 [v4_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 127 [v6_0] [v5_0] = false := by decide +kernel
theorem j36 : covers 127 [v7_0] [v5_0] = false := by decide +kernel
theorem j37 : covers 127 [v8_0] [v5_0] = false := by decide +kernel
theorem j38 : covers 127 [v9_0] [v5_0] = false := by decide +kernel
theorem j39 : covers 127 [v3_0,v9_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 127 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j41 : covers 127 [v3_0,v4_0,v7_0] [v5_0] = true := by decide +kernel
theorem j42 : covers 127 [v3_0,v4_0,v8_0] [v5_0] = false := by decide +kernel
theorem j43 : covers 127 [v3_0,v6_0,v7_0] [v5_0] = false := by decide +kernel
theorem j44 : covers 127 [v3_0,v6_0,v8_0] [v5_0] = false := by decide +kernel
theorem j45 : covers 127 [v3_0,v7_0,v8_0] [v5_0] = true := by decide +kernel
theorem j46 : covers 127 [v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = false := by decide +kernel
theorem j47 : covers 127 [v3_0,v4_0,v6_0,v7_0,v8_0,v9_0] [v5_0] = true := by decide +kernel
theorem j48 : covers 127 [v10_0] [v6_0] = false := by decide +kernel
theorem j49 : covers 127 [v3_0] [v6_0] = false := by decide +kernel
theorem j50 : covers 127 [v4_0] [v6_0] = false := by decide +kernel
theorem j51 : covers 127 [v5_0] [v6_0] = false := by decide +kernel
theorem j52 : covers 127 [v7_0] [v6_0] = false := by decide +kernel
theorem j53 : covers 127 [v8_0] [v6_0] = false := by decide +kernel
theorem j54 : covers 127 [v9_0] [v6_0] = false := by decide +kernel
theorem j55 : covers 127 [v4_0,v9_0] [v6_0] = true := by decide +kernel
theorem j56 : covers 127 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
theorem j57 : covers 127 [v3_0,v4_0,v7_0] [v6_0] = true := by decide +kernel
theorem j58 : covers 127 [v3_0,v4_0,v8_0] [v6_0] = false := by decide +kernel
theorem j59 : covers 127 [v4_0,v5_0,v7_0] [v6_0] = false := by decide +kernel
theorem j60 : covers 127 [v4_0,v5_0,v8_0] [v6_0] = false := by decide +kernel
theorem j61 : covers 127 [v4_0,v7_0,v8_0] [v6_0] = true := by decide +kernel
theorem j62 : covers 127 [v3_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = false := by decide +kernel
theorem j63 : covers 127 [v3_0,v4_0,v5_0,v7_0,v8_0,v9_0] [v6_0] = true := by decide +kernel
theorem j64 : covers 127 [v10_0] [v7_0] = false := by decide +kernel
theorem j65 : covers 127 [v3_0] [v7_0] = false := by decide +kernel
theorem j66 : covers 127 [v4_0] [v7_0] = false := by decide +kernel
theorem j67 : covers 127 [v5_0] [v7_0] = false := by decide +kernel
theorem j68 : covers 127 [v6_0] [v7_0] = false := by decide +kernel
theorem j69 : covers 127 [v8_0] [v7_0] = false := by decide +kernel
theorem j70 : covers 127 [v9_0] [v7_0] = false := by decide +kernel
theorem j71 : covers 127 [v8_0,v9_0] [v7_0] = true := by decide +kernel
theorem j72 : covers 127 [v3_0,v4_0,v8_0] [v7_0] = false := by decide +kernel
theorem j73 : covers 127 [v3_0,v5_0,v8_0] [v7_0] = true := by decide +kernel
theorem j74 : covers 127 [v3_0,v6_0,v8_0] [v7_0] = false := by decide +kernel
theorem j75 : covers 127 [v4_0,v5_0,v8_0] [v7_0] = false := by decide +kernel
theorem j76 : covers 127 [v4_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j77 : covers 127 [v5_0,v6_0,v8_0] [v7_0] = true := by decide +kernel
theorem j78 : covers 127 [v3_0,v4_0,v5_0,v6_0,v9_0] [v7_0] = false := by decide +kernel
theorem j79 : covers 127 [v3_0,v4_0,v5_0,v6_0,v8_0,v9_0] [v7_0] = true := by decide +kernel
theorem j80 : covers 127 [v10_0] [v8_0] = false := by decide +kernel
theorem j81 : covers 127 [v3_0] [v8_0] = false := by decide +kernel
theorem j82 : covers 127 [v4_0] [v8_0] = false := by decide +kernel
theorem j83 : covers 127 [v5_0] [v8_0] = false := by decide +kernel
theorem j84 : covers 127 [v6_0] [v8_0] = false := by decide +kernel
theorem j85 : covers 127 [v7_0] [v8_0] = false := by decide +kernel
theorem j86 : covers 127 [v9_0] [v8_0] = false := by decide +kernel
theorem j87 : covers 127 [v7_0,v9_0] [v8_0] = true := by decide +kernel
theorem j88 : covers 127 [v3_0,v4_0,v7_0] [v8_0] = true := by decide +kernel
theorem j89 : covers 127 [v3_0,v5_0,v7_0] [v8_0] = true := by decide +kernel
theorem j90 : covers 127 [v3_0,v6_0,v7_0] [v8_0] = false := by decide +kernel
theorem j91 : covers 127 [v4_0,v5_0,v7_0] [v8_0] = false := by decide +kernel
theorem j92 : covers 127 [v4_0,v6_0,v7_0] [v8_0] = true := by decide +kernel
theorem j93 : covers 127 [v5_0,v6_0,v7_0] [v8_0] = false := by decide +kernel
theorem j94 : covers 127 [v3_0,v4_0,v5_0,v6_0,v9_0] [v8_0] = false := by decide +kernel
theorem j95 : covers 127 [v3_0,v4_0,v5_0,v6_0,v7_0,v9_0] [v8_0] = true := by decide +kernel
theorem j96 : covers 127 [v10_0] [v9_0] = false := by decide +kernel
theorem j97 : covers 127 [v3_0] [v9_0] = false := by decide +kernel
theorem j98 : covers 127 [v4_0] [v9_0] = false := by decide +kernel
theorem j99 : covers 127 [v5_0] [v9_0] = false := by decide +kernel
theorem j100 : covers 127 [v6_0] [v9_0] = false := by decide +kernel
theorem j101 : covers 127 [v7_0] [v9_0] = false := by decide +kernel
theorem j102 : covers 127 [v8_0] [v9_0] = false := by decide +kernel
theorem j103 : covers 127 [v3_0,v5_0] [v9_0] = true := by decide +kernel
theorem j104 : covers 127 [v4_0,v6_0] [v9_0] = true := by decide +kernel
theorem j105 : covers 127 [v7_0,v8_0] [v9_0] = true := by decide +kernel
theorem j106 : covers 127 [v3_0,v4_0,v7_0] [v9_0] = true := by decide +kernel
theorem j107 : covers 127 [v3_0,v4_0,v8_0] [v9_0] = false := by decide +kernel
theorem j108 : covers 127 [v3_0,v6_0,v7_0] [v9_0] = false := by decide +kernel
theorem j109 : covers 127 [v3_0,v6_0,v8_0] [v9_0] = false := by decide +kernel
theorem j110 : covers 127 [v4_0,v5_0,v7_0] [v9_0] = false := by decide +kernel
theorem j111 : covers 127 [v4_0,v5_0,v8_0] [v9_0] = false := by decide +kernel
theorem j112 : covers 127 [v5_0,v6_0,v7_0] [v9_0] = false := by decide +kernel
theorem j113 : covers 127 [v5_0,v6_0,v8_0] [v9_0] = true := by decide +kernel
theorem j114 : covers 127 [v3_0,v4_0,v5_0,v6_0,v7_0,v8_0] [v9_0] = true := by decide +kernel
end S7d26d38dcbf83769e0c8f4c9d3e98f346dddc5bd811a0c53ee20a1055bf4b936
namespace S7f54cb9c4dc0a2bbeb563a59e8d558a3e6256b4c93a9f5145b2f4e702c90e428
def v3_0 : Nat := 3
def v4_0 : Nat := 7
def v5_0 : Nat := 1
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 7
theorem j0 : covers 7 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 7 [v4_0,v5_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 7 [v6_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := v7_0
theorem j5 : (force 7 [v6_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j6 : covers 7 [v3_0] [v4_0] = true := by decide +kernel
theorem j7 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j8 : covers 7 [v3_0,v5_0] [v4_0] = true := by decide +kernel
theorem j9 : covers 7 [v6_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 7 [v4_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 7 [v3_0,v4_0] [v5_0] = false := by decide +kernel
end S7f54cb9c4dc0a2bbeb563a59e8d558a3e6256b4c93a9f5145b2f4e702c90e428
namespace S7ff1be26dbd5c6f8720572f64c6a07d412fb9a6d85afa50438b7e1ce50cf503f
def v3_0 : Nat := 2
def v4_0 : Nat := 0
def v5_0 : Nat := 0
def v6_0 : Nat := 0
def v7_0 : Nat := 2
def v8_0 : Nat := (v3_0 ^^^ v3_0)
def v9_0 : Nat := 3
theorem j0 : covers 3 [v8_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 3 [v6_0] [v3_0] = false := by decide +kernel
theorem j4 : covers 3 [v7_0] [v3_0] = true := by decide +kernel
def v15_0 : Nat := v7_0
theorem j5 : (force 3 [v8_0] 0 (v15_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 3 [v4_0,v5_0,v6_0] [v3_0] = false := by decide +kernel
theorem j7 : covers 3 [v4_0,v5_0,v6_0,v7_0] [v3_0] = true := by decide +kernel
theorem j8 : covers 3 [v8_0] [v4_0] = true := by decide +kernel
def v20_0 : Nat := v8_0
theorem j9 : (force 3 [v8_0] 0 (v20_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 3 [v3_0,v5_0,v6_0,v7_0] [v4_0] = true := by decide +kernel
theorem j15 : covers 3 [v8_0] [v5_0] = true := by decide +kernel
def v28_0 : Nat := v8_0
theorem j16 : (force 3 [v8_0] 0 (v28_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j17 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
theorem j18 : covers 3 [v4_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 3 [v7_0] [v5_0] = true := by decide +kernel
theorem j21 : covers 3 [v3_0,v4_0,v6_0,v7_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 3 [v8_0] [v6_0] = true := by decide +kernel
def v36_0 : Nat := v8_0
theorem j23 : (force 3 [v8_0] 0 (v36_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j24 : covers 3 [v3_0] [v6_0] = true := by decide +kernel
theorem j25 : covers 3 [v4_0] [v6_0] = true := by decide +kernel
theorem j26 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 3 [v7_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 3 [v3_0,v4_0,v5_0,v7_0] [v6_0] = true := by decide +kernel
theorem j29 : covers 3 [v8_0] [v7_0] = false := by decide +kernel
theorem j30 : covers 3 [v3_0] [v7_0] = true := by decide +kernel
def v45_0 : Nat := v3_0
theorem j31 : (force 3 [v8_0] 0 (v45_0 ^^^ v7_0) == 1) = true := by decide +kernel
theorem j32 : covers 3 [v4_0] [v7_0] = false := by decide +kernel
theorem j33 : covers 3 [v5_0] [v7_0] = false := by decide +kernel
theorem j34 : covers 3 [v6_0] [v7_0] = false := by decide +kernel
theorem j35 : covers 3 [v4_0,v5_0,v6_0] [v7_0] = false := by decide +kernel
theorem j36 : covers 3 [v3_0,v4_0,v5_0,v6_0] [v7_0] = true := by decide +kernel
end S7ff1be26dbd5c6f8720572f64c6a07d412fb9a6d85afa50438b7e1ce50cf503f
namespace S806cff04ddd618d5deef70452e1971abfe27e7a3edad5d55e3d87515351cdd2f
def v3_0 : Nat := 12
def v4_0 : Nat := 10
def v5_0 : Nat := 6
def v6_0 : Nat := 8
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
def v44_0 : Nat := (v3_0 &&& v4_0)
theorem j32 : (force 15 [v7_0] 0 (v44_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j33 : covers 15 [v3_0,v5_0] [v6_0] = true := by decide +kernel
def v47_0 : Nat := (v3_0 ^^^ (v3_0 &&& v5_0))
theorem j34 : (force 15 [v7_0] 0 (v47_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j35 : covers 15 [v4_0,v5_0] [v6_0] = true := by decide +kernel
def v50_0 : Nat := (v4_0 ^^^ (v4_0 &&& v5_0))
theorem j36 : (force 15 [v7_0] 0 (v50_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j37 : covers 15 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end S806cff04ddd618d5deef70452e1971abfe27e7a3edad5d55e3d87515351cdd2f
