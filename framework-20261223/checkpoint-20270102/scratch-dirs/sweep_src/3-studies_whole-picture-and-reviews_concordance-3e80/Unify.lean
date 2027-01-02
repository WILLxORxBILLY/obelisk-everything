import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Concordance
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, true, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := [0, 1, 1, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, true, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_2_list : List Nat := [0, 1, 1, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, true]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := [0, 0, 1, 1]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 1, 0]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 0, 1]
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 1, 0]
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def dreads_mat_6 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_6 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, true, true, false]
def dtgt_6 (i : Fin 4) : Bool := dtgt_6_list.getD i.1 false
def dform_6 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_6_derive_proved : ∀ x : Fin 4, dform_6.eval (dreads_6 x) = dtgt_6 x := by decide

def dreads_mat_7 : List (List Bool) := [[false, false], [false, true], [true, true], [true, false]]
def dreads_7 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, true, false, true]
def dtgt_7 (i : Fin 4) : Bool := dtgt_7_list.getD i.1 false
def dform_7 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_7_derive_proved : ∀ x : Fin 4, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def r_8_list : List Nat := [0, 1, 2, 3]
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 1, 1]
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := [0, 1, 1, 0]
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 1]
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 1, 1]
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 1, 1, 0]
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := [0, 0, 1, 1]
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, true]
def fq_11 (i : Fin 4) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 1, 1]
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, true]
def fq_12 (i : Fin 4) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def r_13_list : List Nat := [0, 0, 0, 1]
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 1, 1]
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def dreads_mat_14 : List (List Bool) := [[false, false], [false, false], [true, false], [true, true]]
def dreads_14 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_14.getD x.1 []).getD r.1 false
def dtgt_14_list : List Bool := [false, false, false, true]
def dtgt_14 (i : Fin 4) : Bool := dtgt_14_list.getD i.1 false
def dform_14 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_14_derive_proved : ∀ x : Fin 4, dform_14.eval (dreads_14 x) = dtgt_14 x := by decide

def bw_15_0_list : List Bool := [false, false, true, true]
def bw_15_0 (i : Fin 4) : Bool := bw_15_0_list.getD i.1 false
def bw_15_1_list : List Bool := [false, true, false, true]
def bw_15_1 (i : Fin 4) : Bool := bw_15_1_list.getD i.1 false
def ftgt_15_list : List Bool := [false, false, false, true]
def ftgt_15 (i : Fin 4) : Bool := ftgt_15_list.getD i.1 false
inductive Bank_15 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_15 bw_15_0
  | w1 : Bank_15 bw_15_1
def cancelS_15 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_15_build0_refuted : ¬ InAffine Bank_15 ftgt_15 := by
  apply cancellation_refutes_free_build cancelS_15 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_16_0_list : List Bool := [false, false, true, true]
def w_16_0 (i : Fin 4) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [false, true, false, true]
def w_16_1 (i : Fin 4) : Bool := w_16_1_list.getD i.1 false
def w_16_2 (x : Fin 4) : Bool := (xor true (w_16_0 x)) && (xor true (w_16_1 x))
def tgt_16_0_list : List Bool := [false, false, false, true]
def tgt_16_0 (i : Fin 4) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_16_0 x)) (w_16_1 x)) (w_16_2 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def tgt_16_1_list : List Bool := [false, true, true, true]
def tgt_16_1 (i : Fin 4) : Bool := tgt_16_1_list.getD i.1 false
def out_16_1 (x : Fin 4) : Bool := (xor true (w_16_2 x))
theorem j_16_build_target_1 : out_16_1 = tgt_16_1 := checkBoolEq_sound rfl

def w_17_0_list : List Bool := [false, false, true, true]
def w_17_0 (i : Fin 4) : Bool := w_17_0_list.getD i.1 false
def w_17_1_list : List Bool := [false, true, false, true]
def w_17_1 (i : Fin 4) : Bool := w_17_1_list.getD i.1 false
def tgt_17_0_list : List Bool := [true, true, false, false]
def tgt_17_0 (i : Fin 4) : Bool := tgt_17_0_list.getD i.1 false
def out_17_0 (x : Fin 4) : Bool := (xor true (w_17_0 x))
theorem j_17_build_target_0 : out_17_0 = tgt_17_0 := checkBoolEq_sound rfl

def tgt_17_1_list : List Bool := [true, false, true, false]
def tgt_17_1 (i : Fin 4) : Bool := tgt_17_1_list.getD i.1 false
def out_17_1 (x : Fin 4) : Bool := (xor true (w_17_1 x))
theorem j_17_build_target_1 : out_17_1 = tgt_17_1 := checkBoolEq_sound rfl

def epanel_17_list : List Nat := [3, 1, 2, 0]
def epanel_17 (i : Fin 4) : Nat := epanel_17_list.getD i.1 0
def etgt_17_list : List Nat := [0, 0, 0, 1]
def etgt_17 (i : Fin 4) : Nat := etgt_17_list.getD i.1 0
theorem j_17_encode_covers : ObeliskUnified.Covers epanel_17 etgt_17 := (fibre_iff epanel_17 etgt_17).mp (checkFibre_sound rfl)

def w_18_0_list : List Bool := [false, false, true, true]
def w_18_0 (i : Fin 4) : Bool := w_18_0_list.getD i.1 false
def w_18_1_list : List Bool := [false, true, false, true]
def w_18_1 (i : Fin 4) : Bool := w_18_1_list.getD i.1 false
def w_18_2 (x : Fin 4) : Bool := (xor true (w_18_0 x)) && (xor true (w_18_1 x))
def tgt_18_0_list : List Bool := [true, true, true, false]
def tgt_18_0 (i : Fin 4) : Bool := tgt_18_0_list.getD i.1 false
def out_18_0 (x : Fin 4) : Bool := (xor (xor (xor false (w_18_0 x)) (w_18_1 x)) (w_18_2 x))
theorem j_18_build_target_0 : out_18_0 = tgt_18_0 := checkBoolEq_sound rfl

def epanel_18_list : List Nat := [1, 1, 1, 0]
def epanel_18 (i : Fin 4) : Nat := epanel_18_list.getD i.1 0
def etgt_18_list : List Nat := [0, 0, 0, 1]
def etgt_18 (i : Fin 4) : Nat := etgt_18_list.getD i.1 0
theorem j_18_encode_covers : ObeliskUnified.Covers epanel_18 etgt_18 := (fibre_iff epanel_18 etgt_18).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_derive_proved
#print axioms j_7_derive_proved
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
#print axioms j_14_derive_proved
#print axioms j_15_build0_refuted
#print axioms j_16_build_target_0
#print axioms j_16_build_target_1
#print axioms j_17_build_target_0
#print axioms j_17_build_target_1
#print axioms j_17_encode_covers
#print axioms j_18_build_target_0
#print axioms j_18_encode_covers
end Cert_Concordance
