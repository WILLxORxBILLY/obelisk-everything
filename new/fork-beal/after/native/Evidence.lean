import PairwiseCert
import DropFourCert
import DropFiveCert
import FourWordsCert

namespace After.Evidence
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def entry {n : Nat} (face : Nat) (column : Fin n → Bool) :=
  (List.finRange n).foldr (fun i t =>
    if (i.val &&& face) == i.val then column i ^^ t else t) false

def row {n : Nat} (indices : List Nat) (i : Nat) (col : List (Fin n → Bool)) :=
  col.map (entry (indices.getD i 0))

def checked {m n : Nat} (faces : List Nat) (col : List (Fin n → Bool)) (i : Fin m) :=
  row faces i.val col = (List.finRange m).map (fun j => (i == j))
instance {m n : Nat} (faces : List Nat) (col : List (Fin n → Bool)) (i : Fin m) :
    Decidable (checked faces col i) := by unfold checked; infer_instance

open Cert_Pairwise in
theorem allPairs : ∀ i : Fin 6, checked [12,10,9,6,5,3]
    [tgt_0_0,tgt_1_0,tgt_2_0,tgt_3_0,tgt_4_0,tgt_5_0] i := by decide +kernel

open Cert_DropFour in
theorem cubic : ∀ i : Fin 4, checked [7,11,13,14]
    [tgt_5_0,tgt_6_0,tgt_7_0,tgt_8_0] i := by decide +kernel

open Cert_DropFive in
theorem quartic : ∀ i : Fin 5, checked [15,23,27,29,30]
    [tgt_8_0,tgt_9_0,tgt_10_0,tgt_11_0,tgt_12_0] i := by decide +kernel

/- Index i = 4*word + suffix. The two formula panels report the raw
    suffix and its correction, toggling only on the diagonal. -/
open Cert_FourWords in
theorem corrected : ∀ i : Fin 16,
    tgt_0_0 i = (i.val / 4 == i.val % 4) ∧
    tgt_1_0 i = (i.val.testBit 0 ^^ (i.val / 4 == i.val % 4)) ∧
    ((i.val % 4) ^^^ (tgt_0_0 i).toNat) ≠ i.val / 4 := by decide +kernel

#print axioms allPairs
#print axioms cubic
#print axioms quartic
#print axioms corrected
end After.Evidence
