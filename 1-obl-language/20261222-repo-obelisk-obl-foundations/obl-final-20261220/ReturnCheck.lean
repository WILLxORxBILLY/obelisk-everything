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

namespace U1S465934d5b7fce250e1383d706c923ab1fd8b4010f6788087e8dcafac1947f664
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
def v26_0 : Nat := 6
theorem j15 : covers 15 [v6_0,v7_0] [v26_0] = true := by decide +kernel
theorem j16 : covers 15 [v6_0,v7_0,v22_0] [v26_0] = true := by decide +kernel
def v29_0 : Nat := 6
theorem j17 : covers 15 [v26_0] [v29_0] = true := by decide +kernel
theorem j18 : covers 15 [v6_0,v29_0] [v7_0] = true := by decide +kernel
theorem j19 : covers 15 [v6_0,v7_0] [v29_0] = true := by decide +kernel
theorem j20 : covers 15 [v7_0,v29_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 15 [v7_0,v6_0] [v29_0] = true := by decide +kernel
theorem j22 : covers 15 [v6_0,v29_0] [v12_0] = true := by decide +kernel
theorem j23 : covers 15 [v6_0,v12_0] [v29_0] = true := by decide +kernel
theorem j24 : covers 15 [v7_0,v29_0] [v12_0] = true := by decide +kernel
theorem j25 : covers 15 [v7_0,v12_0] [v29_0] = true := by decide +kernel
def v39_0 : Nat := 6
theorem j26 : covers 15 [v6_0,v7_0] [v39_0] = true := by decide +kernel
theorem j27 : covers 15 [v6_0,v7_0,v22_0] [v39_0] = true := by decide +kernel
def v42_0 : Nat := 6
theorem j28 : covers 15 [v39_0] [v42_0] = true := by decide +kernel
theorem j29 : covers 15 [v6_0,v42_0] [v7_0] = true := by decide +kernel
theorem j30 : covers 15 [v6_0,v7_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 6
theorem j31 : covers 15 [v39_0] [v46_0] = true := by decide +kernel
theorem j32 : covers 15 [v7_0,v46_0] [v6_0] = true := by decide +kernel
theorem j33 : covers 15 [v7_0,v6_0] [v46_0] = true := by decide +kernel
def v50_0 : Nat := 6
theorem j34 : covers 15 [v39_0] [v50_0] = true := by decide +kernel
theorem j35 : covers 15 [v6_0,v50_0] [v12_0] = true := by decide +kernel
theorem j36 : covers 15 [v6_0,v12_0] [v50_0] = true := by decide +kernel
def v54_0 : Nat := 6
theorem j37 : covers 15 [v39_0] [v54_0] = true := by decide +kernel
theorem j38 : covers 15 [v7_0,v54_0] [v12_0] = true := by decide +kernel
theorem j39 : covers 15 [v7_0,v12_0] [v54_0] = true := by decide +kernel
theorem j40 : covers 15 [v29_0] [v7_0] = false := by decide +kernel
theorem j41 : covers 15 [v7_0] [v29_0] = false := by decide +kernel
theorem j42 : covers 15 [v29_0] [v7_0] = false := by decide +kernel
theorem j43 : covers 15 [v7_0] [v29_0] = false := by decide +kernel
theorem j44 : covers 15 [v29_0] [v6_0] = false := by decide +kernel
theorem j45 : covers 15 [v6_0] [v29_0] = false := by decide +kernel
theorem j46 : covers 15 [v29_0] [v6_0] = false := by decide +kernel
theorem j47 : covers 15 [v6_0] [v29_0] = false := by decide +kernel
theorem j48 : covers 15 [v29_0] [v12_0] = true := by decide +kernel
theorem j49 : covers 15 [v12_0] [v29_0] = true := by decide +kernel
theorem j50 : covers 15 [v29_0] [v12_0] = true := by decide +kernel
theorem j51 : covers 15 [v12_0] [v29_0] = true := by decide +kernel
theorem j52 : covers 15 [v29_0] [v12_0] = true := by decide +kernel
theorem j53 : covers 15 [v12_0] [v29_0] = true := by decide +kernel
theorem j54 : covers 15 [v29_0] [v12_0] = true := by decide +kernel
theorem j55 : covers 15 [v12_0] [v29_0] = true := by decide +kernel
def v74_0 : Nat := 10
def v74_1 : Nat := 12
theorem j56 : covers 15 [v74_0,v74_1] [v6_0,v12_0,v7_0] = true := by decide +kernel
theorem j57 : covers 15 [v6_0,v12_0,v7_0] [v74_0,v74_1] = true := by decide +kernel
def v77_0 : Nat := 12
theorem j58 : covers 15 [v74_0,v74_1] [v77_0] = true := by decide +kernel
theorem j59 : covers 15 [v77_0] [v7_0] = true := by decide +kernel
theorem j60 : covers 15 [v7_0] [v77_0] = true := by decide +kernel
def v81_0 : Nat := 10
theorem j61 : covers 15 [v74_0,v74_1] [v81_0] = true := by decide +kernel
theorem j62 : covers 15 [v81_0] [v6_0] = true := by decide +kernel
theorem j63 : covers 15 [v6_0] [v81_0] = true := by decide +kernel
def v85_0 : Nat := 6
theorem j64 : covers 15 [v74_0,v74_1] [v85_0] = true := by decide +kernel
theorem j65 : covers 15 [v85_0] [v12_0] = true := by decide +kernel
theorem j66 : covers 15 [v12_0] [v85_0] = true := by decide +kernel
def v89_0 : Nat := 6
theorem j67 : covers 15 [v74_0,v74_1] [v89_0] = true := by decide +kernel
theorem j68 : covers 15 [v89_0] [v12_0] = true := by decide +kernel
theorem j69 : covers 15 [v12_0] [v89_0] = true := by decide +kernel
end U1S465934d5b7fce250e1383d706c923ab1fd8b4010f6788087e8dcafac1947f664
namespace U2S17e62d2e0a2513ebb520d923750f01ad06bf14e12ab853816c8e4feb11a8a3b0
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
def v25_0 : Nat := 72
def v25_1 : Nat := 160
theorem j12 : covers 255 [v4_0,v8_0,v5_0] [v25_0,v25_1] = false := by decide +kernel
theorem j13 : covers 255 [v4_0,v8_0,v5_0,v21_0] [v25_0,v25_1] = true := by decide +kernel
def v28_0 : Nat := 160
theorem j14 : covers 255 [v25_0,v25_1] [v28_0] = true := by decide +kernel
theorem j15 : covers 255 [v4_0,v5_0,v28_0] [v8_0] = true := by decide +kernel
theorem j16 : covers 255 [v4_0,v5_0,v8_0] [v28_0] = true := by decide +kernel
def v32_0 : Nat := 72
theorem j17 : covers 255 [v25_0,v25_1] [v32_0] = true := by decide +kernel
theorem j18 : covers 255 [v4_0,v5_0,v32_0] [v9_0] = true := by decide +kernel
theorem j19 : covers 255 [v4_0,v5_0,v9_0] [v32_0] = true := by decide +kernel
theorem j20 : covers 255 [v8_0,v32_0] [v9_0] = true := by decide +kernel
theorem j21 : covers 255 [v8_0,v9_0] [v32_0] = true := by decide +kernel
def v38_0 : Nat := 72
def v38_1 : Nat := 160
theorem j22 : covers 255 [v4_0,v8_0,v5_0] [v38_0,v38_1] = false := by decide +kernel
theorem j23 : covers 255 [v4_0,v8_0,v5_0,v21_0] [v38_0,v38_1] = true := by decide +kernel
def v41_0 : Nat := 160
theorem j24 : covers 255 [v38_0,v38_1] [v41_0] = true := by decide +kernel
theorem j25 : covers 255 [v4_0,v5_0,v41_0] [v8_0] = true := by decide +kernel
theorem j26 : covers 255 [v4_0,v5_0,v8_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 72
theorem j27 : covers 255 [v38_0,v38_1] [v45_0] = true := by decide +kernel
theorem j28 : covers 255 [v4_0,v5_0,v45_0] [v9_0] = true := by decide +kernel
theorem j29 : covers 255 [v4_0,v5_0,v9_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 72
theorem j30 : covers 255 [v38_0,v38_1] [v49_0] = true := by decide +kernel
theorem j31 : covers 255 [v8_0,v49_0] [v9_0] = true := by decide +kernel
theorem j32 : covers 255 [v8_0,v9_0] [v49_0] = true := by decide +kernel
theorem j33 : covers 255 [v28_0] [v8_0] = true := by decide +kernel
theorem j34 : covers 255 [v8_0] [v28_0] = true := by decide +kernel
theorem j35 : covers 255 [v5_0,v28_0] [v8_0] = true := by decide +kernel
theorem j36 : covers 255 [v5_0,v8_0] [v28_0] = true := by decide +kernel
theorem j37 : covers 255 [v4_0,v28_0] [v8_0] = true := by decide +kernel
theorem j38 : covers 255 [v4_0,v8_0] [v28_0] = true := by decide +kernel
theorem j39 : covers 255 [v32_0] [v9_0] = true := by decide +kernel
theorem j40 : covers 255 [v9_0] [v32_0] = true := by decide +kernel
theorem j41 : covers 255 [v5_0,v32_0] [v9_0] = true := by decide +kernel
theorem j42 : covers 255 [v5_0,v9_0] [v32_0] = true := by decide +kernel
theorem j43 : covers 255 [v4_0,v32_0] [v9_0] = true := by decide +kernel
theorem j44 : covers 255 [v4_0,v9_0] [v32_0] = true := by decide +kernel
theorem j45 : covers 255 [v32_0] [v9_0] = true := by decide +kernel
theorem j46 : covers 255 [v9_0] [v32_0] = true := by decide +kernel
theorem j47 : covers 255 [v32_0] [v9_0] = true := by decide +kernel
theorem j48 : covers 255 [v9_0] [v32_0] = true := by decide +kernel
def v69_0 : Nat := 72
def v69_1 : Nat := 160
theorem j49 : covers 255 [v69_0,v69_1] [v8_0,v9_0] = true := by decide +kernel
theorem j50 : covers 255 [v8_0,v9_0] [v69_0,v69_1] = true := by decide +kernel
def v72_0 : Nat := 160
theorem j51 : covers 255 [v69_0,v69_1] [v72_0] = true := by decide +kernel
theorem j52 : covers 255 [v72_0] [v8_0] = true := by decide +kernel
theorem j53 : covers 255 [v8_0] [v72_0] = true := by decide +kernel
def v76_0 : Nat := 72
theorem j54 : covers 255 [v69_0,v69_1] [v76_0] = true := by decide +kernel
theorem j55 : covers 255 [v76_0] [v9_0] = true := by decide +kernel
theorem j56 : covers 255 [v9_0] [v76_0] = true := by decide +kernel
def v80_0 : Nat := 72
theorem j57 : covers 255 [v69_0,v69_1] [v80_0] = true := by decide +kernel
theorem j58 : covers 255 [v80_0] [v9_0] = true := by decide +kernel
theorem j59 : covers 255 [v9_0] [v80_0] = true := by decide +kernel
end U2S17e62d2e0a2513ebb520d923750f01ad06bf14e12ab853816c8e4feb11a8a3b0
namespace U3Sd906d9223fee5d737d7700b9fdcb173e99e3a5a0066b1f9ec4e1b967d723f53e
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
def v29_0 : Nat := 2
def v29_1 : Nat := 4
theorem j11 : covers 15 [v12_0,v2_0] [v29_0,v29_1] = false := by decide +kernel
theorem j12 : covers 15 [v12_0,v2_0,v25_0] [v29_0,v29_1] = true := by decide +kernel
def v32_0 : Nat := 6
theorem j13 : covers 15 [v29_0,v29_1] [v32_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v32_0] [v12_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v12_0] [v32_0] = true := by decide +kernel
def v36_0 : Nat := 4
theorem j16 : covers 15 [v29_0,v29_1] [v36_0] = true := by decide +kernel
theorem j17 : covers 15 [v12_0,v36_0] [v15_0] = true := by decide +kernel
theorem j18 : covers 15 [v12_0,v15_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 2
def v40_1 : Nat := 4
theorem j19 : covers 15 [v12_0,v2_0] [v40_0,v40_1] = false := by decide +kernel
theorem j20 : covers 15 [v12_0,v2_0,v25_0] [v40_0,v40_1] = true := by decide +kernel
def v43_0 : Nat := 6
theorem j21 : covers 15 [v40_0,v40_1] [v43_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v43_0] [v12_0] = true := by decide +kernel
theorem j23 : covers 15 [v2_0,v12_0] [v43_0] = true := by decide +kernel
def v47_0 : Nat := 4
theorem j24 : covers 15 [v40_0,v40_1] [v47_0] = true := by decide +kernel
theorem j25 : covers 15 [v12_0,v47_0] [v15_0] = true := by decide +kernel
theorem j26 : covers 15 [v12_0,v15_0] [v47_0] = true := by decide +kernel
theorem j27 : covers 15 [v32_0] [v12_0] = true := by decide +kernel
theorem j28 : covers 15 [v12_0] [v32_0] = true := by decide +kernel
theorem j29 : covers 15 [v32_0] [v12_0] = true := by decide +kernel
theorem j30 : covers 15 [v12_0] [v32_0] = true := by decide +kernel
theorem j31 : covers 15 [v36_0] [v15_0] = false := by decide +kernel
theorem j32 : covers 15 [v15_0] [v36_0] = false := by decide +kernel
theorem j33 : covers 15 [v36_0] [v15_0] = false := by decide +kernel
theorem j34 : covers 15 [v15_0] [v36_0] = false := by decide +kernel
def v59_0 : Nat := 2
def v59_1 : Nat := 4
theorem j35 : covers 15 [v59_0,v59_1] [v12_0,v15_0] = true := by decide +kernel
theorem j36 : covers 15 [v12_0,v15_0] [v59_0,v59_1] = true := by decide +kernel
def v62_0 : Nat := 6
theorem j37 : covers 15 [v59_0,v59_1] [v62_0] = true := by decide +kernel
theorem j38 : covers 15 [v62_0] [v12_0] = true := by decide +kernel
theorem j39 : covers 15 [v12_0] [v62_0] = true := by decide +kernel
def v66_0 : Nat := 2
theorem j40 : covers 15 [v59_0,v59_1] [v66_0] = true := by decide +kernel
theorem j41 : covers 15 [v66_0] [v15_0] = true := by decide +kernel
theorem j42 : covers 15 [v15_0] [v66_0] = true := by decide +kernel
end U3Sd906d9223fee5d737d7700b9fdcb173e99e3a5a0066b1f9ec4e1b967d723f53e
namespace U4S2acf00e18b2c15aa0d8ce952756b57bc951edcdd525b693745a8bd9bebb69dc0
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
def v22_0 : Nat := 8
def v22_1 : Nat := 16
theorem j13 : covers 31 [v2_0] [v22_0,v22_1] = false := by decide +kernel
theorem j14 : covers 31 [v2_0,v18_0,v18_1] [v22_0,v22_1] = true := by decide +kernel
def v25_0 : Nat := 16
theorem j15 : covers 31 [v22_0,v22_1] [v25_0] = true := by decide +kernel
theorem j16 : covers 31 [v2_0,v25_0] [v3_0] = true := by decide +kernel
theorem j17 : covers 31 [v2_0,v3_0] [v25_0] = true := by decide +kernel
def v29_0 : Nat := 8
theorem j18 : covers 31 [v22_0,v22_1] [v29_0] = true := by decide +kernel
theorem j19 : covers 31 [v2_0,v29_0] [v4_0] = true := by decide +kernel
theorem j20 : covers 31 [v2_0,v4_0] [v29_0] = true := by decide +kernel
def v33_0 : Nat := 8
def v33_1 : Nat := 16
theorem j21 : covers 31 [v2_0] [v33_0,v33_1] = false := by decide +kernel
theorem j22 : covers 31 [v2_0,v18_0,v18_1] [v33_0,v33_1] = true := by decide +kernel
def v36_0 : Nat := 16
theorem j23 : covers 31 [v33_0,v33_1] [v36_0] = true := by decide +kernel
theorem j24 : covers 31 [v2_0,v36_0] [v3_0] = true := by decide +kernel
theorem j25 : covers 31 [v2_0,v3_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 8
theorem j26 : covers 31 [v33_0,v33_1] [v40_0] = true := by decide +kernel
theorem j27 : covers 31 [v2_0,v40_0] [v4_0] = true := by decide +kernel
theorem j28 : covers 31 [v2_0,v4_0] [v40_0] = true := by decide +kernel
theorem j29 : covers 31 [v25_0] [v3_0] = true := by decide +kernel
theorem j30 : covers 31 [v3_0] [v25_0] = true := by decide +kernel
theorem j31 : covers 31 [v25_0] [v3_0] = true := by decide +kernel
theorem j32 : covers 31 [v3_0] [v25_0] = true := by decide +kernel
theorem j33 : covers 31 [v29_0] [v4_0] = true := by decide +kernel
theorem j34 : covers 31 [v4_0] [v29_0] = true := by decide +kernel
theorem j35 : covers 31 [v29_0] [v4_0] = true := by decide +kernel
theorem j36 : covers 31 [v4_0] [v29_0] = true := by decide +kernel
def v52_0 : Nat := 8
def v52_1 : Nat := 16
theorem j37 : covers 31 [v52_0,v52_1] [v3_0,v4_0] = true := by decide +kernel
theorem j38 : covers 31 [v3_0,v4_0] [v52_0,v52_1] = true := by decide +kernel
def v55_0 : Nat := 16
theorem j39 : covers 31 [v52_0,v52_1] [v55_0] = true := by decide +kernel
theorem j40 : covers 31 [v55_0] [v3_0] = true := by decide +kernel
theorem j41 : covers 31 [v3_0] [v55_0] = true := by decide +kernel
def v59_0 : Nat := 8
theorem j42 : covers 31 [v52_0,v52_1] [v59_0] = true := by decide +kernel
theorem j43 : covers 31 [v59_0] [v4_0] = true := by decide +kernel
theorem j44 : covers 31 [v4_0] [v59_0] = true := by decide +kernel
end U4S2acf00e18b2c15aa0d8ce952756b57bc951edcdd525b693745a8bd9bebb69dc0
namespace U5S873474a321f6c24b6417f9ca227636c4c19e8dbd6852920e4ac2795ca7093544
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
def v30_0 : Nat := 76
theorem j14 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0] [v30_0] = true := by decide +kernel
theorem j15 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0,v26_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 76
theorem j16 : covers 127 [v30_0] [v33_0] = true := by decide +kernel
theorem j17 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v33_0] [v10_0] = true := by decide +kernel
theorem j18 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v33_0] = true := by decide +kernel
theorem j19 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v33_0] [v11_0] = true := by decide +kernel
theorem j20 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v11_0] [v33_0] = true := by decide +kernel
theorem j21 : covers 127 [v10_0,v33_0] [v11_0] = true := by decide +kernel
theorem j22 : covers 127 [v10_0,v11_0] [v33_0] = true := by decide +kernel
def v41_0 : Nat := 76
theorem j23 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0] [v41_0] = true := by decide +kernel
theorem j24 : covers 127 [v8_0,v5_0,v7_0,v6_0,v4_0,v10_0,v26_0] [v41_0] = true := by decide +kernel
def v44_0 : Nat := 76
theorem j25 : covers 127 [v41_0] [v44_0] = true := by decide +kernel
theorem j26 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v44_0] [v10_0] = true := by decide +kernel
theorem j27 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v10_0] [v44_0] = true := by decide +kernel
def v48_0 : Nat := 76
theorem j28 : covers 127 [v41_0] [v48_0] = true := by decide +kernel
theorem j29 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v48_0] [v11_0] = true := by decide +kernel
theorem j30 : covers 127 [v4_0,v5_0,v6_0,v7_0,v8_0,v11_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 76
theorem j31 : covers 127 [v41_0] [v52_0] = true := by decide +kernel
theorem j32 : covers 127 [v10_0,v52_0] [v11_0] = true := by decide +kernel
theorem j33 : covers 127 [v10_0,v11_0] [v52_0] = true := by decide +kernel
theorem j34 : covers 127 [v33_0] [v10_0] = false := by decide +kernel
theorem j35 : covers 127 [v10_0] [v33_0] = false := by decide +kernel
theorem j36 : covers 127 [v5_0,v6_0,v7_0,v8_0,v33_0] [v10_0] = false := by decide +kernel
theorem j37 : covers 127 [v5_0,v6_0,v7_0,v8_0,v10_0] [v33_0] = true := by decide +kernel
theorem j38 : covers 127 [v4_0,v6_0,v7_0,v8_0,v33_0] [v10_0] = true := by decide +kernel
theorem j39 : covers 127 [v4_0,v6_0,v7_0,v8_0,v10_0] [v33_0] = true := by decide +kernel
theorem j40 : covers 127 [v4_0,v5_0,v7_0,v8_0,v33_0] [v10_0] = false := by decide +kernel
theorem j41 : covers 127 [v4_0,v5_0,v7_0,v8_0,v10_0] [v33_0] = true := by decide +kernel
theorem j42 : covers 127 [v4_0,v5_0,v6_0,v8_0,v33_0] [v10_0] = true := by decide +kernel
theorem j43 : covers 127 [v4_0,v5_0,v6_0,v8_0,v10_0] [v33_0] = true := by decide +kernel
theorem j44 : covers 127 [v4_0,v5_0,v6_0,v7_0,v33_0] [v10_0] = false := by decide +kernel
theorem j45 : covers 127 [v4_0,v5_0,v6_0,v7_0,v10_0] [v33_0] = false := by decide +kernel
theorem j46 : covers 127 [v33_0] [v11_0] = true := by decide +kernel
theorem j47 : covers 127 [v11_0] [v33_0] = true := by decide +kernel
theorem j48 : covers 127 [v5_0,v6_0,v7_0,v8_0,v33_0] [v11_0] = true := by decide +kernel
theorem j49 : covers 127 [v5_0,v6_0,v7_0,v8_0,v11_0] [v33_0] = true := by decide +kernel
theorem j50 : covers 127 [v4_0,v6_0,v7_0,v8_0,v33_0] [v11_0] = true := by decide +kernel
theorem j51 : covers 127 [v4_0,v6_0,v7_0,v8_0,v11_0] [v33_0] = true := by decide +kernel
theorem j52 : covers 127 [v4_0,v5_0,v7_0,v8_0,v33_0] [v11_0] = true := by decide +kernel
theorem j53 : covers 127 [v4_0,v5_0,v7_0,v8_0,v11_0] [v33_0] = true := by decide +kernel
theorem j54 : covers 127 [v4_0,v5_0,v6_0,v8_0,v33_0] [v11_0] = true := by decide +kernel
theorem j55 : covers 127 [v4_0,v5_0,v6_0,v8_0,v11_0] [v33_0] = true := by decide +kernel
theorem j56 : covers 127 [v4_0,v5_0,v6_0,v7_0,v33_0] [v11_0] = true := by decide +kernel
theorem j57 : covers 127 [v4_0,v5_0,v6_0,v7_0,v11_0] [v33_0] = true := by decide +kernel
theorem j58 : covers 127 [v33_0] [v11_0] = true := by decide +kernel
theorem j59 : covers 127 [v11_0] [v33_0] = true := by decide +kernel
theorem j60 : covers 127 [v33_0] [v11_0] = true := by decide +kernel
theorem j61 : covers 127 [v11_0] [v33_0] = true := by decide +kernel
def v84_0 : Nat := 42
def v84_1 : Nat := 76
theorem j62 : covers 127 [v84_0,v84_1] [v10_0,v11_0] = true := by decide +kernel
theorem j63 : covers 127 [v10_0,v11_0] [v84_0,v84_1] = true := by decide +kernel
def v87_0 : Nat := 42
theorem j64 : covers 127 [v84_0,v84_1] [v87_0] = true := by decide +kernel
theorem j65 : covers 127 [v87_0] [v10_0] = true := by decide +kernel
theorem j66 : covers 127 [v10_0] [v87_0] = true := by decide +kernel
def v91_0 : Nat := 76
theorem j67 : covers 127 [v84_0,v84_1] [v91_0] = true := by decide +kernel
theorem j68 : covers 127 [v91_0] [v11_0] = true := by decide +kernel
theorem j69 : covers 127 [v11_0] [v91_0] = true := by decide +kernel
def v95_0 : Nat := 76
theorem j70 : covers 127 [v84_0,v84_1] [v95_0] = true := by decide +kernel
theorem j71 : covers 127 [v95_0] [v11_0] = true := by decide +kernel
theorem j72 : covers 127 [v11_0] [v95_0] = true := by decide +kernel
end U5S873474a321f6c24b6417f9ca227636c4c19e8dbd6852920e4ac2795ca7093544
namespace U6Sdf035d365d1169c12fe5b77981e0839bf31123d4ce19fb2a5ecb1d1bf8272646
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
def v23_0 : Nat := 16
theorem j10 : covers 63 [v3_0,v5_0,v4_0,v2_0] [v23_0] = false := by decide +kernel
theorem j11 : covers 63 [v3_0,v5_0,v4_0,v2_0,v19_0] [v23_0] = true := by decide +kernel
def v26_0 : Nat := 16
theorem j12 : covers 63 [v23_0] [v26_0] = true := by decide +kernel
theorem j13 : covers 63 [v2_0,v3_0,v4_0,v5_0,v26_0] [v6_0] = true := by decide +kernel
theorem j14 : covers 63 [v2_0,v3_0,v4_0,v5_0,v6_0] [v26_0] = true := by decide +kernel
theorem j15 : covers 63 [v2_0,v3_0,v4_0,v5_0,v26_0] [v7_0] = true := by decide +kernel
theorem j16 : covers 63 [v2_0,v3_0,v4_0,v5_0,v7_0] [v26_0] = true := by decide +kernel
def v32_0 : Nat := 16
theorem j17 : covers 63 [v3_0,v5_0,v4_0,v2_0] [v32_0] = false := by decide +kernel
theorem j18 : covers 63 [v3_0,v5_0,v4_0,v2_0,v19_0] [v32_0] = true := by decide +kernel
def v35_0 : Nat := 16
theorem j19 : covers 63 [v32_0] [v35_0] = true := by decide +kernel
theorem j20 : covers 63 [v2_0,v3_0,v4_0,v5_0,v35_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 63 [v2_0,v3_0,v4_0,v5_0,v6_0] [v35_0] = true := by decide +kernel
def v39_0 : Nat := 16
theorem j22 : covers 63 [v32_0] [v39_0] = true := by decide +kernel
theorem j23 : covers 63 [v2_0,v3_0,v4_0,v5_0,v39_0] [v7_0] = true := by decide +kernel
theorem j24 : covers 63 [v2_0,v3_0,v4_0,v5_0,v7_0] [v39_0] = true := by decide +kernel
theorem j25 : covers 63 [v26_0] [v6_0] = false := by decide +kernel
theorem j26 : covers 63 [v6_0] [v26_0] = false := by decide +kernel
theorem j27 : covers 63 [v3_0,v4_0,v5_0,v26_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 63 [v3_0,v4_0,v5_0,v6_0] [v26_0] = true := by decide +kernel
theorem j29 : covers 63 [v2_0,v4_0,v5_0,v26_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 63 [v2_0,v4_0,v5_0,v6_0] [v26_0] = true := by decide +kernel
theorem j31 : covers 63 [v2_0,v3_0,v5_0,v26_0] [v6_0] = false := by decide +kernel
theorem j32 : covers 63 [v2_0,v3_0,v5_0,v6_0] [v26_0] = true := by decide +kernel
theorem j33 : covers 63 [v2_0,v3_0,v4_0,v26_0] [v6_0] = false := by decide +kernel
theorem j34 : covers 63 [v2_0,v3_0,v4_0,v6_0] [v26_0] = true := by decide +kernel
theorem j35 : covers 63 [v26_0] [v7_0] = false := by decide +kernel
theorem j36 : covers 63 [v7_0] [v26_0] = false := by decide +kernel
theorem j37 : covers 63 [v3_0,v4_0,v5_0,v26_0] [v7_0] = true := by decide +kernel
theorem j38 : covers 63 [v3_0,v4_0,v5_0,v7_0] [v26_0] = true := by decide +kernel
theorem j39 : covers 63 [v2_0,v4_0,v5_0,v26_0] [v7_0] = true := by decide +kernel
theorem j40 : covers 63 [v2_0,v4_0,v5_0,v7_0] [v26_0] = true := by decide +kernel
theorem j41 : covers 63 [v2_0,v3_0,v5_0,v26_0] [v7_0] = true := by decide +kernel
theorem j42 : covers 63 [v2_0,v3_0,v5_0,v7_0] [v26_0] = true := by decide +kernel
theorem j43 : covers 63 [v2_0,v3_0,v4_0,v26_0] [v7_0] = true := by decide +kernel
theorem j44 : covers 63 [v2_0,v3_0,v4_0,v7_0] [v26_0] = true := by decide +kernel
def v63_0 : Nat := 4
def v63_1 : Nat := 8
theorem j45 : covers 63 [v63_0,v63_1] [v6_0,v7_0] = true := by decide +kernel
theorem j46 : covers 63 [v6_0,v7_0] [v63_0,v63_1] = true := by decide +kernel
def v66_0 : Nat := 12
theorem j47 : covers 63 [v63_0,v63_1] [v66_0] = true := by decide +kernel
theorem j48 : covers 63 [v66_0] [v6_0] = true := by decide +kernel
theorem j49 : covers 63 [v6_0] [v66_0] = true := by decide +kernel
def v70_0 : Nat := 8
theorem j50 : covers 63 [v63_0,v63_1] [v70_0] = true := by decide +kernel
theorem j51 : covers 63 [v70_0] [v7_0] = true := by decide +kernel
theorem j52 : covers 63 [v7_0] [v70_0] = true := by decide +kernel
end U6Sdf035d365d1169c12fe5b77981e0839bf31123d4ce19fb2a5ecb1d1bf8272646
namespace U7S634562b668824e9a92ab51f85d1e9668720e3629dbdfa7b1208544a27bb7cf85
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
def v28_0 : Nat := 0xa18
theorem j9 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0] [v28_0] = false := by decide +kernel
theorem j10 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0,v24_0] [v28_0] = true := by decide +kernel
def v31_0 : Nat := 0xa18
theorem j11 : covers 0xffff [v28_0] [v31_0] = true := by decide +kernel
theorem j12 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j13 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
def v35_0 : Nat := 0xa18
theorem j14 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0] [v35_0] = false := by decide +kernel
theorem j15 : covers 0xffff [v6_0,v4_0,v5_0,v8_0,v7_0,v9_0,v24_0] [v35_0] = true := by decide +kernel
def v38_0 : Nat := 0xa18
theorem j16 : covers 0xffff [v35_0] [v38_0] = true := by decide +kernel
theorem j17 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v38_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j18 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v38_0] = true := by decide +kernel
theorem j19 : covers 0xffff [v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = false := by decide +kernel
theorem j20 : covers 0xffff [v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = false := by decide +kernel
theorem j21 : covers 0xffff [v5_0,v6_0,v7_0,v8_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j22 : covers 0xffff [v5_0,v6_0,v7_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
theorem j23 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j24 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
theorem j25 : covers 0xffff [v4_0,v5_0,v7_0,v8_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j26 : covers 0xffff [v4_0,v5_0,v7_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
theorem j27 : covers 0xffff [v4_0,v5_0,v6_0,v8_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j28 : covers 0xffff [v4_0,v5_0,v6_0,v8_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
theorem j29 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v9_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j30 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v9_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
theorem j31 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v31_0] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j32 : covers 0xffff [v4_0,v5_0,v6_0,v7_0,v8_0,v9_0,v7_0,v14_0,v15_0,v16_0] [v31_0] = true := by decide +kernel
def v56_0 : Nat := 0x3ae4
def v56_1 : Nat := 0xc078
def v56_2 : Nat := 0x500
theorem j33 : covers 0xffff [v56_0,v56_1,v56_2] [v7_0,v9_0,v15_0,v16_0,v14_0] = true := by decide +kernel
theorem j34 : covers 0xffff [v7_0,v9_0,v15_0,v16_0,v14_0] [v56_0,v56_1,v56_2] = true := by decide +kernel
def v59_0 : Nat := 0x3ae4
def v59_1 : Nat := 0xc078
def v59_2 : Nat := 0x500
theorem j35 : covers 0xffff [v56_0,v56_1,v56_2] [v59_0,v59_1,v59_2] = true := by decide +kernel
theorem j36 : covers 0xffff [v59_0,v59_1,v59_2] [v9_0,v7_0,v14_0,v15_0,v16_0] = true := by decide +kernel
theorem j37 : covers 0xffff [v9_0,v7_0,v14_0,v15_0,v16_0] [v59_0,v59_1,v59_2] = true := by decide +kernel
end U7S634562b668824e9a92ab51f85d1e9668720e3629dbdfa7b1208544a27bb7cf85
namespace U8S13375ae4703106270829744203bd717df1f0152ad837fd421109bf4f55ff773b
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
def v28_0 : Nat := 8
theorem j9 : covers 15 [v11_0,v12_0,v10_0] [v28_0] = true := by decide +kernel
theorem j10 : covers 15 [v11_0,v12_0,v10_0,v24_0] [v28_0] = true := by decide +kernel
def v31_0 : Nat := 8
theorem j11 : covers 15 [v28_0] [v31_0] = true := by decide +kernel
theorem j12 : covers 15 [v11_0,v12_0,v31_0] [v16_0] = true := by decide +kernel
theorem j13 : covers 15 [v11_0,v12_0,v16_0] [v31_0] = true := by decide +kernel
theorem j14 : covers 15 [v10_0,v31_0] [v16_0] = true := by decide +kernel
theorem j15 : covers 15 [v10_0,v16_0] [v31_0] = true := by decide +kernel
def v37_0 : Nat := 8
theorem j16 : covers 15 [v11_0,v12_0,v10_0] [v37_0] = true := by decide +kernel
theorem j17 : covers 15 [v11_0,v12_0,v10_0,v24_0] [v37_0] = true := by decide +kernel
def v40_0 : Nat := 8
theorem j18 : covers 15 [v37_0] [v40_0] = true := by decide +kernel
theorem j19 : covers 15 [v11_0,v12_0,v40_0] [v16_0] = true := by decide +kernel
theorem j20 : covers 15 [v11_0,v12_0,v16_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 8
theorem j21 : covers 15 [v37_0] [v44_0] = true := by decide +kernel
theorem j22 : covers 15 [v10_0,v44_0] [v16_0] = true := by decide +kernel
theorem j23 : covers 15 [v10_0,v16_0] [v44_0] = true := by decide +kernel
theorem j24 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
theorem j25 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
theorem j26 : covers 15 [v12_0,v31_0] [v16_0] = true := by decide +kernel
theorem j27 : covers 15 [v12_0,v16_0] [v31_0] = true := by decide +kernel
theorem j28 : covers 15 [v11_0,v31_0] [v16_0] = true := by decide +kernel
theorem j29 : covers 15 [v11_0,v16_0] [v31_0] = true := by decide +kernel
theorem j30 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
theorem j31 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
theorem j32 : covers 15 [v31_0] [v16_0] = true := by decide +kernel
theorem j33 : covers 15 [v16_0] [v31_0] = true := by decide +kernel
def v58_0 : Nat := 8
theorem j34 : covers 15 [v58_0] [v16_0] = true := by decide +kernel
theorem j35 : covers 15 [v16_0] [v58_0] = true := by decide +kernel
def v61_0 : Nat := 8
theorem j36 : covers 15 [v58_0] [v61_0] = true := by decide +kernel
theorem j37 : covers 15 [v61_0] [v16_0] = true := by decide +kernel
theorem j38 : covers 15 [v16_0] [v61_0] = true := by decide +kernel
def v65_0 : Nat := 8
theorem j39 : covers 15 [v58_0] [v65_0] = true := by decide +kernel
theorem j40 : covers 15 [v65_0] [v16_0] = true := by decide +kernel
theorem j41 : covers 15 [v16_0] [v65_0] = true := by decide +kernel
end U8S13375ae4703106270829744203bd717df1f0152ad837fd421109bf4f55ff773b
namespace U9S72fcf0013fa3c1af536583bb51fe406e69a08e1f722f3016dbf01b0b062f30f8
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
def v31_0 : Nat := 0x7bde
theorem j15 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0] [v31_0] = true := by decide +kernel
theorem j16 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0,v27_0] [v31_0] = true := by decide +kernel
def v34_0 : Nat := 0x7bde
theorem j17 : covers 0xffff [v31_0] [v34_0] = true := by decide +kernel
theorem j18 : covers 0xffff [v9_0,v34_0] [v8_0] = true := by decide +kernel
theorem j19 : covers 0xffff [v9_0,v8_0] [v34_0] = true := by decide +kernel
theorem j20 : covers 0xffff [v10_0,v34_0] [v8_0] = true := by decide +kernel
theorem j21 : covers 0xffff [v10_0,v8_0] [v34_0] = true := by decide +kernel
theorem j22 : covers 0xffff [v4_0,v5_0,v34_0] [v8_0] = true := by decide +kernel
theorem j23 : covers 0xffff [v4_0,v5_0,v8_0] [v34_0] = true := by decide +kernel
theorem j24 : covers 0xffff [v6_0,v7_0,v34_0] [v8_0] = true := by decide +kernel
theorem j25 : covers 0xffff [v6_0,v7_0,v8_0] [v34_0] = true := by decide +kernel
def v44_0 : Nat := 0x7bde
theorem j26 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0] [v44_0] = true := by decide +kernel
theorem j27 : covers 0xffff [v10_0,v5_0,v4_0,v9_0,v7_0,v6_0,v27_0] [v44_0] = true := by decide +kernel
def v47_0 : Nat := 0x7bde
theorem j28 : covers 0xffff [v44_0] [v47_0] = true := by decide +kernel
theorem j29 : covers 0xffff [v9_0,v47_0] [v8_0] = true := by decide +kernel
theorem j30 : covers 0xffff [v9_0,v8_0] [v47_0] = true := by decide +kernel
def v51_0 : Nat := 0x7bde
theorem j31 : covers 0xffff [v44_0] [v51_0] = true := by decide +kernel
theorem j32 : covers 0xffff [v10_0,v51_0] [v8_0] = true := by decide +kernel
theorem j33 : covers 0xffff [v10_0,v8_0] [v51_0] = true := by decide +kernel
def v55_0 : Nat := 0x7bde
theorem j34 : covers 0xffff [v44_0] [v55_0] = true := by decide +kernel
theorem j35 : covers 0xffff [v4_0,v5_0,v55_0] [v8_0] = true := by decide +kernel
theorem j36 : covers 0xffff [v4_0,v5_0,v8_0] [v55_0] = true := by decide +kernel
def v59_0 : Nat := 0x7bde
theorem j37 : covers 0xffff [v44_0] [v59_0] = true := by decide +kernel
theorem j38 : covers 0xffff [v6_0,v7_0,v59_0] [v8_0] = true := by decide +kernel
theorem j39 : covers 0xffff [v6_0,v7_0,v8_0] [v59_0] = true := by decide +kernel
theorem j40 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j41 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j42 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j43 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j44 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j45 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j46 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j47 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j48 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j49 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j50 : covers 0xffff [v5_0,v34_0] [v8_0] = true := by decide +kernel
theorem j51 : covers 0xffff [v5_0,v8_0] [v34_0] = true := by decide +kernel
theorem j52 : covers 0xffff [v4_0,v34_0] [v8_0] = true := by decide +kernel
theorem j53 : covers 0xffff [v4_0,v8_0] [v34_0] = true := by decide +kernel
theorem j54 : covers 0xffff [v34_0] [v8_0] = true := by decide +kernel
theorem j55 : covers 0xffff [v8_0] [v34_0] = true := by decide +kernel
theorem j56 : covers 0xffff [v7_0,v34_0] [v8_0] = true := by decide +kernel
theorem j57 : covers 0xffff [v7_0,v8_0] [v34_0] = true := by decide +kernel
theorem j58 : covers 0xffff [v6_0,v34_0] [v8_0] = true := by decide +kernel
theorem j59 : covers 0xffff [v6_0,v8_0] [v34_0] = true := by decide +kernel
def v83_0 : Nat := 0x7bde
theorem j60 : covers 0xffff [v83_0] [v8_0] = true := by decide +kernel
theorem j61 : covers 0xffff [v8_0] [v83_0] = true := by decide +kernel
def v86_0 : Nat := 0x7bde
theorem j62 : covers 0xffff [v83_0] [v86_0] = true := by decide +kernel
theorem j63 : covers 0xffff [v86_0] [v8_0] = true := by decide +kernel
theorem j64 : covers 0xffff [v8_0] [v86_0] = true := by decide +kernel
def v90_0 : Nat := 0x7bde
theorem j65 : covers 0xffff [v83_0] [v90_0] = true := by decide +kernel
theorem j66 : covers 0xffff [v90_0] [v8_0] = true := by decide +kernel
theorem j67 : covers 0xffff [v8_0] [v90_0] = true := by decide +kernel
def v94_0 : Nat := 0x7bde
theorem j68 : covers 0xffff [v83_0] [v94_0] = true := by decide +kernel
theorem j69 : covers 0xffff [v94_0] [v8_0] = true := by decide +kernel
theorem j70 : covers 0xffff [v8_0] [v94_0] = true := by decide +kernel
def v98_0 : Nat := 0x7bde
theorem j71 : covers 0xffff [v83_0] [v98_0] = true := by decide +kernel
theorem j72 : covers 0xffff [v98_0] [v8_0] = true := by decide +kernel
theorem j73 : covers 0xffff [v8_0] [v98_0] = true := by decide +kernel
end U9S72fcf0013fa3c1af536583bb51fe406e69a08e1f722f3016dbf01b0b062f30f8
namespace U10S1f1a59b6218b1798e61b0a2d6974bdff98920692236ddde0316156bf0e673cdf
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
def v34_0 : Nat := 104
def v34_1 : Nat := 16
theorem j11 : covers 255 [v12_0,v10_0,v11_0,v3_0] [v34_0,v34_1] = false := by decide +kernel
theorem j12 : covers 255 [v12_0,v10_0,v11_0,v3_0,v30_0] [v34_0,v34_1] = true := by decide +kernel
def v37_0 : Nat := 120
theorem j13 : covers 255 [v34_0,v34_1] [v37_0] = true := by decide +kernel
theorem j14 : covers 255 [v3_0,v11_0,v37_0] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j15 : covers 255 [v3_0,v11_0,v3_0,v10_0,v12_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 16
theorem j16 : covers 255 [v34_0,v34_1] [v41_0] = true := by decide +kernel
theorem j17 : covers 255 [v3_0,v10_0,v12_0,v41_0] [v23_0] = true := by decide +kernel
theorem j18 : covers 255 [v3_0,v10_0,v12_0,v23_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 104
def v45_1 : Nat := 16
theorem j19 : covers 255 [v12_0,v10_0,v11_0,v3_0] [v45_0,v45_1] = false := by decide +kernel
theorem j20 : covers 255 [v12_0,v10_0,v11_0,v3_0,v30_0] [v45_0,v45_1] = true := by decide +kernel
def v48_0 : Nat := 120
theorem j21 : covers 255 [v45_0,v45_1] [v48_0] = true := by decide +kernel
theorem j22 : covers 255 [v3_0,v11_0,v48_0] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j23 : covers 255 [v3_0,v11_0,v3_0,v10_0,v12_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 16
theorem j24 : covers 255 [v45_0,v45_1] [v52_0] = true := by decide +kernel
theorem j25 : covers 255 [v3_0,v10_0,v12_0,v52_0] [v23_0] = true := by decide +kernel
theorem j26 : covers 255 [v3_0,v10_0,v12_0,v23_0] [v52_0] = true := by decide +kernel
theorem j27 : covers 255 [v37_0] [v13_0,v13_1,v13_2] = false := by decide +kernel
theorem j28 : covers 255 [v13_0,v13_1,v13_2] [v37_0] = true := by decide +kernel
theorem j29 : covers 255 [v11_0,v37_0] [v13_0,v13_1,v13_2] = false := by decide +kernel
theorem j30 : covers 255 [v11_0,v3_0,v10_0,v12_0] [v37_0] = true := by decide +kernel
theorem j31 : covers 255 [v3_0,v37_0] [v13_0,v13_1,v13_2] = false := by decide +kernel
theorem j32 : covers 255 [v3_0,v3_0,v10_0,v12_0] [v37_0] = true := by decide +kernel
theorem j33 : covers 255 [v41_0] [v23_0] = false := by decide +kernel
theorem j34 : covers 255 [v23_0] [v41_0] = false := by decide +kernel
theorem j35 : covers 255 [v10_0,v12_0,v41_0] [v23_0] = true := by decide +kernel
theorem j36 : covers 255 [v10_0,v12_0,v23_0] [v41_0] = true := by decide +kernel
theorem j37 : covers 255 [v3_0,v12_0,v41_0] [v23_0] = false := by decide +kernel
theorem j38 : covers 255 [v3_0,v12_0,v23_0] [v41_0] = false := by decide +kernel
theorem j39 : covers 255 [v3_0,v10_0,v41_0] [v23_0] = false := by decide +kernel
theorem j40 : covers 255 [v3_0,v10_0,v23_0] [v41_0] = true := by decide +kernel
def v70_0 : Nat := 106
def v70_1 : Nat := 108
def v70_2 : Nat := 16
theorem j41 : covers 255 [v70_0,v70_1,v70_2] [v12_0,v23_0,v10_0,v3_0] = true := by decide +kernel
theorem j42 : covers 255 [v12_0,v23_0,v10_0,v3_0] [v70_0,v70_1,v70_2] = true := by decide +kernel
def v73_0 : Nat := 122
def v73_1 : Nat := 124
theorem j43 : covers 255 [v70_0,v70_1,v70_2] [v73_0,v73_1] = true := by decide +kernel
theorem j44 : covers 255 [v73_0,v73_1] [v13_0,v13_1,v13_2] = true := by decide +kernel
theorem j45 : covers 255 [v13_0,v13_1,v13_2] [v73_0,v73_1] = true := by decide +kernel
def v77_0 : Nat := 110
theorem j46 : covers 255 [v70_0,v70_1,v70_2] [v77_0] = true := by decide +kernel
theorem j47 : covers 255 [v77_0] [v23_0] = true := by decide +kernel
theorem j48 : covers 255 [v23_0] [v77_0] = true := by decide +kernel
end U10S1f1a59b6218b1798e61b0a2d6974bdff98920692236ddde0316156bf0e673cdf
namespace U11S01539368f453a5cbd880a384b227a48c669c78888a4a6898d1e2d6407b38dd00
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
def v39_0 : Nat := 2
theorem j10 : covers 15 [v25_0,v26_0] [v39_0] = false := by decide +kernel
theorem j11 : covers 15 [v25_0,v26_0,v35_0] [v39_0] = true := by decide +kernel
def v42_0 : Nat := 2
theorem j12 : covers 15 [v39_0] [v42_0] = true := by decide +kernel
theorem j13 : covers 15 [v25_0,v26_0,v42_0] [v27_0] = true := by decide +kernel
theorem j14 : covers 15 [v25_0,v26_0,v27_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 2
theorem j15 : covers 15 [v25_0,v26_0] [v46_0] = false := by decide +kernel
theorem j16 : covers 15 [v25_0,v26_0,v35_0] [v46_0] = true := by decide +kernel
def v49_0 : Nat := 2
theorem j17 : covers 15 [v46_0] [v49_0] = true := by decide +kernel
theorem j18 : covers 15 [v25_0,v26_0,v49_0] [v27_0] = true := by decide +kernel
theorem j19 : covers 15 [v25_0,v26_0,v27_0] [v49_0] = true := by decide +kernel
theorem j20 : covers 15 [v42_0] [v27_0] = false := by decide +kernel
theorem j21 : covers 15 [v27_0] [v42_0] = false := by decide +kernel
theorem j22 : covers 15 [v26_0,v42_0] [v27_0] = false := by decide +kernel
theorem j23 : covers 15 [v26_0,v27_0] [v42_0] = false := by decide +kernel
theorem j24 : covers 15 [v25_0,v42_0] [v27_0] = false := by decide +kernel
theorem j25 : covers 15 [v25_0,v27_0] [v42_0] = false := by decide +kernel
def v59_0 : Nat := 14
theorem j26 : covers 15 [v59_0] [v27_0] = true := by decide +kernel
theorem j27 : covers 15 [v27_0] [v59_0] = true := by decide +kernel
def v62_0 : Nat := 14
theorem j28 : covers 15 [v59_0] [v62_0] = true := by decide +kernel
theorem j29 : covers 15 [v62_0] [v27_0] = true := by decide +kernel
theorem j30 : covers 15 [v27_0] [v62_0] = true := by decide +kernel
end U11S01539368f453a5cbd880a384b227a48c669c78888a4a6898d1e2d6407b38dd00
namespace U12Sbd619c306a168e87cee7aa13bf53313e9142161b2ecd196980d93297a4ede95e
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
def v25_0 : Nat := 10
def v25_1 : Nat := 12
theorem j12 : covers 15 [v7_0,v8_0,v5_0,v2_0] [v25_0,v25_1] = true := by decide +kernel
theorem j13 : covers 15 [v7_0,v8_0,v5_0,v2_0,v21_0] [v25_0,v25_1] = true := by decide +kernel
def v28_0 : Nat := 10
theorem j14 : covers 15 [v25_0,v25_1] [v28_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v7_0,v28_0] [v8_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v7_0,v8_0] [v28_0] = true := by decide +kernel
def v32_0 : Nat := 6
theorem j17 : covers 15 [v25_0,v25_1] [v32_0] = true := by decide +kernel
theorem j18 : covers 15 [v8_0,v32_0] [v6_0] = true := by decide +kernel
theorem j19 : covers 15 [v8_0,v6_0] [v32_0] = true := by decide +kernel
theorem j20 : covers 15 [v5_0,v32_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 15 [v5_0,v6_0] [v32_0] = true := by decide +kernel
def v38_0 : Nat := 10
def v38_1 : Nat := 12
theorem j22 : covers 15 [v7_0,v8_0,v5_0,v2_0] [v38_0,v38_1] = true := by decide +kernel
theorem j23 : covers 15 [v7_0,v8_0,v5_0,v2_0,v21_0] [v38_0,v38_1] = true := by decide +kernel
def v41_0 : Nat := 10
theorem j24 : covers 15 [v38_0,v38_1] [v41_0] = true := by decide +kernel
theorem j25 : covers 15 [v2_0,v7_0,v41_0] [v8_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v7_0,v8_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 6
theorem j27 : covers 15 [v38_0,v38_1] [v45_0] = true := by decide +kernel
theorem j28 : covers 15 [v8_0,v45_0] [v6_0] = true := by decide +kernel
theorem j29 : covers 15 [v8_0,v6_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 6
theorem j30 : covers 15 [v38_0,v38_1] [v49_0] = true := by decide +kernel
theorem j31 : covers 15 [v5_0,v49_0] [v6_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0,v6_0] [v49_0] = true := by decide +kernel
theorem j33 : covers 15 [v28_0] [v8_0] = true := by decide +kernel
theorem j34 : covers 15 [v8_0] [v28_0] = true := by decide +kernel
theorem j35 : covers 15 [v7_0,v28_0] [v8_0] = true := by decide +kernel
theorem j36 : covers 15 [v7_0,v8_0] [v28_0] = true := by decide +kernel
theorem j37 : covers 15 [v2_0,v28_0] [v8_0] = true := by decide +kernel
theorem j38 : covers 15 [v2_0,v8_0] [v28_0] = true := by decide +kernel
theorem j39 : covers 15 [v32_0] [v6_0] = true := by decide +kernel
theorem j40 : covers 15 [v6_0] [v32_0] = true := by decide +kernel
theorem j41 : covers 15 [v32_0] [v6_0] = true := by decide +kernel
theorem j42 : covers 15 [v6_0] [v32_0] = true := by decide +kernel
theorem j43 : covers 15 [v32_0] [v6_0] = true := by decide +kernel
theorem j44 : covers 15 [v6_0] [v32_0] = true := by decide +kernel
theorem j45 : covers 15 [v32_0] [v6_0] = true := by decide +kernel
theorem j46 : covers 15 [v6_0] [v32_0] = true := by decide +kernel
def v67_0 : Nat := 10
def v67_1 : Nat := 12
theorem j47 : covers 15 [v67_0,v67_1] [v8_0,v6_0] = true := by decide +kernel
theorem j48 : covers 15 [v8_0,v6_0] [v67_0,v67_1] = true := by decide +kernel
def v70_0 : Nat := 10
theorem j49 : covers 15 [v67_0,v67_1] [v70_0] = true := by decide +kernel
theorem j50 : covers 15 [v70_0] [v8_0] = true := by decide +kernel
theorem j51 : covers 15 [v8_0] [v70_0] = true := by decide +kernel
def v74_0 : Nat := 6
theorem j52 : covers 15 [v67_0,v67_1] [v74_0] = true := by decide +kernel
theorem j53 : covers 15 [v74_0] [v6_0] = true := by decide +kernel
theorem j54 : covers 15 [v6_0] [v74_0] = true := by decide +kernel
def v78_0 : Nat := 6
theorem j55 : covers 15 [v67_0,v67_1] [v78_0] = true := by decide +kernel
theorem j56 : covers 15 [v78_0] [v6_0] = true := by decide +kernel
theorem j57 : covers 15 [v6_0] [v78_0] = true := by decide +kernel
end U12Sbd619c306a168e87cee7aa13bf53313e9142161b2ecd196980d93297a4ede95e
namespace U13S7d89f001006b01741631430a3de3829f1955dd900f28dc1d6036f5c304931471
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
def v22_0 : Nat := 6
theorem j12 : covers 15 [v3_0,v4_0,v5_0] [v22_0] = true := by decide +kernel
theorem j13 : covers 15 [v3_0,v4_0,v5_0,v18_0] [v22_0] = true := by decide +kernel
def v25_0 : Nat := 6
theorem j14 : covers 15 [v22_0] [v25_0] = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v25_0] [v6_0] = true := by decide +kernel
theorem j16 : covers 15 [v3_0,v6_0] [v25_0] = true := by decide +kernel
theorem j17 : covers 15 [v3_0,v4_0,v25_0] [v6_0] = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v4_0,v6_0] [v25_0] = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v5_0,v25_0] [v6_0] = true := by decide +kernel
theorem j20 : covers 15 [v3_0,v5_0,v6_0] [v25_0] = true := by decide +kernel
def v33_0 : Nat := 6
theorem j21 : covers 15 [v3_0,v4_0,v5_0] [v33_0] = true := by decide +kernel
theorem j22 : covers 15 [v3_0,v4_0,v5_0,v18_0] [v33_0] = true := by decide +kernel
def v36_0 : Nat := 6
theorem j23 : covers 15 [v33_0] [v36_0] = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v36_0] [v6_0] = true := by decide +kernel
theorem j25 : covers 15 [v3_0,v6_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 6
theorem j26 : covers 15 [v33_0] [v40_0] = true := by decide +kernel
theorem j27 : covers 15 [v3_0,v4_0,v40_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 15 [v3_0,v4_0,v6_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 6
theorem j29 : covers 15 [v33_0] [v44_0] = true := by decide +kernel
theorem j30 : covers 15 [v3_0,v5_0,v44_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 15 [v3_0,v5_0,v6_0] [v44_0] = true := by decide +kernel
theorem j32 : covers 15 [v25_0] [v6_0] = true := by decide +kernel
theorem j33 : covers 15 [v6_0] [v25_0] = true := by decide +kernel
theorem j34 : covers 15 [v25_0] [v6_0] = true := by decide +kernel
theorem j35 : covers 15 [v6_0] [v25_0] = true := by decide +kernel
theorem j36 : covers 15 [v25_0] [v6_0] = true := by decide +kernel
theorem j37 : covers 15 [v6_0] [v25_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0,v25_0] [v6_0] = true := by decide +kernel
theorem j39 : covers 15 [v4_0,v6_0] [v25_0] = true := by decide +kernel
theorem j40 : covers 15 [v3_0,v25_0] [v6_0] = true := by decide +kernel
theorem j41 : covers 15 [v3_0,v6_0] [v25_0] = true := by decide +kernel
theorem j42 : covers 15 [v25_0] [v6_0] = true := by decide +kernel
theorem j43 : covers 15 [v6_0] [v25_0] = true := by decide +kernel
theorem j44 : covers 15 [v5_0,v25_0] [v6_0] = true := by decide +kernel
theorem j45 : covers 15 [v5_0,v6_0] [v25_0] = true := by decide +kernel
theorem j46 : covers 15 [v3_0,v25_0] [v6_0] = true := by decide +kernel
theorem j47 : covers 15 [v3_0,v6_0] [v25_0] = true := by decide +kernel
def v64_0 : Nat := 6
theorem j48 : covers 15 [v64_0] [v6_0] = true := by decide +kernel
theorem j49 : covers 15 [v6_0] [v64_0] = true := by decide +kernel
def v67_0 : Nat := 6
theorem j50 : covers 15 [v64_0] [v67_0] = true := by decide +kernel
theorem j51 : covers 15 [v67_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 15 [v6_0] [v67_0] = true := by decide +kernel
def v71_0 : Nat := 6
theorem j53 : covers 15 [v64_0] [v71_0] = true := by decide +kernel
theorem j54 : covers 15 [v71_0] [v6_0] = true := by decide +kernel
theorem j55 : covers 15 [v6_0] [v71_0] = true := by decide +kernel
def v75_0 : Nat := 6
theorem j56 : covers 15 [v64_0] [v75_0] = true := by decide +kernel
theorem j57 : covers 15 [v75_0] [v6_0] = true := by decide +kernel
theorem j58 : covers 15 [v6_0] [v75_0] = true := by decide +kernel
end U13S7d89f001006b01741631430a3de3829f1955dd900f28dc1d6036f5c304931471
namespace U14S0eea856e805cac99c7e63549204737fc1ac0b4301ce536ab03bc0f4363fcac6d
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
def v24_0 : Nat := 8
theorem j10 : covers 15 [v10_0,v4_0] [v24_0] = false := by decide +kernel
theorem j11 : covers 15 [v10_0,v4_0,v20_0] [v24_0] = true := by decide +kernel
def v27_0 : Nat := 8
theorem j12 : covers 15 [v24_0] [v27_0] = true := by decide +kernel
theorem j13 : covers 15 [v4_0,v10_0,v27_0] [v11_0] = true := by decide +kernel
theorem j14 : covers 15 [v4_0,v10_0,v11_0] [v27_0] = true := by decide +kernel
theorem j15 : covers 15 [v4_0,v10_0,v27_0] [v6_0] = true := by decide +kernel
theorem j16 : covers 15 [v4_0,v10_0,v6_0] [v27_0] = true := by decide +kernel
def v33_0 : Nat := 8
theorem j17 : covers 15 [v10_0,v4_0] [v33_0] = false := by decide +kernel
theorem j18 : covers 15 [v10_0,v4_0,v20_0] [v33_0] = true := by decide +kernel
def v36_0 : Nat := 8
theorem j19 : covers 15 [v33_0] [v36_0] = true := by decide +kernel
theorem j20 : covers 15 [v4_0,v10_0,v36_0] [v11_0] = true := by decide +kernel
theorem j21 : covers 15 [v4_0,v10_0,v11_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 8
theorem j22 : covers 15 [v33_0] [v40_0] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v10_0,v40_0] [v6_0] = true := by decide +kernel
theorem j24 : covers 15 [v4_0,v10_0,v6_0] [v40_0] = true := by decide +kernel
theorem j25 : covers 15 [v27_0] [v11_0] = false := by decide +kernel
theorem j26 : covers 15 [v11_0] [v27_0] = false := by decide +kernel
theorem j27 : covers 15 [v10_0,v27_0] [v11_0] = false := by decide +kernel
theorem j28 : covers 15 [v10_0,v11_0] [v27_0] = false := by decide +kernel
theorem j29 : covers 15 [v4_0,v27_0] [v11_0] = false := by decide +kernel
theorem j30 : covers 15 [v4_0,v11_0] [v27_0] = false := by decide +kernel
theorem j31 : covers 15 [v27_0] [v6_0] = false := by decide +kernel
theorem j32 : covers 15 [v6_0] [v27_0] = false := by decide +kernel
theorem j33 : covers 15 [v10_0,v27_0] [v6_0] = false := by decide +kernel
theorem j34 : covers 15 [v10_0,v6_0] [v27_0] = false := by decide +kernel
theorem j35 : covers 15 [v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j36 : covers 15 [v4_0,v6_0] [v27_0] = true := by decide +kernel
def v56_0 : Nat := 2
def v56_1 : Nat := 12
theorem j37 : covers 15 [v56_0,v56_1] [v11_0,v6_0] = true := by decide +kernel
theorem j38 : covers 15 [v11_0,v6_0] [v56_0,v56_1] = true := by decide +kernel
def v59_0 : Nat := 14
theorem j39 : covers 15 [v56_0,v56_1] [v59_0] = true := by decide +kernel
theorem j40 : covers 15 [v59_0] [v11_0] = true := by decide +kernel
theorem j41 : covers 15 [v11_0] [v59_0] = true := by decide +kernel
def v63_0 : Nat := 12
theorem j42 : covers 15 [v56_0,v56_1] [v63_0] = true := by decide +kernel
theorem j43 : covers 15 [v63_0] [v6_0] = true := by decide +kernel
theorem j44 : covers 15 [v6_0] [v63_0] = true := by decide +kernel
end U14S0eea856e805cac99c7e63549204737fc1ac0b4301ce536ab03bc0f4363fcac6d
namespace U15Seeb60420e67a754383a7465c41db8fe04560a6f4bb2cee90311d34299228141a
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
def v39_0 : Nat := 14
theorem j15 : covers 15 [v17_0,v18_0,v16_0,v15_0] [v39_0] = true := by decide +kernel
theorem j16 : covers 15 [v17_0,v18_0,v16_0,v15_0,v35_0] [v39_0] = true := by decide +kernel
def v42_0 : Nat := 14
theorem j17 : covers 15 [v39_0] [v42_0] = true := by decide +kernel
theorem j18 : covers 15 [v15_0,v42_0] [v19_0] = true := by decide +kernel
theorem j19 : covers 15 [v15_0,v19_0] [v42_0] = true := by decide +kernel
theorem j20 : covers 15 [v16_0,v42_0] [v19_0] = true := by decide +kernel
theorem j21 : covers 15 [v16_0,v19_0] [v42_0] = true := by decide +kernel
theorem j22 : covers 15 [v17_0,v42_0] [v19_0] = true := by decide +kernel
theorem j23 : covers 15 [v17_0,v19_0] [v42_0] = true := by decide +kernel
theorem j24 : covers 15 [v18_0,v42_0] [v19_0] = true := by decide +kernel
theorem j25 : covers 15 [v18_0,v19_0] [v42_0] = true := by decide +kernel
def v52_0 : Nat := 14
theorem j26 : covers 15 [v17_0,v18_0,v16_0,v15_0] [v52_0] = true := by decide +kernel
theorem j27 : covers 15 [v17_0,v18_0,v16_0,v15_0,v35_0] [v52_0] = true := by decide +kernel
def v55_0 : Nat := 14
theorem j28 : covers 15 [v52_0] [v55_0] = true := by decide +kernel
theorem j29 : covers 15 [v15_0,v55_0] [v19_0] = true := by decide +kernel
theorem j30 : covers 15 [v15_0,v19_0] [v55_0] = true := by decide +kernel
def v59_0 : Nat := 14
theorem j31 : covers 15 [v52_0] [v59_0] = true := by decide +kernel
theorem j32 : covers 15 [v16_0,v59_0] [v19_0] = true := by decide +kernel
theorem j33 : covers 15 [v16_0,v19_0] [v59_0] = true := by decide +kernel
def v63_0 : Nat := 14
theorem j34 : covers 15 [v52_0] [v63_0] = true := by decide +kernel
theorem j35 : covers 15 [v17_0,v63_0] [v19_0] = true := by decide +kernel
theorem j36 : covers 15 [v17_0,v19_0] [v63_0] = true := by decide +kernel
def v67_0 : Nat := 14
theorem j37 : covers 15 [v52_0] [v67_0] = true := by decide +kernel
theorem j38 : covers 15 [v18_0,v67_0] [v19_0] = true := by decide +kernel
theorem j39 : covers 15 [v18_0,v19_0] [v67_0] = true := by decide +kernel
theorem j40 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j41 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j42 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j43 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j44 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j45 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j46 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j47 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j48 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j49 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j50 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j51 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j52 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j53 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
theorem j54 : covers 15 [v42_0] [v19_0] = true := by decide +kernel
theorem j55 : covers 15 [v19_0] [v42_0] = true := by decide +kernel
def v87_0 : Nat := 14
theorem j56 : covers 15 [v87_0] [v19_0] = true := by decide +kernel
theorem j57 : covers 15 [v19_0] [v87_0] = true := by decide +kernel
def v90_0 : Nat := 14
theorem j58 : covers 15 [v87_0] [v90_0] = true := by decide +kernel
theorem j59 : covers 15 [v90_0] [v19_0] = true := by decide +kernel
theorem j60 : covers 15 [v19_0] [v90_0] = true := by decide +kernel
def v94_0 : Nat := 14
theorem j61 : covers 15 [v87_0] [v94_0] = true := by decide +kernel
theorem j62 : covers 15 [v94_0] [v19_0] = true := by decide +kernel
theorem j63 : covers 15 [v19_0] [v94_0] = true := by decide +kernel
def v98_0 : Nat := 14
theorem j64 : covers 15 [v87_0] [v98_0] = true := by decide +kernel
theorem j65 : covers 15 [v98_0] [v19_0] = true := by decide +kernel
theorem j66 : covers 15 [v19_0] [v98_0] = true := by decide +kernel
def v102_0 : Nat := 14
theorem j67 : covers 15 [v87_0] [v102_0] = true := by decide +kernel
theorem j68 : covers 15 [v102_0] [v19_0] = true := by decide +kernel
theorem j69 : covers 15 [v19_0] [v102_0] = true := by decide +kernel
end U15Seeb60420e67a754383a7465c41db8fe04560a6f4bb2cee90311d34299228141a
namespace U16Sf3af939f8da419a736b8b961ff96cff6ea1494176841fd21584f136d6da7d6a4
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
def v29_0 : Nat := 2
def v29_1 : Nat := 32
theorem j18 : covers 127 [v6_0,v2_0] [v29_0,v29_1] = false := by decide +kernel
theorem j19 : covers 127 [v6_0,v2_0,v25_0] [v29_0,v29_1] = true := by decide +kernel
def v32_0 : Nat := 2
theorem j20 : covers 127 [v29_0,v29_1] [v32_0] = true := by decide +kernel
theorem j21 : covers 127 [v2_0,v32_0] [v6_0] = true := by decide +kernel
theorem j22 : covers 127 [v2_0,v6_0] [v32_0] = true := by decide +kernel
def v36_0 : Nat := 32
theorem j23 : covers 127 [v29_0,v29_1] [v36_0] = true := by decide +kernel
theorem j24 : covers 127 [v6_0,v36_0] [v7_0] = true := by decide +kernel
theorem j25 : covers 127 [v6_0,v7_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 2
def v40_1 : Nat := 32
theorem j26 : covers 127 [v6_0,v2_0] [v40_0,v40_1] = false := by decide +kernel
theorem j27 : covers 127 [v6_0,v2_0,v25_0] [v40_0,v40_1] = true := by decide +kernel
def v43_0 : Nat := 2
theorem j28 : covers 127 [v40_0,v40_1] [v43_0] = true := by decide +kernel
theorem j29 : covers 127 [v2_0,v43_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 127 [v2_0,v6_0] [v43_0] = true := by decide +kernel
def v47_0 : Nat := 32
theorem j31 : covers 127 [v40_0,v40_1] [v47_0] = true := by decide +kernel
theorem j32 : covers 127 [v6_0,v47_0] [v7_0] = true := by decide +kernel
theorem j33 : covers 127 [v6_0,v7_0] [v47_0] = true := by decide +kernel
theorem j34 : covers 127 [v32_0] [v6_0] = true := by decide +kernel
theorem j35 : covers 127 [v6_0] [v32_0] = true := by decide +kernel
theorem j36 : covers 127 [v32_0] [v6_0] = true := by decide +kernel
theorem j37 : covers 127 [v6_0] [v32_0] = true := by decide +kernel
theorem j38 : covers 127 [v36_0] [v7_0] = true := by decide +kernel
theorem j39 : covers 127 [v7_0] [v36_0] = true := by decide +kernel
theorem j40 : covers 127 [v36_0] [v7_0] = true := by decide +kernel
theorem j41 : covers 127 [v7_0] [v36_0] = true := by decide +kernel
def v59_0 : Nat := 2
def v59_1 : Nat := 32
theorem j42 : covers 127 [v59_0,v59_1] [v7_0,v6_0] = true := by decide +kernel
theorem j43 : covers 127 [v7_0,v6_0] [v59_0,v59_1] = true := by decide +kernel
def v62_0 : Nat := 2
theorem j44 : covers 127 [v59_0,v59_1] [v62_0] = true := by decide +kernel
theorem j45 : covers 127 [v62_0] [v6_0] = true := by decide +kernel
theorem j46 : covers 127 [v6_0] [v62_0] = true := by decide +kernel
def v66_0 : Nat := 32
theorem j47 : covers 127 [v59_0,v59_1] [v66_0] = true := by decide +kernel
theorem j48 : covers 127 [v66_0] [v7_0] = true := by decide +kernel
theorem j49 : covers 127 [v7_0] [v66_0] = true := by decide +kernel
end U16Sf3af939f8da419a736b8b961ff96cff6ea1494176841fd21584f136d6da7d6a4
namespace U17S324ba6ce8d0c91b1dc4277fb30d3d1c207a32b8490f05604fa73c4a202876f12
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
def v21_0 : Nat := 10
theorem j9 : covers 15 [v4_0,v2_0,v3_0] [v21_0] = true := by decide +kernel
theorem j10 : covers 15 [v4_0,v2_0,v3_0,v17_0] [v21_0] = true := by decide +kernel
def v24_0 : Nat := 10
theorem j11 : covers 15 [v21_0] [v24_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v3_0,v24_0] [v5_0] = true := by decide +kernel
theorem j13 : covers 15 [v2_0,v3_0,v5_0] [v24_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v4_0,v24_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v4_0,v5_0] [v24_0] = true := by decide +kernel
def v30_0 : Nat := 10
theorem j16 : covers 15 [v4_0,v2_0,v3_0] [v30_0] = true := by decide +kernel
theorem j17 : covers 15 [v4_0,v2_0,v3_0,v17_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 10
theorem j18 : covers 15 [v30_0] [v33_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v3_0,v33_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v3_0,v5_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 10
theorem j21 : covers 15 [v30_0] [v37_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v4_0,v37_0] [v5_0] = true := by decide +kernel
theorem j23 : covers 15 [v2_0,v4_0,v5_0] [v37_0] = true := by decide +kernel
theorem j24 : covers 15 [v24_0] [v5_0] = true := by decide +kernel
theorem j25 : covers 15 [v5_0] [v24_0] = true := by decide +kernel
theorem j26 : covers 15 [v3_0,v24_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v3_0,v5_0] [v24_0] = true := by decide +kernel
theorem j28 : covers 15 [v2_0,v24_0] [v5_0] = true := by decide +kernel
theorem j29 : covers 15 [v2_0,v5_0] [v24_0] = true := by decide +kernel
theorem j30 : covers 15 [v24_0] [v5_0] = true := by decide +kernel
theorem j31 : covers 15 [v5_0] [v24_0] = true := by decide +kernel
theorem j32 : covers 15 [v4_0,v24_0] [v5_0] = true := by decide +kernel
theorem j33 : covers 15 [v4_0,v5_0] [v24_0] = true := by decide +kernel
theorem j34 : covers 15 [v2_0,v24_0] [v5_0] = true := by decide +kernel
theorem j35 : covers 15 [v2_0,v5_0] [v24_0] = true := by decide +kernel
def v53_0 : Nat := 10
theorem j36 : covers 15 [v53_0] [v5_0] = true := by decide +kernel
theorem j37 : covers 15 [v5_0] [v53_0] = true := by decide +kernel
def v56_0 : Nat := 10
theorem j38 : covers 15 [v53_0] [v56_0] = true := by decide +kernel
theorem j39 : covers 15 [v56_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v5_0] [v56_0] = true := by decide +kernel
def v60_0 : Nat := 10
theorem j41 : covers 15 [v53_0] [v60_0] = true := by decide +kernel
theorem j42 : covers 15 [v60_0] [v5_0] = true := by decide +kernel
theorem j43 : covers 15 [v5_0] [v60_0] = true := by decide +kernel
end U17S324ba6ce8d0c91b1dc4277fb30d3d1c207a32b8490f05604fa73c4a202876f12
namespace U18Sd19c7eec5f1bda6ccf0466faa696fcf6a09c6da482b936ebe9a2f57375084fa8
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
def v37_0 : Nat := 2
theorem j14 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0] [v37_0] = true := by decide +kernel
theorem j15 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0,v33_0] [v37_0] = true := by decide +kernel
def v40_0 : Nat := 2
theorem j16 : covers 15 [v37_0] [v40_0] = true := by decide +kernel
theorem j17 : covers 15 [v4_0,v5_0,v6_0,v7_0,v40_0] [v10_0] = true := by decide +kernel
theorem j18 : covers 15 [v4_0,v5_0,v6_0,v7_0,v10_0] [v40_0] = true := by decide +kernel
theorem j19 : covers 15 [v16_0,v40_0] [v10_0] = true := by decide +kernel
theorem j20 : covers 15 [v16_0,v10_0] [v40_0] = true := by decide +kernel
theorem j21 : covers 15 [v17_0,v40_0] [v10_0] = true := by decide +kernel
theorem j22 : covers 15 [v17_0,v10_0] [v40_0] = true := by decide +kernel
def v48_0 : Nat := 2
theorem j23 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0] [v48_0] = true := by decide +kernel
theorem j24 : covers 15 [v16_0,v17_0,v4_0,v5_0,v6_0,v7_0,v33_0] [v48_0] = true := by decide +kernel
def v51_0 : Nat := 2
theorem j25 : covers 15 [v48_0] [v51_0] = true := by decide +kernel
theorem j26 : covers 15 [v4_0,v5_0,v6_0,v7_0,v51_0] [v10_0] = true := by decide +kernel
theorem j27 : covers 15 [v4_0,v5_0,v6_0,v7_0,v10_0] [v51_0] = true := by decide +kernel
def v55_0 : Nat := 2
theorem j28 : covers 15 [v48_0] [v55_0] = true := by decide +kernel
theorem j29 : covers 15 [v16_0,v55_0] [v10_0] = true := by decide +kernel
theorem j30 : covers 15 [v16_0,v10_0] [v55_0] = true := by decide +kernel
def v59_0 : Nat := 2
theorem j31 : covers 15 [v48_0] [v59_0] = true := by decide +kernel
theorem j32 : covers 15 [v17_0,v59_0] [v10_0] = true := by decide +kernel
theorem j33 : covers 15 [v17_0,v10_0] [v59_0] = true := by decide +kernel
theorem j34 : covers 15 [v40_0] [v10_0] = true := by decide +kernel
theorem j35 : covers 15 [v10_0] [v40_0] = true := by decide +kernel
theorem j36 : covers 15 [v5_0,v6_0,v7_0,v40_0] [v10_0] = true := by decide +kernel
theorem j37 : covers 15 [v5_0,v6_0,v7_0,v10_0] [v40_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0,v6_0,v7_0,v40_0] [v10_0] = true := by decide +kernel
theorem j39 : covers 15 [v4_0,v6_0,v7_0,v10_0] [v40_0] = true := by decide +kernel
theorem j40 : covers 15 [v4_0,v5_0,v7_0,v40_0] [v10_0] = true := by decide +kernel
theorem j41 : covers 15 [v4_0,v5_0,v7_0,v10_0] [v40_0] = true := by decide +kernel
theorem j42 : covers 15 [v4_0,v5_0,v6_0,v40_0] [v10_0] = true := by decide +kernel
theorem j43 : covers 15 [v4_0,v5_0,v6_0,v10_0] [v40_0] = true := by decide +kernel
theorem j44 : covers 15 [v40_0] [v10_0] = true := by decide +kernel
theorem j45 : covers 15 [v10_0] [v40_0] = true := by decide +kernel
theorem j46 : covers 15 [v40_0] [v10_0] = true := by decide +kernel
theorem j47 : covers 15 [v10_0] [v40_0] = true := by decide +kernel
theorem j48 : covers 15 [v40_0] [v10_0] = true := by decide +kernel
theorem j49 : covers 15 [v10_0] [v40_0] = true := by decide +kernel
theorem j50 : covers 15 [v40_0] [v10_0] = true := by decide +kernel
theorem j51 : covers 15 [v10_0] [v40_0] = true := by decide +kernel
def v81_0 : Nat := 2
theorem j52 : covers 15 [v81_0] [v10_0] = true := by decide +kernel
theorem j53 : covers 15 [v10_0] [v81_0] = true := by decide +kernel
def v84_0 : Nat := 2
theorem j54 : covers 15 [v81_0] [v84_0] = true := by decide +kernel
theorem j55 : covers 15 [v84_0] [v10_0] = true := by decide +kernel
theorem j56 : covers 15 [v10_0] [v84_0] = true := by decide +kernel
def v88_0 : Nat := 2
theorem j57 : covers 15 [v81_0] [v88_0] = true := by decide +kernel
theorem j58 : covers 15 [v88_0] [v10_0] = true := by decide +kernel
theorem j59 : covers 15 [v10_0] [v88_0] = true := by decide +kernel
def v92_0 : Nat := 2
theorem j60 : covers 15 [v81_0] [v92_0] = true := by decide +kernel
theorem j61 : covers 15 [v92_0] [v10_0] = true := by decide +kernel
theorem j62 : covers 15 [v10_0] [v92_0] = true := by decide +kernel
end U18Sd19c7eec5f1bda6ccf0466faa696fcf6a09c6da482b936ebe9a2f57375084fa8
namespace U19S98ad8548b432059e6357b56db9a996c3041038bac5796e53ec42cb6db25571a3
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
def v34_0 : Nat := 36
def v34_1 : Nat := 72
theorem j15 : covers 127 [v3_0,v4_0,v10_0,v13_0] [v34_0,v34_1] = true := by decide +kernel
theorem j16 : covers 127 [v3_0,v4_0,v10_0,v13_0,v30_0] [v34_0,v34_1] = true := by decide +kernel
def v37_0 : Nat := 36
theorem j17 : covers 127 [v34_0,v34_1] [v37_0] = true := by decide +kernel
theorem j18 : covers 127 [v10_0,v13_0,v37_0] [v3_0] = true := by decide +kernel
theorem j19 : covers 127 [v10_0,v13_0,v3_0] [v37_0] = true := by decide +kernel
theorem j20 : covers 127 [v10_0,v13_0,v4_0,v37_0] [v3_0] = true := by decide +kernel
theorem j21 : covers 127 [v10_0,v13_0,v4_0,v3_0] [v37_0] = true := by decide +kernel
def v43_0 : Nat := 108
theorem j22 : covers 127 [v34_0,v34_1] [v43_0] = true := by decide +kernel
theorem j23 : covers 127 [v10_0,v13_0,v43_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 127 [v10_0,v13_0,v4_0] [v43_0] = true := by decide +kernel
theorem j25 : covers 127 [v10_0,v13_0,v3_0,v43_0] [v4_0] = true := by decide +kernel
theorem j26 : covers 127 [v10_0,v13_0,v3_0,v4_0] [v43_0] = true := by decide +kernel
def v49_0 : Nat := 36
def v49_1 : Nat := 72
theorem j27 : covers 127 [v3_0,v4_0,v10_0,v13_0] [v49_0,v49_1] = true := by decide +kernel
theorem j28 : covers 127 [v3_0,v4_0,v10_0,v13_0,v30_0] [v49_0,v49_1] = true := by decide +kernel
def v52_0 : Nat := 36
theorem j29 : covers 127 [v49_0,v49_1] [v52_0] = true := by decide +kernel
theorem j30 : covers 127 [v10_0,v13_0,v52_0] [v3_0] = true := by decide +kernel
theorem j31 : covers 127 [v10_0,v13_0,v3_0] [v52_0] = true := by decide +kernel
def v56_0 : Nat := 108
theorem j32 : covers 127 [v49_0,v49_1] [v56_0] = true := by decide +kernel
theorem j33 : covers 127 [v10_0,v13_0,v56_0] [v4_0] = true := by decide +kernel
theorem j34 : covers 127 [v10_0,v13_0,v4_0] [v56_0] = true := by decide +kernel
def v60_0 : Nat := 108
theorem j35 : covers 127 [v49_0,v49_1] [v60_0] = true := by decide +kernel
theorem j36 : covers 127 [v10_0,v13_0,v3_0,v60_0] [v4_0] = true := by decide +kernel
theorem j37 : covers 127 [v10_0,v13_0,v3_0,v4_0] [v60_0] = true := by decide +kernel
def v64_0 : Nat := 36
theorem j38 : covers 127 [v49_0,v49_1] [v64_0] = true := by decide +kernel
theorem j39 : covers 127 [v10_0,v13_0,v4_0,v64_0] [v3_0] = true := by decide +kernel
theorem j40 : covers 127 [v10_0,v13_0,v4_0,v3_0] [v64_0] = true := by decide +kernel
theorem j41 : covers 127 [v37_0] [v3_0] = false := by decide +kernel
theorem j42 : covers 127 [v3_0] [v37_0] = false := by decide +kernel
theorem j43 : covers 127 [v13_0,v37_0] [v3_0] = false := by decide +kernel
theorem j44 : covers 127 [v13_0,v3_0] [v37_0] = false := by decide +kernel
theorem j45 : covers 127 [v10_0,v37_0] [v3_0] = true := by decide +kernel
theorem j46 : covers 127 [v10_0,v3_0] [v37_0] = true := by decide +kernel
theorem j47 : covers 127 [v43_0] [v4_0] = true := by decide +kernel
theorem j48 : covers 127 [v4_0] [v43_0] = true := by decide +kernel
theorem j49 : covers 127 [v13_0,v43_0] [v4_0] = true := by decide +kernel
theorem j50 : covers 127 [v13_0,v4_0] [v43_0] = true := by decide +kernel
theorem j51 : covers 127 [v10_0,v43_0] [v4_0] = true := by decide +kernel
theorem j52 : covers 127 [v10_0,v4_0] [v43_0] = true := by decide +kernel
theorem j53 : covers 127 [v43_0] [v4_0] = true := by decide +kernel
theorem j54 : covers 127 [v4_0] [v43_0] = true := by decide +kernel
theorem j55 : covers 127 [v13_0,v3_0,v43_0] [v4_0] = true := by decide +kernel
theorem j56 : covers 127 [v13_0,v3_0,v4_0] [v43_0] = true := by decide +kernel
theorem j57 : covers 127 [v10_0,v3_0,v43_0] [v4_0] = true := by decide +kernel
theorem j58 : covers 127 [v10_0,v3_0,v4_0] [v43_0] = true := by decide +kernel
theorem j59 : covers 127 [v10_0,v13_0,v43_0] [v4_0] = true := by decide +kernel
theorem j60 : covers 127 [v10_0,v13_0,v4_0] [v43_0] = true := by decide +kernel
theorem j61 : covers 127 [v37_0] [v3_0] = false := by decide +kernel
theorem j62 : covers 127 [v3_0] [v37_0] = false := by decide +kernel
theorem j63 : covers 127 [v13_0,v4_0,v37_0] [v3_0] = false := by decide +kernel
theorem j64 : covers 127 [v13_0,v4_0,v3_0] [v37_0] = true := by decide +kernel
theorem j65 : covers 127 [v10_0,v4_0,v37_0] [v3_0] = true := by decide +kernel
theorem j66 : covers 127 [v10_0,v4_0,v3_0] [v37_0] = true := by decide +kernel
theorem j67 : covers 127 [v10_0,v13_0,v37_0] [v3_0] = true := by decide +kernel
theorem j68 : covers 127 [v10_0,v13_0,v3_0] [v37_0] = true := by decide +kernel
def v96_0 : Nat := 90
def v96_1 : Nat := 108
theorem j69 : covers 127 [v96_0,v96_1] [v3_0,v4_0] = true := by decide +kernel
theorem j70 : covers 127 [v3_0,v4_0] [v96_0,v96_1] = true := by decide +kernel
def v99_0 : Nat := 90
theorem j71 : covers 127 [v96_0,v96_1] [v99_0] = true := by decide +kernel
theorem j72 : covers 127 [v99_0] [v3_0] = true := by decide +kernel
theorem j73 : covers 127 [v3_0] [v99_0] = true := by decide +kernel
def v103_0 : Nat := 108
theorem j74 : covers 127 [v96_0,v96_1] [v103_0] = true := by decide +kernel
theorem j75 : covers 127 [v103_0] [v4_0] = true := by decide +kernel
theorem j76 : covers 127 [v4_0] [v103_0] = true := by decide +kernel
def v107_0 : Nat := 108
theorem j77 : covers 127 [v96_0,v96_1] [v107_0] = true := by decide +kernel
theorem j78 : covers 127 [v107_0] [v4_0] = true := by decide +kernel
theorem j79 : covers 127 [v4_0] [v107_0] = true := by decide +kernel
def v111_0 : Nat := 90
theorem j80 : covers 127 [v96_0,v96_1] [v111_0] = true := by decide +kernel
theorem j81 : covers 127 [v111_0] [v3_0] = true := by decide +kernel
theorem j82 : covers 127 [v3_0] [v111_0] = true := by decide +kernel
end U19S98ad8548b432059e6357b56db9a996c3041038bac5796e53ec42cb6db25571a3
namespace U20S5f84483380bff5288ce36a6a0120b10acf0b779f3490579a8ba86cec4c2f5054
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
def v18_0 : Nat := 8
theorem j10 : covers 15 [v3_0,v2_0] [v18_0] = true := by decide +kernel
theorem j11 : covers 15 [v3_0,v2_0,v14_0] [v18_0] = true := by decide +kernel
def v21_0 : Nat := 8
theorem j12 : covers 15 [v18_0] [v21_0] = true := by decide +kernel
theorem j13 : covers 15 [v2_0,v21_0] [v4_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v4_0] [v21_0] = true := by decide +kernel
theorem j15 : covers 15 [v3_0,v21_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 15 [v3_0,v4_0] [v21_0] = true := by decide +kernel
def v27_0 : Nat := 8
theorem j17 : covers 15 [v3_0,v2_0] [v27_0] = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v2_0,v14_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 8
theorem j19 : covers 15 [v27_0] [v30_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v30_0] [v4_0] = true := by decide +kernel
theorem j21 : covers 15 [v2_0,v4_0] [v30_0] = true := by decide +kernel
def v34_0 : Nat := 8
theorem j22 : covers 15 [v27_0] [v34_0] = true := by decide +kernel
theorem j23 : covers 15 [v3_0,v34_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v4_0] [v34_0] = true := by decide +kernel
theorem j25 : covers 15 [v21_0] [v4_0] = true := by decide +kernel
theorem j26 : covers 15 [v4_0] [v21_0] = true := by decide +kernel
theorem j27 : covers 15 [v21_0] [v4_0] = true := by decide +kernel
theorem j28 : covers 15 [v4_0] [v21_0] = true := by decide +kernel
theorem j29 : covers 15 [v21_0] [v4_0] = true := by decide +kernel
theorem j30 : covers 15 [v4_0] [v21_0] = true := by decide +kernel
theorem j31 : covers 15 [v21_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 15 [v4_0] [v21_0] = true := by decide +kernel
def v46_0 : Nat := 8
theorem j33 : covers 15 [v46_0] [v4_0] = true := by decide +kernel
theorem j34 : covers 15 [v4_0] [v46_0] = true := by decide +kernel
def v49_0 : Nat := 8
theorem j35 : covers 15 [v46_0] [v49_0] = true := by decide +kernel
theorem j36 : covers 15 [v49_0] [v4_0] = true := by decide +kernel
theorem j37 : covers 15 [v4_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 8
theorem j38 : covers 15 [v46_0] [v53_0] = true := by decide +kernel
theorem j39 : covers 15 [v53_0] [v4_0] = true := by decide +kernel
theorem j40 : covers 15 [v4_0] [v53_0] = true := by decide +kernel
end U20S5f84483380bff5288ce36a6a0120b10acf0b779f3490579a8ba86cec4c2f5054
namespace U21Se1e13156e93f5054541eae24535b72554f0d770cb00043fdb4e09fed63e7fda8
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
def v19_0 : Nat := 6
theorem j11 : covers 15 [v2_0,v3_0] [v19_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v3_0,v15_0] [v19_0] = true := by decide +kernel
def v22_0 : Nat := 6
theorem j13 : covers 15 [v19_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v22_0] [v4_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v4_0] [v22_0] = true := by decide +kernel
theorem j16 : covers 15 [v3_0,v22_0] [v4_0] = true := by decide +kernel
theorem j17 : covers 15 [v3_0,v4_0] [v22_0] = true := by decide +kernel
def v28_0 : Nat := 6
theorem j18 : covers 15 [v2_0,v3_0] [v28_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v3_0,v15_0] [v28_0] = true := by decide +kernel
def v31_0 : Nat := 6
theorem j20 : covers 15 [v28_0] [v31_0] = true := by decide +kernel
theorem j21 : covers 15 [v2_0,v31_0] [v4_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v4_0] [v31_0] = true := by decide +kernel
def v35_0 : Nat := 6
theorem j23 : covers 15 [v28_0] [v35_0] = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v35_0] [v4_0] = true := by decide +kernel
theorem j25 : covers 15 [v3_0,v4_0] [v35_0] = true := by decide +kernel
theorem j26 : covers 15 [v22_0] [v4_0] = true := by decide +kernel
theorem j27 : covers 15 [v4_0] [v22_0] = true := by decide +kernel
theorem j28 : covers 15 [v22_0] [v4_0] = true := by decide +kernel
theorem j29 : covers 15 [v4_0] [v22_0] = true := by decide +kernel
theorem j30 : covers 15 [v22_0] [v4_0] = true := by decide +kernel
theorem j31 : covers 15 [v4_0] [v22_0] = true := by decide +kernel
theorem j32 : covers 15 [v22_0] [v4_0] = true := by decide +kernel
theorem j33 : covers 15 [v4_0] [v22_0] = true := by decide +kernel
def v47_0 : Nat := 6
theorem j34 : covers 15 [v47_0] [v4_0] = true := by decide +kernel
theorem j35 : covers 15 [v4_0] [v47_0] = true := by decide +kernel
def v50_0 : Nat := 6
theorem j36 : covers 15 [v47_0] [v50_0] = true := by decide +kernel
theorem j37 : covers 15 [v50_0] [v4_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0] [v50_0] = true := by decide +kernel
def v54_0 : Nat := 6
theorem j39 : covers 15 [v47_0] [v54_0] = true := by decide +kernel
theorem j40 : covers 15 [v54_0] [v4_0] = true := by decide +kernel
theorem j41 : covers 15 [v4_0] [v54_0] = true := by decide +kernel
end U21Se1e13156e93f5054541eae24535b72554f0d770cb00043fdb4e09fed63e7fda8
namespace U22S1294b542b7c5724fa5b934b89fa9e718946de971620435e08ce822c2d8bcc9ee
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
def v28_0 : Nat := 10
theorem j14 : covers 15 [v2_0,v8_0] [v28_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v8_0,v24_0] [v28_0] = true := by decide +kernel
def v31_0 : Nat := 10
theorem j16 : covers 15 [v28_0] [v31_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v31_0] [v11_0] = true := by decide +kernel
theorem j18 : covers 15 [v2_0,v11_0] [v31_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v31_0] [v8_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v8_0] [v31_0] = true := by decide +kernel
theorem j21 : covers 15 [v2_0,v31_0] [v9_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v9_0] [v31_0] = true := by decide +kernel
theorem j23 : covers 15 [v8_0,v31_0] [v10_0] = true := by decide +kernel
theorem j24 : covers 15 [v8_0,v10_0] [v31_0] = true := by decide +kernel
def v41_0 : Nat := 10
theorem j25 : covers 15 [v2_0,v8_0] [v41_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v8_0,v24_0] [v41_0] = true := by decide +kernel
def v44_0 : Nat := 10
theorem j27 : covers 15 [v41_0] [v44_0] = true := by decide +kernel
theorem j28 : covers 15 [v2_0,v44_0] [v11_0] = true := by decide +kernel
theorem j29 : covers 15 [v2_0,v11_0] [v44_0] = true := by decide +kernel
def v48_0 : Nat := 10
theorem j30 : covers 15 [v41_0] [v48_0] = true := by decide +kernel
theorem j31 : covers 15 [v2_0,v48_0] [v8_0] = true := by decide +kernel
theorem j32 : covers 15 [v2_0,v8_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 10
theorem j33 : covers 15 [v41_0] [v52_0] = true := by decide +kernel
theorem j34 : covers 15 [v2_0,v52_0] [v9_0] = true := by decide +kernel
theorem j35 : covers 15 [v2_0,v9_0] [v52_0] = true := by decide +kernel
def v56_0 : Nat := 10
theorem j36 : covers 15 [v41_0] [v56_0] = true := by decide +kernel
theorem j37 : covers 15 [v8_0,v56_0] [v10_0] = true := by decide +kernel
theorem j38 : covers 15 [v8_0,v10_0] [v56_0] = true := by decide +kernel
theorem j39 : covers 15 [v31_0] [v11_0] = true := by decide +kernel
theorem j40 : covers 15 [v11_0] [v31_0] = true := by decide +kernel
theorem j41 : covers 15 [v31_0] [v11_0] = true := by decide +kernel
theorem j42 : covers 15 [v11_0] [v31_0] = true := by decide +kernel
theorem j43 : covers 15 [v31_0] [v8_0] = false := by decide +kernel
theorem j44 : covers 15 [v8_0] [v31_0] = false := by decide +kernel
theorem j45 : covers 15 [v31_0] [v8_0] = false := by decide +kernel
theorem j46 : covers 15 [v8_0] [v31_0] = false := by decide +kernel
theorem j47 : covers 15 [v31_0] [v9_0] = true := by decide +kernel
theorem j48 : covers 15 [v9_0] [v31_0] = true := by decide +kernel
theorem j49 : covers 15 [v31_0] [v9_0] = true := by decide +kernel
theorem j50 : covers 15 [v9_0] [v31_0] = true := by decide +kernel
theorem j51 : covers 15 [v31_0] [v10_0] = false := by decide +kernel
theorem j52 : covers 15 [v10_0] [v31_0] = false := by decide +kernel
theorem j53 : covers 15 [v31_0] [v10_0] = false := by decide +kernel
theorem j54 : covers 15 [v10_0] [v31_0] = false := by decide +kernel
def v76_0 : Nat := 10
def v76_1 : Nat := 12
theorem j55 : covers 15 [v76_0,v76_1] [v9_0,v11_0,v8_0,v10_0] = true := by decide +kernel
theorem j56 : covers 15 [v9_0,v11_0,v8_0,v10_0] [v76_0,v76_1] = true := by decide +kernel
def v79_0 : Nat := 10
theorem j57 : covers 15 [v76_0,v76_1] [v79_0] = true := by decide +kernel
theorem j58 : covers 15 [v79_0] [v11_0] = true := by decide +kernel
theorem j59 : covers 15 [v11_0] [v79_0] = true := by decide +kernel
def v83_0 : Nat := 6
theorem j60 : covers 15 [v76_0,v76_1] [v83_0] = true := by decide +kernel
theorem j61 : covers 15 [v83_0] [v8_0] = true := by decide +kernel
theorem j62 : covers 15 [v8_0] [v83_0] = true := by decide +kernel
def v87_0 : Nat := 10
theorem j63 : covers 15 [v76_0,v76_1] [v87_0] = true := by decide +kernel
theorem j64 : covers 15 [v87_0] [v9_0] = true := by decide +kernel
theorem j65 : covers 15 [v9_0] [v87_0] = true := by decide +kernel
def v91_0 : Nat := 12
theorem j66 : covers 15 [v76_0,v76_1] [v91_0] = true := by decide +kernel
theorem j67 : covers 15 [v91_0] [v10_0] = true := by decide +kernel
theorem j68 : covers 15 [v10_0] [v91_0] = true := by decide +kernel
end U22S1294b542b7c5724fa5b934b89fa9e718946de971620435e08ce822c2d8bcc9ee
namespace U23S99d78550f26ad3521da9f35b52496fff51dbf365bbe2088f4ae871d5de5ceb91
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
def v29_0 : Nat := 0xff00
theorem j14 : covers 0xffff [v10_0,v6_0,v7_0,v8_0] [v29_0] = true := by decide +kernel
theorem j15 : covers 0xffff [v10_0,v6_0,v7_0,v8_0,v25_0] [v29_0] = true := by decide +kernel
def v32_0 : Nat := 0xff00
theorem j16 : covers 0xffff [v29_0] [v32_0] = true := by decide +kernel
theorem j17 : covers 0xffff [v6_0,v7_0,v8_0,v32_0] [v10_0] = true := by decide +kernel
theorem j18 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v32_0] = true := by decide +kernel
theorem j19 : covers 0xffff [v10_0,v32_0] [v2_0] = true := by decide +kernel
theorem j20 : covers 0xffff [v10_0,v2_0] [v32_0] = true := by decide +kernel
def v38_0 : Nat := 0xff00
theorem j21 : covers 0xffff [v10_0,v6_0,v7_0,v8_0] [v38_0] = true := by decide +kernel
theorem j22 : covers 0xffff [v10_0,v6_0,v7_0,v8_0,v25_0] [v38_0] = true := by decide +kernel
def v41_0 : Nat := 0xff00
theorem j23 : covers 0xffff [v38_0] [v41_0] = true := by decide +kernel
theorem j24 : covers 0xffff [v6_0,v7_0,v8_0,v41_0] [v10_0] = true := by decide +kernel
theorem j25 : covers 0xffff [v6_0,v7_0,v8_0,v10_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 0xff00
theorem j26 : covers 0xffff [v38_0] [v45_0] = true := by decide +kernel
theorem j27 : covers 0xffff [v10_0,v45_0] [v2_0] = true := by decide +kernel
theorem j28 : covers 0xffff [v10_0,v2_0] [v45_0] = true := by decide +kernel
theorem j29 : covers 0xffff [v32_0] [v10_0] = false := by decide +kernel
theorem j30 : covers 0xffff [v10_0] [v32_0] = false := by decide +kernel
theorem j31 : covers 0xffff [v7_0,v8_0,v32_0] [v10_0] = true := by decide +kernel
theorem j32 : covers 0xffff [v7_0,v8_0,v10_0] [v32_0] = true := by decide +kernel
theorem j33 : covers 0xffff [v6_0,v8_0,v32_0] [v10_0] = false := by decide +kernel
theorem j34 : covers 0xffff [v6_0,v8_0,v10_0] [v32_0] = false := by decide +kernel
theorem j35 : covers 0xffff [v6_0,v7_0,v32_0] [v10_0] = false := by decide +kernel
theorem j36 : covers 0xffff [v6_0,v7_0,v10_0] [v32_0] = false := by decide +kernel
theorem j37 : covers 0xffff [v32_0] [v2_0] = true := by decide +kernel
theorem j38 : covers 0xffff [v2_0] [v32_0] = true := by decide +kernel
theorem j39 : covers 0xffff [v32_0] [v2_0] = true := by decide +kernel
theorem j40 : covers 0xffff [v2_0] [v32_0] = true := by decide +kernel
def v61_0 : Nat := 0x3c3c
def v61_1 : Nat := 0xff00
theorem j41 : covers 0xffff [v61_0,v61_1] [v10_0,v2_0] = true := by decide +kernel
theorem j42 : covers 0xffff [v10_0,v2_0] [v61_0,v61_1] = true := by decide +kernel
def v64_0 : Nat := 0xc33c
theorem j43 : covers 0xffff [v61_0,v61_1] [v64_0] = true := by decide +kernel
theorem j44 : covers 0xffff [v64_0] [v10_0] = true := by decide +kernel
theorem j45 : covers 0xffff [v10_0] [v64_0] = true := by decide +kernel
def v68_0 : Nat := 0xff00
theorem j46 : covers 0xffff [v61_0,v61_1] [v68_0] = true := by decide +kernel
theorem j47 : covers 0xffff [v68_0] [v2_0] = true := by decide +kernel
theorem j48 : covers 0xffff [v2_0] [v68_0] = true := by decide +kernel
end U23S99d78550f26ad3521da9f35b52496fff51dbf365bbe2088f4ae871d5de5ceb91
namespace U24S5a0c9a698a8cd4da609a30f259501ae6e9720bf0eaf5c9fb650537aa93ba7f5e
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
def v19_0 : Nat := 2
def v19_1 : Nat := 4
theorem j11 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2] [v19_0,v19_1] = true := by decide +kernel
theorem j12 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2,v15_0] [v19_0,v19_1] = true := by decide +kernel
def v22_0 : Nat := 2
def v22_1 : Nat := 4
theorem j13 : covers 7 [v19_0,v19_1] [v22_0,v22_1] = true := by decide +kernel
theorem j14 : covers 7 [v2_0,v2_1,v2_2,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j15 : covers 7 [v2_0,v2_1,v2_2,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j16 : covers 7 [v2_0,v2_1,v2_2,v4_0,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j17 : covers 7 [v2_0,v2_1,v2_2,v4_0,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j18 : covers 7 [v2_0,v2_1,v2_2,v5_0,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j19 : covers 7 [v2_0,v2_1,v2_2,v5_0,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
def v30_0 : Nat := 2
def v30_1 : Nat := 4
theorem j20 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2] [v30_0,v30_1] = true := by decide +kernel
theorem j21 : covers 7 [v4_0,v5_0,v2_0,v2_1,v2_2,v15_0] [v30_0,v30_1] = true := by decide +kernel
def v33_0 : Nat := 2
def v33_1 : Nat := 4
theorem j22 : covers 7 [v30_0,v30_1] [v33_0,v33_1] = true := by decide +kernel
theorem j23 : covers 7 [v2_0,v2_1,v2_2,v33_0,v33_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j24 : covers 7 [v2_0,v2_1,v2_2,v3_0,v3_1,v3_2,v3_3] [v33_0,v33_1] = true := by decide +kernel
def v37_0 : Nat := 2
def v37_1 : Nat := 4
theorem j25 : covers 7 [v30_0,v30_1] [v37_0,v37_1] = true := by decide +kernel
theorem j26 : covers 7 [v2_0,v2_1,v2_2,v4_0,v37_0,v37_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j27 : covers 7 [v2_0,v2_1,v2_2,v4_0,v3_0,v3_1,v3_2,v3_3] [v37_0,v37_1] = true := by decide +kernel
def v41_0 : Nat := 2
def v41_1 : Nat := 4
theorem j28 : covers 7 [v30_0,v30_1] [v41_0,v41_1] = true := by decide +kernel
theorem j29 : covers 7 [v2_0,v2_1,v2_2,v5_0,v41_0,v41_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j30 : covers 7 [v2_0,v2_1,v2_2,v5_0,v3_0,v3_1,v3_2,v3_3] [v41_0,v41_1] = true := by decide +kernel
theorem j31 : covers 7 [v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j32 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j33 : covers 7 [v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j34 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j35 : covers 7 [v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j36 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j37 : covers 7 [v4_0,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j38 : covers 7 [v4_0,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j39 : covers 7 [v2_0,v2_1,v2_2,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j40 : covers 7 [v2_0,v2_1,v2_2,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j41 : covers 7 [v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j42 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j43 : covers 7 [v5_0,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j44 : covers 7 [v5_0,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
theorem j45 : covers 7 [v2_0,v2_1,v2_2,v22_0,v22_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j46 : covers 7 [v2_0,v2_1,v2_2,v3_0,v3_1,v3_2,v3_3] [v22_0,v22_1] = true := by decide +kernel
def v61_0 : Nat := 2
def v61_1 : Nat := 4
theorem j47 : covers 7 [v61_0,v61_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j48 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v61_0,v61_1] = true := by decide +kernel
def v64_0 : Nat := 2
def v64_1 : Nat := 4
theorem j49 : covers 7 [v61_0,v61_1] [v64_0,v64_1] = true := by decide +kernel
theorem j50 : covers 7 [v64_0,v64_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j51 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v64_0,v64_1] = true := by decide +kernel
def v68_0 : Nat := 2
def v68_1 : Nat := 4
theorem j52 : covers 7 [v61_0,v61_1] [v68_0,v68_1] = true := by decide +kernel
theorem j53 : covers 7 [v68_0,v68_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j54 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v68_0,v68_1] = true := by decide +kernel
def v72_0 : Nat := 2
def v72_1 : Nat := 4
theorem j55 : covers 7 [v61_0,v61_1] [v72_0,v72_1] = true := by decide +kernel
theorem j56 : covers 7 [v72_0,v72_1] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j57 : covers 7 [v3_0,v3_1,v3_2,v3_3] [v72_0,v72_1] = true := by decide +kernel
end U24S5a0c9a698a8cd4da609a30f259501ae6e9720bf0eaf5c9fb650537aa93ba7f5e
namespace U25Seeb85991d69c95928aa2a42ccf20552b659bc34f77be0eead9ef2dd397e2cbd0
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
def v22_0 : Nat := 8
theorem j13 : covers 15 [v6_0,v3_0,v2_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 15 [v6_0,v3_0,v2_0,v18_0] [v22_0] = true := by decide +kernel
def v25_0 : Nat := 8
theorem j15 : covers 15 [v22_0] [v25_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v25_0] [v4_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v4_0] [v25_0] = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v25_0] [v4_0] = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v4_0] [v25_0] = true := by decide +kernel
theorem j20 : covers 15 [v6_0,v25_0] [v4_0] = true := by decide +kernel
theorem j21 : covers 15 [v6_0,v4_0] [v25_0] = true := by decide +kernel
def v33_0 : Nat := 8
theorem j22 : covers 15 [v6_0,v3_0,v2_0] [v33_0] = true := by decide +kernel
theorem j23 : covers 15 [v6_0,v3_0,v2_0,v18_0] [v33_0] = true := by decide +kernel
def v36_0 : Nat := 8
theorem j24 : covers 15 [v33_0] [v36_0] = true := by decide +kernel
theorem j25 : covers 15 [v2_0,v36_0] [v4_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v4_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 8
theorem j27 : covers 15 [v33_0] [v40_0] = true := by decide +kernel
theorem j28 : covers 15 [v3_0,v40_0] [v4_0] = true := by decide +kernel
theorem j29 : covers 15 [v3_0,v4_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 8
theorem j30 : covers 15 [v33_0] [v44_0] = true := by decide +kernel
theorem j31 : covers 15 [v6_0,v44_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 15 [v6_0,v4_0] [v44_0] = true := by decide +kernel
theorem j33 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j34 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
theorem j35 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j36 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
theorem j37 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
theorem j39 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j40 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
theorem j41 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j42 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
theorem j43 : covers 15 [v25_0] [v4_0] = true := by decide +kernel
theorem j44 : covers 15 [v4_0] [v25_0] = true := by decide +kernel
def v60_0 : Nat := 8
theorem j45 : covers 15 [v60_0] [v4_0] = true := by decide +kernel
theorem j46 : covers 15 [v4_0] [v60_0] = true := by decide +kernel
def v63_0 : Nat := 8
theorem j47 : covers 15 [v60_0] [v63_0] = true := by decide +kernel
theorem j48 : covers 15 [v63_0] [v4_0] = true := by decide +kernel
theorem j49 : covers 15 [v4_0] [v63_0] = true := by decide +kernel
def v67_0 : Nat := 8
theorem j50 : covers 15 [v60_0] [v67_0] = true := by decide +kernel
theorem j51 : covers 15 [v67_0] [v4_0] = true := by decide +kernel
theorem j52 : covers 15 [v4_0] [v67_0] = true := by decide +kernel
def v71_0 : Nat := 8
theorem j53 : covers 15 [v60_0] [v71_0] = true := by decide +kernel
theorem j54 : covers 15 [v71_0] [v4_0] = true := by decide +kernel
theorem j55 : covers 15 [v4_0] [v71_0] = true := by decide +kernel
end U25Seeb85991d69c95928aa2a42ccf20552b659bc34f77be0eead9ef2dd397e2cbd0
namespace U26S9a24290623aa420c22dc5d5a769ce305fd2c3ad1cd3271ce09e2888fe8ed206b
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
def v27_0 : Nat := 0xaaaa
def v27_1 : Nat := 0xcccc
def v27_2 : Nat := 0xf0f0
def v27_3 : Nat := 0xff00
theorem j15 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0] [v27_0,v27_1,v27_2,v27_3] = true := by decide +kernel
theorem j16 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0,v23_0] [v27_0,v27_1,v27_2,v27_3] = true := by decide +kernel
def v30_0 : Nat := 0xaaaa
def v30_1 : Nat := 0xcccc
def v30_2 : Nat := 0xf0f0
def v30_3 : Nat := 0xff00
theorem j17 : covers 0xffff [v27_0,v27_1,v27_2,v27_3] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j18 : covers 0xffff [v4_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j19 : covers 0xffff [v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j20 : covers 0xffff [v4_0,v7_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j21 : covers 0xffff [v4_0,v7_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j22 : covers 0xffff [v4_0,v6_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j23 : covers 0xffff [v4_0,v6_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j24 : covers 0xffff [v4_0,v6_0,v7_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j25 : covers 0xffff [v4_0,v6_0,v7_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j26 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j27 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
def v42_0 : Nat := 0xaaaa
def v42_1 : Nat := 0xcccc
def v42_2 : Nat := 0xf0f0
def v42_3 : Nat := 0xff00
theorem j28 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0] [v42_0,v42_1,v42_2,v42_3] = true := by decide +kernel
theorem j29 : covers 0xffff [v4_0,v9_0,v6_0,v7_0,v8_0,v23_0] [v42_0,v42_1,v42_2,v42_3] = true := by decide +kernel
def v45_0 : Nat := 0xaaaa
def v45_1 : Nat := 0xcccc
def v45_2 : Nat := 0xf0f0
def v45_3 : Nat := 0xff00
theorem j30 : covers 0xffff [v42_0,v42_1,v42_2,v42_3] [v45_0,v45_1,v45_2,v45_3] = true := by decide +kernel
theorem j31 : covers 0xffff [v4_0,v45_0,v45_1,v45_2,v45_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j32 : covers 0xffff [v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v45_0,v45_1,v45_2,v45_3] = true := by decide +kernel
def v49_0 : Nat := 0xaaaa
def v49_1 : Nat := 0xcccc
def v49_2 : Nat := 0xf0f0
def v49_3 : Nat := 0xff00
theorem j33 : covers 0xffff [v42_0,v42_1,v42_2,v42_3] [v49_0,v49_1,v49_2,v49_3] = true := by decide +kernel
theorem j34 : covers 0xffff [v4_0,v7_0,v8_0,v9_0,v49_0,v49_1,v49_2,v49_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j35 : covers 0xffff [v4_0,v7_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v49_0,v49_1,v49_2,v49_3] = true := by decide +kernel
def v53_0 : Nat := 0xaaaa
def v53_1 : Nat := 0xcccc
def v53_2 : Nat := 0xf0f0
def v53_3 : Nat := 0xff00
theorem j36 : covers 0xffff [v42_0,v42_1,v42_2,v42_3] [v53_0,v53_1,v53_2,v53_3] = true := by decide +kernel
theorem j37 : covers 0xffff [v4_0,v6_0,v8_0,v9_0,v53_0,v53_1,v53_2,v53_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j38 : covers 0xffff [v4_0,v6_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v53_0,v53_1,v53_2,v53_3] = true := by decide +kernel
def v57_0 : Nat := 0xaaaa
def v57_1 : Nat := 0xcccc
def v57_2 : Nat := 0xf0f0
def v57_3 : Nat := 0xff00
theorem j39 : covers 0xffff [v42_0,v42_1,v42_2,v42_3] [v57_0,v57_1,v57_2,v57_3] = true := by decide +kernel
theorem j40 : covers 0xffff [v4_0,v6_0,v7_0,v9_0,v57_0,v57_1,v57_2,v57_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j41 : covers 0xffff [v4_0,v6_0,v7_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v57_0,v57_1,v57_2,v57_3] = true := by decide +kernel
def v61_0 : Nat := 0xaaaa
def v61_1 : Nat := 0xcccc
def v61_2 : Nat := 0xf0f0
def v61_3 : Nat := 0xff00
theorem j42 : covers 0xffff [v42_0,v42_1,v42_2,v42_3] [v61_0,v61_1,v61_2,v61_3] = true := by decide +kernel
theorem j43 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v61_0,v61_1,v61_2,v61_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j44 : covers 0xffff [v4_0,v6_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v61_0,v61_1,v61_2,v61_3] = true := by decide +kernel
theorem j45 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j46 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j47 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j48 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j49 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j50 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j51 : covers 0xffff [v7_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j52 : covers 0xffff [v7_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j53 : covers 0xffff [v4_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j54 : covers 0xffff [v4_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j55 : covers 0xffff [v4_0,v7_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j56 : covers 0xffff [v4_0,v7_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j57 : covers 0xffff [v4_0,v7_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j58 : covers 0xffff [v4_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j59 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j60 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j61 : covers 0xffff [v6_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j62 : covers 0xffff [v6_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j63 : covers 0xffff [v4_0,v8_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j64 : covers 0xffff [v4_0,v8_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j65 : covers 0xffff [v4_0,v6_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j66 : covers 0xffff [v4_0,v6_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j67 : covers 0xffff [v4_0,v6_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j68 : covers 0xffff [v4_0,v6_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j69 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j70 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j71 : covers 0xffff [v6_0,v7_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j72 : covers 0xffff [v6_0,v7_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j73 : covers 0xffff [v4_0,v7_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j74 : covers 0xffff [v4_0,v7_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j75 : covers 0xffff [v4_0,v6_0,v9_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j76 : covers 0xffff [v4_0,v6_0,v9_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j77 : covers 0xffff [v4_0,v6_0,v7_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j78 : covers 0xffff [v4_0,v6_0,v7_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j79 : covers 0xffff [v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j80 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j81 : covers 0xffff [v6_0,v7_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j82 : covers 0xffff [v6_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j83 : covers 0xffff [v4_0,v7_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j84 : covers 0xffff [v4_0,v7_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j85 : covers 0xffff [v4_0,v6_0,v8_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j86 : covers 0xffff [v4_0,v6_0,v8_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
theorem j87 : covers 0xffff [v4_0,v6_0,v7_0,v30_0,v30_1,v30_2,v30_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j88 : covers 0xffff [v4_0,v6_0,v7_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v30_0,v30_1,v30_2,v30_3] = true := by decide +kernel
def v109_0 : Nat := 0xaaaa
def v109_1 : Nat := 0xcccc
def v109_2 : Nat := 0xf0f0
def v109_3 : Nat := 0xff00
theorem j89 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j90 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v109_0,v109_1,v109_2,v109_3] = true := by decide +kernel
def v112_0 : Nat := 0xaaaa
def v112_1 : Nat := 0xcccc
def v112_2 : Nat := 0xf0f0
def v112_3 : Nat := 0xff00
theorem j91 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v112_0,v112_1,v112_2,v112_3] = true := by decide +kernel
theorem j92 : covers 0xffff [v112_0,v112_1,v112_2,v112_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j93 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v112_0,v112_1,v112_2,v112_3] = true := by decide +kernel
def v116_0 : Nat := 0xaaaa
def v116_1 : Nat := 0xcccc
def v116_2 : Nat := 0xf0f0
def v116_3 : Nat := 0xff00
theorem j94 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v116_0,v116_1,v116_2,v116_3] = true := by decide +kernel
theorem j95 : covers 0xffff [v116_0,v116_1,v116_2,v116_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j96 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v116_0,v116_1,v116_2,v116_3] = true := by decide +kernel
def v120_0 : Nat := 0xaaaa
def v120_1 : Nat := 0xcccc
def v120_2 : Nat := 0xf0f0
def v120_3 : Nat := 0xff00
theorem j97 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v120_0,v120_1,v120_2,v120_3] = true := by decide +kernel
theorem j98 : covers 0xffff [v120_0,v120_1,v120_2,v120_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j99 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v120_0,v120_1,v120_2,v120_3] = true := by decide +kernel
def v124_0 : Nat := 0xaaaa
def v124_1 : Nat := 0xcccc
def v124_2 : Nat := 0xf0f0
def v124_3 : Nat := 0xff00
theorem j100 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v124_0,v124_1,v124_2,v124_3] = true := by decide +kernel
theorem j101 : covers 0xffff [v124_0,v124_1,v124_2,v124_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j102 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v124_0,v124_1,v124_2,v124_3] = true := by decide +kernel
def v128_0 : Nat := 0xaaaa
def v128_1 : Nat := 0xcccc
def v128_2 : Nat := 0xf0f0
def v128_3 : Nat := 0xff00
theorem j103 : covers 0xffff [v109_0,v109_1,v109_2,v109_3] [v128_0,v128_1,v128_2,v128_3] = true := by decide +kernel
theorem j104 : covers 0xffff [v128_0,v128_1,v128_2,v128_3] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] = true := by decide +kernel
theorem j105 : covers 0xffff [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v5_6,v5_7] [v128_0,v128_1,v128_2,v128_3] = true := by decide +kernel
end U26S9a24290623aa420c22dc5d5a769ce305fd2c3ad1cd3271ce09e2888fe8ed206b
namespace U27S5034c6d761bed248583fbe902b7d00f3d5bd8d9e92d7a254fb106f6805429a47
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
def v22_0 : Nat := 36
def v22_1 : Nat := 24
theorem j12 : covers 63 [v6_0,v2_0,v3_0] [v22_0,v22_1] = true := by decide +kernel
theorem j13 : covers 63 [v6_0,v2_0,v3_0,v18_0] [v22_0,v22_1] = true := by decide +kernel
def v25_0 : Nat := 36
theorem j14 : covers 63 [v22_0,v22_1] [v25_0] = true := by decide +kernel
theorem j15 : covers 63 [v2_0,v25_0] [v5_0] = true := by decide +kernel
theorem j16 : covers 63 [v2_0,v5_0] [v25_0] = true := by decide +kernel
def v29_0 : Nat := 24
theorem j17 : covers 63 [v22_0,v22_1] [v29_0] = true := by decide +kernel
theorem j18 : covers 63 [v2_0,v3_0,v29_0] [v7_0] = true := by decide +kernel
theorem j19 : covers 63 [v2_0,v3_0,v7_0] [v29_0] = true := by decide +kernel
theorem j20 : covers 63 [v6_0,v29_0] [v7_0] = true := by decide +kernel
theorem j21 : covers 63 [v6_0,v7_0] [v29_0] = true := by decide +kernel
def v35_0 : Nat := 36
def v35_1 : Nat := 24
theorem j22 : covers 63 [v6_0,v2_0,v3_0] [v35_0,v35_1] = true := by decide +kernel
theorem j23 : covers 63 [v6_0,v2_0,v3_0,v18_0] [v35_0,v35_1] = true := by decide +kernel
def v38_0 : Nat := 36
theorem j24 : covers 63 [v35_0,v35_1] [v38_0] = true := by decide +kernel
theorem j25 : covers 63 [v2_0,v38_0] [v5_0] = true := by decide +kernel
theorem j26 : covers 63 [v2_0,v5_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 24
theorem j27 : covers 63 [v35_0,v35_1] [v42_0] = true := by decide +kernel
theorem j28 : covers 63 [v2_0,v3_0,v42_0] [v7_0] = true := by decide +kernel
theorem j29 : covers 63 [v2_0,v3_0,v7_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 24
theorem j30 : covers 63 [v35_0,v35_1] [v46_0] = true := by decide +kernel
theorem j31 : covers 63 [v6_0,v46_0] [v7_0] = true := by decide +kernel
theorem j32 : covers 63 [v6_0,v7_0] [v46_0] = true := by decide +kernel
theorem j33 : covers 63 [v25_0] [v5_0] = true := by decide +kernel
theorem j34 : covers 63 [v5_0] [v25_0] = true := by decide +kernel
theorem j35 : covers 63 [v25_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 63 [v5_0] [v25_0] = true := by decide +kernel
theorem j37 : covers 63 [v29_0] [v7_0] = true := by decide +kernel
theorem j38 : covers 63 [v7_0] [v29_0] = true := by decide +kernel
theorem j39 : covers 63 [v3_0,v29_0] [v7_0] = true := by decide +kernel
theorem j40 : covers 63 [v3_0,v7_0] [v29_0] = true := by decide +kernel
theorem j41 : covers 63 [v2_0,v29_0] [v7_0] = true := by decide +kernel
theorem j42 : covers 63 [v2_0,v7_0] [v29_0] = true := by decide +kernel
theorem j43 : covers 63 [v29_0] [v7_0] = true := by decide +kernel
theorem j44 : covers 63 [v7_0] [v29_0] = true := by decide +kernel
theorem j45 : covers 63 [v29_0] [v7_0] = true := by decide +kernel
theorem j46 : covers 63 [v7_0] [v29_0] = true := by decide +kernel
def v64_0 : Nat := 36
def v64_1 : Nat := 24
theorem j47 : covers 63 [v64_0,v64_1] [v5_0,v7_0] = true := by decide +kernel
theorem j48 : covers 63 [v5_0,v7_0] [v64_0,v64_1] = true := by decide +kernel
def v67_0 : Nat := 36
theorem j49 : covers 63 [v64_0,v64_1] [v67_0] = true := by decide +kernel
theorem j50 : covers 63 [v67_0] [v5_0] = true := by decide +kernel
theorem j51 : covers 63 [v5_0] [v67_0] = true := by decide +kernel
def v71_0 : Nat := 24
theorem j52 : covers 63 [v64_0,v64_1] [v71_0] = true := by decide +kernel
theorem j53 : covers 63 [v71_0] [v7_0] = true := by decide +kernel
theorem j54 : covers 63 [v7_0] [v71_0] = true := by decide +kernel
def v75_0 : Nat := 24
theorem j55 : covers 63 [v64_0,v64_1] [v75_0] = true := by decide +kernel
theorem j56 : covers 63 [v75_0] [v7_0] = true := by decide +kernel
theorem j57 : covers 63 [v7_0] [v75_0] = true := by decide +kernel
end U27S5034c6d761bed248583fbe902b7d00f3d5bd8d9e92d7a254fb106f6805429a47
namespace U28Sa8edb2d3fa8e51ef36e3ff819b0eff387e0b844f50ccb7890cacfef3112772ea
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
def v27_0 : Nat := 8
def v27_1 : Nat := 240
theorem j12 : covers 255 [v7_0,v10_0] [v27_0,v27_1] = false := by decide +kernel
theorem j13 : covers 255 [v7_0,v10_0,v23_0] [v27_0,v27_1] = true := by decide +kernel
def v30_0 : Nat := 240
theorem j14 : covers 255 [v27_0,v27_1] [v30_0] = true := by decide +kernel
theorem j15 : covers 255 [v7_0,v10_0,v30_0] [v2_0] = true := by decide +kernel
theorem j16 : covers 255 [v7_0,v10_0,v2_0] [v30_0] = true := by decide +kernel
def v34_0 : Nat := 248
theorem j17 : covers 255 [v27_0,v27_1] [v34_0] = true := by decide +kernel
theorem j18 : covers 255 [v7_0,v34_0] [v11_0] = true := by decide +kernel
theorem j19 : covers 255 [v7_0,v11_0] [v34_0] = true := by decide +kernel
theorem j20 : covers 255 [v10_0,v34_0] [v11_0] = true := by decide +kernel
theorem j21 : covers 255 [v10_0,v11_0] [v34_0] = true := by decide +kernel
def v40_0 : Nat := 8
def v40_1 : Nat := 240
theorem j22 : covers 255 [v7_0,v10_0] [v40_0,v40_1] = false := by decide +kernel
theorem j23 : covers 255 [v7_0,v10_0,v23_0] [v40_0,v40_1] = true := by decide +kernel
def v43_0 : Nat := 240
theorem j24 : covers 255 [v40_0,v40_1] [v43_0] = true := by decide +kernel
theorem j25 : covers 255 [v7_0,v10_0,v43_0] [v2_0] = true := by decide +kernel
theorem j26 : covers 255 [v7_0,v10_0,v2_0] [v43_0] = true := by decide +kernel
def v47_0 : Nat := 248
theorem j27 : covers 255 [v40_0,v40_1] [v47_0] = true := by decide +kernel
theorem j28 : covers 255 [v7_0,v47_0] [v11_0] = true := by decide +kernel
theorem j29 : covers 255 [v7_0,v11_0] [v47_0] = true := by decide +kernel
def v51_0 : Nat := 248
theorem j30 : covers 255 [v40_0,v40_1] [v51_0] = true := by decide +kernel
theorem j31 : covers 255 [v10_0,v51_0] [v11_0] = true := by decide +kernel
theorem j32 : covers 255 [v10_0,v11_0] [v51_0] = true := by decide +kernel
theorem j33 : covers 255 [v30_0] [v2_0] = true := by decide +kernel
theorem j34 : covers 255 [v2_0] [v30_0] = true := by decide +kernel
theorem j35 : covers 255 [v10_0,v30_0] [v2_0] = true := by decide +kernel
theorem j36 : covers 255 [v10_0,v2_0] [v30_0] = true := by decide +kernel
theorem j37 : covers 255 [v7_0,v30_0] [v2_0] = true := by decide +kernel
theorem j38 : covers 255 [v7_0,v2_0] [v30_0] = true := by decide +kernel
theorem j39 : covers 255 [v34_0] [v11_0] = true := by decide +kernel
theorem j40 : covers 255 [v11_0] [v34_0] = true := by decide +kernel
theorem j41 : covers 255 [v34_0] [v11_0] = true := by decide +kernel
theorem j42 : covers 255 [v11_0] [v34_0] = true := by decide +kernel
theorem j43 : covers 255 [v34_0] [v11_0] = true := by decide +kernel
theorem j44 : covers 255 [v11_0] [v34_0] = true := by decide +kernel
theorem j45 : covers 255 [v34_0] [v11_0] = true := by decide +kernel
theorem j46 : covers 255 [v11_0] [v34_0] = true := by decide +kernel
def v69_0 : Nat := 8
def v69_1 : Nat := 240
theorem j47 : covers 255 [v69_0,v69_1] [v11_0,v2_0] = true := by decide +kernel
theorem j48 : covers 255 [v11_0,v2_0] [v69_0,v69_1] = true := by decide +kernel
def v72_0 : Nat := 240
theorem j49 : covers 255 [v69_0,v69_1] [v72_0] = true := by decide +kernel
theorem j50 : covers 255 [v72_0] [v2_0] = true := by decide +kernel
theorem j51 : covers 255 [v2_0] [v72_0] = true := by decide +kernel
def v76_0 : Nat := 248
theorem j52 : covers 255 [v69_0,v69_1] [v76_0] = true := by decide +kernel
theorem j53 : covers 255 [v76_0] [v11_0] = true := by decide +kernel
theorem j54 : covers 255 [v11_0] [v76_0] = true := by decide +kernel
def v80_0 : Nat := 248
theorem j55 : covers 255 [v69_0,v69_1] [v80_0] = true := by decide +kernel
theorem j56 : covers 255 [v80_0] [v11_0] = true := by decide +kernel
theorem j57 : covers 255 [v11_0] [v80_0] = true := by decide +kernel
end U28Sa8edb2d3fa8e51ef36e3ff819b0eff387e0b844f50ccb7890cacfef3112772ea
namespace U29S3bb58d33e733faeb7f1b9e0e189b7dca20436144c668fc5aba5e228e87991bae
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
def v24_0 : Nat := 2
def v24_1 : Nat := 4
theorem j11 : covers 15 [v6_0,v5_0,v4_0] [v24_0,v24_1] = false := by decide +kernel
theorem j12 : covers 15 [v6_0,v5_0,v4_0,v20_0] [v24_0,v24_1] = true := by decide +kernel
def v27_0 : Nat := 6
theorem j13 : covers 15 [v24_0,v24_1] [v27_0] = true := by decide +kernel
theorem j14 : covers 15 [v4_0,v27_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v4_0,v5_0] [v27_0] = true := by decide +kernel
def v31_0 : Nat := 4
theorem j16 : covers 15 [v24_0,v24_1] [v31_0] = true := by decide +kernel
theorem j17 : covers 15 [v5_0,v6_0,v31_0] [v9_0] = true := by decide +kernel
theorem j18 : covers 15 [v5_0,v6_0,v9_0] [v31_0] = true := by decide +kernel
def v35_0 : Nat := 2
def v35_1 : Nat := 4
theorem j19 : covers 15 [v6_0,v5_0,v4_0] [v35_0,v35_1] = false := by decide +kernel
theorem j20 : covers 15 [v6_0,v5_0,v4_0,v20_0] [v35_0,v35_1] = true := by decide +kernel
def v38_0 : Nat := 6
theorem j21 : covers 15 [v35_0,v35_1] [v38_0] = true := by decide +kernel
theorem j22 : covers 15 [v4_0,v38_0] [v5_0] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v5_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 4
theorem j24 : covers 15 [v35_0,v35_1] [v42_0] = true := by decide +kernel
theorem j25 : covers 15 [v5_0,v6_0,v42_0] [v9_0] = true := by decide +kernel
theorem j26 : covers 15 [v5_0,v6_0,v9_0] [v42_0] = true := by decide +kernel
theorem j27 : covers 15 [v27_0] [v5_0] = true := by decide +kernel
theorem j28 : covers 15 [v5_0] [v27_0] = true := by decide +kernel
theorem j29 : covers 15 [v27_0] [v5_0] = true := by decide +kernel
theorem j30 : covers 15 [v5_0] [v27_0] = true := by decide +kernel
theorem j31 : covers 15 [v31_0] [v9_0] = false := by decide +kernel
theorem j32 : covers 15 [v9_0] [v31_0] = false := by decide +kernel
theorem j33 : covers 15 [v6_0,v31_0] [v9_0] = true := by decide +kernel
theorem j34 : covers 15 [v6_0,v9_0] [v31_0] = true := by decide +kernel
theorem j35 : covers 15 [v5_0,v31_0] [v9_0] = false := by decide +kernel
theorem j36 : covers 15 [v5_0,v9_0] [v31_0] = true := by decide +kernel
def v56_0 : Nat := 10
def v56_1 : Nat := 12
theorem j37 : covers 15 [v56_0,v56_1] [v9_0,v5_0] = true := by decide +kernel
theorem j38 : covers 15 [v9_0,v5_0] [v56_0,v56_1] = true := by decide +kernel
def v59_0 : Nat := 6
theorem j39 : covers 15 [v56_0,v56_1] [v59_0] = true := by decide +kernel
theorem j40 : covers 15 [v59_0] [v5_0] = true := by decide +kernel
theorem j41 : covers 15 [v5_0] [v59_0] = true := by decide +kernel
def v63_0 : Nat := 12
theorem j42 : covers 15 [v56_0,v56_1] [v63_0] = true := by decide +kernel
theorem j43 : covers 15 [v63_0] [v9_0] = true := by decide +kernel
theorem j44 : covers 15 [v9_0] [v63_0] = true := by decide +kernel
end U29S3bb58d33e733faeb7f1b9e0e189b7dca20436144c668fc5aba5e228e87991bae
namespace U30Sed339aa9486b3acee5d74eef7187d20b02ed940ba9df6992b17d506953a08240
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
def v27_0 : Nat := 0xff00
theorem j12 : covers 0xffff [v6_0,v12_0,v9_0,v10_0] [v27_0] = false := by decide +kernel
theorem j13 : covers 0xffff [v6_0,v12_0,v9_0,v10_0,v23_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 0xff00
theorem j14 : covers 0xffff [v27_0] [v30_0] = true := by decide +kernel
theorem j15 : covers 0xffff [v12_0,v30_0] [v8_0] = true := by decide +kernel
theorem j16 : covers 0xffff [v12_0,v8_0] [v30_0] = true := by decide +kernel
theorem j17 : covers 0xffff [v9_0,v10_0,v30_0] [v8_0] = true := by decide +kernel
theorem j18 : covers 0xffff [v9_0,v10_0,v8_0] [v30_0] = true := by decide +kernel
theorem j19 : covers 0xffff [v6_0,v30_0] [v8_0] = true := by decide +kernel
theorem j20 : covers 0xffff [v6_0,v8_0] [v30_0] = true := by decide +kernel
def v38_0 : Nat := 0xff00
theorem j21 : covers 0xffff [v6_0,v12_0,v9_0,v10_0] [v38_0] = false := by decide +kernel
theorem j22 : covers 0xffff [v6_0,v12_0,v9_0,v10_0,v23_0] [v38_0] = true := by decide +kernel
def v41_0 : Nat := 0xff00
theorem j23 : covers 0xffff [v38_0] [v41_0] = true := by decide +kernel
theorem j24 : covers 0xffff [v12_0,v41_0] [v8_0] = true := by decide +kernel
theorem j25 : covers 0xffff [v12_0,v8_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 0xff00
theorem j26 : covers 0xffff [v38_0] [v45_0] = true := by decide +kernel
theorem j27 : covers 0xffff [v9_0,v10_0,v45_0] [v8_0] = true := by decide +kernel
theorem j28 : covers 0xffff [v9_0,v10_0,v8_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 0xff00
theorem j29 : covers 0xffff [v38_0] [v49_0] = true := by decide +kernel
theorem j30 : covers 0xffff [v6_0,v49_0] [v8_0] = true := by decide +kernel
theorem j31 : covers 0xffff [v6_0,v8_0] [v49_0] = true := by decide +kernel
theorem j32 : covers 0xffff [v30_0] [v8_0] = true := by decide +kernel
theorem j33 : covers 0xffff [v8_0] [v30_0] = true := by decide +kernel
theorem j34 : covers 0xffff [v30_0] [v8_0] = true := by decide +kernel
theorem j35 : covers 0xffff [v8_0] [v30_0] = true := by decide +kernel
theorem j36 : covers 0xffff [v30_0] [v8_0] = true := by decide +kernel
theorem j37 : covers 0xffff [v8_0] [v30_0] = true := by decide +kernel
theorem j38 : covers 0xffff [v10_0,v30_0] [v8_0] = true := by decide +kernel
theorem j39 : covers 0xffff [v10_0,v8_0] [v30_0] = true := by decide +kernel
theorem j40 : covers 0xffff [v9_0,v30_0] [v8_0] = true := by decide +kernel
theorem j41 : covers 0xffff [v9_0,v8_0] [v30_0] = true := by decide +kernel
theorem j42 : covers 0xffff [v30_0] [v8_0] = true := by decide +kernel
theorem j43 : covers 0xffff [v8_0] [v30_0] = true := by decide +kernel
theorem j44 : covers 0xffff [v30_0] [v8_0] = true := by decide +kernel
theorem j45 : covers 0xffff [v8_0] [v30_0] = true := by decide +kernel
def v67_0 : Nat := 0xff00
theorem j46 : covers 0xffff [v67_0] [v8_0] = true := by decide +kernel
theorem j47 : covers 0xffff [v8_0] [v67_0] = true := by decide +kernel
def v70_0 : Nat := 0xff00
theorem j48 : covers 0xffff [v67_0] [v70_0] = true := by decide +kernel
theorem j49 : covers 0xffff [v70_0] [v8_0] = true := by decide +kernel
theorem j50 : covers 0xffff [v8_0] [v70_0] = true := by decide +kernel
def v74_0 : Nat := 0xff00
theorem j51 : covers 0xffff [v67_0] [v74_0] = true := by decide +kernel
theorem j52 : covers 0xffff [v74_0] [v8_0] = true := by decide +kernel
theorem j53 : covers 0xffff [v8_0] [v74_0] = true := by decide +kernel
def v78_0 : Nat := 0xff00
theorem j54 : covers 0xffff [v67_0] [v78_0] = true := by decide +kernel
theorem j55 : covers 0xffff [v78_0] [v8_0] = true := by decide +kernel
theorem j56 : covers 0xffff [v8_0] [v78_0] = true := by decide +kernel
end U30Sed339aa9486b3acee5d74eef7187d20b02ed940ba9df6992b17d506953a08240
namespace U31S939be181148f5a34d4ed0070d9b934cae8c70aa8a6fa19c68c2c8bbfbb396118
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
def v22_0 : Nat := 4
def v22_1 : Nat := 8
theorem j11 : covers 15 [v2_0,v4_0,v8_0] [v22_0,v22_1] = false := by decide +kernel
theorem j12 : covers 15 [v2_0,v4_0,v8_0,v18_0] [v22_0,v22_1] = true := by decide +kernel
def v25_0 : Nat := 12
theorem j13 : covers 15 [v22_0,v22_1] [v25_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v25_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v5_0] [v25_0] = true := by decide +kernel
def v29_0 : Nat := 8
theorem j16 : covers 15 [v22_0,v22_1] [v29_0] = true := by decide +kernel
theorem j17 : covers 15 [v8_0,v29_0] [v6_0] = true := by decide +kernel
theorem j18 : covers 15 [v8_0,v6_0] [v29_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v4_0,v29_0] [v6_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v4_0,v6_0] [v29_0] = true := by decide +kernel
def v35_0 : Nat := 4
def v35_1 : Nat := 8
theorem j21 : covers 15 [v2_0,v4_0,v8_0] [v35_0,v35_1] = false := by decide +kernel
theorem j22 : covers 15 [v2_0,v4_0,v8_0,v18_0] [v35_0,v35_1] = true := by decide +kernel
def v38_0 : Nat := 12
theorem j23 : covers 15 [v35_0,v35_1] [v38_0] = true := by decide +kernel
theorem j24 : covers 15 [v2_0,v38_0] [v5_0] = true := by decide +kernel
theorem j25 : covers 15 [v2_0,v5_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 8
theorem j26 : covers 15 [v35_0,v35_1] [v42_0] = true := by decide +kernel
theorem j27 : covers 15 [v8_0,v42_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 15 [v8_0,v6_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 8
theorem j29 : covers 15 [v35_0,v35_1] [v46_0] = true := by decide +kernel
theorem j30 : covers 15 [v2_0,v4_0,v46_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 15 [v2_0,v4_0,v6_0] [v46_0] = true := by decide +kernel
theorem j32 : covers 15 [v25_0] [v5_0] = true := by decide +kernel
theorem j33 : covers 15 [v5_0] [v25_0] = true := by decide +kernel
theorem j34 : covers 15 [v25_0] [v5_0] = true := by decide +kernel
theorem j35 : covers 15 [v5_0] [v25_0] = true := by decide +kernel
theorem j36 : covers 15 [v29_0] [v6_0] = false := by decide +kernel
theorem j37 : covers 15 [v6_0] [v29_0] = false := by decide +kernel
theorem j38 : covers 15 [v29_0] [v6_0] = false := by decide +kernel
theorem j39 : covers 15 [v6_0] [v29_0] = false := by decide +kernel
theorem j40 : covers 15 [v29_0] [v6_0] = false := by decide +kernel
theorem j41 : covers 15 [v6_0] [v29_0] = false := by decide +kernel
theorem j42 : covers 15 [v4_0,v29_0] [v6_0] = false := by decide +kernel
theorem j43 : covers 15 [v4_0,v6_0] [v29_0] = true := by decide +kernel
theorem j44 : covers 15 [v2_0,v29_0] [v6_0] = false := by decide +kernel
theorem j45 : covers 15 [v2_0,v6_0] [v29_0] = false := by decide +kernel
def v64_0 : Nat := 10
def v64_1 : Nat := 12
theorem j46 : covers 15 [v64_0,v64_1] [v5_0,v6_0] = true := by decide +kernel
theorem j47 : covers 15 [v5_0,v6_0] [v64_0,v64_1] = true := by decide +kernel
def v67_0 : Nat := 12
theorem j48 : covers 15 [v64_0,v64_1] [v67_0] = true := by decide +kernel
theorem j49 : covers 15 [v67_0] [v5_0] = true := by decide +kernel
theorem j50 : covers 15 [v5_0] [v67_0] = true := by decide +kernel
def v71_0 : Nat := 10
theorem j51 : covers 15 [v64_0,v64_1] [v71_0] = true := by decide +kernel
theorem j52 : covers 15 [v71_0] [v6_0] = true := by decide +kernel
theorem j53 : covers 15 [v6_0] [v71_0] = true := by decide +kernel
def v75_0 : Nat := 10
theorem j54 : covers 15 [v64_0,v64_1] [v75_0] = true := by decide +kernel
theorem j55 : covers 15 [v75_0] [v6_0] = true := by decide +kernel
theorem j56 : covers 15 [v6_0] [v75_0] = true := by decide +kernel
end U31S939be181148f5a34d4ed0070d9b934cae8c70aa8a6fa19c68c2c8bbfbb396118
namespace U32S144fb10c40a05419aeb6e1aa9ac18b0bb912a04e07dfaa2302b7478e9f87f8dc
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
def v25_0 : Nat := 18
def v25_1 : Nat := 24
theorem j15 : covers 31 [v2_0,v3_0] [v25_0,v25_1] = false := by decide +kernel
theorem j16 : covers 31 [v2_0,v3_0,v21_0] [v25_0,v25_1] = true := by decide +kernel
def v28_0 : Nat := 15
theorem j17 : covers 31 [v25_0,v25_1] [v28_0] = true := by decide +kernel
theorem j18 : covers 31 [v2_0,v28_0] [v4_0] = true := by decide +kernel
theorem j19 : covers 31 [v2_0,v4_0] [v28_0] = true := by decide +kernel
theorem j20 : covers 31 [v3_0,v28_0] [v4_0] = true := by decide +kernel
theorem j21 : covers 31 [v3_0,v4_0] [v28_0] = true := by decide +kernel
def v34_0 : Nat := 2
theorem j22 : covers 31 [v25_0,v25_1] [v34_0] = true := by decide +kernel
theorem j23 : covers 31 [v2_0,v3_0,v34_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 31 [v2_0,v3_0,v5_0] [v34_0] = true := by decide +kernel
def v38_0 : Nat := 8
theorem j25 : covers 31 [v25_0,v25_1] [v38_0] = true := by decide +kernel
theorem j26 : covers 31 [v2_0,v3_0,v38_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 31 [v2_0,v3_0,v6_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 18
def v42_1 : Nat := 24
theorem j28 : covers 31 [v2_0,v3_0] [v42_0,v42_1] = false := by decide +kernel
theorem j29 : covers 31 [v2_0,v3_0,v21_0] [v42_0,v42_1] = true := by decide +kernel
def v45_0 : Nat := 15
theorem j30 : covers 31 [v42_0,v42_1] [v45_0] = true := by decide +kernel
theorem j31 : covers 31 [v2_0,v45_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 31 [v2_0,v4_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 15
theorem j33 : covers 31 [v42_0,v42_1] [v49_0] = true := by decide +kernel
theorem j34 : covers 31 [v3_0,v49_0] [v4_0] = true := by decide +kernel
theorem j35 : covers 31 [v3_0,v4_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 2
theorem j36 : covers 31 [v42_0,v42_1] [v53_0] = true := by decide +kernel
theorem j37 : covers 31 [v2_0,v3_0,v53_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 31 [v2_0,v3_0,v5_0] [v53_0] = true := by decide +kernel
def v57_0 : Nat := 8
theorem j39 : covers 31 [v42_0,v42_1] [v57_0] = true := by decide +kernel
theorem j40 : covers 31 [v2_0,v3_0,v57_0] [v6_0] = true := by decide +kernel
theorem j41 : covers 31 [v2_0,v3_0,v6_0] [v57_0] = true := by decide +kernel
theorem j42 : covers 31 [v28_0] [v4_0] = true := by decide +kernel
theorem j43 : covers 31 [v4_0] [v28_0] = true := by decide +kernel
theorem j44 : covers 31 [v28_0] [v4_0] = true := by decide +kernel
theorem j45 : covers 31 [v4_0] [v28_0] = true := by decide +kernel
theorem j46 : covers 31 [v28_0] [v4_0] = true := by decide +kernel
theorem j47 : covers 31 [v4_0] [v28_0] = true := by decide +kernel
theorem j48 : covers 31 [v28_0] [v4_0] = true := by decide +kernel
theorem j49 : covers 31 [v4_0] [v28_0] = true := by decide +kernel
theorem j50 : covers 31 [v34_0] [v5_0] = false := by decide +kernel
theorem j51 : covers 31 [v5_0] [v34_0] = false := by decide +kernel
theorem j52 : covers 31 [v3_0,v34_0] [v5_0] = false := by decide +kernel
theorem j53 : covers 31 [v3_0,v5_0] [v34_0] = false := by decide +kernel
theorem j54 : covers 31 [v2_0,v34_0] [v5_0] = true := by decide +kernel
theorem j55 : covers 31 [v2_0,v5_0] [v34_0] = true := by decide +kernel
theorem j56 : covers 31 [v38_0] [v6_0] = true := by decide +kernel
theorem j57 : covers 31 [v6_0] [v38_0] = true := by decide +kernel
theorem j58 : covers 31 [v3_0,v38_0] [v6_0] = true := by decide +kernel
theorem j59 : covers 31 [v3_0,v6_0] [v38_0] = true := by decide +kernel
theorem j60 : covers 31 [v2_0,v38_0] [v6_0] = true := by decide +kernel
theorem j61 : covers 31 [v2_0,v6_0] [v38_0] = true := by decide +kernel
def v81_0 : Nat := 22
def v81_1 : Nat := 24
theorem j62 : covers 31 [v81_0,v81_1] [v4_0,v6_0,v5_0] = true := by decide +kernel
theorem j63 : covers 31 [v4_0,v6_0,v5_0] [v81_0,v81_1] = true := by decide +kernel
def v84_0 : Nat := 16
theorem j64 : covers 31 [v81_0,v81_1] [v84_0] = true := by decide +kernel
theorem j65 : covers 31 [v84_0] [v4_0] = true := by decide +kernel
theorem j66 : covers 31 [v4_0] [v84_0] = true := by decide +kernel
def v88_0 : Nat := 16
theorem j67 : covers 31 [v81_0,v81_1] [v88_0] = true := by decide +kernel
theorem j68 : covers 31 [v88_0] [v4_0] = true := by decide +kernel
theorem j69 : covers 31 [v4_0] [v88_0] = true := by decide +kernel
def v92_0 : Nat := 30
theorem j70 : covers 31 [v81_0,v81_1] [v92_0] = true := by decide +kernel
theorem j71 : covers 31 [v92_0] [v5_0] = true := by decide +kernel
theorem j72 : covers 31 [v5_0] [v92_0] = true := by decide +kernel
def v96_0 : Nat := 8
theorem j73 : covers 31 [v81_0,v81_1] [v96_0] = true := by decide +kernel
theorem j74 : covers 31 [v96_0] [v6_0] = true := by decide +kernel
theorem j75 : covers 31 [v6_0] [v96_0] = true := by decide +kernel
end U32S144fb10c40a05419aeb6e1aa9ac18b0bb912a04e07dfaa2302b7478e9f87f8dc
namespace U33S67e3c3e7b2ad558cf4efa8d3951b0b238470106f30af0376f7f3c24b5bd7df4d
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
def v17_0 : Nat := 8
theorem j8 : covers 15 [v2_0,v3_0,v4_0] [v17_0] = false := by decide +kernel
theorem j9 : covers 15 [v2_0,v3_0,v4_0,v13_0] [v17_0] = true := by decide +kernel
def v20_0 : Nat := 8
theorem j10 : covers 15 [v17_0] [v20_0] = true := by decide +kernel
theorem j11 : covers 15 [v2_0,v3_0,v4_0,v20_0] [v6_0] = true := by decide +kernel
theorem j12 : covers 15 [v2_0,v3_0,v4_0,v6_0] [v20_0] = true := by decide +kernel
def v24_0 : Nat := 8
theorem j13 : covers 15 [v2_0,v3_0,v4_0] [v24_0] = false := by decide +kernel
theorem j14 : covers 15 [v2_0,v3_0,v4_0,v13_0] [v24_0] = true := by decide +kernel
def v27_0 : Nat := 8
theorem j15 : covers 15 [v24_0] [v27_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v3_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v3_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
theorem j18 : covers 15 [v20_0] [v6_0] = false := by decide +kernel
theorem j19 : covers 15 [v6_0] [v20_0] = false := by decide +kernel
theorem j20 : covers 15 [v3_0,v4_0,v20_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 15 [v3_0,v4_0,v6_0] [v20_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v4_0,v20_0] [v6_0] = true := by decide +kernel
theorem j23 : covers 15 [v2_0,v4_0,v6_0] [v20_0] = true := by decide +kernel
theorem j24 : covers 15 [v2_0,v3_0,v20_0] [v6_0] = true := by decide +kernel
theorem j25 : covers 15 [v2_0,v3_0,v6_0] [v20_0] = true := by decide +kernel
def v39_0 : Nat := 4
theorem j26 : covers 15 [v39_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 15 [v6_0] [v39_0] = true := by decide +kernel
def v42_0 : Nat := 4
theorem j28 : covers 15 [v39_0] [v42_0] = true := by decide +kernel
theorem j29 : covers 15 [v42_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 15 [v6_0] [v42_0] = true := by decide +kernel
end U33S67e3c3e7b2ad558cf4efa8d3951b0b238470106f30af0376f7f3c24b5bd7df4d
namespace U34S6a2feb94446c8b3eae28d79d11d3f5eb1d380586f29c2e2e7b22c11d52df3bca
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
def v18_0 : Nat := 18
theorem j10 : covers 31 [v3_0,v3_1,v2_0] [v18_0] = true := by decide +kernel
theorem j11 : covers 31 [v3_0,v3_1,v2_0,v14_0] [v18_0] = true := by decide +kernel
def v21_0 : Nat := 13
theorem j12 : covers 31 [v18_0] [v21_0] = true := by decide +kernel
theorem j13 : covers 31 [v2_0,v21_0] [v5_0] = true := by decide +kernel
theorem j14 : covers 31 [v2_0,v5_0] [v21_0] = true := by decide +kernel
theorem j15 : covers 31 [v3_0,v3_1,v21_0] [v4_0] = true := by decide +kernel
theorem j16 : covers 31 [v3_0,v3_1,v4_0] [v21_0] = true := by decide +kernel
def v27_0 : Nat := 18
theorem j17 : covers 31 [v3_0,v3_1,v2_0] [v27_0] = true := by decide +kernel
theorem j18 : covers 31 [v3_0,v3_1,v2_0,v14_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 13
theorem j19 : covers 31 [v27_0] [v30_0] = true := by decide +kernel
theorem j20 : covers 31 [v2_0,v30_0] [v5_0] = true := by decide +kernel
theorem j21 : covers 31 [v2_0,v5_0] [v30_0] = true := by decide +kernel
def v34_0 : Nat := 13
theorem j22 : covers 31 [v27_0] [v34_0] = true := by decide +kernel
theorem j23 : covers 31 [v3_0,v3_1,v34_0] [v4_0] = true := by decide +kernel
theorem j24 : covers 31 [v3_0,v3_1,v4_0] [v34_0] = true := by decide +kernel
theorem j25 : covers 31 [v21_0] [v5_0] = false := by decide +kernel
theorem j26 : covers 31 [v5_0] [v21_0] = false := by decide +kernel
theorem j27 : covers 31 [v21_0] [v5_0] = false := by decide +kernel
theorem j28 : covers 31 [v5_0] [v21_0] = false := by decide +kernel
theorem j29 : covers 31 [v21_0] [v4_0] = false := by decide +kernel
theorem j30 : covers 31 [v4_0] [v21_0] = false := by decide +kernel
theorem j31 : covers 31 [v21_0] [v4_0] = false := by decide +kernel
theorem j32 : covers 31 [v4_0] [v21_0] = false := by decide +kernel
def v46_0 : Nat := 18
def v46_1 : Nat := 4
theorem j33 : covers 31 [v46_0,v46_1] [v4_0,v5_0] = true := by decide +kernel
theorem j34 : covers 31 [v4_0,v5_0] [v46_0,v46_1] = true := by decide +kernel
def v49_0 : Nat := 22
theorem j35 : covers 31 [v46_0,v46_1] [v49_0] = true := by decide +kernel
theorem j36 : covers 31 [v49_0] [v5_0] = true := by decide +kernel
theorem j37 : covers 31 [v5_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 4
theorem j38 : covers 31 [v46_0,v46_1] [v53_0] = true := by decide +kernel
theorem j39 : covers 31 [v53_0] [v4_0] = true := by decide +kernel
theorem j40 : covers 31 [v4_0] [v53_0] = true := by decide +kernel
end U34S6a2feb94446c8b3eae28d79d11d3f5eb1d380586f29c2e2e7b22c11d52df3bca
namespace U35S734458077c6832719ec1415f0e2aa015651609bdd45b0e25bf6f361c4fd3885a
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
def v47_0 : Nat := 0xaaaaaaaa
theorem j17 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0] [v47_0] = true := by decide +kernel
theorem j18 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0,v43_0] [v47_0] = true := by decide +kernel
def v50_0 : Nat := 0xaaaaaaaa
theorem j19 : covers 0xffffffff [v47_0] [v50_0] = true := by decide +kernel
theorem j20 : covers 0xffffffff [v17_0,v50_0] [v15_0] = true := by decide +kernel
theorem j21 : covers 0xffffffff [v17_0,v15_0] [v50_0] = true := by decide +kernel
theorem j22 : covers 0xffffffff [v23_0,v50_0] [v15_0] = true := by decide +kernel
theorem j23 : covers 0xffffffff [v23_0,v15_0] [v50_0] = true := by decide +kernel
theorem j24 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0,v50_0] [v15_0] = true := by decide +kernel
theorem j25 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0,v15_0] [v50_0] = true := by decide +kernel
def v58_0 : Nat := 0xaaaaaaaa
theorem j26 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0] [v58_0] = true := by decide +kernel
theorem j27 : covers 0xffffffff [v17_0,v13_0,v14_0,v23_0,v11_0,v12_0,v43_0] [v58_0] = true := by decide +kernel
def v61_0 : Nat := 0xaaaaaaaa
theorem j28 : covers 0xffffffff [v58_0] [v61_0] = true := by decide +kernel
theorem j29 : covers 0xffffffff [v17_0,v61_0] [v15_0] = true := by decide +kernel
theorem j30 : covers 0xffffffff [v17_0,v15_0] [v61_0] = true := by decide +kernel
def v65_0 : Nat := 0xaaaaaaaa
theorem j31 : covers 0xffffffff [v58_0] [v65_0] = true := by decide +kernel
theorem j32 : covers 0xffffffff [v23_0,v65_0] [v15_0] = true := by decide +kernel
theorem j33 : covers 0xffffffff [v23_0,v15_0] [v65_0] = true := by decide +kernel
def v69_0 : Nat := 0xaaaaaaaa
theorem j34 : covers 0xffffffff [v58_0] [v69_0] = true := by decide +kernel
theorem j35 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0,v69_0] [v15_0] = true := by decide +kernel
theorem j36 : covers 0xffffffff [v11_0,v12_0,v13_0,v14_0,v15_0] [v69_0] = true := by decide +kernel
theorem j37 : covers 0xffffffff [v50_0] [v15_0] = true := by decide +kernel
theorem j38 : covers 0xffffffff [v15_0] [v50_0] = true := by decide +kernel
theorem j39 : covers 0xffffffff [v50_0] [v15_0] = true := by decide +kernel
theorem j40 : covers 0xffffffff [v15_0] [v50_0] = true := by decide +kernel
theorem j41 : covers 0xffffffff [v50_0] [v15_0] = true := by decide +kernel
theorem j42 : covers 0xffffffff [v15_0] [v50_0] = true := by decide +kernel
theorem j43 : covers 0xffffffff [v50_0] [v15_0] = true := by decide +kernel
theorem j44 : covers 0xffffffff [v15_0] [v50_0] = true := by decide +kernel
theorem j45 : covers 0xffffffff [v50_0] [v15_0] = true := by decide +kernel
theorem j46 : covers 0xffffffff [v15_0] [v50_0] = true := by decide +kernel
theorem j47 : covers 0xffffffff [v12_0,v13_0,v14_0,v50_0] [v15_0] = true := by decide +kernel
theorem j48 : covers 0xffffffff [v12_0,v13_0,v14_0,v15_0] [v50_0] = true := by decide +kernel
theorem j49 : covers 0xffffffff [v11_0,v13_0,v14_0,v50_0] [v15_0] = true := by decide +kernel
theorem j50 : covers 0xffffffff [v11_0,v13_0,v14_0,v15_0] [v50_0] = true := by decide +kernel
theorem j51 : covers 0xffffffff [v11_0,v12_0,v14_0,v50_0] [v15_0] = true := by decide +kernel
theorem j52 : covers 0xffffffff [v11_0,v12_0,v14_0,v15_0] [v50_0] = true := by decide +kernel
theorem j53 : covers 0xffffffff [v11_0,v12_0,v13_0,v50_0] [v15_0] = true := by decide +kernel
theorem j54 : covers 0xffffffff [v11_0,v12_0,v13_0,v15_0] [v50_0] = true := by decide +kernel
def v91_0 : Nat := 0xaaaaaaaa
theorem j55 : covers 0xffffffff [v91_0] [v15_0] = true := by decide +kernel
theorem j56 : covers 0xffffffff [v15_0] [v91_0] = true := by decide +kernel
def v94_0 : Nat := 0xaaaaaaaa
theorem j57 : covers 0xffffffff [v91_0] [v94_0] = true := by decide +kernel
theorem j58 : covers 0xffffffff [v94_0] [v15_0] = true := by decide +kernel
theorem j59 : covers 0xffffffff [v15_0] [v94_0] = true := by decide +kernel
def v98_0 : Nat := 0xaaaaaaaa
theorem j60 : covers 0xffffffff [v91_0] [v98_0] = true := by decide +kernel
theorem j61 : covers 0xffffffff [v98_0] [v15_0] = true := by decide +kernel
theorem j62 : covers 0xffffffff [v15_0] [v98_0] = true := by decide +kernel
def v102_0 : Nat := 0xaaaaaaaa
theorem j63 : covers 0xffffffff [v91_0] [v102_0] = true := by decide +kernel
theorem j64 : covers 0xffffffff [v102_0] [v15_0] = true := by decide +kernel
theorem j65 : covers 0xffffffff [v15_0] [v102_0] = true := by decide +kernel
end U35S734458077c6832719ec1415f0e2aa015651609bdd45b0e25bf6f361c4fd3885a
namespace U36Se8f0a912b4eee43b069fe6a9511beac7b321002d87b3d1468ad7806194a344ed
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
def v34_0 : Nat := 2
def v34_1 : Nat := 60
theorem j10 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0] [v34_0,v34_1] = false := by decide +kernel
theorem j11 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0,v30_0] [v34_0,v34_1] = true := by decide +kernel
def v37_0 : Nat := 60
theorem j12 : covers 63 [v34_0,v34_1] [v37_0] = true := by decide +kernel
theorem j13 : covers 63 [v10_0,v37_0] [v21_0] = true := by decide +kernel
theorem j14 : covers 63 [v10_0,v21_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 2
theorem j15 : covers 63 [v34_0,v34_1] [v41_0] = true := by decide +kernel
theorem j16 : covers 63 [v10_0,v11_0,v12_0,v13_0,v14_0,v41_0] [v4_0] = true := by decide +kernel
theorem j17 : covers 63 [v10_0,v11_0,v12_0,v13_0,v14_0,v4_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 2
def v45_1 : Nat := 60
theorem j18 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0] [v45_0,v45_1] = false := by decide +kernel
theorem j19 : covers 63 [v10_0,v11_0,v13_0,v12_0,v14_0,v30_0] [v45_0,v45_1] = true := by decide +kernel
def v48_0 : Nat := 60
theorem j20 : covers 63 [v45_0,v45_1] [v48_0] = true := by decide +kernel
theorem j21 : covers 63 [v10_0,v48_0] [v21_0] = true := by decide +kernel
theorem j22 : covers 63 [v10_0,v21_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 2
theorem j23 : covers 63 [v45_0,v45_1] [v52_0] = true := by decide +kernel
theorem j24 : covers 63 [v10_0,v11_0,v12_0,v13_0,v14_0,v52_0] [v4_0] = true := by decide +kernel
theorem j25 : covers 63 [v10_0,v11_0,v12_0,v13_0,v14_0,v4_0] [v52_0] = true := by decide +kernel
theorem j26 : covers 63 [v37_0] [v21_0] = true := by decide +kernel
theorem j27 : covers 63 [v21_0] [v37_0] = true := by decide +kernel
theorem j28 : covers 63 [v37_0] [v21_0] = true := by decide +kernel
theorem j29 : covers 63 [v21_0] [v37_0] = true := by decide +kernel
theorem j30 : covers 63 [v41_0] [v4_0] = true := by decide +kernel
theorem j31 : covers 63 [v4_0] [v41_0] = true := by decide +kernel
theorem j32 : covers 63 [v11_0,v12_0,v13_0,v14_0,v41_0] [v4_0] = true := by decide +kernel
theorem j33 : covers 63 [v11_0,v12_0,v13_0,v14_0,v4_0] [v41_0] = true := by decide +kernel
theorem j34 : covers 63 [v10_0,v12_0,v13_0,v14_0,v41_0] [v4_0] = true := by decide +kernel
theorem j35 : covers 63 [v10_0,v12_0,v13_0,v14_0,v4_0] [v41_0] = true := by decide +kernel
theorem j36 : covers 63 [v10_0,v11_0,v13_0,v14_0,v41_0] [v4_0] = true := by decide +kernel
theorem j37 : covers 63 [v10_0,v11_0,v13_0,v14_0,v4_0] [v41_0] = true := by decide +kernel
theorem j38 : covers 63 [v10_0,v11_0,v12_0,v14_0,v41_0] [v4_0] = true := by decide +kernel
theorem j39 : covers 63 [v10_0,v11_0,v12_0,v14_0,v4_0] [v41_0] = true := by decide +kernel
theorem j40 : covers 63 [v10_0,v11_0,v12_0,v13_0,v41_0] [v4_0] = true := by decide +kernel
theorem j41 : covers 63 [v10_0,v11_0,v12_0,v13_0,v4_0] [v41_0] = true := by decide +kernel
def v72_0 : Nat := 2
def v72_1 : Nat := 60
theorem j42 : covers 63 [v72_0,v72_1] [v4_0,v21_0] = true := by decide +kernel
theorem j43 : covers 63 [v4_0,v21_0] [v72_0,v72_1] = true := by decide +kernel
def v75_0 : Nat := 60
theorem j44 : covers 63 [v72_0,v72_1] [v75_0] = true := by decide +kernel
theorem j45 : covers 63 [v75_0] [v21_0] = true := by decide +kernel
theorem j46 : covers 63 [v21_0] [v75_0] = true := by decide +kernel
def v79_0 : Nat := 2
theorem j47 : covers 63 [v72_0,v72_1] [v79_0] = true := by decide +kernel
theorem j48 : covers 63 [v79_0] [v4_0] = true := by decide +kernel
theorem j49 : covers 63 [v4_0] [v79_0] = true := by decide +kernel
end U36Se8f0a912b4eee43b069fe6a9511beac7b321002d87b3d1468ad7806194a344ed
namespace U37Sc3dcf1b6cb87edaa4cd8214b4da884ab55c90136b9ce56e47c2baf49a958e271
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
def v35_0 : Nat := 170
def v35_1 : Nat := 48
theorem j14 : covers 255 [v17_0,v16_0,v15_0,v10_0] [v35_0,v35_1] = false := by decide +kernel
theorem j15 : covers 255 [v17_0,v16_0,v15_0,v10_0,v31_0] [v35_0,v35_1] = true := by decide +kernel
def v38_0 : Nat := 48
theorem j16 : covers 255 [v35_0,v35_1] [v38_0] = true := by decide +kernel
theorem j17 : covers 255 [v10_0,v38_0] [v4_0] = true := by decide +kernel
theorem j18 : covers 255 [v10_0,v4_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 170
theorem j19 : covers 255 [v35_0,v35_1] [v42_0] = true := by decide +kernel
theorem j20 : covers 255 [v10_0,v15_0,v16_0,v17_0,v42_0] [v7_0] = true := by decide +kernel
theorem j21 : covers 255 [v10_0,v15_0,v16_0,v17_0,v7_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 170
def v46_1 : Nat := 48
theorem j22 : covers 255 [v17_0,v16_0,v15_0,v10_0] [v46_0,v46_1] = false := by decide +kernel
theorem j23 : covers 255 [v17_0,v16_0,v15_0,v10_0,v31_0] [v46_0,v46_1] = true := by decide +kernel
def v49_0 : Nat := 48
theorem j24 : covers 255 [v46_0,v46_1] [v49_0] = true := by decide +kernel
theorem j25 : covers 255 [v10_0,v49_0] [v4_0] = true := by decide +kernel
theorem j26 : covers 255 [v10_0,v4_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 170
theorem j27 : covers 255 [v46_0,v46_1] [v53_0] = true := by decide +kernel
theorem j28 : covers 255 [v10_0,v15_0,v16_0,v17_0,v53_0] [v7_0] = true := by decide +kernel
theorem j29 : covers 255 [v10_0,v15_0,v16_0,v17_0,v7_0] [v53_0] = true := by decide +kernel
theorem j30 : covers 255 [v38_0] [v4_0] = false := by decide +kernel
theorem j31 : covers 255 [v4_0] [v38_0] = false := by decide +kernel
theorem j32 : covers 255 [v38_0] [v4_0] = false := by decide +kernel
theorem j33 : covers 255 [v4_0] [v38_0] = false := by decide +kernel
theorem j34 : covers 255 [v42_0] [v7_0] = true := by decide +kernel
theorem j35 : covers 255 [v7_0] [v42_0] = true := by decide +kernel
theorem j36 : covers 255 [v15_0,v16_0,v17_0,v42_0] [v7_0] = true := by decide +kernel
theorem j37 : covers 255 [v15_0,v16_0,v17_0,v7_0] [v42_0] = true := by decide +kernel
theorem j38 : covers 255 [v10_0,v16_0,v17_0,v42_0] [v7_0] = true := by decide +kernel
theorem j39 : covers 255 [v10_0,v16_0,v17_0,v7_0] [v42_0] = true := by decide +kernel
theorem j40 : covers 255 [v10_0,v15_0,v17_0,v42_0] [v7_0] = true := by decide +kernel
theorem j41 : covers 255 [v10_0,v15_0,v17_0,v7_0] [v42_0] = true := by decide +kernel
theorem j42 : covers 255 [v10_0,v15_0,v16_0,v42_0] [v7_0] = true := by decide +kernel
theorem j43 : covers 255 [v10_0,v15_0,v16_0,v7_0] [v42_0] = true := by decide +kernel
def v71_0 : Nat := 170
def v71_1 : Nat := 60
theorem j44 : covers 255 [v71_0,v71_1] [v4_0,v7_0] = true := by decide +kernel
theorem j45 : covers 255 [v4_0,v7_0] [v71_0,v71_1] = true := by decide +kernel
def v74_0 : Nat := 60
theorem j46 : covers 255 [v71_0,v71_1] [v74_0] = true := by decide +kernel
theorem j47 : covers 255 [v74_0] [v4_0] = true := by decide +kernel
theorem j48 : covers 255 [v4_0] [v74_0] = true := by decide +kernel
def v78_0 : Nat := 170
theorem j49 : covers 255 [v71_0,v71_1] [v78_0] = true := by decide +kernel
theorem j50 : covers 255 [v78_0] [v7_0] = true := by decide +kernel
theorem j51 : covers 255 [v7_0] [v78_0] = true := by decide +kernel
end U37Sc3dcf1b6cb87edaa4cd8214b4da884ab55c90136b9ce56e47c2baf49a958e271
namespace U38Sd44019e6d95296b7e55b5390509eb595e4e1a9679d358cd5f714590660d8546c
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
def v27_0 : Nat := 46
def v27_1 : Nat := 48
theorem j13 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0] [v27_0,v27_1] = false := by decide +kernel
theorem j14 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0,v23_0] [v27_0,v27_1] = true := by decide +kernel
def v30_0 : Nat := 62
theorem j15 : covers 63 [v27_0,v27_1] [v30_0] = true := by decide +kernel
theorem j16 : covers 63 [v4_0,v30_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 63 [v4_0,v5_0] [v30_0] = true := by decide +kernel
def v34_0 : Nat := 48
theorem j18 : covers 63 [v27_0,v27_1] [v34_0] = true := by decide +kernel
theorem j19 : covers 63 [v5_0,v34_0] [v11_0] = true := by decide +kernel
theorem j20 : covers 63 [v5_0,v11_0] [v34_0] = true := by decide +kernel
def v38_0 : Nat := 32
theorem j21 : covers 63 [v27_0,v27_1] [v38_0] = true := by decide +kernel
theorem j22 : covers 63 [v6_0,v7_0,v8_0,v11_0,v38_0] [v9_0] = true := by decide +kernel
theorem j23 : covers 63 [v6_0,v7_0,v8_0,v11_0,v9_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 46
def v42_1 : Nat := 48
theorem j24 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0] [v42_0,v42_1] = false := by decide +kernel
theorem j25 : covers 63 [v11_0,v5_0,v4_0,v6_0,v7_0,v8_0,v23_0] [v42_0,v42_1] = true := by decide +kernel
def v45_0 : Nat := 62
theorem j26 : covers 63 [v42_0,v42_1] [v45_0] = true := by decide +kernel
theorem j27 : covers 63 [v4_0,v45_0] [v5_0] = true := by decide +kernel
theorem j28 : covers 63 [v4_0,v5_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 48
theorem j29 : covers 63 [v42_0,v42_1] [v49_0] = true := by decide +kernel
theorem j30 : covers 63 [v5_0,v49_0] [v11_0] = true := by decide +kernel
theorem j31 : covers 63 [v5_0,v11_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 32
theorem j32 : covers 63 [v42_0,v42_1] [v53_0] = true := by decide +kernel
theorem j33 : covers 63 [v6_0,v7_0,v8_0,v11_0,v53_0] [v9_0] = true := by decide +kernel
theorem j34 : covers 63 [v6_0,v7_0,v8_0,v11_0,v9_0] [v53_0] = true := by decide +kernel
theorem j35 : covers 63 [v30_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 63 [v5_0] [v30_0] = true := by decide +kernel
theorem j37 : covers 63 [v30_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 63 [v5_0] [v30_0] = true := by decide +kernel
theorem j39 : covers 63 [v34_0] [v11_0] = true := by decide +kernel
theorem j40 : covers 63 [v11_0] [v34_0] = true := by decide +kernel
theorem j41 : covers 63 [v34_0] [v11_0] = true := by decide +kernel
theorem j42 : covers 63 [v11_0] [v34_0] = true := by decide +kernel
theorem j43 : covers 63 [v38_0] [v9_0] = false := by decide +kernel
theorem j44 : covers 63 [v9_0] [v38_0] = false := by decide +kernel
theorem j45 : covers 63 [v7_0,v8_0,v11_0,v38_0] [v9_0] = true := by decide +kernel
theorem j46 : covers 63 [v7_0,v8_0,v11_0,v9_0] [v38_0] = true := by decide +kernel
theorem j47 : covers 63 [v6_0,v8_0,v11_0,v38_0] [v9_0] = true := by decide +kernel
theorem j48 : covers 63 [v6_0,v8_0,v11_0,v9_0] [v38_0] = true := by decide +kernel
theorem j49 : covers 63 [v6_0,v7_0,v11_0,v38_0] [v9_0] = true := by decide +kernel
theorem j50 : covers 63 [v6_0,v7_0,v11_0,v9_0] [v38_0] = true := by decide +kernel
theorem j51 : covers 63 [v6_0,v7_0,v8_0,v38_0] [v9_0] = false := by decide +kernel
theorem j52 : covers 63 [v6_0,v7_0,v8_0,v9_0] [v38_0] = false := by decide +kernel
def v75_0 : Nat := 46
def v75_1 : Nat := 48
theorem j53 : covers 63 [v75_0,v75_1] [v11_0,v9_0,v5_0] = true := by decide +kernel
theorem j54 : covers 63 [v11_0,v9_0,v5_0] [v75_0,v75_1] = true := by decide +kernel
def v78_0 : Nat := 62
theorem j55 : covers 63 [v75_0,v75_1] [v78_0] = true := by decide +kernel
theorem j56 : covers 63 [v78_0] [v5_0] = true := by decide +kernel
theorem j57 : covers 63 [v5_0] [v78_0] = true := by decide +kernel
def v82_0 : Nat := 48
theorem j58 : covers 63 [v75_0,v75_1] [v82_0] = true := by decide +kernel
theorem j59 : covers 63 [v82_0] [v11_0] = true := by decide +kernel
theorem j60 : covers 63 [v11_0] [v82_0] = true := by decide +kernel
def v86_0 : Nat := 16
theorem j61 : covers 63 [v75_0,v75_1] [v86_0] = true := by decide +kernel
theorem j62 : covers 63 [v86_0] [v9_0] = true := by decide +kernel
theorem j63 : covers 63 [v9_0] [v86_0] = true := by decide +kernel
end U38Sd44019e6d95296b7e55b5390509eb595e4e1a9679d358cd5f714590660d8546c
namespace U39Sb2b5bdb6367d872a716b891ed706e1b961096db54defaee60293c34120aa4905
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
def v49_0 : Nat := 2
def v49_1 : Nat := 8
theorem j12 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0] [v49_0,v49_1] = false := by decide +kernel
theorem j13 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0,v45_0] [v49_0,v49_1] = true := by decide +kernel
def v52_0 : Nat := 10
theorem j14 : covers 15 [v49_0,v49_1] [v52_0] = true := by decide +kernel
theorem j15 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j16 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j17 : covers 15 [v34_0,v35_0,v52_0] [v9_0] = true := by decide +kernel
theorem j18 : covers 15 [v34_0,v35_0,v9_0] [v52_0] = true := by decide +kernel
def v58_0 : Nat := 8
theorem j19 : covers 15 [v49_0,v49_1] [v58_0] = true := by decide +kernel
theorem j20 : covers 15 [v9_0,v58_0] [v32_0,v33_0] = true := by decide +kernel
theorem j21 : covers 15 [v9_0,v32_0,v33_0] [v58_0] = true := by decide +kernel
def v62_0 : Nat := 2
def v62_1 : Nat := 8
theorem j22 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0] [v62_0,v62_1] = false := by decide +kernel
theorem j23 : covers 15 [v19_0,v20_0,v17_0,v18_0,v34_0,v35_0,v9_0,v16_0,v13_0,v45_0] [v62_0,v62_1] = true := by decide +kernel
def v65_0 : Nat := 10
theorem j24 : covers 15 [v62_0,v62_1] [v65_0] = true := by decide +kernel
theorem j25 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0,v65_0] [v9_0] = true := by decide +kernel
theorem j26 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v20_0,v9_0] [v65_0] = true := by decide +kernel
def v69_0 : Nat := 10
theorem j27 : covers 15 [v62_0,v62_1] [v69_0] = true := by decide +kernel
theorem j28 : covers 15 [v34_0,v35_0,v69_0] [v9_0] = true := by decide +kernel
theorem j29 : covers 15 [v34_0,v35_0,v9_0] [v69_0] = true := by decide +kernel
def v73_0 : Nat := 8
theorem j30 : covers 15 [v62_0,v62_1] [v73_0] = true := by decide +kernel
theorem j31 : covers 15 [v9_0,v73_0] [v32_0,v33_0] = true := by decide +kernel
theorem j32 : covers 15 [v9_0,v32_0,v33_0] [v73_0] = true := by decide +kernel
theorem j33 : covers 15 [v52_0] [v9_0] = true := by decide +kernel
theorem j34 : covers 15 [v9_0] [v52_0] = true := by decide +kernel
theorem j35 : covers 15 [v13_0,v17_0,v18_0,v19_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j36 : covers 15 [v13_0,v17_0,v18_0,v19_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j37 : covers 15 [v16_0,v17_0,v18_0,v19_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j38 : covers 15 [v16_0,v17_0,v18_0,v19_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j39 : covers 15 [v16_0,v13_0,v18_0,v19_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j40 : covers 15 [v16_0,v13_0,v18_0,v19_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j41 : covers 15 [v16_0,v13_0,v17_0,v19_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j42 : covers 15 [v16_0,v13_0,v17_0,v19_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j43 : covers 15 [v16_0,v13_0,v17_0,v18_0,v20_0,v52_0] [v9_0] = true := by decide +kernel
theorem j44 : covers 15 [v16_0,v13_0,v17_0,v18_0,v20_0,v9_0] [v52_0] = true := by decide +kernel
theorem j45 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v52_0] [v9_0] = true := by decide +kernel
theorem j46 : covers 15 [v16_0,v13_0,v17_0,v18_0,v19_0,v9_0] [v52_0] = true := by decide +kernel
theorem j47 : covers 15 [v52_0] [v9_0] = true := by decide +kernel
theorem j48 : covers 15 [v9_0] [v52_0] = true := by decide +kernel
theorem j49 : covers 15 [v35_0,v52_0] [v9_0] = true := by decide +kernel
theorem j50 : covers 15 [v35_0,v9_0] [v52_0] = true := by decide +kernel
theorem j51 : covers 15 [v34_0,v52_0] [v9_0] = true := by decide +kernel
theorem j52 : covers 15 [v34_0,v9_0] [v52_0] = true := by decide +kernel
theorem j53 : covers 15 [v58_0] [v32_0,v33_0] = false := by decide +kernel
theorem j54 : covers 15 [v32_0,v33_0] [v58_0] = true := by decide +kernel
theorem j55 : covers 15 [v58_0] [v32_0,v33_0] = false := by decide +kernel
theorem j56 : covers 15 [v32_0,v33_0] [v58_0] = true := by decide +kernel
def v101_0 : Nat := 2
def v101_1 : Nat := 8
theorem j57 : covers 15 [v101_0,v101_1] [v32_0,v33_0,v9_0] = true := by decide +kernel
theorem j58 : covers 15 [v32_0,v33_0,v9_0] [v101_0,v101_1] = true := by decide +kernel
def v104_0 : Nat := 10
theorem j59 : covers 15 [v101_0,v101_1] [v104_0] = true := by decide +kernel
theorem j60 : covers 15 [v104_0] [v9_0] = true := by decide +kernel
theorem j61 : covers 15 [v9_0] [v104_0] = true := by decide +kernel
def v108_0 : Nat := 10
theorem j62 : covers 15 [v101_0,v101_1] [v108_0] = true := by decide +kernel
theorem j63 : covers 15 [v108_0] [v9_0] = true := by decide +kernel
theorem j64 : covers 15 [v9_0] [v108_0] = true := by decide +kernel
def v112_0 : Nat := 2
def v112_1 : Nat := 8
theorem j65 : covers 15 [v101_0,v101_1] [v112_0,v112_1] = true := by decide +kernel
theorem j66 : covers 15 [v112_0,v112_1] [v32_0,v33_0] = true := by decide +kernel
theorem j67 : covers 15 [v32_0,v33_0] [v112_0,v112_1] = true := by decide +kernel
end U39Sb2b5bdb6367d872a716b891ed706e1b961096db54defaee60293c34120aa4905
namespace U40S830f7d8f4c2248dd21d75e28a060da263076a8211e630749673c3f23e659916d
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
def v18_0 : Nat := 2
def v18_1 : Nat := 12
theorem j10 : covers 15 [v4_0,v2_0] [v18_0,v18_1] = true := by decide +kernel
theorem j11 : covers 15 [v4_0,v2_0,v14_0] [v18_0,v18_1] = true := by decide +kernel
def v21_0 : Nat := 2
def v21_1 : Nat := 12
theorem j12 : covers 15 [v18_0,v18_1] [v21_0,v21_1] = true := by decide +kernel
theorem j13 : covers 15 [v2_0,v21_0,v21_1] [v3_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v3_0] [v21_0,v21_1] = true := by decide +kernel
theorem j15 : covers 15 [v4_0,v21_0,v21_1] [v5_0] = true := by decide +kernel
theorem j16 : covers 15 [v4_0,v5_0] [v21_0,v21_1] = true := by decide +kernel
def v27_0 : Nat := 2
def v27_1 : Nat := 12
theorem j17 : covers 15 [v4_0,v2_0] [v27_0,v27_1] = true := by decide +kernel
theorem j18 : covers 15 [v4_0,v2_0,v14_0] [v27_0,v27_1] = true := by decide +kernel
def v30_0 : Nat := 2
def v30_1 : Nat := 12
theorem j19 : covers 15 [v27_0,v27_1] [v30_0,v30_1] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v30_0,v30_1] [v3_0] = true := by decide +kernel
theorem j21 : covers 15 [v2_0,v3_0] [v30_0,v30_1] = true := by decide +kernel
def v34_0 : Nat := 2
def v34_1 : Nat := 12
theorem j22 : covers 15 [v27_0,v27_1] [v34_0,v34_1] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v34_0,v34_1] [v5_0] = true := by decide +kernel
theorem j24 : covers 15 [v4_0,v5_0] [v34_0,v34_1] = true := by decide +kernel
theorem j25 : covers 15 [v21_0,v21_1] [v3_0] = true := by decide +kernel
theorem j26 : covers 15 [v3_0] [v21_0,v21_1] = false := by decide +kernel
theorem j27 : covers 15 [v21_0,v21_1] [v3_0] = true := by decide +kernel
theorem j28 : covers 15 [v3_0] [v21_0,v21_1] = false := by decide +kernel
theorem j29 : covers 15 [v21_0,v21_1] [v5_0] = true := by decide +kernel
theorem j30 : covers 15 [v5_0] [v21_0,v21_1] = false := by decide +kernel
theorem j31 : covers 15 [v21_0,v21_1] [v5_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0] [v21_0,v21_1] = false := by decide +kernel
def v46_0 : Nat := 2
def v46_1 : Nat := 12
theorem j33 : covers 15 [v46_0,v46_1] [v5_0,v3_0] = true := by decide +kernel
theorem j34 : covers 15 [v5_0,v3_0] [v46_0,v46_1] = true := by decide +kernel
def v49_0 : Nat := 12
theorem j35 : covers 15 [v46_0,v46_1] [v49_0] = true := by decide +kernel
theorem j36 : covers 15 [v49_0] [v3_0] = true := by decide +kernel
theorem j37 : covers 15 [v3_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 14
theorem j38 : covers 15 [v46_0,v46_1] [v53_0] = true := by decide +kernel
theorem j39 : covers 15 [v53_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v5_0] [v53_0] = true := by decide +kernel
end U40S830f7d8f4c2248dd21d75e28a060da263076a8211e630749673c3f23e659916d
namespace U41S0a79614c80f17ce553198f74fa66c85cf6a64356ad4a696535c96ec793927370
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
def v27_0 : Nat := 240
theorem j10 : covers 255 [v12_0,v2_0,v3_0] [v27_0] = false := by decide +kernel
theorem j11 : covers 255 [v12_0,v2_0,v3_0,v23_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 240
theorem j12 : covers 255 [v27_0] [v30_0] = true := by decide +kernel
theorem j13 : covers 255 [v12_0,v30_0] [v13_0] = true := by decide +kernel
theorem j14 : covers 255 [v12_0,v13_0] [v30_0] = true := by decide +kernel
theorem j15 : covers 255 [v2_0,v3_0,v12_0,v30_0] [v13_0] = true := by decide +kernel
theorem j16 : covers 255 [v2_0,v3_0,v12_0,v13_0] [v30_0] = true := by decide +kernel
def v36_0 : Nat := 240
theorem j17 : covers 255 [v12_0,v2_0,v3_0] [v36_0] = false := by decide +kernel
theorem j18 : covers 255 [v12_0,v2_0,v3_0,v23_0] [v36_0] = true := by decide +kernel
def v39_0 : Nat := 240
theorem j19 : covers 255 [v36_0] [v39_0] = true := by decide +kernel
theorem j20 : covers 255 [v12_0,v39_0] [v13_0] = true := by decide +kernel
theorem j21 : covers 255 [v12_0,v13_0] [v39_0] = true := by decide +kernel
def v43_0 : Nat := 240
theorem j22 : covers 255 [v36_0] [v43_0] = true := by decide +kernel
theorem j23 : covers 255 [v2_0,v3_0,v12_0,v43_0] [v13_0] = true := by decide +kernel
theorem j24 : covers 255 [v2_0,v3_0,v12_0,v13_0] [v43_0] = true := by decide +kernel
theorem j25 : covers 255 [v30_0] [v13_0] = true := by decide +kernel
theorem j26 : covers 255 [v13_0] [v30_0] = true := by decide +kernel
theorem j27 : covers 255 [v30_0] [v13_0] = true := by decide +kernel
theorem j28 : covers 255 [v13_0] [v30_0] = true := by decide +kernel
theorem j29 : covers 255 [v30_0] [v13_0] = true := by decide +kernel
theorem j30 : covers 255 [v13_0] [v30_0] = true := by decide +kernel
theorem j31 : covers 255 [v3_0,v12_0,v30_0] [v13_0] = true := by decide +kernel
theorem j32 : covers 255 [v3_0,v12_0,v13_0] [v30_0] = true := by decide +kernel
theorem j33 : covers 255 [v2_0,v12_0,v30_0] [v13_0] = true := by decide +kernel
theorem j34 : covers 255 [v2_0,v12_0,v13_0] [v30_0] = true := by decide +kernel
theorem j35 : covers 255 [v2_0,v3_0,v30_0] [v13_0] = true := by decide +kernel
theorem j36 : covers 255 [v2_0,v3_0,v13_0] [v30_0] = true := by decide +kernel
def v59_0 : Nat := 240
theorem j37 : covers 255 [v59_0] [v13_0] = true := by decide +kernel
theorem j38 : covers 255 [v13_0] [v59_0] = true := by decide +kernel
def v62_0 : Nat := 240
theorem j39 : covers 255 [v59_0] [v62_0] = true := by decide +kernel
theorem j40 : covers 255 [v62_0] [v13_0] = true := by decide +kernel
theorem j41 : covers 255 [v13_0] [v62_0] = true := by decide +kernel
def v66_0 : Nat := 240
theorem j42 : covers 255 [v59_0] [v66_0] = true := by decide +kernel
theorem j43 : covers 255 [v66_0] [v13_0] = true := by decide +kernel
theorem j44 : covers 255 [v13_0] [v66_0] = true := by decide +kernel
end U41S0a79614c80f17ce553198f74fa66c85cf6a64356ad4a696535c96ec793927370
namespace U42S7d12541a49b6c10ba90dce5539f3d6b88dfed6bcf6a830d330ab2f6a104a315b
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
def v22_0 : Nat := 16
theorem j11 : covers 255 [v2_0,v4_0,v5_0,v3_0] [v22_0] = true := by decide +kernel
theorem j12 : covers 255 [v2_0,v4_0,v5_0,v3_0,v18_0] [v22_0] = true := by decide +kernel
def v25_0 : Nat := 239
theorem j13 : covers 255 [v22_0] [v25_0] = true := by decide +kernel
theorem j14 : covers 255 [v2_0,v3_0,v4_0,v25_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 255 [v2_0,v3_0,v4_0,v5_0] [v25_0] = true := by decide +kernel
theorem j16 : covers 255 [v2_0,v25_0] [v8_0] = true := by decide +kernel
theorem j17 : covers 255 [v2_0,v8_0] [v25_0] = true := by decide +kernel
theorem j18 : covers 255 [v5_0,v25_0] [v8_0] = true := by decide +kernel
theorem j19 : covers 255 [v5_0,v8_0] [v25_0] = true := by decide +kernel
def v33_0 : Nat := 16
theorem j20 : covers 255 [v2_0,v4_0,v5_0,v3_0] [v33_0] = true := by decide +kernel
theorem j21 : covers 255 [v2_0,v4_0,v5_0,v3_0,v18_0] [v33_0] = true := by decide +kernel
def v36_0 : Nat := 239
theorem j22 : covers 255 [v33_0] [v36_0] = true := by decide +kernel
theorem j23 : covers 255 [v2_0,v3_0,v4_0,v36_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 255 [v2_0,v3_0,v4_0,v5_0] [v36_0] = true := by decide +kernel
def v40_0 : Nat := 239
theorem j25 : covers 255 [v33_0] [v40_0] = true := by decide +kernel
theorem j26 : covers 255 [v2_0,v40_0] [v8_0] = true := by decide +kernel
theorem j27 : covers 255 [v2_0,v8_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 239
theorem j28 : covers 255 [v33_0] [v44_0] = true := by decide +kernel
theorem j29 : covers 255 [v5_0,v44_0] [v8_0] = true := by decide +kernel
theorem j30 : covers 255 [v5_0,v8_0] [v44_0] = true := by decide +kernel
theorem j31 : covers 255 [v25_0] [v5_0] = false := by decide +kernel
theorem j32 : covers 255 [v5_0] [v25_0] = false := by decide +kernel
theorem j33 : covers 255 [v3_0,v4_0,v25_0] [v5_0] = false := by decide +kernel
theorem j34 : covers 255 [v3_0,v4_0,v5_0] [v25_0] = false := by decide +kernel
theorem j35 : covers 255 [v2_0,v4_0,v25_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 255 [v2_0,v4_0,v5_0] [v25_0] = true := by decide +kernel
theorem j37 : covers 255 [v2_0,v3_0,v25_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 255 [v2_0,v3_0,v5_0] [v25_0] = true := by decide +kernel
theorem j39 : covers 255 [v25_0] [v8_0] = true := by decide +kernel
theorem j40 : covers 255 [v8_0] [v25_0] = true := by decide +kernel
theorem j41 : covers 255 [v25_0] [v8_0] = true := by decide +kernel
theorem j42 : covers 255 [v8_0] [v25_0] = true := by decide +kernel
theorem j43 : covers 255 [v25_0] [v8_0] = true := by decide +kernel
theorem j44 : covers 255 [v8_0] [v25_0] = true := by decide +kernel
theorem j45 : covers 255 [v25_0] [v8_0] = true := by decide +kernel
theorem j46 : covers 255 [v8_0] [v25_0] = true := by decide +kernel
def v64_0 : Nat := 238
def v64_1 : Nat := 16
theorem j47 : covers 255 [v64_0,v64_1] [v8_0,v5_0] = true := by decide +kernel
theorem j48 : covers 255 [v8_0,v5_0] [v64_0,v64_1] = true := by decide +kernel
def v67_0 : Nat := 254
theorem j49 : covers 255 [v64_0,v64_1] [v67_0] = true := by decide +kernel
theorem j50 : covers 255 [v67_0] [v5_0] = true := by decide +kernel
theorem j51 : covers 255 [v5_0] [v67_0] = true := by decide +kernel
def v71_0 : Nat := 16
theorem j52 : covers 255 [v64_0,v64_1] [v71_0] = true := by decide +kernel
theorem j53 : covers 255 [v71_0] [v8_0] = true := by decide +kernel
theorem j54 : covers 255 [v8_0] [v71_0] = true := by decide +kernel
def v75_0 : Nat := 16
theorem j55 : covers 255 [v64_0,v64_1] [v75_0] = true := by decide +kernel
theorem j56 : covers 255 [v75_0] [v8_0] = true := by decide +kernel
theorem j57 : covers 255 [v8_0] [v75_0] = true := by decide +kernel
end U42S7d12541a49b6c10ba90dce5539f3d6b88dfed6bcf6a830d330ab2f6a104a315b
namespace U43S716cc7f590d0885f00637addd470b83d877dc861e4621fe26983f0d49c2a491e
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
def v26_0 : Nat := 112
def v26_1 : Nat := 128
theorem j15 : covers 255 [v2_0,v3_0,v4_0] [v26_0,v26_1] = true := by decide +kernel
theorem j16 : covers 255 [v2_0,v3_0,v4_0,v22_0] [v26_0,v26_1] = true := by decide +kernel
def v29_0 : Nat := 240
theorem j17 : covers 255 [v26_0,v26_1] [v29_0] = true := by decide +kernel
theorem j18 : covers 255 [v2_0,v3_0,v29_0] [v6_0] = true := by decide +kernel
theorem j19 : covers 255 [v2_0,v3_0,v6_0] [v29_0] = true := by decide +kernel
theorem j20 : covers 255 [v2_0,v4_0,v29_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 255 [v2_0,v4_0,v6_0] [v29_0] = true := by decide +kernel
theorem j22 : covers 255 [v3_0,v4_0,v29_0] [v6_0] = true := by decide +kernel
theorem j23 : covers 255 [v3_0,v4_0,v6_0] [v29_0] = true := by decide +kernel
def v37_0 : Nat := 128
theorem j24 : covers 255 [v26_0,v26_1] [v37_0] = true := by decide +kernel
theorem j25 : covers 255 [v2_0,v3_0,v37_0] [v8_0] = true := by decide +kernel
theorem j26 : covers 255 [v2_0,v3_0,v8_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 112
def v41_1 : Nat := 128
theorem j27 : covers 255 [v2_0,v3_0,v4_0] [v41_0,v41_1] = true := by decide +kernel
theorem j28 : covers 255 [v2_0,v3_0,v4_0,v22_0] [v41_0,v41_1] = true := by decide +kernel
def v44_0 : Nat := 240
theorem j29 : covers 255 [v41_0,v41_1] [v44_0] = true := by decide +kernel
theorem j30 : covers 255 [v2_0,v3_0,v44_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 255 [v2_0,v3_0,v6_0] [v44_0] = true := by decide +kernel
def v48_0 : Nat := 240
theorem j32 : covers 255 [v41_0,v41_1] [v48_0] = true := by decide +kernel
theorem j33 : covers 255 [v2_0,v4_0,v48_0] [v6_0] = true := by decide +kernel
theorem j34 : covers 255 [v2_0,v4_0,v6_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 240
theorem j35 : covers 255 [v41_0,v41_1] [v52_0] = true := by decide +kernel
theorem j36 : covers 255 [v3_0,v4_0,v52_0] [v6_0] = true := by decide +kernel
theorem j37 : covers 255 [v3_0,v4_0,v6_0] [v52_0] = true := by decide +kernel
def v56_0 : Nat := 128
theorem j38 : covers 255 [v41_0,v41_1] [v56_0] = true := by decide +kernel
theorem j39 : covers 255 [v2_0,v3_0,v56_0] [v8_0] = true := by decide +kernel
theorem j40 : covers 255 [v2_0,v3_0,v8_0] [v56_0] = true := by decide +kernel
theorem j41 : covers 255 [v29_0] [v6_0] = true := by decide +kernel
theorem j42 : covers 255 [v6_0] [v29_0] = true := by decide +kernel
theorem j43 : covers 255 [v3_0,v29_0] [v6_0] = true := by decide +kernel
theorem j44 : covers 255 [v3_0,v6_0] [v29_0] = true := by decide +kernel
theorem j45 : covers 255 [v2_0,v29_0] [v6_0] = true := by decide +kernel
theorem j46 : covers 255 [v2_0,v6_0] [v29_0] = true := by decide +kernel
theorem j47 : covers 255 [v29_0] [v6_0] = true := by decide +kernel
theorem j48 : covers 255 [v6_0] [v29_0] = true := by decide +kernel
theorem j49 : covers 255 [v4_0,v29_0] [v6_0] = true := by decide +kernel
theorem j50 : covers 255 [v4_0,v6_0] [v29_0] = true := by decide +kernel
theorem j51 : covers 255 [v2_0,v29_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 255 [v2_0,v6_0] [v29_0] = true := by decide +kernel
theorem j53 : covers 255 [v29_0] [v6_0] = true := by decide +kernel
theorem j54 : covers 255 [v6_0] [v29_0] = true := by decide +kernel
theorem j55 : covers 255 [v4_0,v29_0] [v6_0] = true := by decide +kernel
theorem j56 : covers 255 [v4_0,v6_0] [v29_0] = true := by decide +kernel
theorem j57 : covers 255 [v3_0,v29_0] [v6_0] = true := by decide +kernel
theorem j58 : covers 255 [v3_0,v6_0] [v29_0] = true := by decide +kernel
theorem j59 : covers 255 [v37_0] [v8_0] = true := by decide +kernel
theorem j60 : covers 255 [v8_0] [v37_0] = true := by decide +kernel
theorem j61 : covers 255 [v3_0,v37_0] [v8_0] = true := by decide +kernel
theorem j62 : covers 255 [v3_0,v8_0] [v37_0] = true := by decide +kernel
theorem j63 : covers 255 [v2_0,v37_0] [v8_0] = true := by decide +kernel
theorem j64 : covers 255 [v2_0,v8_0] [v37_0] = true := by decide +kernel
def v84_0 : Nat := 112
def v84_1 : Nat := 128
theorem j65 : covers 255 [v84_0,v84_1] [v8_0,v6_0] = true := by decide +kernel
theorem j66 : covers 255 [v8_0,v6_0] [v84_0,v84_1] = true := by decide +kernel
def v87_0 : Nat := 240
theorem j67 : covers 255 [v84_0,v84_1] [v87_0] = true := by decide +kernel
theorem j68 : covers 255 [v87_0] [v6_0] = true := by decide +kernel
theorem j69 : covers 255 [v6_0] [v87_0] = true := by decide +kernel
def v91_0 : Nat := 240
theorem j70 : covers 255 [v84_0,v84_1] [v91_0] = true := by decide +kernel
theorem j71 : covers 255 [v91_0] [v6_0] = true := by decide +kernel
theorem j72 : covers 255 [v6_0] [v91_0] = true := by decide +kernel
def v95_0 : Nat := 240
theorem j73 : covers 255 [v84_0,v84_1] [v95_0] = true := by decide +kernel
theorem j74 : covers 255 [v95_0] [v6_0] = true := by decide +kernel
theorem j75 : covers 255 [v6_0] [v95_0] = true := by decide +kernel
def v99_0 : Nat := 128
theorem j76 : covers 255 [v84_0,v84_1] [v99_0] = true := by decide +kernel
theorem j77 : covers 255 [v99_0] [v8_0] = true := by decide +kernel
theorem j78 : covers 255 [v8_0] [v99_0] = true := by decide +kernel
end U43S716cc7f590d0885f00637addd470b83d877dc861e4621fe26983f0d49c2a491e
namespace U44S1f406bd1d7460bc4c79db37bb52639f6999e8dad921e96b774c5ec7ff0b2d209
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
def v21_0 : Nat := 44
theorem j9 : covers 63 [v6_0,v8_0,v7_0,v5_0] [v21_0] = true := by decide +kernel
theorem j10 : covers 63 [v6_0,v8_0,v7_0,v5_0,v17_0] [v21_0] = true := by decide +kernel
def v24_0 : Nat := 44
theorem j11 : covers 63 [v21_0] [v24_0] = true := by decide +kernel
theorem j12 : covers 63 [v5_0,v24_0] [v8_0] = true := by decide +kernel
theorem j13 : covers 63 [v5_0,v8_0] [v24_0] = true := by decide +kernel
theorem j14 : covers 63 [v6_0,v7_0,v8_0,v24_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 63 [v6_0,v7_0,v8_0,v5_0] [v24_0] = true := by decide +kernel
def v30_0 : Nat := 44
theorem j16 : covers 63 [v6_0,v8_0,v7_0,v5_0] [v30_0] = true := by decide +kernel
theorem j17 : covers 63 [v6_0,v8_0,v7_0,v5_0,v17_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 44
theorem j18 : covers 63 [v30_0] [v33_0] = true := by decide +kernel
theorem j19 : covers 63 [v5_0,v33_0] [v8_0] = true := by decide +kernel
theorem j20 : covers 63 [v5_0,v8_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 44
theorem j21 : covers 63 [v30_0] [v37_0] = true := by decide +kernel
theorem j22 : covers 63 [v6_0,v7_0,v8_0,v37_0] [v5_0] = true := by decide +kernel
theorem j23 : covers 63 [v6_0,v7_0,v8_0,v5_0] [v37_0] = true := by decide +kernel
theorem j24 : covers 63 [v24_0] [v8_0] = false := by decide +kernel
theorem j25 : covers 63 [v8_0] [v24_0] = false := by decide +kernel
theorem j26 : covers 63 [v24_0] [v8_0] = false := by decide +kernel
theorem j27 : covers 63 [v8_0] [v24_0] = false := by decide +kernel
theorem j28 : covers 63 [v24_0] [v5_0] = false := by decide +kernel
theorem j29 : covers 63 [v5_0] [v24_0] = false := by decide +kernel
theorem j30 : covers 63 [v7_0,v8_0,v24_0] [v5_0] = true := by decide +kernel
theorem j31 : covers 63 [v7_0,v8_0,v5_0] [v24_0] = true := by decide +kernel
theorem j32 : covers 63 [v6_0,v8_0,v24_0] [v5_0] = true := by decide +kernel
theorem j33 : covers 63 [v6_0,v8_0,v5_0] [v24_0] = true := by decide +kernel
theorem j34 : covers 63 [v6_0,v7_0,v24_0] [v5_0] = false := by decide +kernel
theorem j35 : covers 63 [v6_0,v7_0,v5_0] [v24_0] = true := by decide +kernel
def v53_0 : Nat := 42
def v53_1 : Nat := 44
theorem j36 : covers 63 [v53_0,v53_1] [v8_0,v5_0] = true := by decide +kernel
theorem j37 : covers 63 [v8_0,v5_0] [v53_0,v53_1] = true := by decide +kernel
def v56_0 : Nat := 6
theorem j38 : covers 63 [v53_0,v53_1] [v56_0] = true := by decide +kernel
theorem j39 : covers 63 [v56_0] [v8_0] = true := by decide +kernel
theorem j40 : covers 63 [v8_0] [v56_0] = true := by decide +kernel
def v60_0 : Nat := 42
theorem j41 : covers 63 [v53_0,v53_1] [v60_0] = true := by decide +kernel
theorem j42 : covers 63 [v60_0] [v5_0] = true := by decide +kernel
theorem j43 : covers 63 [v5_0] [v60_0] = true := by decide +kernel
end U44S1f406bd1d7460bc4c79db37bb52639f6999e8dad921e96b774c5ec7ff0b2d209
namespace U45S428d2f2da9f00575ce19fbea7cf4debf139ad59888275dfa75112352c158f73c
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
def v29_0 : Nat := 4
def v29_1 : Nat := 16
theorem j16 : covers 31 [v8_0,v7_0,v4_0,v5_0] [v29_0,v29_1] = true := by decide +kernel
theorem j17 : covers 31 [v8_0,v7_0,v4_0,v5_0,v25_0] [v29_0,v29_1] = true := by decide +kernel
def v32_0 : Nat := 16
theorem j18 : covers 31 [v29_0,v29_1] [v32_0] = true := by decide +kernel
theorem j19 : covers 31 [v4_0,v32_0] [v7_0] = true := by decide +kernel
theorem j20 : covers 31 [v4_0,v7_0] [v32_0] = true := by decide +kernel
def v36_0 : Nat := 27
theorem j21 : covers 31 [v29_0,v29_1] [v36_0] = true := by decide +kernel
theorem j22 : covers 31 [v5_0,v36_0] [v7_0] = true := by decide +kernel
theorem j23 : covers 31 [v5_0,v7_0] [v36_0] = true := by decide +kernel
theorem j24 : covers 31 [v7_0,v36_0] [v9_0] = true := by decide +kernel
theorem j25 : covers 31 [v7_0,v9_0] [v36_0] = true := by decide +kernel
theorem j26 : covers 31 [v8_0,v36_0] [v9_0] = true := by decide +kernel
theorem j27 : covers 31 [v8_0,v9_0] [v36_0] = true := by decide +kernel
def v44_0 : Nat := 4
def v44_1 : Nat := 16
theorem j28 : covers 31 [v8_0,v7_0,v4_0,v5_0] [v44_0,v44_1] = true := by decide +kernel
theorem j29 : covers 31 [v8_0,v7_0,v4_0,v5_0,v25_0] [v44_0,v44_1] = true := by decide +kernel
def v47_0 : Nat := 16
theorem j30 : covers 31 [v44_0,v44_1] [v47_0] = true := by decide +kernel
theorem j31 : covers 31 [v4_0,v47_0] [v7_0] = true := by decide +kernel
theorem j32 : covers 31 [v4_0,v7_0] [v47_0] = true := by decide +kernel
def v51_0 : Nat := 27
theorem j33 : covers 31 [v44_0,v44_1] [v51_0] = true := by decide +kernel
theorem j34 : covers 31 [v5_0,v51_0] [v7_0] = true := by decide +kernel
theorem j35 : covers 31 [v5_0,v7_0] [v51_0] = true := by decide +kernel
def v55_0 : Nat := 27
theorem j36 : covers 31 [v44_0,v44_1] [v55_0] = true := by decide +kernel
theorem j37 : covers 31 [v7_0,v55_0] [v9_0] = true := by decide +kernel
theorem j38 : covers 31 [v7_0,v9_0] [v55_0] = true := by decide +kernel
def v59_0 : Nat := 27
theorem j39 : covers 31 [v44_0,v44_1] [v59_0] = true := by decide +kernel
theorem j40 : covers 31 [v8_0,v59_0] [v9_0] = true := by decide +kernel
theorem j41 : covers 31 [v8_0,v9_0] [v59_0] = true := by decide +kernel
theorem j42 : covers 31 [v32_0] [v7_0] = false := by decide +kernel
theorem j43 : covers 31 [v7_0] [v32_0] = false := by decide +kernel
theorem j44 : covers 31 [v32_0] [v7_0] = false := by decide +kernel
theorem j45 : covers 31 [v7_0] [v32_0] = false := by decide +kernel
theorem j46 : covers 31 [v36_0] [v7_0] = false := by decide +kernel
theorem j47 : covers 31 [v7_0] [v36_0] = false := by decide +kernel
theorem j48 : covers 31 [v36_0] [v7_0] = false := by decide +kernel
theorem j49 : covers 31 [v7_0] [v36_0] = false := by decide +kernel
theorem j50 : covers 31 [v36_0] [v9_0] = true := by decide +kernel
theorem j51 : covers 31 [v9_0] [v36_0] = true := by decide +kernel
theorem j52 : covers 31 [v36_0] [v9_0] = true := by decide +kernel
theorem j53 : covers 31 [v9_0] [v36_0] = true := by decide +kernel
theorem j54 : covers 31 [v36_0] [v9_0] = true := by decide +kernel
theorem j55 : covers 31 [v9_0] [v36_0] = true := by decide +kernel
theorem j56 : covers 31 [v36_0] [v9_0] = true := by decide +kernel
theorem j57 : covers 31 [v9_0] [v36_0] = true := by decide +kernel
def v79_0 : Nat := 4
def v79_1 : Nat := 24
theorem j58 : covers 31 [v79_0,v79_1] [v9_0,v7_0] = true := by decide +kernel
theorem j59 : covers 31 [v9_0,v7_0] [v79_0,v79_1] = true := by decide +kernel
def v82_0 : Nat := 28
theorem j60 : covers 31 [v79_0,v79_1] [v82_0] = true := by decide +kernel
theorem j61 : covers 31 [v82_0] [v7_0] = true := by decide +kernel
theorem j62 : covers 31 [v7_0] [v82_0] = true := by decide +kernel
def v86_0 : Nat := 28
theorem j63 : covers 31 [v79_0,v79_1] [v86_0] = true := by decide +kernel
theorem j64 : covers 31 [v86_0] [v7_0] = true := by decide +kernel
theorem j65 : covers 31 [v7_0] [v86_0] = true := by decide +kernel
def v90_0 : Nat := 4
theorem j66 : covers 31 [v79_0,v79_1] [v90_0] = true := by decide +kernel
theorem j67 : covers 31 [v90_0] [v9_0] = true := by decide +kernel
theorem j68 : covers 31 [v9_0] [v90_0] = true := by decide +kernel
def v94_0 : Nat := 4
theorem j69 : covers 31 [v79_0,v79_1] [v94_0] = true := by decide +kernel
theorem j70 : covers 31 [v94_0] [v9_0] = true := by decide +kernel
theorem j71 : covers 31 [v9_0] [v94_0] = true := by decide +kernel
end U45S428d2f2da9f00575ce19fbea7cf4debf139ad59888275dfa75112352c158f73c
namespace U46Sd508b6fa80ca94e9f60d86ccadbf7949bbae6c53d7ee51cc6446a2cfe0600a08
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
def v26_0 : Nat := 20
def v26_1 : Nat := 40
theorem j10 : covers 255 [v4_0,v5_0,v11_0] [v26_0,v26_1] = false := by decide +kernel
theorem j11 : covers 255 [v4_0,v5_0,v11_0,v22_0] [v26_0,v26_1] = true := by decide +kernel
def v29_0 : Nat := 40
theorem j12 : covers 255 [v26_0,v26_1] [v29_0] = true := by decide +kernel
theorem j13 : covers 255 [v4_0,v5_0,v11_0,v29_0] [v9_0] = true := by decide +kernel
theorem j14 : covers 255 [v4_0,v5_0,v11_0,v9_0] [v29_0] = true := by decide +kernel
def v33_0 : Nat := 60
theorem j15 : covers 255 [v26_0,v26_1] [v33_0] = true := by decide +kernel
theorem j16 : covers 255 [v11_0,v33_0] [v13_0] = true := by decide +kernel
theorem j17 : covers 255 [v11_0,v13_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 20
def v37_1 : Nat := 40
theorem j18 : covers 255 [v4_0,v5_0,v11_0] [v37_0,v37_1] = false := by decide +kernel
theorem j19 : covers 255 [v4_0,v5_0,v11_0,v22_0] [v37_0,v37_1] = true := by decide +kernel
def v40_0 : Nat := 40
theorem j20 : covers 255 [v37_0,v37_1] [v40_0] = true := by decide +kernel
theorem j21 : covers 255 [v4_0,v5_0,v11_0,v40_0] [v9_0] = true := by decide +kernel
theorem j22 : covers 255 [v4_0,v5_0,v11_0,v9_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 60
theorem j23 : covers 255 [v37_0,v37_1] [v44_0] = true := by decide +kernel
theorem j24 : covers 255 [v11_0,v44_0] [v13_0] = true := by decide +kernel
theorem j25 : covers 255 [v11_0,v13_0] [v44_0] = true := by decide +kernel
theorem j26 : covers 255 [v29_0] [v9_0] = false := by decide +kernel
theorem j27 : covers 255 [v9_0] [v29_0] = false := by decide +kernel
theorem j28 : covers 255 [v5_0,v11_0,v29_0] [v9_0] = false := by decide +kernel
theorem j29 : covers 255 [v5_0,v11_0,v9_0] [v29_0] = false := by decide +kernel
theorem j30 : covers 255 [v4_0,v11_0,v29_0] [v9_0] = false := by decide +kernel
theorem j31 : covers 255 [v4_0,v11_0,v9_0] [v29_0] = false := by decide +kernel
theorem j32 : covers 255 [v4_0,v5_0,v29_0] [v9_0] = true := by decide +kernel
theorem j33 : covers 255 [v4_0,v5_0,v9_0] [v29_0] = true := by decide +kernel
theorem j34 : covers 255 [v33_0] [v13_0] = true := by decide +kernel
theorem j35 : covers 255 [v13_0] [v33_0] = true := by decide +kernel
theorem j36 : covers 255 [v33_0] [v13_0] = true := by decide +kernel
theorem j37 : covers 255 [v13_0] [v33_0] = true := by decide +kernel
def v60_0 : Nat := 36
def v60_1 : Nat := 24
theorem j38 : covers 255 [v60_0,v60_1] [v9_0,v13_0] = true := by decide +kernel
theorem j39 : covers 255 [v9_0,v13_0] [v60_0,v60_1] = true := by decide +kernel
def v63_0 : Nat := 24
theorem j40 : covers 255 [v60_0,v60_1] [v63_0] = true := by decide +kernel
theorem j41 : covers 255 [v63_0] [v9_0] = true := by decide +kernel
theorem j42 : covers 255 [v9_0] [v63_0] = true := by decide +kernel
def v67_0 : Nat := 60
theorem j43 : covers 255 [v60_0,v60_1] [v67_0] = true := by decide +kernel
theorem j44 : covers 255 [v67_0] [v13_0] = true := by decide +kernel
theorem j45 : covers 255 [v13_0] [v67_0] = true := by decide +kernel
end U46Sd508b6fa80ca94e9f60d86ccadbf7949bbae6c53d7ee51cc6446a2cfe0600a08
namespace U47Sd24a6fe1594bcced1742ccc7cda30dbf253571a64635f10cd5835095090e6fa4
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
def v30_0 : Nat := 0x8888
def v30_1 : Nat := 0x6ca0
theorem j10 : covers 0xffff [v16_0,v17_0] [v30_0,v30_1] = false := by decide +kernel
theorem j11 : covers 0xffff [v16_0,v17_0,v26_0] [v30_0,v30_1] = true := by decide +kernel
def v33_0 : Nat := 0x8888
theorem j12 : covers 0xffff [v30_0,v30_1] [v33_0] = true := by decide +kernel
theorem j13 : covers 0xffff [v16_0,v33_0] [v8_0] = true := by decide +kernel
theorem j14 : covers 0xffff [v16_0,v8_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 0x6ca0
theorem j15 : covers 0xffff [v30_0,v30_1] [v37_0] = true := by decide +kernel
theorem j16 : covers 0xffff [v16_0,v17_0,v37_0] [v10_0] = true := by decide +kernel
theorem j17 : covers 0xffff [v16_0,v17_0,v10_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 0x8888
def v41_1 : Nat := 0x6ca0
theorem j18 : covers 0xffff [v16_0,v17_0] [v41_0,v41_1] = false := by decide +kernel
theorem j19 : covers 0xffff [v16_0,v17_0,v26_0] [v41_0,v41_1] = true := by decide +kernel
def v44_0 : Nat := 0x8888
theorem j20 : covers 0xffff [v41_0,v41_1] [v44_0] = true := by decide +kernel
theorem j21 : covers 0xffff [v16_0,v44_0] [v8_0] = true := by decide +kernel
theorem j22 : covers 0xffff [v16_0,v8_0] [v44_0] = true := by decide +kernel
def v48_0 : Nat := 0x6ca0
theorem j23 : covers 0xffff [v41_0,v41_1] [v48_0] = true := by decide +kernel
theorem j24 : covers 0xffff [v16_0,v17_0,v48_0] [v10_0] = true := by decide +kernel
theorem j25 : covers 0xffff [v16_0,v17_0,v10_0] [v48_0] = true := by decide +kernel
theorem j26 : covers 0xffff [v33_0] [v8_0] = true := by decide +kernel
theorem j27 : covers 0xffff [v8_0] [v33_0] = true := by decide +kernel
theorem j28 : covers 0xffff [v33_0] [v8_0] = true := by decide +kernel
theorem j29 : covers 0xffff [v8_0] [v33_0] = true := by decide +kernel
theorem j30 : covers 0xffff [v37_0] [v10_0] = false := by decide +kernel
theorem j31 : covers 0xffff [v10_0] [v37_0] = false := by decide +kernel
theorem j32 : covers 0xffff [v17_0,v37_0] [v10_0] = false := by decide +kernel
theorem j33 : covers 0xffff [v17_0,v10_0] [v37_0] = false := by decide +kernel
theorem j34 : covers 0xffff [v16_0,v37_0] [v10_0] = false := by decide +kernel
theorem j35 : covers 0xffff [v16_0,v10_0] [v37_0] = false := by decide +kernel
def v62_0 : Nat := 0x8888
def v62_1 : Nat := 0x6ca0
theorem j36 : covers 0xffff [v62_0,v62_1] [v8_0,v10_0] = true := by decide +kernel
theorem j37 : covers 0xffff [v8_0,v10_0] [v62_0,v62_1] = true := by decide +kernel
def v65_0 : Nat := 0x8888
theorem j38 : covers 0xffff [v62_0,v62_1] [v65_0] = true := by decide +kernel
theorem j39 : covers 0xffff [v65_0] [v8_0] = true := by decide +kernel
theorem j40 : covers 0xffff [v8_0] [v65_0] = true := by decide +kernel
def v69_0 : Nat := 0xe428
theorem j41 : covers 0xffff [v62_0,v62_1] [v69_0] = true := by decide +kernel
theorem j42 : covers 0xffff [v69_0] [v10_0] = true := by decide +kernel
theorem j43 : covers 0xffff [v10_0] [v69_0] = true := by decide +kernel
end U47Sd24a6fe1594bcced1742ccc7cda30dbf253571a64635f10cd5835095090e6fa4
namespace U48S29855206d8e0b6fae5939f964007070791d925b19c645d2aecf6a6981262d964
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
def v21_0 : Nat := 60
theorem j11 : covers 255 [v6_0,v4_0] [v21_0] = true := by decide +kernel
theorem j12 : covers 255 [v6_0,v4_0,v17_0] [v21_0] = true := by decide +kernel
def v24_0 : Nat := 60
theorem j13 : covers 255 [v21_0] [v24_0] = true := by decide +kernel
theorem j14 : covers 255 [v6_0,v24_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 255 [v6_0,v5_0] [v24_0] = true := by decide +kernel
theorem j16 : covers 255 [v4_0,v24_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 255 [v4_0,v5_0] [v24_0] = true := by decide +kernel
def v30_0 : Nat := 60
theorem j18 : covers 255 [v6_0,v4_0] [v30_0] = true := by decide +kernel
theorem j19 : covers 255 [v6_0,v4_0,v17_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 60
theorem j20 : covers 255 [v30_0] [v33_0] = true := by decide +kernel
theorem j21 : covers 255 [v6_0,v33_0] [v5_0] = true := by decide +kernel
theorem j22 : covers 255 [v6_0,v5_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 60
theorem j23 : covers 255 [v30_0] [v37_0] = true := by decide +kernel
theorem j24 : covers 255 [v4_0,v37_0] [v5_0] = true := by decide +kernel
theorem j25 : covers 255 [v4_0,v5_0] [v37_0] = true := by decide +kernel
theorem j26 : covers 255 [v24_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 255 [v5_0] [v24_0] = true := by decide +kernel
theorem j28 : covers 255 [v24_0] [v5_0] = true := by decide +kernel
theorem j29 : covers 255 [v5_0] [v24_0] = true := by decide +kernel
theorem j30 : covers 255 [v24_0] [v5_0] = true := by decide +kernel
theorem j31 : covers 255 [v5_0] [v24_0] = true := by decide +kernel
theorem j32 : covers 255 [v24_0] [v5_0] = true := by decide +kernel
theorem j33 : covers 255 [v5_0] [v24_0] = true := by decide +kernel
def v49_0 : Nat := 60
theorem j34 : covers 255 [v49_0] [v5_0] = true := by decide +kernel
theorem j35 : covers 255 [v5_0] [v49_0] = true := by decide +kernel
def v52_0 : Nat := 60
theorem j36 : covers 255 [v49_0] [v52_0] = true := by decide +kernel
theorem j37 : covers 255 [v52_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 255 [v5_0] [v52_0] = true := by decide +kernel
def v56_0 : Nat := 60
theorem j39 : covers 255 [v49_0] [v56_0] = true := by decide +kernel
theorem j40 : covers 255 [v56_0] [v5_0] = true := by decide +kernel
theorem j41 : covers 255 [v5_0] [v56_0] = true := by decide +kernel
end U48S29855206d8e0b6fae5939f964007070791d925b19c645d2aecf6a6981262d964
namespace U49S2f297956030a90e703db3102049be14dd290abec728536ca36721ed3deac5372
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
def v27_0 : Nat := 8
theorem j15 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0] [v27_0] = true := by decide +kernel
theorem j16 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0,v23_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 7
theorem j17 : covers 15 [v27_0] [v30_0] = true := by decide +kernel
theorem j18 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v30_0] [v6_0] = true := by decide +kernel
theorem j19 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v6_0] [v30_0] = true := by decide +kernel
theorem j20 : covers 15 [v7_0,v30_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 15 [v7_0,v6_0] [v30_0] = true := by decide +kernel
theorem j22 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v30_0] [v9_0] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v9_0] [v30_0] = true := by decide +kernel
def v38_0 : Nat := 8
theorem j24 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0] [v38_0] = true := by decide +kernel
theorem j25 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v7_0,v23_0] [v38_0] = true := by decide +kernel
def v41_0 : Nat := 7
theorem j26 : covers 15 [v38_0] [v41_0] = true := by decide +kernel
theorem j27 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v41_0] [v6_0] = true := by decide +kernel
theorem j28 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v6_0] [v41_0] = true := by decide +kernel
def v45_0 : Nat := 7
theorem j29 : covers 15 [v38_0] [v45_0] = true := by decide +kernel
theorem j30 : covers 15 [v7_0,v45_0] [v6_0] = true := by decide +kernel
theorem j31 : covers 15 [v7_0,v6_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 7
theorem j32 : covers 15 [v38_0] [v49_0] = true := by decide +kernel
theorem j33 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v49_0] [v9_0] = true := by decide +kernel
theorem j34 : covers 15 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v9_0] [v49_0] = true := by decide +kernel
theorem j35 : covers 15 [v30_0] [v6_0] = true := by decide +kernel
theorem j36 : covers 15 [v6_0] [v30_0] = true := by decide +kernel
theorem j37 : covers 15 [v30_0] [v6_0] = true := by decide +kernel
theorem j38 : covers 15 [v6_0] [v30_0] = true := by decide +kernel
theorem j39 : covers 15 [v30_0] [v6_0] = true := by decide +kernel
theorem j40 : covers 15 [v6_0] [v30_0] = true := by decide +kernel
theorem j41 : covers 15 [v30_0] [v6_0] = true := by decide +kernel
theorem j42 : covers 15 [v6_0] [v30_0] = true := by decide +kernel
theorem j43 : covers 15 [v30_0] [v9_0] = false := by decide +kernel
theorem j44 : covers 15 [v9_0] [v30_0] = false := by decide +kernel
theorem j45 : covers 15 [v30_0] [v9_0] = false := by decide +kernel
theorem j46 : covers 15 [v9_0] [v30_0] = false := by decide +kernel
def v65_0 : Nat := 4
def v65_1 : Nat := 8
theorem j47 : covers 15 [v65_0,v65_1] [v6_0,v9_0] = true := by decide +kernel
theorem j48 : covers 15 [v6_0,v9_0] [v65_0,v65_1] = true := by decide +kernel
def v68_0 : Nat := 8
theorem j49 : covers 15 [v65_0,v65_1] [v68_0] = true := by decide +kernel
theorem j50 : covers 15 [v68_0] [v6_0] = true := by decide +kernel
theorem j51 : covers 15 [v6_0] [v68_0] = true := by decide +kernel
def v72_0 : Nat := 8
theorem j52 : covers 15 [v65_0,v65_1] [v72_0] = true := by decide +kernel
theorem j53 : covers 15 [v72_0] [v6_0] = true := by decide +kernel
theorem j54 : covers 15 [v6_0] [v72_0] = true := by decide +kernel
def v76_0 : Nat := 12
theorem j55 : covers 15 [v65_0,v65_1] [v76_0] = true := by decide +kernel
theorem j56 : covers 15 [v76_0] [v9_0] = true := by decide +kernel
theorem j57 : covers 15 [v9_0] [v76_0] = true := by decide +kernel
end U49S2f297956030a90e703db3102049be14dd290abec728536ca36721ed3deac5372
namespace U50S93c8f436291a97c00996949abcd6536629e2e438f28385a72e0fc88cd415b28d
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
def v28_0 : Nat := 10
theorem j12 : covers 63 [v4_0,v8_0] [v28_0] = false := by decide +kernel
theorem j13 : covers 63 [v4_0,v8_0,v24_0] [v28_0] = true := by decide +kernel
def v31_0 : Nat := 10
theorem j14 : covers 63 [v28_0] [v31_0] = true := by decide +kernel
theorem j15 : covers 63 [v8_0,v31_0] [v9_0] = true := by decide +kernel
theorem j16 : covers 63 [v8_0,v9_0] [v31_0] = true := by decide +kernel
theorem j17 : covers 63 [v8_0,v4_0,v31_0] [v10_0] = true := by decide +kernel
theorem j18 : covers 63 [v8_0,v4_0,v10_0] [v31_0] = true := by decide +kernel
def v37_0 : Nat := 10
theorem j19 : covers 63 [v4_0,v8_0] [v37_0] = false := by decide +kernel
theorem j20 : covers 63 [v4_0,v8_0,v24_0] [v37_0] = true := by decide +kernel
def v40_0 : Nat := 10
theorem j21 : covers 63 [v37_0] [v40_0] = true := by decide +kernel
theorem j22 : covers 63 [v8_0,v40_0] [v9_0] = true := by decide +kernel
theorem j23 : covers 63 [v8_0,v9_0] [v40_0] = true := by decide +kernel
def v44_0 : Nat := 10
theorem j24 : covers 63 [v37_0] [v44_0] = true := by decide +kernel
theorem j25 : covers 63 [v8_0,v4_0,v44_0] [v10_0] = true := by decide +kernel
theorem j26 : covers 63 [v8_0,v4_0,v10_0] [v44_0] = true := by decide +kernel
theorem j27 : covers 63 [v31_0] [v9_0] = true := by decide +kernel
theorem j28 : covers 63 [v9_0] [v31_0] = true := by decide +kernel
theorem j29 : covers 63 [v31_0] [v9_0] = true := by decide +kernel
theorem j30 : covers 63 [v9_0] [v31_0] = true := by decide +kernel
theorem j31 : covers 63 [v31_0] [v10_0] = false := by decide +kernel
theorem j32 : covers 63 [v10_0] [v31_0] = false := by decide +kernel
theorem j33 : covers 63 [v4_0,v31_0] [v10_0] = true := by decide +kernel
theorem j34 : covers 63 [v4_0,v10_0] [v31_0] = true := by decide +kernel
theorem j35 : covers 63 [v8_0,v31_0] [v10_0] = false := by decide +kernel
theorem j36 : covers 63 [v8_0,v10_0] [v31_0] = false := by decide +kernel
def v58_0 : Nat := 10
def v58_1 : Nat := 12
theorem j37 : covers 63 [v58_0,v58_1] [v10_0,v9_0] = true := by decide +kernel
theorem j38 : covers 63 [v10_0,v9_0] [v58_0,v58_1] = true := by decide +kernel
def v61_0 : Nat := 10
theorem j39 : covers 63 [v58_0,v58_1] [v61_0] = true := by decide +kernel
theorem j40 : covers 63 [v61_0] [v9_0] = true := by decide +kernel
theorem j41 : covers 63 [v9_0] [v61_0] = true := by decide +kernel
def v65_0 : Nat := 6
theorem j42 : covers 63 [v58_0,v58_1] [v65_0] = true := by decide +kernel
theorem j43 : covers 63 [v65_0] [v10_0] = true := by decide +kernel
theorem j44 : covers 63 [v10_0] [v65_0] = true := by decide +kernel
end U50S93c8f436291a97c00996949abcd6536629e2e438f28385a72e0fc88cd415b28d
namespace U51S200bf65ead857fee85a75193f785e951a4b5a81aa0d629574159296822ed92dd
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
def v27_0 : Nat := 14
theorem j14 : covers 15 [v6_0,v5_0,v4_0] [v27_0] = true := by decide +kernel
theorem j15 : covers 15 [v6_0,v5_0,v4_0,v23_0] [v27_0] = true := by decide +kernel
def v30_0 : Nat := 14
theorem j16 : covers 15 [v27_0] [v30_0] = true := by decide +kernel
theorem j17 : covers 15 [v4_0,v30_0] [v7_0] = true := by decide +kernel
theorem j18 : covers 15 [v4_0,v7_0] [v30_0] = true := by decide +kernel
theorem j19 : covers 15 [v5_0,v6_0,v30_0] [v7_0] = true := by decide +kernel
theorem j20 : covers 15 [v5_0,v6_0,v7_0] [v30_0] = true := by decide +kernel
theorem j21 : covers 15 [v4_0,v6_0,v30_0] [v7_0] = true := by decide +kernel
theorem j22 : covers 15 [v4_0,v6_0,v7_0] [v30_0] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v5_0,v30_0] [v7_0] = true := by decide +kernel
theorem j24 : covers 15 [v4_0,v5_0,v7_0] [v30_0] = true := by decide +kernel
def v40_0 : Nat := 14
theorem j25 : covers 15 [v6_0,v5_0,v4_0] [v40_0] = true := by decide +kernel
theorem j26 : covers 15 [v6_0,v5_0,v4_0,v23_0] [v40_0] = true := by decide +kernel
def v43_0 : Nat := 14
theorem j27 : covers 15 [v40_0] [v43_0] = true := by decide +kernel
theorem j28 : covers 15 [v4_0,v43_0] [v7_0] = true := by decide +kernel
theorem j29 : covers 15 [v4_0,v7_0] [v43_0] = true := by decide +kernel
def v47_0 : Nat := 14
theorem j30 : covers 15 [v40_0] [v47_0] = true := by decide +kernel
theorem j31 : covers 15 [v5_0,v6_0,v47_0] [v7_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0,v6_0,v7_0] [v47_0] = true := by decide +kernel
def v51_0 : Nat := 14
theorem j33 : covers 15 [v40_0] [v51_0] = true := by decide +kernel
theorem j34 : covers 15 [v4_0,v6_0,v51_0] [v7_0] = true := by decide +kernel
theorem j35 : covers 15 [v4_0,v6_0,v7_0] [v51_0] = true := by decide +kernel
def v55_0 : Nat := 14
theorem j36 : covers 15 [v40_0] [v55_0] = true := by decide +kernel
theorem j37 : covers 15 [v4_0,v5_0,v55_0] [v7_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0,v5_0,v7_0] [v55_0] = true := by decide +kernel
theorem j39 : covers 15 [v30_0] [v7_0] = true := by decide +kernel
theorem j40 : covers 15 [v7_0] [v30_0] = true := by decide +kernel
theorem j41 : covers 15 [v30_0] [v7_0] = true := by decide +kernel
theorem j42 : covers 15 [v7_0] [v30_0] = true := by decide +kernel
theorem j43 : covers 15 [v30_0] [v7_0] = true := by decide +kernel
theorem j44 : covers 15 [v7_0] [v30_0] = true := by decide +kernel
theorem j45 : covers 15 [v6_0,v30_0] [v7_0] = true := by decide +kernel
theorem j46 : covers 15 [v6_0,v7_0] [v30_0] = true := by decide +kernel
theorem j47 : covers 15 [v5_0,v30_0] [v7_0] = true := by decide +kernel
theorem j48 : covers 15 [v5_0,v7_0] [v30_0] = true := by decide +kernel
theorem j49 : covers 15 [v30_0] [v7_0] = true := by decide +kernel
theorem j50 : covers 15 [v7_0] [v30_0] = true := by decide +kernel
theorem j51 : covers 15 [v6_0,v30_0] [v7_0] = true := by decide +kernel
theorem j52 : covers 15 [v6_0,v7_0] [v30_0] = true := by decide +kernel
theorem j53 : covers 15 [v4_0,v30_0] [v7_0] = true := by decide +kernel
theorem j54 : covers 15 [v4_0,v7_0] [v30_0] = true := by decide +kernel
theorem j55 : covers 15 [v30_0] [v7_0] = true := by decide +kernel
theorem j56 : covers 15 [v7_0] [v30_0] = true := by decide +kernel
theorem j57 : covers 15 [v5_0,v30_0] [v7_0] = true := by decide +kernel
theorem j58 : covers 15 [v5_0,v7_0] [v30_0] = true := by decide +kernel
theorem j59 : covers 15 [v4_0,v30_0] [v7_0] = true := by decide +kernel
theorem j60 : covers 15 [v4_0,v7_0] [v30_0] = true := by decide +kernel
def v81_0 : Nat := 14
theorem j61 : covers 15 [v81_0] [v7_0] = true := by decide +kernel
theorem j62 : covers 15 [v7_0] [v81_0] = true := by decide +kernel
def v84_0 : Nat := 14
theorem j63 : covers 15 [v81_0] [v84_0] = true := by decide +kernel
theorem j64 : covers 15 [v84_0] [v7_0] = true := by decide +kernel
theorem j65 : covers 15 [v7_0] [v84_0] = true := by decide +kernel
def v88_0 : Nat := 14
theorem j66 : covers 15 [v81_0] [v88_0] = true := by decide +kernel
theorem j67 : covers 15 [v88_0] [v7_0] = true := by decide +kernel
theorem j68 : covers 15 [v7_0] [v88_0] = true := by decide +kernel
def v92_0 : Nat := 14
theorem j69 : covers 15 [v81_0] [v92_0] = true := by decide +kernel
theorem j70 : covers 15 [v92_0] [v7_0] = true := by decide +kernel
theorem j71 : covers 15 [v7_0] [v92_0] = true := by decide +kernel
def v96_0 : Nat := 14
theorem j72 : covers 15 [v81_0] [v96_0] = true := by decide +kernel
theorem j73 : covers 15 [v96_0] [v7_0] = true := by decide +kernel
theorem j74 : covers 15 [v7_0] [v96_0] = true := by decide +kernel
end U51S200bf65ead857fee85a75193f785e951a4b5a81aa0d629574159296822ed92dd
namespace U52S7e96dc575fce46d84ff499cfe141a0781754568f099ba4ebd1971fc6a64428d9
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
def v24_0 : Nat := 30
theorem j15 : covers 31 [v5_0,v4_0,v3_0,v2_0] [v24_0] = true := by decide +kernel
theorem j16 : covers 31 [v5_0,v4_0,v3_0,v2_0,v20_0] [v24_0] = true := by decide +kernel
def v27_0 : Nat := 30
theorem j17 : covers 31 [v24_0] [v27_0] = true := by decide +kernel
theorem j18 : covers 31 [v2_0,v27_0] [v6_0] = true := by decide +kernel
theorem j19 : covers 31 [v2_0,v6_0] [v27_0] = true := by decide +kernel
theorem j20 : covers 31 [v3_0,v4_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j21 : covers 31 [v3_0,v4_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j22 : covers 31 [v2_0,v4_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j23 : covers 31 [v2_0,v4_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j24 : covers 31 [v2_0,v3_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j25 : covers 31 [v2_0,v3_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j26 : covers 31 [v2_0,v3_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j27 : covers 31 [v2_0,v3_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
def v39_0 : Nat := 30
theorem j28 : covers 31 [v5_0,v4_0,v3_0,v2_0] [v39_0] = true := by decide +kernel
theorem j29 : covers 31 [v5_0,v4_0,v3_0,v2_0,v20_0] [v39_0] = true := by decide +kernel
def v42_0 : Nat := 30
theorem j30 : covers 31 [v39_0] [v42_0] = true := by decide +kernel
theorem j31 : covers 31 [v2_0,v42_0] [v6_0] = true := by decide +kernel
theorem j32 : covers 31 [v2_0,v6_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 30
theorem j33 : covers 31 [v39_0] [v46_0] = true := by decide +kernel
theorem j34 : covers 31 [v3_0,v4_0,v5_0,v46_0] [v6_0] = true := by decide +kernel
theorem j35 : covers 31 [v3_0,v4_0,v5_0,v6_0] [v46_0] = true := by decide +kernel
def v50_0 : Nat := 30
theorem j36 : covers 31 [v39_0] [v50_0] = true := by decide +kernel
theorem j37 : covers 31 [v2_0,v4_0,v5_0,v50_0] [v6_0] = true := by decide +kernel
theorem j38 : covers 31 [v2_0,v4_0,v5_0,v6_0] [v50_0] = true := by decide +kernel
def v54_0 : Nat := 30
theorem j39 : covers 31 [v39_0] [v54_0] = true := by decide +kernel
theorem j40 : covers 31 [v2_0,v3_0,v5_0,v54_0] [v6_0] = true := by decide +kernel
theorem j41 : covers 31 [v2_0,v3_0,v5_0,v6_0] [v54_0] = true := by decide +kernel
def v58_0 : Nat := 30
theorem j42 : covers 31 [v39_0] [v58_0] = true := by decide +kernel
theorem j43 : covers 31 [v2_0,v3_0,v4_0,v58_0] [v6_0] = true := by decide +kernel
theorem j44 : covers 31 [v2_0,v3_0,v4_0,v6_0] [v58_0] = true := by decide +kernel
theorem j45 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j46 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j47 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j48 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j49 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j50 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j51 : covers 31 [v4_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j52 : covers 31 [v4_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j53 : covers 31 [v3_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j54 : covers 31 [v3_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j55 : covers 31 [v3_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j56 : covers 31 [v3_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
theorem j57 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j58 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j59 : covers 31 [v4_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j60 : covers 31 [v4_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j61 : covers 31 [v2_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j62 : covers 31 [v2_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j63 : covers 31 [v2_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j64 : covers 31 [v2_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
theorem j65 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j66 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j67 : covers 31 [v3_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j68 : covers 31 [v3_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j69 : covers 31 [v2_0,v5_0,v27_0] [v6_0] = true := by decide +kernel
theorem j70 : covers 31 [v2_0,v5_0,v6_0] [v27_0] = true := by decide +kernel
theorem j71 : covers 31 [v2_0,v3_0,v27_0] [v6_0] = true := by decide +kernel
theorem j72 : covers 31 [v2_0,v3_0,v6_0] [v27_0] = true := by decide +kernel
theorem j73 : covers 31 [v27_0] [v6_0] = true := by decide +kernel
theorem j74 : covers 31 [v6_0] [v27_0] = true := by decide +kernel
theorem j75 : covers 31 [v3_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j76 : covers 31 [v3_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
theorem j77 : covers 31 [v2_0,v4_0,v27_0] [v6_0] = true := by decide +kernel
theorem j78 : covers 31 [v2_0,v4_0,v6_0] [v27_0] = true := by decide +kernel
theorem j79 : covers 31 [v2_0,v3_0,v27_0] [v6_0] = true := by decide +kernel
theorem j80 : covers 31 [v2_0,v3_0,v6_0] [v27_0] = true := by decide +kernel
def v98_0 : Nat := 30
theorem j81 : covers 31 [v98_0] [v6_0] = true := by decide +kernel
theorem j82 : covers 31 [v6_0] [v98_0] = true := by decide +kernel
def v101_0 : Nat := 30
theorem j83 : covers 31 [v98_0] [v101_0] = true := by decide +kernel
theorem j84 : covers 31 [v101_0] [v6_0] = true := by decide +kernel
theorem j85 : covers 31 [v6_0] [v101_0] = true := by decide +kernel
def v105_0 : Nat := 30
theorem j86 : covers 31 [v98_0] [v105_0] = true := by decide +kernel
theorem j87 : covers 31 [v105_0] [v6_0] = true := by decide +kernel
theorem j88 : covers 31 [v6_0] [v105_0] = true := by decide +kernel
def v109_0 : Nat := 30
theorem j89 : covers 31 [v98_0] [v109_0] = true := by decide +kernel
theorem j90 : covers 31 [v109_0] [v6_0] = true := by decide +kernel
theorem j91 : covers 31 [v6_0] [v109_0] = true := by decide +kernel
def v113_0 : Nat := 30
theorem j92 : covers 31 [v98_0] [v113_0] = true := by decide +kernel
theorem j93 : covers 31 [v113_0] [v6_0] = true := by decide +kernel
theorem j94 : covers 31 [v6_0] [v113_0] = true := by decide +kernel
def v117_0 : Nat := 30
theorem j95 : covers 31 [v98_0] [v117_0] = true := by decide +kernel
theorem j96 : covers 31 [v117_0] [v6_0] = true := by decide +kernel
theorem j97 : covers 31 [v6_0] [v117_0] = true := by decide +kernel
end U52S7e96dc575fce46d84ff499cfe141a0781754568f099ba4ebd1971fc6a64428d9
namespace U53S70b19e76d49a105e51524070e4292737f7321ab337f30436a16a8323b8935a60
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
def v28_0 : Nat := 42
def v28_1 : Nat := 48
theorem j14 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0] [v28_0,v28_1] = true := by decide +kernel
theorem j15 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0,v24_0] [v28_0,v28_1] = true := by decide +kernel
def v31_0 : Nat := 21
theorem j16 : covers 63 [v28_0,v28_1] [v31_0] = true := by decide +kernel
theorem j17 : covers 63 [v4_0,v5_0,v6_0,v7_0,v31_0] [v11_0] = true := by decide +kernel
theorem j18 : covers 63 [v4_0,v5_0,v6_0,v7_0,v11_0] [v31_0] = true := by decide +kernel
theorem j19 : covers 63 [v8_0,v31_0] [v11_0] = true := by decide +kernel
theorem j20 : covers 63 [v8_0,v11_0] [v31_0] = true := by decide +kernel
theorem j21 : covers 63 [v9_0,v31_0] [v11_0] = true := by decide +kernel
theorem j22 : covers 63 [v9_0,v11_0] [v31_0] = true := by decide +kernel
def v39_0 : Nat := 48
theorem j23 : covers 63 [v28_0,v28_1] [v39_0] = true := by decide +kernel
theorem j24 : covers 63 [v6_0,v39_0] [v10_0] = true := by decide +kernel
theorem j25 : covers 63 [v6_0,v10_0] [v39_0] = true := by decide +kernel
def v43_0 : Nat := 42
def v43_1 : Nat := 48
theorem j26 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0] [v43_0,v43_1] = true := by decide +kernel
theorem j27 : covers 63 [v4_0,v5_0,v8_0,v6_0,v7_0,v9_0,v24_0] [v43_0,v43_1] = true := by decide +kernel
def v46_0 : Nat := 21
theorem j28 : covers 63 [v43_0,v43_1] [v46_0] = true := by decide +kernel
theorem j29 : covers 63 [v4_0,v5_0,v6_0,v7_0,v46_0] [v11_0] = true := by decide +kernel
theorem j30 : covers 63 [v4_0,v5_0,v6_0,v7_0,v11_0] [v46_0] = true := by decide +kernel
def v50_0 : Nat := 48
theorem j31 : covers 63 [v43_0,v43_1] [v50_0] = true := by decide +kernel
theorem j32 : covers 63 [v6_0,v50_0] [v10_0] = true := by decide +kernel
theorem j33 : covers 63 [v6_0,v10_0] [v50_0] = true := by decide +kernel
def v54_0 : Nat := 21
theorem j34 : covers 63 [v43_0,v43_1] [v54_0] = true := by decide +kernel
theorem j35 : covers 63 [v8_0,v54_0] [v11_0] = true := by decide +kernel
theorem j36 : covers 63 [v8_0,v11_0] [v54_0] = true := by decide +kernel
def v58_0 : Nat := 21
theorem j37 : covers 63 [v43_0,v43_1] [v58_0] = true := by decide +kernel
theorem j38 : covers 63 [v9_0,v58_0] [v11_0] = true := by decide +kernel
theorem j39 : covers 63 [v9_0,v11_0] [v58_0] = true := by decide +kernel
theorem j40 : covers 63 [v31_0] [v11_0] = true := by decide +kernel
theorem j41 : covers 63 [v11_0] [v31_0] = true := by decide +kernel
theorem j42 : covers 63 [v5_0,v6_0,v7_0,v31_0] [v11_0] = true := by decide +kernel
theorem j43 : covers 63 [v5_0,v6_0,v7_0,v11_0] [v31_0] = true := by decide +kernel
theorem j44 : covers 63 [v4_0,v6_0,v7_0,v31_0] [v11_0] = true := by decide +kernel
theorem j45 : covers 63 [v4_0,v6_0,v7_0,v11_0] [v31_0] = true := by decide +kernel
theorem j46 : covers 63 [v4_0,v5_0,v7_0,v31_0] [v11_0] = true := by decide +kernel
theorem j47 : covers 63 [v4_0,v5_0,v7_0,v11_0] [v31_0] = true := by decide +kernel
theorem j48 : covers 63 [v4_0,v5_0,v6_0,v31_0] [v11_0] = true := by decide +kernel
theorem j49 : covers 63 [v4_0,v5_0,v6_0,v11_0] [v31_0] = true := by decide +kernel
theorem j50 : covers 63 [v39_0] [v10_0] = false := by decide +kernel
theorem j51 : covers 63 [v10_0] [v39_0] = false := by decide +kernel
theorem j52 : covers 63 [v39_0] [v10_0] = false := by decide +kernel
theorem j53 : covers 63 [v10_0] [v39_0] = false := by decide +kernel
theorem j54 : covers 63 [v31_0] [v11_0] = true := by decide +kernel
theorem j55 : covers 63 [v11_0] [v31_0] = true := by decide +kernel
theorem j56 : covers 63 [v31_0] [v11_0] = true := by decide +kernel
theorem j57 : covers 63 [v11_0] [v31_0] = true := by decide +kernel
theorem j58 : covers 63 [v31_0] [v11_0] = true := by decide +kernel
theorem j59 : covers 63 [v11_0] [v31_0] = true := by decide +kernel
theorem j60 : covers 63 [v31_0] [v11_0] = true := by decide +kernel
theorem j61 : covers 63 [v11_0] [v31_0] = true := by decide +kernel
def v84_0 : Nat := 42
def v84_1 : Nat := 60
theorem j62 : covers 63 [v84_0,v84_1] [v11_0,v10_0] = true := by decide +kernel
theorem j63 : covers 63 [v11_0,v10_0] [v84_0,v84_1] = true := by decide +kernel
def v87_0 : Nat := 42
theorem j64 : covers 63 [v84_0,v84_1] [v87_0] = true := by decide +kernel
theorem j65 : covers 63 [v87_0] [v11_0] = true := by decide +kernel
theorem j66 : covers 63 [v11_0] [v87_0] = true := by decide +kernel
def v91_0 : Nat := 60
theorem j67 : covers 63 [v84_0,v84_1] [v91_0] = true := by decide +kernel
theorem j68 : covers 63 [v91_0] [v10_0] = true := by decide +kernel
theorem j69 : covers 63 [v10_0] [v91_0] = true := by decide +kernel
def v95_0 : Nat := 42
theorem j70 : covers 63 [v84_0,v84_1] [v95_0] = true := by decide +kernel
theorem j71 : covers 63 [v95_0] [v11_0] = true := by decide +kernel
theorem j72 : covers 63 [v11_0] [v95_0] = true := by decide +kernel
def v99_0 : Nat := 42
theorem j73 : covers 63 [v84_0,v84_1] [v99_0] = true := by decide +kernel
theorem j74 : covers 63 [v99_0] [v11_0] = true := by decide +kernel
theorem j75 : covers 63 [v11_0] [v99_0] = true := by decide +kernel
end U53S70b19e76d49a105e51524070e4292737f7321ab337f30436a16a8323b8935a60
namespace U54S7e09cfbd3ca8be9ee7215d86f15dba464089d2361052747f60f690243331a61e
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
def v19_0 : Nat := 4
theorem j11 : covers 15 [v3_0,v2_0,v4_0] [v19_0] = true := by decide +kernel
theorem j12 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v19_0] = true := by decide +kernel
def v22_0 : Nat := 4
theorem j13 : covers 15 [v19_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 15 [v4_0,v22_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v4_0,v5_0] [v22_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v22_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v5_0] [v22_0] = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v22_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v5_0] [v22_0] = true := by decide +kernel
def v30_0 : Nat := 4
theorem j20 : covers 15 [v3_0,v2_0,v4_0] [v30_0] = true := by decide +kernel
theorem j21 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 4
theorem j22 : covers 15 [v30_0] [v33_0] = true := by decide +kernel
theorem j23 : covers 15 [v4_0,v33_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 15 [v4_0,v5_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 4
theorem j25 : covers 15 [v30_0] [v37_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v37_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v2_0,v5_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 4
theorem j28 : covers 15 [v30_0] [v41_0] = true := by decide +kernel
theorem j29 : covers 15 [v3_0,v41_0] [v5_0] = true := by decide +kernel
theorem j30 : covers 15 [v3_0,v5_0] [v41_0] = true := by decide +kernel
theorem j31 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j33 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j34 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j35 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j37 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j39 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j41 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j42 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
def v57_0 : Nat := 4
theorem j43 : covers 15 [v57_0] [v5_0] = true := by decide +kernel
theorem j44 : covers 15 [v5_0] [v57_0] = true := by decide +kernel
def v60_0 : Nat := 4
theorem j45 : covers 15 [v57_0] [v60_0] = true := by decide +kernel
theorem j46 : covers 15 [v60_0] [v5_0] = true := by decide +kernel
theorem j47 : covers 15 [v5_0] [v60_0] = true := by decide +kernel
def v64_0 : Nat := 4
theorem j48 : covers 15 [v57_0] [v64_0] = true := by decide +kernel
theorem j49 : covers 15 [v64_0] [v5_0] = true := by decide +kernel
theorem j50 : covers 15 [v5_0] [v64_0] = true := by decide +kernel
def v68_0 : Nat := 4
theorem j51 : covers 15 [v57_0] [v68_0] = true := by decide +kernel
theorem j52 : covers 15 [v68_0] [v5_0] = true := by decide +kernel
theorem j53 : covers 15 [v5_0] [v68_0] = true := by decide +kernel
end U54S7e09cfbd3ca8be9ee7215d86f15dba464089d2361052747f60f690243331a61e
namespace U55S863cea91cd328804bf187b610c61bf7a5c16e70c7e0fbac54a002f4ff31496a1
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
def v19_0 : Nat := 2
def v19_1 : Nat := 4
theorem j10 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0] [v19_0,v19_1] = false := by decide +kernel
theorem j11 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v15_0] [v19_0,v19_1] = true := by decide +kernel
def v22_0 : Nat := 6
theorem j12 : covers 31 [v19_0,v19_1] [v22_0] = true := by decide +kernel
theorem j13 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v22_0] [v3_0,v3_1] = true := by decide +kernel
theorem j14 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1] [v22_0] = true := by decide +kernel
def v26_0 : Nat := 4
theorem j15 : covers 31 [v19_0,v19_1] [v26_0] = true := by decide +kernel
theorem j16 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v26_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j17 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v26_0] = true := by decide +kernel
def v30_0 : Nat := 2
def v30_1 : Nat := 4
theorem j18 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0] [v30_0,v30_1] = false := by decide +kernel
theorem j19 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v15_0] [v30_0,v30_1] = true := by decide +kernel
def v33_0 : Nat := 6
theorem j20 : covers 31 [v30_0,v30_1] [v33_0] = true := by decide +kernel
theorem j21 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v33_0] [v3_0,v3_1] = true := by decide +kernel
theorem j22 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 4
theorem j23 : covers 31 [v30_0,v30_1] [v37_0] = true := by decide +kernel
theorem j24 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v37_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j25 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v37_0] = true := by decide +kernel
theorem j26 : covers 31 [v22_0] [v3_0,v3_1] = false := by decide +kernel
theorem j27 : covers 31 [v3_0,v3_1] [v22_0] = true := by decide +kernel
theorem j28 : covers 31 [v22_0] [v3_0,v3_1] = false := by decide +kernel
theorem j29 : covers 31 [v3_0,v3_1] [v22_0] = true := by decide +kernel
theorem j30 : covers 31 [v26_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = false := by decide +kernel
theorem j31 : covers 31 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v26_0] = true := by decide +kernel
theorem j32 : covers 31 [v3_0,v3_1,v4_0,v26_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = false := by decide +kernel
theorem j33 : covers 31 [v3_0,v3_1,v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v26_0] = true := by decide +kernel
theorem j34 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v4_0,v26_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = false := by decide +kernel
theorem j35 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v26_0] = true := by decide +kernel
theorem j36 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v26_0] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j37 : covers 31 [v2_0,v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v3_0,v3_1,v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v26_0] = true := by decide +kernel
def v53_0 : Nat := 10
def v53_1 : Nat := 12
def v53_2 : Nat := 16
theorem j38 : covers 31 [v53_0,v53_1,v53_2] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v3_0,v3_1] = true := by decide +kernel
theorem j39 : covers 31 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14,v3_0,v3_1] [v53_0,v53_1,v53_2] = true := by decide +kernel
def v56_0 : Nat := 6
def v56_1 : Nat := 24
theorem j40 : covers 31 [v53_0,v53_1,v53_2] [v56_0,v56_1] = true := by decide +kernel
theorem j41 : covers 31 [v56_0,v56_1] [v3_0,v3_1] = true := by decide +kernel
theorem j42 : covers 31 [v3_0,v3_1] [v56_0,v56_1] = true := by decide +kernel
def v60_0 : Nat := 10
def v60_1 : Nat := 12
def v60_2 : Nat := 16
theorem j43 : covers 31 [v53_0,v53_1,v53_2] [v60_0,v60_1,v60_2] = true := by decide +kernel
theorem j44 : covers 31 [v60_0,v60_1,v60_2] [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] = true := by decide +kernel
theorem j45 : covers 31 [v6_0,v6_1,v6_2,v6_3,v6_4,v6_5,v6_6,v6_7,v6_8,v6_9,v6_10,v6_11,v6_12,v6_13,v6_14] [v60_0,v60_1,v60_2] = true := by decide +kernel
end U55S863cea91cd328804bf187b610c61bf7a5c16e70c7e0fbac54a002f4ff31496a1
namespace U56Sad1586a16e179822271da898064ef566b925c871b1edb7d4d60e01a3f0e34e78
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
def v24_0 : Nat := 102
def v24_1 : Nat := 240
theorem j13 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v24_0,v24_1] = true := by decide +kernel
theorem j14 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v20_0] [v24_0,v24_1] = true := by decide +kernel
def v27_0 : Nat := 240
theorem j15 : covers 255 [v24_0,v24_1] [v27_0] = true := by decide +kernel
theorem j16 : covers 255 [v4_0,v27_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j17 : covers 255 [v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v27_0] = true := by decide +kernel
def v31_0 : Nat := 150
theorem j18 : covers 255 [v24_0,v24_1] [v31_0] = true := by decide +kernel
theorem j19 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j20 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j21 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j22 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j23 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j24 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
def v39_0 : Nat := 102
def v39_1 : Nat := 240
theorem j25 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v39_0,v39_1] = true := by decide +kernel
theorem j26 : covers 255 [v7_0,v6_0,v6_1,v6_2,v6_3,v6_4,v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v20_0] [v39_0,v39_1] = true := by decide +kernel
def v42_0 : Nat := 240
theorem j27 : covers 255 [v39_0,v39_1] [v42_0] = true := by decide +kernel
theorem j28 : covers 255 [v4_0,v42_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j29 : covers 255 [v4_0,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 150
theorem j30 : covers 255 [v39_0,v39_1] [v46_0] = true := by decide +kernel
theorem j31 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v46_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j32 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v46_0] = true := by decide +kernel
def v50_0 : Nat := 150
theorem j33 : covers 255 [v39_0,v39_1] [v50_0] = true := by decide +kernel
theorem j34 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0,v50_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j35 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v50_0] = true := by decide +kernel
def v54_0 : Nat := 150
theorem j36 : covers 255 [v39_0,v39_1] [v54_0] = true := by decide +kernel
theorem j37 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v54_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j38 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v6_0,v6_1,v6_2,v6_3,v6_4,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v54_0] = true := by decide +kernel
theorem j39 : covers 255 [v27_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j40 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v27_0] = true := by decide +kernel
theorem j41 : covers 255 [v27_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j42 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v27_0] = true := by decide +kernel
theorem j43 : covers 255 [v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j44 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j45 : covers 255 [v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j46 : covers 255 [v6_0,v6_1,v6_2,v6_3,v6_4,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j47 : covers 255 [v4_0,v7_0,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j48 : covers 255 [v4_0,v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j49 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j50 : covers 255 [v4_0,v6_0,v6_1,v6_2,v6_3,v6_4,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j51 : covers 255 [v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j52 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j53 : covers 255 [v7_0,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j54 : covers 255 [v7_0,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j55 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j56 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j57 : covers 255 [v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j58 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j59 : covers 255 [v6_0,v6_1,v6_2,v6_3,v6_4,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j60 : covers 255 [v6_0,v6_1,v6_2,v6_3,v6_4,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
theorem j61 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v31_0] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = false := by decide +kernel
theorem j62 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5,v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v31_0] = true := by decide +kernel
def v82_0 : Nat := 170
def v82_1 : Nat := 204
def v82_2 : Nat := 240
theorem j63 : covers 255 [v82_0,v82_1,v82_2] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j64 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12,v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v82_0,v82_1,v82_2] = true := by decide +kernel
def v85_0 : Nat := 240
theorem j65 : covers 255 [v82_0,v82_1,v82_2] [v85_0] = true := by decide +kernel
theorem j66 : covers 255 [v85_0] [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] = true := by decide +kernel
theorem j67 : covers 255 [v5_0,v5_1,v5_2,v5_3,v5_4,v5_5] [v85_0] = true := by decide +kernel
def v89_0 : Nat := 170
def v89_1 : Nat := 204
def v89_2 : Nat := 240
theorem j68 : covers 255 [v82_0,v82_1,v82_2] [v89_0,v89_1,v89_2] = true := by decide +kernel
theorem j69 : covers 255 [v89_0,v89_1,v89_2] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j70 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v89_0,v89_1,v89_2] = true := by decide +kernel
def v93_0 : Nat := 170
def v93_1 : Nat := 204
def v93_2 : Nat := 240
theorem j71 : covers 255 [v82_0,v82_1,v82_2] [v93_0,v93_1,v93_2] = true := by decide +kernel
theorem j72 : covers 255 [v93_0,v93_1,v93_2] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j73 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v93_0,v93_1,v93_2] = true := by decide +kernel
def v97_0 : Nat := 170
def v97_1 : Nat := 204
def v97_2 : Nat := 240
theorem j74 : covers 255 [v82_0,v82_1,v82_2] [v97_0,v97_1,v97_2] = true := by decide +kernel
theorem j75 : covers 255 [v97_0,v97_1,v97_2] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] = true := by decide +kernel
theorem j76 : covers 255 [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7,v8_8,v8_9,v8_10,v8_11,v8_12] [v97_0,v97_1,v97_2] = true := by decide +kernel
end U56Sad1586a16e179822271da898064ef566b925c871b1edb7d4d60e01a3f0e34e78
namespace U57Se8f0f1b04415948b59d02377d4ac6badef6275518549f8a5ffb23064e8a43139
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
def v30_0 : Nat := 146
def v30_1 : Nat := 504
theorem j16 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0] [v30_0,v30_1] = true := by decide +kernel
theorem j17 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0,v26_0] [v30_0,v30_1] = true := by decide +kernel
def v33_0 : Nat := 146
theorem j18 : covers 511 [v30_0,v30_1] [v33_0] = true := by decide +kernel
theorem j19 : covers 511 [v2_0,v33_0] [v4_0] = true := by decide +kernel
theorem j20 : covers 511 [v2_0,v4_0] [v33_0] = true := by decide +kernel
theorem j21 : covers 511 [v2_0,v3_0,v33_0] [v4_0] = true := by decide +kernel
theorem j22 : covers 511 [v2_0,v3_0,v4_0] [v33_0] = true := by decide +kernel
def v39_0 : Nat := 362
theorem j23 : covers 511 [v30_0,v30_1] [v39_0] = true := by decide +kernel
theorem j24 : covers 511 [v4_0,v5_0,v39_0] [v8_0] = true := by decide +kernel
theorem j25 : covers 511 [v4_0,v5_0,v8_0] [v39_0] = true := by decide +kernel
theorem j26 : covers 511 [v6_0,v7_0,v39_0] [v11_0] = true := by decide +kernel
theorem j27 : covers 511 [v6_0,v7_0,v11_0] [v39_0] = true := by decide +kernel
def v45_0 : Nat := 146
def v45_1 : Nat := 504
theorem j28 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0] [v45_0,v45_1] = true := by decide +kernel
theorem j29 : covers 511 [v5_0,v4_0,v7_0,v6_0,v3_0,v2_0,v26_0] [v45_0,v45_1] = true := by decide +kernel
def v48_0 : Nat := 146
theorem j30 : covers 511 [v45_0,v45_1] [v48_0] = true := by decide +kernel
theorem j31 : covers 511 [v2_0,v48_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 511 [v2_0,v4_0] [v48_0] = true := by decide +kernel
def v52_0 : Nat := 146
theorem j33 : covers 511 [v45_0,v45_1] [v52_0] = true := by decide +kernel
theorem j34 : covers 511 [v2_0,v3_0,v52_0] [v4_0] = true := by decide +kernel
theorem j35 : covers 511 [v2_0,v3_0,v4_0] [v52_0] = true := by decide +kernel
def v56_0 : Nat := 362
theorem j36 : covers 511 [v45_0,v45_1] [v56_0] = true := by decide +kernel
theorem j37 : covers 511 [v4_0,v5_0,v56_0] [v8_0] = true := by decide +kernel
theorem j38 : covers 511 [v4_0,v5_0,v8_0] [v56_0] = true := by decide +kernel
def v60_0 : Nat := 362
theorem j39 : covers 511 [v45_0,v45_1] [v60_0] = true := by decide +kernel
theorem j40 : covers 511 [v6_0,v7_0,v60_0] [v11_0] = true := by decide +kernel
theorem j41 : covers 511 [v6_0,v7_0,v11_0] [v60_0] = true := by decide +kernel
theorem j42 : covers 511 [v33_0] [v4_0] = true := by decide +kernel
theorem j43 : covers 511 [v4_0] [v33_0] = true := by decide +kernel
theorem j44 : covers 511 [v33_0] [v4_0] = true := by decide +kernel
theorem j45 : covers 511 [v4_0] [v33_0] = true := by decide +kernel
theorem j46 : covers 511 [v33_0] [v4_0] = true := by decide +kernel
theorem j47 : covers 511 [v4_0] [v33_0] = true := by decide +kernel
theorem j48 : covers 511 [v3_0,v33_0] [v4_0] = true := by decide +kernel
theorem j49 : covers 511 [v3_0,v4_0] [v33_0] = true := by decide +kernel
theorem j50 : covers 511 [v2_0,v33_0] [v4_0] = true := by decide +kernel
theorem j51 : covers 511 [v2_0,v4_0] [v33_0] = true := by decide +kernel
theorem j52 : covers 511 [v39_0] [v8_0] = false := by decide +kernel
theorem j53 : covers 511 [v8_0] [v39_0] = false := by decide +kernel
theorem j54 : covers 511 [v5_0,v39_0] [v8_0] = false := by decide +kernel
theorem j55 : covers 511 [v5_0,v8_0] [v39_0] = false := by decide +kernel
theorem j56 : covers 511 [v4_0,v39_0] [v8_0] = true := by decide +kernel
theorem j57 : covers 511 [v4_0,v8_0] [v39_0] = true := by decide +kernel
theorem j58 : covers 511 [v39_0] [v11_0] = false := by decide +kernel
theorem j59 : covers 511 [v11_0] [v39_0] = false := by decide +kernel
theorem j60 : covers 511 [v7_0,v39_0] [v11_0] = false := by decide +kernel
theorem j61 : covers 511 [v7_0,v11_0] [v39_0] = false := by decide +kernel
theorem j62 : covers 511 [v6_0,v39_0] [v11_0] = false := by decide +kernel
theorem j63 : covers 511 [v6_0,v11_0] [v39_0] = false := by decide +kernel
def v86_0 : Nat := 146
def v86_1 : Nat := 504
theorem j64 : covers 511 [v86_0,v86_1] [v8_0,v4_0,v11_0] = true := by decide +kernel
theorem j65 : covers 511 [v8_0,v4_0,v11_0] [v86_0,v86_1] = true := by decide +kernel
def v89_0 : Nat := 146
theorem j66 : covers 511 [v86_0,v86_1] [v89_0] = true := by decide +kernel
theorem j67 : covers 511 [v89_0] [v4_0] = true := by decide +kernel
theorem j68 : covers 511 [v4_0] [v89_0] = true := by decide +kernel
def v93_0 : Nat := 146
theorem j69 : covers 511 [v86_0,v86_1] [v93_0] = true := by decide +kernel
theorem j70 : covers 511 [v93_0] [v4_0] = true := by decide +kernel
theorem j71 : covers 511 [v4_0] [v93_0] = true := by decide +kernel
def v97_0 : Nat := 504
theorem j72 : covers 511 [v86_0,v86_1] [v97_0] = true := by decide +kernel
theorem j73 : covers 511 [v97_0] [v8_0] = true := by decide +kernel
theorem j74 : covers 511 [v8_0] [v97_0] = true := by decide +kernel
def v101_0 : Nat := 146
theorem j75 : covers 511 [v86_0,v86_1] [v101_0] = true := by decide +kernel
theorem j76 : covers 511 [v101_0] [v11_0] = true := by decide +kernel
theorem j77 : covers 511 [v11_0] [v101_0] = true := by decide +kernel
end U57Se8f0f1b04415948b59d02377d4ac6badef6275518549f8a5ffb23064e8a43139
namespace U58S565d4194759ea7e913ef99c4cb68c10c4ec921b67ce09593c8c759701d559ccc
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
def v22_0 : Nat := 10
def v22_1 : Nat := 4
theorem j13 : covers 15 [v2_0,v5_0] [v22_0,v22_1] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v5_0,v18_0] [v22_0,v22_1] = true := by decide +kernel
def v25_0 : Nat := 10
theorem j15 : covers 15 [v22_0,v22_1] [v25_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v25_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v5_0] [v25_0] = true := by decide +kernel
def v29_0 : Nat := 4
theorem j18 : covers 15 [v22_0,v22_1] [v29_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v29_0] [v6_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v6_0] [v29_0] = true := by decide +kernel
theorem j21 : covers 15 [v5_0,v29_0] [v6_0] = true := by decide +kernel
theorem j22 : covers 15 [v5_0,v6_0] [v29_0] = true := by decide +kernel
def v35_0 : Nat := 10
def v35_1 : Nat := 4
theorem j23 : covers 15 [v2_0,v5_0] [v35_0,v35_1] = true := by decide +kernel
theorem j24 : covers 15 [v2_0,v5_0,v18_0] [v35_0,v35_1] = true := by decide +kernel
def v38_0 : Nat := 10
theorem j25 : covers 15 [v35_0,v35_1] [v38_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v38_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v2_0,v5_0] [v38_0] = true := by decide +kernel
def v42_0 : Nat := 4
theorem j28 : covers 15 [v35_0,v35_1] [v42_0] = true := by decide +kernel
theorem j29 : covers 15 [v2_0,v42_0] [v6_0] = true := by decide +kernel
theorem j30 : covers 15 [v2_0,v6_0] [v42_0] = true := by decide +kernel
def v46_0 : Nat := 4
theorem j31 : covers 15 [v35_0,v35_1] [v46_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0,v46_0] [v6_0] = true := by decide +kernel
theorem j33 : covers 15 [v5_0,v6_0] [v46_0] = true := by decide +kernel
theorem j34 : covers 15 [v25_0] [v5_0] = true := by decide +kernel
theorem j35 : covers 15 [v5_0] [v25_0] = true := by decide +kernel
theorem j36 : covers 15 [v25_0] [v5_0] = true := by decide +kernel
theorem j37 : covers 15 [v5_0] [v25_0] = true := by decide +kernel
theorem j38 : covers 15 [v29_0] [v6_0] = true := by decide +kernel
theorem j39 : covers 15 [v6_0] [v29_0] = true := by decide +kernel
theorem j40 : covers 15 [v29_0] [v6_0] = true := by decide +kernel
theorem j41 : covers 15 [v6_0] [v29_0] = true := by decide +kernel
theorem j42 : covers 15 [v29_0] [v6_0] = true := by decide +kernel
theorem j43 : covers 15 [v6_0] [v29_0] = true := by decide +kernel
theorem j44 : covers 15 [v29_0] [v6_0] = true := by decide +kernel
theorem j45 : covers 15 [v6_0] [v29_0] = true := by decide +kernel
def v62_0 : Nat := 10
def v62_1 : Nat := 4
theorem j46 : covers 15 [v62_0,v62_1] [v6_0,v5_0] = true := by decide +kernel
theorem j47 : covers 15 [v6_0,v5_0] [v62_0,v62_1] = true := by decide +kernel
def v65_0 : Nat := 10
theorem j48 : covers 15 [v62_0,v62_1] [v65_0] = true := by decide +kernel
theorem j49 : covers 15 [v65_0] [v5_0] = true := by decide +kernel
theorem j50 : covers 15 [v5_0] [v65_0] = true := by decide +kernel
def v69_0 : Nat := 4
theorem j51 : covers 15 [v62_0,v62_1] [v69_0] = true := by decide +kernel
theorem j52 : covers 15 [v69_0] [v6_0] = true := by decide +kernel
theorem j53 : covers 15 [v6_0] [v69_0] = true := by decide +kernel
def v73_0 : Nat := 4
theorem j54 : covers 15 [v62_0,v62_1] [v73_0] = true := by decide +kernel
theorem j55 : covers 15 [v73_0] [v6_0] = true := by decide +kernel
theorem j56 : covers 15 [v6_0] [v73_0] = true := by decide +kernel
end U58S565d4194759ea7e913ef99c4cb68c10c4ec921b67ce09593c8c759701d559ccc
namespace U59S064f039da3dc83b70307ae81467037aa086418fe4059f5d36b95002b3e3ff45b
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
def v21_0 : Nat := 2
def v21_1 : Nat := 4
theorem j13 : covers 7 [v3_0,v2_0,v4_0] [v21_0,v21_1] = true := by decide +kernel
theorem j14 : covers 7 [v3_0,v2_0,v4_0,v17_0] [v21_0,v21_1] = true := by decide +kernel
def v24_0 : Nat := 2
theorem j15 : covers 7 [v21_0,v21_1] [v24_0] = true := by decide +kernel
theorem j16 : covers 7 [v2_0,v24_0] [v3_0] = true := by decide +kernel
theorem j17 : covers 7 [v2_0,v3_0] [v24_0] = true := by decide +kernel
theorem j18 : covers 7 [v4_0,v24_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 7 [v4_0,v5_0] [v24_0] = true := by decide +kernel
def v30_0 : Nat := 6
theorem j20 : covers 7 [v21_0,v21_1] [v30_0] = true := by decide +kernel
theorem j21 : covers 7 [v2_0,v30_0] [v4_0] = true := by decide +kernel
theorem j22 : covers 7 [v2_0,v4_0] [v30_0] = true := by decide +kernel
theorem j23 : covers 7 [v3_0,v30_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 7 [v3_0,v5_0] [v30_0] = true := by decide +kernel
def v36_0 : Nat := 2
def v36_1 : Nat := 4
theorem j25 : covers 7 [v3_0,v2_0,v4_0] [v36_0,v36_1] = true := by decide +kernel
theorem j26 : covers 7 [v3_0,v2_0,v4_0,v17_0] [v36_0,v36_1] = true := by decide +kernel
def v39_0 : Nat := 2
theorem j27 : covers 7 [v36_0,v36_1] [v39_0] = true := by decide +kernel
theorem j28 : covers 7 [v2_0,v39_0] [v3_0] = true := by decide +kernel
theorem j29 : covers 7 [v2_0,v3_0] [v39_0] = true := by decide +kernel
def v43_0 : Nat := 6
theorem j30 : covers 7 [v36_0,v36_1] [v43_0] = true := by decide +kernel
theorem j31 : covers 7 [v2_0,v43_0] [v4_0] = true := by decide +kernel
theorem j32 : covers 7 [v2_0,v4_0] [v43_0] = true := by decide +kernel
def v47_0 : Nat := 6
theorem j33 : covers 7 [v36_0,v36_1] [v47_0] = true := by decide +kernel
theorem j34 : covers 7 [v3_0,v47_0] [v5_0] = true := by decide +kernel
theorem j35 : covers 7 [v3_0,v5_0] [v47_0] = true := by decide +kernel
def v51_0 : Nat := 2
theorem j36 : covers 7 [v36_0,v36_1] [v51_0] = true := by decide +kernel
theorem j37 : covers 7 [v4_0,v51_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 7 [v4_0,v5_0] [v51_0] = true := by decide +kernel
theorem j39 : covers 7 [v24_0] [v3_0] = true := by decide +kernel
theorem j40 : covers 7 [v3_0] [v24_0] = true := by decide +kernel
theorem j41 : covers 7 [v24_0] [v3_0] = true := by decide +kernel
theorem j42 : covers 7 [v3_0] [v24_0] = true := by decide +kernel
theorem j43 : covers 7 [v30_0] [v4_0] = true := by decide +kernel
theorem j44 : covers 7 [v4_0] [v30_0] = true := by decide +kernel
theorem j45 : covers 7 [v30_0] [v4_0] = true := by decide +kernel
theorem j46 : covers 7 [v4_0] [v30_0] = true := by decide +kernel
theorem j47 : covers 7 [v30_0] [v5_0] = false := by decide +kernel
theorem j48 : covers 7 [v5_0] [v30_0] = false := by decide +kernel
theorem j49 : covers 7 [v30_0] [v5_0] = false := by decide +kernel
theorem j50 : covers 7 [v5_0] [v30_0] = false := by decide +kernel
theorem j51 : covers 7 [v24_0] [v5_0] = false := by decide +kernel
theorem j52 : covers 7 [v5_0] [v24_0] = false := by decide +kernel
theorem j53 : covers 7 [v24_0] [v5_0] = false := by decide +kernel
theorem j54 : covers 7 [v5_0] [v24_0] = false := by decide +kernel
def v71_0 : Nat := 2
def v71_1 : Nat := 4
theorem j55 : covers 7 [v71_0,v71_1] [v5_0,v3_0,v4_0] = true := by decide +kernel
theorem j56 : covers 7 [v5_0,v3_0,v4_0] [v71_0,v71_1] = true := by decide +kernel
def v74_0 : Nat := 2
theorem j57 : covers 7 [v71_0,v71_1] [v74_0] = true := by decide +kernel
theorem j58 : covers 7 [v74_0] [v3_0] = true := by decide +kernel
theorem j59 : covers 7 [v3_0] [v74_0] = true := by decide +kernel
def v78_0 : Nat := 6
theorem j60 : covers 7 [v71_0,v71_1] [v78_0] = true := by decide +kernel
theorem j61 : covers 7 [v78_0] [v4_0] = true := by decide +kernel
theorem j62 : covers 7 [v4_0] [v78_0] = true := by decide +kernel
def v82_0 : Nat := 4
theorem j63 : covers 7 [v71_0,v71_1] [v82_0] = true := by decide +kernel
theorem j64 : covers 7 [v82_0] [v5_0] = true := by decide +kernel
theorem j65 : covers 7 [v5_0] [v82_0] = true := by decide +kernel
def v86_0 : Nat := 4
theorem j66 : covers 7 [v71_0,v71_1] [v86_0] = true := by decide +kernel
theorem j67 : covers 7 [v86_0] [v5_0] = true := by decide +kernel
theorem j68 : covers 7 [v5_0] [v86_0] = true := by decide +kernel
end U59S064f039da3dc83b70307ae81467037aa086418fe4059f5d36b95002b3e3ff45b
namespace U60S9c465d3ebad89a622ae87e70618590ec340d69727c8d0647d44ae81adeccbaf6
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
def v19_0 : Nat := 8
theorem j11 : covers 15 [v3_0,v2_0,v4_0] [v19_0] = true := by decide +kernel
theorem j12 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v19_0] = true := by decide +kernel
def v22_0 : Nat := 8
theorem j13 : covers 15 [v19_0] [v22_0] = true := by decide +kernel
theorem j14 : covers 15 [v2_0,v22_0] [v5_0] = true := by decide +kernel
theorem j15 : covers 15 [v2_0,v5_0] [v22_0] = true := by decide +kernel
theorem j16 : covers 15 [v2_0,v4_0,v22_0] [v5_0] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v4_0,v5_0] [v22_0] = true := by decide +kernel
theorem j18 : covers 15 [v3_0,v22_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 15 [v3_0,v5_0] [v22_0] = true := by decide +kernel
def v30_0 : Nat := 8
theorem j20 : covers 15 [v3_0,v2_0,v4_0] [v30_0] = true := by decide +kernel
theorem j21 : covers 15 [v3_0,v2_0,v4_0,v15_0] [v30_0] = true := by decide +kernel
def v33_0 : Nat := 8
theorem j22 : covers 15 [v30_0] [v33_0] = true := by decide +kernel
theorem j23 : covers 15 [v2_0,v33_0] [v5_0] = true := by decide +kernel
theorem j24 : covers 15 [v2_0,v5_0] [v33_0] = true := by decide +kernel
def v37_0 : Nat := 8
theorem j25 : covers 15 [v30_0] [v37_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v4_0,v37_0] [v5_0] = true := by decide +kernel
theorem j27 : covers 15 [v2_0,v4_0,v5_0] [v37_0] = true := by decide +kernel
def v41_0 : Nat := 8
theorem j28 : covers 15 [v30_0] [v41_0] = true := by decide +kernel
theorem j29 : covers 15 [v3_0,v41_0] [v5_0] = true := by decide +kernel
theorem j30 : covers 15 [v3_0,v5_0] [v41_0] = true := by decide +kernel
theorem j31 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j32 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j33 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j34 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j35 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j36 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j37 : covers 15 [v4_0,v22_0] [v5_0] = true := by decide +kernel
theorem j38 : covers 15 [v4_0,v5_0] [v22_0] = true := by decide +kernel
theorem j39 : covers 15 [v2_0,v22_0] [v5_0] = true := by decide +kernel
theorem j40 : covers 15 [v2_0,v5_0] [v22_0] = true := by decide +kernel
theorem j41 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j42 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
theorem j43 : covers 15 [v22_0] [v5_0] = true := by decide +kernel
theorem j44 : covers 15 [v5_0] [v22_0] = true := by decide +kernel
def v59_0 : Nat := 8
theorem j45 : covers 15 [v59_0] [v5_0] = true := by decide +kernel
theorem j46 : covers 15 [v5_0] [v59_0] = true := by decide +kernel
def v62_0 : Nat := 8
theorem j47 : covers 15 [v59_0] [v62_0] = true := by decide +kernel
theorem j48 : covers 15 [v62_0] [v5_0] = true := by decide +kernel
theorem j49 : covers 15 [v5_0] [v62_0] = true := by decide +kernel
def v66_0 : Nat := 8
theorem j50 : covers 15 [v59_0] [v66_0] = true := by decide +kernel
theorem j51 : covers 15 [v66_0] [v5_0] = true := by decide +kernel
theorem j52 : covers 15 [v5_0] [v66_0] = true := by decide +kernel
def v70_0 : Nat := 8
theorem j53 : covers 15 [v59_0] [v70_0] = true := by decide +kernel
theorem j54 : covers 15 [v70_0] [v5_0] = true := by decide +kernel
theorem j55 : covers 15 [v5_0] [v70_0] = true := by decide +kernel
end U60S9c465d3ebad89a622ae87e70618590ec340d69727c8d0647d44ae81adeccbaf6
namespace U61S95723adf0710adcf421a4f6ca35ea8e3dd5d45fbcff66817f504f3c5d4186112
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
def v27_0 : Nat := 2
def v27_1 : Nat := 8
theorem j16 : covers 15 [v2_0,v3_0,v4_0] [v27_0,v27_1] = true := by decide +kernel
theorem j17 : covers 15 [v2_0,v3_0,v4_0,v23_0] [v27_0,v27_1] = true := by decide +kernel
def v30_0 : Nat := 2
theorem j18 : covers 15 [v27_0,v27_1] [v30_0] = true := by decide +kernel
theorem j19 : covers 15 [v2_0,v30_0] [v3_0] = true := by decide +kernel
theorem j20 : covers 15 [v2_0,v3_0] [v30_0] = true := by decide +kernel
def v34_0 : Nat := 10
theorem j21 : covers 15 [v27_0,v27_1] [v34_0] = true := by decide +kernel
theorem j22 : covers 15 [v2_0,v3_0,v34_0] [v4_0] = true := by decide +kernel
theorem j23 : covers 15 [v2_0,v3_0,v4_0] [v34_0] = true := by decide +kernel
theorem j24 : covers 15 [v3_0,v4_0,v34_0] [v2_0] = true := by decide +kernel
theorem j25 : covers 15 [v3_0,v4_0,v2_0] [v34_0] = true := by decide +kernel
theorem j26 : covers 15 [v2_0,v3_0,v34_0] [v14_0] = true := by decide +kernel
theorem j27 : covers 15 [v2_0,v3_0,v14_0] [v34_0] = true := by decide +kernel
def v42_0 : Nat := 2
def v42_1 : Nat := 8
theorem j28 : covers 15 [v2_0,v3_0,v4_0] [v42_0,v42_1] = true := by decide +kernel
theorem j29 : covers 15 [v2_0,v3_0,v4_0,v23_0] [v42_0,v42_1] = true := by decide +kernel
def v45_0 : Nat := 2
theorem j30 : covers 15 [v42_0,v42_1] [v45_0] = true := by decide +kernel
theorem j31 : covers 15 [v2_0,v45_0] [v3_0] = true := by decide +kernel
theorem j32 : covers 15 [v2_0,v3_0] [v45_0] = true := by decide +kernel
def v49_0 : Nat := 10
theorem j33 : covers 15 [v42_0,v42_1] [v49_0] = true := by decide +kernel
theorem j34 : covers 15 [v2_0,v3_0,v49_0] [v4_0] = true := by decide +kernel
theorem j35 : covers 15 [v2_0,v3_0,v4_0] [v49_0] = true := by decide +kernel
def v53_0 : Nat := 10
theorem j36 : covers 15 [v42_0,v42_1] [v53_0] = true := by decide +kernel
theorem j37 : covers 15 [v3_0,v4_0,v53_0] [v2_0] = true := by decide +kernel
theorem j38 : covers 15 [v3_0,v4_0,v2_0] [v53_0] = true := by decide +kernel
def v57_0 : Nat := 10
theorem j39 : covers 15 [v42_0,v42_1] [v57_0] = true := by decide +kernel
theorem j40 : covers 15 [v2_0,v3_0,v57_0] [v14_0] = true := by decide +kernel
theorem j41 : covers 15 [v2_0,v3_0,v14_0] [v57_0] = true := by decide +kernel
theorem j42 : covers 15 [v30_0] [v3_0] = false := by decide +kernel
theorem j43 : covers 15 [v3_0] [v30_0] = false := by decide +kernel
theorem j44 : covers 15 [v30_0] [v3_0] = false := by decide +kernel
theorem j45 : covers 15 [v3_0] [v30_0] = false := by decide +kernel
theorem j46 : covers 15 [v34_0] [v4_0] = false := by decide +kernel
theorem j47 : covers 15 [v4_0] [v34_0] = false := by decide +kernel
theorem j48 : covers 15 [v3_0,v34_0] [v4_0] = true := by decide +kernel
theorem j49 : covers 15 [v3_0,v4_0] [v34_0] = false := by decide +kernel
theorem j50 : covers 15 [v2_0,v34_0] [v4_0] = true := by decide +kernel
theorem j51 : covers 15 [v2_0,v4_0] [v34_0] = true := by decide +kernel
theorem j52 : covers 15 [v34_0] [v2_0] = false := by decide +kernel
theorem j53 : covers 15 [v2_0] [v34_0] = false := by decide +kernel
theorem j54 : covers 15 [v4_0,v34_0] [v2_0] = true := by decide +kernel
theorem j55 : covers 15 [v4_0,v2_0] [v34_0] = true := by decide +kernel
theorem j56 : covers 15 [v3_0,v34_0] [v2_0] = true := by decide +kernel
theorem j57 : covers 15 [v3_0,v2_0] [v34_0] = false := by decide +kernel
theorem j58 : covers 15 [v34_0] [v14_0] = false := by decide +kernel
theorem j59 : covers 15 [v14_0] [v34_0] = false := by decide +kernel
theorem j60 : covers 15 [v3_0,v34_0] [v14_0] = true := by decide +kernel
theorem j61 : covers 15 [v3_0,v14_0] [v34_0] = false := by decide +kernel
theorem j62 : covers 15 [v2_0,v34_0] [v14_0] = true := by decide +kernel
theorem j63 : covers 15 [v2_0,v14_0] [v34_0] = true := by decide +kernel
def v83_0 : Nat := 10
def v83_1 : Nat := 12
theorem j64 : covers 15 [v83_0,v83_1] [v2_0,v14_0,v3_0,v4_0] = true := by decide +kernel
theorem j65 : covers 15 [v2_0,v14_0,v3_0,v4_0] [v83_0,v83_1] = true := by decide +kernel
def v86_0 : Nat := 12
theorem j66 : covers 15 [v83_0,v83_1] [v86_0] = true := by decide +kernel
theorem j67 : covers 15 [v86_0] [v3_0] = true := by decide +kernel
theorem j68 : covers 15 [v3_0] [v86_0] = true := by decide +kernel
def v90_0 : Nat := 4
theorem j69 : covers 15 [v83_0,v83_1] [v90_0] = true := by decide +kernel
theorem j70 : covers 15 [v90_0] [v4_0] = true := by decide +kernel
theorem j71 : covers 15 [v4_0] [v90_0] = true := by decide +kernel
def v94_0 : Nat := 14
theorem j72 : covers 15 [v83_0,v83_1] [v94_0] = true := by decide +kernel
theorem j73 : covers 15 [v94_0] [v2_0] = true := by decide +kernel
theorem j74 : covers 15 [v2_0] [v94_0] = true := by decide +kernel
def v98_0 : Nat := 4
theorem j75 : covers 15 [v83_0,v83_1] [v98_0] = true := by decide +kernel
theorem j76 : covers 15 [v98_0] [v14_0] = true := by decide +kernel
theorem j77 : covers 15 [v14_0] [v98_0] = true := by decide +kernel
end U61S95723adf0710adcf421a4f6ca35ea8e3dd5d45fbcff66817f504f3c5d4186112
namespace U62S29da83663a4c3a8ce5825a21d2715d46b347574eec63cf921c287907f6b65749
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
def v21_0 : Nat := 38
def v21_1 : Nat := 48
theorem j12 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2] [v21_0,v21_1] = true := by decide +kernel
theorem j13 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2,v17_0] [v21_0,v21_1] = true := by decide +kernel
def v24_0 : Nat := 41
def v24_1 : Nat := 48
theorem j14 : covers 63 [v21_0,v21_1] [v24_0,v24_1] = true := by decide +kernel
theorem j15 : covers 63 [v2_0,v2_1,v3_0,v3_1,v24_0,v24_1] [v5_0,v5_1] = true := by decide +kernel
theorem j16 : covers 63 [v2_0,v2_1,v3_0,v3_1,v5_0,v5_1] [v24_0,v24_1] = true := by decide +kernel
theorem j17 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2,v24_0,v24_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j18 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2,v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j19 : covers 63 [v5_0,v5_1,v24_0,v24_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j20 : covers 63 [v5_0,v5_1,v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
def v32_0 : Nat := 38
def v32_1 : Nat := 48
theorem j21 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2] [v32_0,v32_1] = true := by decide +kernel
theorem j22 : covers 63 [v2_0,v2_1,v5_0,v5_1,v3_0,v3_1,v4_0,v4_1,v4_2,v17_0] [v32_0,v32_1] = true := by decide +kernel
def v35_0 : Nat := 41
def v35_1 : Nat := 48
theorem j23 : covers 63 [v32_0,v32_1] [v35_0,v35_1] = true := by decide +kernel
theorem j24 : covers 63 [v2_0,v2_1,v3_0,v3_1,v35_0,v35_1] [v5_0,v5_1] = true := by decide +kernel
theorem j25 : covers 63 [v2_0,v2_1,v3_0,v3_1,v5_0,v5_1] [v35_0,v35_1] = true := by decide +kernel
def v39_0 : Nat := 41
def v39_1 : Nat := 48
theorem j26 : covers 63 [v32_0,v32_1] [v39_0,v39_1] = true := by decide +kernel
theorem j27 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2,v39_0,v39_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j28 : covers 63 [v2_0,v2_1,v3_0,v3_1,v4_0,v4_1,v4_2,v6_0,v6_1,v6_2] [v39_0,v39_1] = true := by decide +kernel
def v43_0 : Nat := 41
def v43_1 : Nat := 48
theorem j29 : covers 63 [v32_0,v32_1] [v43_0,v43_1] = true := by decide +kernel
theorem j30 : covers 63 [v5_0,v5_1,v43_0,v43_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j31 : covers 63 [v5_0,v5_1,v6_0,v6_1,v6_2] [v43_0,v43_1] = true := by decide +kernel
theorem j32 : covers 63 [v24_0,v24_1] [v5_0,v5_1] = false := by decide +kernel
theorem j33 : covers 63 [v5_0,v5_1] [v24_0,v24_1] = false := by decide +kernel
theorem j34 : covers 63 [v3_0,v3_1,v24_0,v24_1] [v5_0,v5_1] = true := by decide +kernel
theorem j35 : covers 63 [v3_0,v3_1,v5_0,v5_1] [v24_0,v24_1] = false := by decide +kernel
theorem j36 : covers 63 [v2_0,v2_1,v24_0,v24_1] [v5_0,v5_1] = true := by decide +kernel
theorem j37 : covers 63 [v2_0,v2_1,v5_0,v5_1] [v24_0,v24_1] = false := by decide +kernel
theorem j38 : covers 63 [v24_0,v24_1] [v6_0,v6_1,v6_2] = false := by decide +kernel
theorem j39 : covers 63 [v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j40 : covers 63 [v3_0,v3_1,v4_0,v4_1,v4_2,v24_0,v24_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j41 : covers 63 [v3_0,v3_1,v4_0,v4_1,v4_2,v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j42 : covers 63 [v2_0,v2_1,v4_0,v4_1,v4_2,v24_0,v24_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j43 : covers 63 [v2_0,v2_1,v4_0,v4_1,v4_2,v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j44 : covers 63 [v2_0,v2_1,v3_0,v3_1,v24_0,v24_1] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j45 : covers 63 [v2_0,v2_1,v3_0,v3_1,v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j46 : covers 63 [v24_0,v24_1] [v6_0,v6_1,v6_2] = false := by decide +kernel
theorem j47 : covers 63 [v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
theorem j48 : covers 63 [v24_0,v24_1] [v6_0,v6_1,v6_2] = false := by decide +kernel
theorem j49 : covers 63 [v6_0,v6_1,v6_2] [v24_0,v24_1] = true := by decide +kernel
def v65_0 : Nat := 42
def v65_1 : Nat := 12
def v65_2 : Nat := 48
theorem j50 : covers 63 [v65_0,v65_1,v65_2] [v5_0,v5_1,v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j51 : covers 63 [v5_0,v5_1,v6_0,v6_1,v6_2] [v65_0,v65_1,v65_2] = true := by decide +kernel
def v68_0 : Nat := 58
def v68_1 : Nat := 4
theorem j52 : covers 63 [v65_0,v65_1,v65_2] [v68_0,v68_1] = true := by decide +kernel
theorem j53 : covers 63 [v68_0,v68_1] [v5_0,v5_1] = true := by decide +kernel
theorem j54 : covers 63 [v5_0,v5_1] [v68_0,v68_1] = true := by decide +kernel
def v72_0 : Nat := 42
def v72_1 : Nat := 12
def v72_2 : Nat := 48
theorem j55 : covers 63 [v65_0,v65_1,v65_2] [v72_0,v72_1,v72_2] = true := by decide +kernel
theorem j56 : covers 63 [v72_0,v72_1,v72_2] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j57 : covers 63 [v6_0,v6_1,v6_2] [v72_0,v72_1,v72_2] = true := by decide +kernel
def v76_0 : Nat := 42
def v76_1 : Nat := 12
def v76_2 : Nat := 48
theorem j58 : covers 63 [v65_0,v65_1,v65_2] [v76_0,v76_1,v76_2] = true := by decide +kernel
theorem j59 : covers 63 [v76_0,v76_1,v76_2] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j60 : covers 63 [v6_0,v6_1,v6_2] [v76_0,v76_1,v76_2] = true := by decide +kernel
end U62S29da83663a4c3a8ce5825a21d2715d46b347574eec63cf921c287907f6b65749
