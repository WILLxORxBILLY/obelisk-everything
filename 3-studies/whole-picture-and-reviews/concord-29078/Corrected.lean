import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Joint
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, true, true]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_2_list : List Nat := [0, 1, 1, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, false]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 1, 1, 0]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, true, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_4_list : List Nat := [0, 1, 1, 0]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, true, true]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_5_list : List Nat := [0, 1, 1, 0]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, true, true]
def fq_5 (i : Fin 4) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_6_list : List Nat := [0, 1, 1, 0]
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false, true]
def fq_6 (i : Fin 4) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_7_list : List Nat := [0, 1, 1, 0]
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, true]
def fq_7 (i : Fin 4) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def dreads_mat_8 : List (List Bool) := [[false], [false], [true], [true]]
def dreads_8 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_8.getD x.1 []).getD r.1 false
def dtgt_8_list : List Bool := [false, false, false, true]
def dtgt_8 (i : Fin 4) : Bool := dtgt_8_list.getD i.1 false
theorem j_8_derive_refuted : (∀ r : Fin 1, dreads_8 ⟨2, by decide⟩ r = dreads_8 ⟨3, by decide⟩ r) ∧ dtgt_8 ⟨2, by decide⟩ ≠ dtgt_8 ⟨3, by decide⟩ := by decide

def dreads_mat_9 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_9 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_list : List Bool := [false, false, false, true]
def dtgt_9 (i : Fin 4) : Bool := dtgt_9_list.getD i.1 false
def dform_9 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_9_derive_proved : ∀ x : Fin 4, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

def bw_10_0_list : List Bool := [false, false, true, true]
def bw_10_0 (i : Fin 4) : Bool := bw_10_0_list.getD i.1 false
def bw_10_1_list : List Bool := [false, true, false, true]
def bw_10_1 (i : Fin 4) : Bool := bw_10_1_list.getD i.1 false
def ftgt_10_list : List Bool := [false, false, false, true]
def ftgt_10 (i : Fin 4) : Bool := ftgt_10_list.getD i.1 false
inductive Bank_10 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_10 bw_10_0
  | w1 : Bank_10 bw_10_1
def cancelS_10 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_10_build0_refuted : ¬ InAffine Bank_10 ftgt_10 := by
  apply cancellation_refutes_free_build cancelS_10 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_11_0_list : List Bool := [false, false, true, true]
def w_11_0 (i : Fin 4) : Bool := w_11_0_list.getD i.1 false
def w_11_1_list : List Bool := [false, true, false, true]
def w_11_1 (i : Fin 4) : Bool := w_11_1_list.getD i.1 false
def w_11_2 (x : Fin 4) : Bool := (xor true (w_11_0 x)) && (xor true (w_11_1 x))
def tgt_11_0_list : List Bool := [false, false, false, true]
def tgt_11_0 (i : Fin 4) : Bool := tgt_11_0_list.getD i.1 false
def out_11_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_11_0 x)) (w_11_1 x)) (w_11_2 x))
theorem j_11_build_target_0 : out_11_0 = tgt_11_0 := checkBoolEq_sound rfl

def tgt_11_1_list : List Bool := [false, false, true, false]
def tgt_11_1 (i : Fin 4) : Bool := tgt_11_1_list.getD i.1 false
def out_11_1 (x : Fin 4) : Bool := (xor (xor true (w_11_1 x)) (w_11_2 x))
theorem j_11_build_target_1 : out_11_1 = tgt_11_1 := checkBoolEq_sound rfl

def tgt_11_2_list : List Bool := [false, true, false, false]
def tgt_11_2 (i : Fin 4) : Bool := tgt_11_2_list.getD i.1 false
def out_11_2 (x : Fin 4) : Bool := (xor (xor true (w_11_0 x)) (w_11_2 x))
theorem j_11_build_target_2 : out_11_2 = tgt_11_2 := checkBoolEq_sound rfl

def tgt_11_3_list : List Bool := [true, false, false, false]
def tgt_11_3 (i : Fin 4) : Bool := tgt_11_3_list.getD i.1 false
def out_11_3 (x : Fin 4) : Bool := (xor false (w_11_2 x))
theorem j_11_build_target_3 : out_11_3 = tgt_11_3 := checkBoolEq_sound rfl

def w_12_0_list : List Bool := [false, false, true, true]
def w_12_0 (i : Fin 4) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, true, false, true]
def w_12_1 (i : Fin 4) : Bool := w_12_1_list.getD i.1 false
def tgt_12_0_list : List Bool := [true, true, false, false]
def tgt_12_0 (i : Fin 4) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 4) : Bool := (xor true (w_12_0 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

def tgt_12_1_list : List Bool := [true, false, true, false]
def tgt_12_1 (i : Fin 4) : Bool := tgt_12_1_list.getD i.1 false
def out_12_1 (x : Fin 4) : Bool := (xor true (w_12_1 x))
theorem j_12_build_target_1 : out_12_1 = tgt_12_1 := checkBoolEq_sound rfl

def epanel_12_list : List Nat := [3, 1, 2, 0]
def epanel_12 (i : Fin 4) : Nat := epanel_12_list.getD i.1 0
def etgt_12_list : List Nat := [0, 0, 0, 1]
def etgt_12 (i : Fin 4) : Nat := etgt_12_list.getD i.1 0
theorem j_12_encode_covers : ObeliskUnified.Covers epanel_12 etgt_12 := (fibre_iff epanel_12 etgt_12).mp (checkFibre_sound rfl)

-- Width 1. All zero-product outputs are affine combinations of 1,x,y.
-- Check every possible output for constancy of the target on its fibres.
def og_gens_13 : List Nat := [15, 12, 10]
def og_aff_13 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_13.getD i 0) else acc) 0
def fits_13 (p : Nat) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    (p.testBit i != p.testBit j) || ((i == 3) == (j == 3))
theorem j_13_encode_w1_b0_refuted :
    ((List.range 8).any fun c => fits_13 (og_aff_13 c)) = false := by decide

def w_14_0_list : List Bool := [false, false, true, true]
def w_14_0 (i : Fin 4) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, true, false, true]
def w_14_1 (i : Fin 4) : Bool := w_14_1_list.getD i.1 false
def w_14_2 (x : Fin 4) : Bool := (xor true (w_14_0 x)) && (xor true (w_14_1 x))
def tgt_14_0_list : List Bool := [true, true, true, false]
def tgt_14_0 (i : Fin 4) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 4) : Bool := (xor (xor (xor false (w_14_0 x)) (w_14_1 x)) (w_14_2 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

def epanel_14_list : List Nat := [1, 1, 1, 0]
def epanel_14 (i : Fin 4) : Nat := epanel_14_list.getD i.1 0
def etgt_14_list : List Nat := [0, 0, 0, 1]
def etgt_14 (i : Fin 4) : Nat := etgt_14_list.getD i.1 0
theorem j_14_encode_covers : ObeliskUnified.Covers epanel_14 etgt_14 := (fibre_iff epanel_14 etgt_14).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_derive_refuted
#print axioms j_9_derive_proved
#print axioms j_10_build0_refuted
#print axioms j_11_build_target_0
#print axioms j_11_build_target_1
#print axioms j_11_build_target_2
#print axioms j_11_build_target_3
#print axioms j_12_build_target_0
#print axioms j_12_build_target_1
#print axioms j_12_encode_covers
#print axioms j_13_encode_w1_b0_refuted
#print axioms j_14_build_target_0
#print axioms j_14_encode_covers
end Cert_Joint
