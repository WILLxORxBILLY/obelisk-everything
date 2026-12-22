import Obelisk
open Obelisk
namespace Joint83Planes
#print axioms Obelisk.recovery_iff_constant_on_fibres
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
def parity (x : Nat) : Bool :=
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  (x ^^^ (x >>> 1)) % 2 == 1
def mix (v : List Nat) (i : Nat) :=
  ((List.range v.length).map (fun j => if i.testBit j then v[j]! else 0)).foldr Nat.xor 0
def X : List Nat := [43690,52428,61680,65280]
def valid (p a b c d e f j : Nat) (t : List Nat) : Bool :=
  let Y := X ++ [0,0]
  let h := mix Y a &&& mix Y b
  let k := mix (Y ++ [h]) c &&& mix (Y ++ [h]) d
  let v := (65535::(X ++ [h,k]))
  let out := mix (Y ++ [h,k]) e &&& mix (Y ++ [h,k]) f
  let A := mix X t[0]!
  let B := mix X t[1]!
  let C := mix X t[2]!
  let D := mix X t[3]!
  let I := 65535 ^^^ (A ||| B)
  let J := A ^^^ (C ||| D)
  let S := A &&& (65535 ^^^ B) &&& D
  let T := A &&& B &&& C
  let z := 1 <<< ((List.range 16).find? (fun j => I.testBit j && C.testBit j && !D.testBit j)).getD 0
  let y := 1 <<< ((List.range 16).find? (fun j => I.testBit j && D.testBit j && !C.testBit j)).getD 0
  let opp := if p.testBit 0 then 65535 ^^^ p else p
  let goal := (A &&& (C ||| D)) ||| ((65535 ^^^ A) &&& B &&& (65535 ^^^ (C ||| D)))
  j < 128 && (out ^^^ mix v j) == p &&
  (List.range 15).all (fun i => mix [A,B,C,D] (i+1) != 0) &&
   opp == goal && (S &&& opp) == S && (T &&& opp) == T &&
   v.all (fun w => !(parity (I &&& w)) && !(parity (J &&& w)) &&
     !(parity (J &&& p &&& w)) && !(parity (I &&& p &&& w)) &&
     !(parity ((1 ^^^ z ^^^ S) &&& w)) && !(parity ((1 ^^^ y ^^^ T) &&& w)))
def wedge (a b c d : Bool) := BinarySign.crossing a d ^^ BinarySign.crossing b c
theorem planeSum (a b c x y z : Bool) :
    ((a && x) ^^ ((a ^^ b) && (x ^^ y)) ^^ ((a ^^ c) && (x ^^ z)) ^^
      ((a ^^ b ^^ c) && (x ^^ y ^^ z))) = wedge b c y z := by
  simp only [wedge, BinarySign.crossing_eq_and]
  revert a b c x y z
  decide
#print axioms planeSum
theorem invariant (a b c d : Bool) :
    ((a ^^ c ^^ d ^^ (c && d)) = (a ^^ d ^^ c ^^ (d && c))) ∧
    ((a && b) = (a && !(b ^^ a))) := by
  revert a b c d
  decide
#print axioms invariant
theorem chart103_50744 : valid 50744 1 2 4 8 71 141 98 [14, 2, 1, 4] := by decide +kernel
#print axioms chart103_50744
theorem chart103_14791 : valid 14791 1 2 4 8 71 141 99 [14, 2, 1, 4] := by decide +kernel
#print axioms chart103_14791
theorem chart183_20144 : valid 20144 1 2 68 8 7 205 98 [12, 2, 1, 6] := by decide +kernel
#print axioms chart183_20144
theorem chart183_45391 : valid 45391 1 2 68 8 7 205 99 [12, 2, 1, 6] := by decide +kernel
#print axioms chart183_45391
theorem chart198_46111 : valid 46111 1 2 68 8 75 205 99 [12, 2, 1, 10] := by decide +kernel
#print axioms chart198_46111
theorem chart198_19424 : valid 19424 1 2 68 8 75 205 98 [12, 2, 1, 10] := by decide +kernel
#print axioms chart198_19424
theorem chart103_40034 : valid 40034 1 2 4 8 71 141 104 [11, 3, 1, 4] := by decide +kernel
#print axioms chart103_40034
theorem chart103_25501 : valid 25501 1 2 4 8 71 141 105 [11, 3, 1, 4] := by decide +kernel
#print axioms chart103_25501
theorem chart183_40034 : valid 40034 1 2 68 8 7 205 72 [11, 3, 1, 5] := by decide +kernel
#print axioms chart183_40034
theorem chart183_25501 : valid 25501 1 2 68 8 7 205 73 [11, 3, 1, 5] := by decide +kernel
#print axioms chart183_25501
theorem chart103_27794 : valid 27794 1 2 4 8 71 141 96 [15, 3, 1, 4] := by decide +kernel
#print axioms chart103_27794
theorem chart103_37741 : valid 37741 1 2 4 8 71 141 97 [15, 3, 1, 4] := by decide +kernel
#print axioms chart103_37741
theorem chart103_14024 : valid 14024 1 2 4 8 71 141 106 [10, 2, 1, 4] := by decide +kernel
#print axioms chart103_14024
theorem chart103_51511 : valid 51511 1 2 4 8 71 141 107 [10, 2, 1, 4] := by decide +kernel
#print axioms chart103_51511
theorem chart183_14024 : valid 14024 1 2 68 8 7 205 74 [10, 2, 1, 4] := by decide +kernel
#print axioms chart183_14024
theorem chart183_51511 : valid 51511 1 2 68 8 7 205 75 [10, 2, 1, 4] := by decide +kernel
#print axioms chart183_51511
theorem chart183_58394 : valid 58394 1 2 68 8 7 205 96 [13, 3, 1, 6] := by decide +kernel
#print axioms chart183_58394
theorem chart183_7141 : valid 7141 1 2 68 8 7 205 97 [13, 3, 1, 6] := by decide +kernel
#print axioms chart183_7141
theorem chart198_7861 : valid 7861 1 2 68 8 75 205 97 [13, 3, 1, 11] := by decide +kernel
#print axioms chart198_7861
theorem chart198_57674 : valid 57674 1 2 68 8 75 205 96 [13, 3, 1, 11] := by decide +kernel
#print axioms chart198_57674
theorem chart198_7754 : valid 7754 1 2 68 8 75 205 112 [5, 3, 1, 11] := by decide +kernel
#print axioms chart198_7754
theorem chart198_57781 : valid 57781 1 2 68 8 75 205 113 [5, 3, 1, 11] := by decide +kernel
#print axioms chart198_57781
theorem chart198_46304 : valid 46304 1 2 68 8 75 205 114 [4, 2, 1, 10] := by decide +kernel
#print axioms chart198_46304
theorem chart198_19231 : valid 19231 1 2 68 8 75 205 115 [4, 2, 1, 10] := by decide +kernel
#print axioms chart198_19231
end Joint83Planes
