import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Study
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 9) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 9) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 9) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 9) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 9) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 9) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 9) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 9) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 9) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 9) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 9) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 9) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 9) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 9) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_8 (i : Fin 9) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true, true, true, false, true, true, true, false]
def fq_8 (i : Fin 9) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_9_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_9 (i : Fin 9) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_9 (i : Fin 9) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_10 (i : Fin 27) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 27) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_11 (i : Fin 27) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 27) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_12 (i : Fin 9) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 9) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_13 (i : Fin 9) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 9) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_14 (i : Fin 9) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 9) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_15 (i : Fin 9) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 9) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_16_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 4, 5]
def r_16 (i : Fin 9) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_16 (i : Fin 9) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 9)) (y := (⟨7, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def dreads_mat_17 : List (List Bool) := [[false, false, false, false], [false, false, true, false], [false, false, false, true], [false, true, false, false], [true, false, true, false], [false, true, false, true], [true, false, false, false], [true, false, true, false], [false, true, false, true]]
def dreads_17 (x : Fin 9) (r : Fin 4) : Bool := (dreads_mat_17.getD x.1 []).getD r.1 false
def dtgt_17_list : List Bool := [false, false, false, true, true, true, false, false, false]
def dtgt_17 (i : Fin 9) : Bool := dtgt_17_list.getD i.1 false
theorem j_17_derive_refuted : (∀ r : Fin 4, dreads_17 ⟨4, by decide⟩ r = dreads_17 ⟨7, by decide⟩ r) ∧ dtgt_17 ⟨4, by decide⟩ ≠ dtgt_17 ⟨7, by decide⟩ := by decide

def r_18_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_18 (i : Fin 9) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_18 (i : Fin 9) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def dreads_mat_19 : List (List Bool) := [[false, false, false, false, false], [false, false, true, false, false], [false, false, false, true, false], [false, true, false, false, true], [true, false, true, false, true], [false, true, false, true, true], [true, false, false, false, false], [true, false, true, false, false], [false, true, false, true, false]]
def dreads_19 (x : Fin 9) (r : Fin 5) : Bool := (dreads_mat_19.getD x.1 []).getD r.1 false
def dtgt_19_list : List Bool := [false, false, false, false, false, false, true, true, true]
def dtgt_19 (i : Fin 9) : Bool := dtgt_19_list.getD i.1 false
def dform_19 : ObeliskDictionary.Formula 5 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5)))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 5))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false)))))))
theorem j_19_derive_proved : ∀ x : Fin 9, dform_19.eval (dreads_19 x) = dtgt_19 x := by decide

def bw_20_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_20_0 (i : Fin 9) : Bool := bw_20_0_list.getD i.1 false
def bw_20_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_20_1 (i : Fin 9) : Bool := bw_20_1_list.getD i.1 false
def bw_20_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_20_2 (i : Fin 9) : Bool := bw_20_2_list.getD i.1 false
def bw_20_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_20_3 (i : Fin 9) : Bool := bw_20_3_list.getD i.1 false
def ftgt_20_list : List Bool := [false, false, false, false, true, false, true, true, false]
def ftgt_20 (i : Fin 9) : Bool := ftgt_20_list.getD i.1 false
inductive Bank_20 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_20 bw_20_0
  | w1 : Bank_20 bw_20_1
  | w2 : Bank_20 bw_20_2
  | w3 : Bank_20 bw_20_3
def cancelS_20 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨4, by decide⟩ : Fin 9)]
theorem j_20_build0_refuted : ¬ InAffine Bank_20 ftgt_20 := by
  apply cancellation_refutes_free_build cancelS_20 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_21_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_21_0 (i : Fin 9) : Bool := bw_21_0_list.getD i.1 false
def bw_21_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_21_1 (i : Fin 9) : Bool := bw_21_1_list.getD i.1 false
def bw_21_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_21_2 (i : Fin 9) : Bool := bw_21_2_list.getD i.1 false
def bw_21_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_21_3 (i : Fin 9) : Bool := bw_21_3_list.getD i.1 false
def ftgt_21_list : List Bool := [false, false, true, false, false, true, true, false, false]
def ftgt_21 (i : Fin 9) : Bool := ftgt_21_list.getD i.1 false
inductive Bank_21 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_21 bw_21_0
  | w1 : Bank_21 bw_21_1
  | w2 : Bank_21 bw_21_2
  | w3 : Bank_21 bw_21_3
def cancelS_21 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨6, by decide⟩ : Fin 9), (⟨7, by decide⟩ : Fin 9)]
theorem j_21_build0_refuted : ¬ InAffine Bank_21 ftgt_21 := by
  apply cancellation_refutes_free_build cancelS_21 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_22_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_22_0 (i : Fin 9) : Bool := bw_22_0_list.getD i.1 false
def bw_22_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_22_1 (i : Fin 9) : Bool := bw_22_1_list.getD i.1 false
def bw_22_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_22_2 (i : Fin 9) : Bool := bw_22_2_list.getD i.1 false
def bw_22_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_22_3 (i : Fin 9) : Bool := bw_22_3_list.getD i.1 false
def ftgt_22_list : List Bool := [false, false, true, false, true, true, false, true, false]
def ftgt_22 (i : Fin 9) : Bool := ftgt_22_list.getD i.1 false
inductive Bank_22 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_22 bw_22_0
  | w1 : Bank_22 bw_22_1
  | w2 : Bank_22 bw_22_2
  | w3 : Bank_22 bw_22_3
def cancelS_22 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨4, by decide⟩ : Fin 9)]
theorem j_22_build0_refuted : ¬ InAffine Bank_22 ftgt_22 := by
  apply cancellation_refutes_free_build cancelS_22 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_23_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_23_0 (i : Fin 9) : Bool := bw_23_0_list.getD i.1 false
def bw_23_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_23_1 (i : Fin 9) : Bool := bw_23_1_list.getD i.1 false
def bw_23_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_23_2 (i : Fin 9) : Bool := bw_23_2_list.getD i.1 false
def bw_23_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_23_3 (i : Fin 9) : Bool := bw_23_3_list.getD i.1 false
def ftgt_23_list : List Bool := [false, true, false, true, false, false, false, true, false]
def ftgt_23 (i : Fin 9) : Bool := ftgt_23_list.getD i.1 false
inductive Bank_23 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_23 bw_23_0
  | w1 : Bank_23 bw_23_1
  | w2 : Bank_23 bw_23_2
  | w3 : Bank_23 bw_23_3
def cancelS_23 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨2, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨5, by decide⟩ : Fin 9)]
theorem j_23_build0_refuted : ¬ InAffine Bank_23 ftgt_23 := by
  apply cancellation_refutes_free_build cancelS_23 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_24_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_24_0 (i : Fin 9) : Bool := bw_24_0_list.getD i.1 false
def bw_24_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_24_1 (i : Fin 9) : Bool := bw_24_1_list.getD i.1 false
def bw_24_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_24_2 (i : Fin 9) : Bool := bw_24_2_list.getD i.1 false
def bw_24_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_24_3 (i : Fin 9) : Bool := bw_24_3_list.getD i.1 false
def ftgt_24_list : List Bool := [false, true, false, true, true, false, true, false, false]
def ftgt_24 (i : Fin 9) : Bool := ftgt_24_list.getD i.1 false
inductive Bank_24 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_24 bw_24_0
  | w1 : Bank_24 bw_24_1
  | w2 : Bank_24 bw_24_2
  | w3 : Bank_24 bw_24_3
def cancelS_24 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨4, by decide⟩ : Fin 9)]
theorem j_24_build0_refuted : ¬ InAffine Bank_24 ftgt_24 := by
  apply cancellation_refutes_free_build cancelS_24 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_25_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_25_0 (i : Fin 9) : Bool := bw_25_0_list.getD i.1 false
def bw_25_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_25_1 (i : Fin 9) : Bool := bw_25_1_list.getD i.1 false
def bw_25_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_25_2 (i : Fin 9) : Bool := bw_25_2_list.getD i.1 false
def bw_25_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_25_3 (i : Fin 9) : Bool := bw_25_3_list.getD i.1 false
def ftgt_25_list : List Bool := [false, true, true, true, false, true, true, true, false]
def ftgt_25 (i : Fin 9) : Bool := ftgt_25_list.getD i.1 false
inductive Bank_25 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_25 bw_25_0
  | w1 : Bank_25 bw_25_1
  | w2 : Bank_25 bw_25_2
  | w3 : Bank_25 bw_25_3
def cancelS_25 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨2, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨5, by decide⟩ : Fin 9)]
theorem j_25_build0_refuted : ¬ InAffine Bank_25 ftgt_25 := by
  apply cancellation_refutes_free_build cancelS_25 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_26_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def bw_26_0 (i : Fin 9) : Bool := bw_26_0_list.getD i.1 false
def bw_26_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def bw_26_1 (i : Fin 9) : Bool := bw_26_1_list.getD i.1 false
def bw_26_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def bw_26_2 (i : Fin 9) : Bool := bw_26_2_list.getD i.1 false
def bw_26_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def bw_26_3 (i : Fin 9) : Bool := bw_26_3_list.getD i.1 false
def ftgt_26_list : List Bool := [false, true, true, true, true, true, false, false, false]
def ftgt_26 (i : Fin 9) : Bool := ftgt_26_list.getD i.1 false
inductive Bank_26 : (Fin 9 → Bool) → Prop where
  | w0 : Bank_26 bw_26_0
  | w1 : Bank_26 bw_26_1
  | w2 : Bank_26 bw_26_2
  | w3 : Bank_26 bw_26_3
def cancelS_26 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨4, by decide⟩ : Fin 9)]
theorem j_26_build0_refuted : ¬ InAffine Bank_26 ftgt_26 := by
  apply cancellation_refutes_free_build cancelS_26 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def cq_27_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def cq_27_0 (i : Fin 9) : Bool := cq_27_0_list.getD i.1 false
def cq_27_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def cq_27_1 (i : Fin 9) : Bool := cq_27_1_list.getD i.1 false
def cq_27_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def cq_27_2 (i : Fin 9) : Bool := cq_27_2_list.getD i.1 false
def cq_27_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def cq_27_3 (i : Fin 9) : Bool := cq_27_3_list.getD i.1 false
def csub_27 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨4, by decide⟩ : Fin 9)]
theorem j_27_cancel_checked : (2 ≤ csub_27.length ∧ csub_27.length % 2 = 0) ∧ cancels csub_27 cq_27_0 = false ∧ cancels csub_27 cq_27_1 = false ∧ cancels csub_27 cq_27_2 = false ∧ cancels csub_27 cq_27_3 = false := by decide

def cq_28_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def cq_28_0 (i : Fin 9) : Bool := cq_28_0_list.getD i.1 false
def cq_28_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def cq_28_1 (i : Fin 9) : Bool := cq_28_1_list.getD i.1 false
def cq_28_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def cq_28_2 (i : Fin 9) : Bool := cq_28_2_list.getD i.1 false
def cq_28_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def cq_28_3 (i : Fin 9) : Bool := cq_28_3_list.getD i.1 false
def csub_28 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨2, by decide⟩ : Fin 9), (⟨3, by decide⟩ : Fin 9), (⟨5, by decide⟩ : Fin 9)]
theorem j_28_cancel_checked : (2 ≤ csub_28.length ∧ csub_28.length % 2 = 0) ∧ cancels csub_28 cq_28_0 = false ∧ cancels csub_28 cq_28_1 = false ∧ cancels csub_28 cq_28_2 = false ∧ cancels csub_28 cq_28_3 = false := by decide

def cq_29_0_list : List Bool := [false, false, false, true, true, true, false, false, false]
def cq_29_0 (i : Fin 9) : Bool := cq_29_0_list.getD i.1 false
def cq_29_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def cq_29_1 (i : Fin 9) : Bool := cq_29_1_list.getD i.1 false
def cq_29_2_list : List Bool := [false, true, false, false, true, false, false, true, false]
def cq_29_2 (i : Fin 9) : Bool := cq_29_2_list.getD i.1 false
def cq_29_3_list : List Bool := [false, false, true, false, false, true, false, false, true]
def cq_29_3 (i : Fin 9) : Bool := cq_29_3_list.getD i.1 false
def csub_29 : List (Fin 9) := [(⟨0, by decide⟩ : Fin 9), (⟨1, by decide⟩ : Fin 9), (⟨6, by decide⟩ : Fin 9), (⟨7, by decide⟩ : Fin 9)]
theorem j_29_cancel_checked : (2 ≤ csub_29.length ∧ csub_29.length % 2 = 0) ∧ cancels csub_29 cq_29_0 = false ∧ cancels csub_29 cq_29_1 = false ∧ cancels csub_29 cq_29_2 = false ∧ cancels csub_29 cq_29_3 = false := by decide

def fw_30_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_30 (i : Fin 24) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_30 (i : Fin 24) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.free 0 14) := by decide

def fw_31_list : List Nat := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0]
def fw_31 (i : Fin 24) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_31 (i : Fin 24) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.free 0 14) := by decide

def fw_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0]
def fw_32 (i : Fin 24) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_32 (i : Fin 24) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.free 12 14) := by decide

def fw_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_33 (i : Fin 24) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_33 (i : Fin 24) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_34_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_34 (i : Fin 24) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_34 (i : Fin 24) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_35 (i : Fin 24) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 24) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_36 (i : Fin 24) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 24) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_37 (i : Fin 24) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_37 (i : Fin 24) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_38 (i : Fin 24) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_38 (i : Fin 24) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 24, fw_38 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_38 1 fq_38).mp (by decide)⟩

def fw_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_39 (i : Fin 24) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, false, true, false, false, false, true, false, true, false, false, false]
def fq_39 (i : Fin 24) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 1 fq_39 = (ObeliskDictionary.ForceVal.forcedTrue 20) := by decide

def fw_40_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_40 (i : Fin 24) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def fq_40 (i : Fin 24) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedTrue 20) := by decide

def r_41_list : List Nat := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0]
def r_41 (i : Fin 24) : Nat := r_41_list.getD i.1 0
def q_41_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def q_41 (i : Fin 24) : Nat := q_41_list.getD i.1 0
theorem j_41_covers_refuted : ¬ ObeliskUnified.Covers r_41 q_41 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨14, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_41 q_41).mpr h)

def r_42_list : List Nat := [0, 0, 1, 0, 1, 0, 1, 1, 0, 0, 0, 0, 2, 1, 3, 0, 0, 1, 2, 1, 3, 0, 0, 1]
def r_42 (i : Fin 24) : Nat := r_42_list.getD i.1 0
def q_42_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def q_42 (i : Fin 24) : Nat := q_42_list.getD i.1 0
theorem j_42_covers_proved : ObeliskUnified.Covers r_42 q_42 := (fibre_iff r_42 q_42).mp (checkFibre_sound rfl)

def dreads_mat_43 : List (List Bool) := [[true, false, false], [true, false, false], [false, false, false], [true, false, false], [false, false, false], [true, false, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, false, false], [true, false, false], [false, true, true], [false, false, false], [true, true, true], [true, false, false], [true, false, false], [false, false, false], [false, true, true], [false, false, false], [true, true, true], [true, false, false], [true, false, false], [false, false, false]]
def dreads_43 (x : Fin 24) (r : Fin 3) : Bool := (dreads_mat_43.getD x.1 []).getD r.1 false
def dtgt_43_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false]
def dtgt_43 (i : Fin 24) : Bool := dtgt_43_list.getD i.1 false
def dform_43 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.bit false))))
theorem j_43_derive_proved : ∀ x : Fin 24, dform_43.eval (dreads_43 x) = dtgt_43 x := by decide

def r_44_list : List Nat := [13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13]
def r_44 (i : Fin 24) : Nat := r_44_list.getD i.1 0
def q_44_list : List Nat := [10, 19, 4, 19, 4, 10, 14, 23, 1, 19, 1, 10, 4, 23, 1, 19, 1, 4, 4, 14, 1, 10, 1, 4]
def q_44 (i : Fin 24) : Nat := q_44_list.getD i.1 0
theorem j_44_covers_refuted : ¬ ObeliskUnified.Covers r_44 q_44 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨1, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_44 q_44).mpr h)

def fw_45_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_45 (i : Fin 27) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_45 (i : Fin 27) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 1 fq_45 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_46_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_46 (i : Fin 27) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_46 (i : Fin 27) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 1 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_47_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_47 (i : Fin 27) : Nat := fw_47_list.getD i.1 0
def fq_47_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_47 (i : Fin 27) : Bool := fq_47_list.getD i.1 false
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 1 fq_47 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_48_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_48 (i : Fin 27) : Nat := fw_48_list.getD i.1 0
def fq_48_list : List Bool := [false, true, true, false, false, true, false, true, false, false, true, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true]
def fq_48 (i : Fin 27) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 1 fq_48 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_49_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_49 (i : Fin 27) : Nat := fw_49_list.getD i.1 0
def fq_49_list : List Bool := [false, true, true, false, true, true, false, true, true, false, true, true, false, true, false, false, true, false, false, true, true, false, false, true, false, false, true]
def fq_49 (i : Fin 27) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 1 fq_49 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_50_list : List Nat := [0, 4, 8, 12, 14, 11, 24, 19, 25, 9, 13, 17, 15, 10, 16, 6, 1, 7, 18, 22, 26, 3, 5, 2, 21, 23, 20]
def r_50 (i : Fin 27) : Nat := r_50_list.getD i.1 0
def q_50_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_50 (i : Fin 27) : Nat := q_50_list.getD i.1 0
theorem j_50_covers_proved : ObeliskUnified.Covers r_50 q_50 := (fibre_iff r_50 q_50).mp (checkFibre_sound rfl)

def r_51_list : List Nat := [0, 13, 26, 12, 14, 2, 24, 1, 25, 9, 16, 8, 15, 17, 11, 6, 10, 7, 18, 4, 23, 3, 5, 20, 21, 19, 22]
def r_51 (i : Fin 27) : Nat := r_51_list.getD i.1 0
def q_51_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_51 (i : Fin 27) : Nat := q_51_list.getD i.1 0
theorem j_51_covers_proved : ObeliskUnified.Covers r_51 q_51 := (fibre_iff r_51 q_51).mp (checkFibre_sound rfl)

def r_52_list : List Nat := [0, 14, 25, 15, 16, 17, 21, 22, 23, 9, 10, 7, 6, 13, 1, 24, 4, 19, 18, 5, 20, 12, 11, 8, 3, 2, 26]
def r_52 (i : Fin 27) : Nat := r_52_list.getD i.1 0
def q_52_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_52 (i : Fin 27) : Nat := q_52_list.getD i.1 0
theorem j_52_covers_proved : ObeliskUnified.Covers r_52 q_52 := (fibre_iff r_52 q_52).mp (checkFibre_sound rfl)

def r_53_list : List Nat := [0, 5, 7, 15, 13, 10, 21, 20, 26, 9, 14, 16, 6, 4, 1, 24, 22, 19, 18, 23, 25, 12, 11, 17, 3, 2, 8]
def r_53 (i : Fin 27) : Nat := r_53_list.getD i.1 0
def q_53_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_53 (i : Fin 27) : Nat := q_53_list.getD i.1 0
theorem j_53_covers_proved : ObeliskUnified.Covers r_53 q_53 := (fibre_iff r_53 q_53).mp (checkFibre_sound rfl)

def r_54_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def r_54 (i : Fin 27) : Nat := r_54_list.getD i.1 0
def q_54_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_54 (i : Fin 27) : Nat := q_54_list.getD i.1 0
theorem j_54_covers_proved : ObeliskUnified.Covers r_54 q_54 := (fibre_iff r_54 q_54).mp (checkFibre_sound rfl)

def r_55_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def r_55 (i : Fin 27) : Nat := r_55_list.getD i.1 0
def q_55_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_55 (i : Fin 27) : Nat := q_55_list.getD i.1 0
theorem j_55_covers_proved : ObeliskUnified.Covers r_55 q_55 := (fibre_iff r_55 q_55).mp (checkFibre_sound rfl)

def r_56_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 4, 5, 7, 8, 9, 10, 11, 12, 13, 8, 9, 14, 15, 16, 17, 15, 16, 18, 19, 20]
def r_56 (i : Fin 27) : Nat := r_56_list.getD i.1 0
def q_56_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_56 (i : Fin 27) : Nat := q_56_list.getD i.1 0
theorem j_56_covers_refuted : ¬ ObeliskUnified.Covers r_56 q_56 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 27)) (y := (⟨7, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_56 q_56).mpr h)

def r_57_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def r_57 (i : Fin 27) : Nat := r_57_list.getD i.1 0
def q_57_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_57 (i : Fin 27) : Nat := q_57_list.getD i.1 0
theorem j_57_covers_proved : ObeliskUnified.Covers r_57 q_57 := (fibre_iff r_57 q_57).mp (checkFibre_sound rfl)

def r_58_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 12, 13, 14, 15, 16, 17]
def r_58 (i : Fin 27) : Nat := r_58_list.getD i.1 0
def q_58_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_58 (i : Fin 27) : Nat := q_58_list.getD i.1 0
theorem j_58_covers_refuted : ¬ ObeliskUnified.Covers r_58 q_58 := fun h =>
  collision_refutes (x := (⟨12, by decide⟩ : Fin 27)) (y := (⟨21, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_58 q_58).mpr h)

def r_59_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13, 12, 14, 17, 16, 15]
def r_59 (i : Fin 27) : Nat := r_59_list.getD i.1 0
def q_59_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_59 (i : Fin 27) : Nat := q_59_list.getD i.1 0
theorem j_59_covers_refuted : ¬ ObeliskUnified.Covers r_59 q_59 := fun h =>
  collision_refutes (x := (⟨12, by decide⟩ : Fin 27)) (y := (⟨22, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_59 q_59).mpr h)

def r_60_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 4, 5, 7, 8, 9, 10, 11, 12, 13, 8, 9, 14, 15, 16, 17, 15, 16, 18, 19, 20]
def r_60 (i : Fin 27) : Nat := r_60_list.getD i.1 0
def q_60_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_60 (i : Fin 27) : Nat := q_60_list.getD i.1 0
theorem j_60_covers_refuted : ¬ ObeliskUnified.Covers r_60 q_60 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 27)) (y := (⟨7, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_60 q_60).mpr h)

def r_61_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def r_61 (i : Fin 27) : Nat := r_61_list.getD i.1 0
def q_61_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def q_61 (i : Fin 27) : Nat := q_61_list.getD i.1 0
theorem j_61_covers_proved : ObeliskUnified.Covers r_61 q_61 := (fibre_iff r_61 q_61).mp (checkFibre_sound rfl)

def fw_62_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_62 (i : Fin 96) : Nat := fw_62_list.getD i.1 0
def fq_62_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_62 (i : Fin 96) : Bool := fq_62_list.getD i.1 false
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 1 fq_62 = (ObeliskDictionary.ForceVal.free 51 80) := by decide

def fw_63_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_63 (i : Fin 96) : Nat := fw_63_list.getD i.1 0
def fq_63_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_63 (i : Fin 96) : Bool := fq_63_list.getD i.1 false
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 1 fq_63 = (ObeliskDictionary.ForceVal.forcedTrue 56) := by decide

def fw_64_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_64 (i : Fin 96) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_64 (i : Fin 96) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 1 fq_64 = (ObeliskDictionary.ForceVal.forcedFalse 56) := by decide

def fw_65_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_65 (i : Fin 96) : Nat := fw_65_list.getD i.1 0
def fq_65_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_65 (i : Fin 96) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 1 fq_65 = (ObeliskDictionary.ForceVal.forcedTrue 80) := by decide

def fw_66_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_66 (i : Fin 96) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false]
def fq_66 (i : Fin 96) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 1 fq_66 = (ObeliskDictionary.ForceVal.free 51 80) := by decide

def r_67_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_67 (i : Fin 96) : Nat := r_67_list.getD i.1 0
def q_67_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_67 (i : Fin 96) : Nat := q_67_list.getD i.1 0
theorem j_67_covers_refuted : ¬ ObeliskUnified.Covers r_67 q_67 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 96)) (y := (⟨56, by decide⟩ : Fin 96)) rfl (by decide) ((fibre_iff r_67 q_67).mpr h)

def fw_68_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_68 (i : Fin 8) : Nat := fw_68_list.getD i.1 0
def fq_68_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_68 (i : Fin 8) : Bool := fq_68_list.getD i.1 false
theorem j_68_force_checked : ObeliskDictionary.evalForce fw_68 1 fq_68 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def bw_69_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_69_0 (i : Fin 8) : Bool := bw_69_0_list.getD i.1 false
def bw_69_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_69_1 (i : Fin 8) : Bool := bw_69_1_list.getD i.1 false
def bw_69_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_69_2 (i : Fin 8) : Bool := bw_69_2_list.getD i.1 false
def ftgt_69_list : List Bool := [false, false, true, false, true, true, true, false]
def ftgt_69 (i : Fin 8) : Bool := ftgt_69_list.getD i.1 false
inductive Bank_69 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_69 bw_69_0
  | w1 : Bank_69 bw_69_1
  | w2 : Bank_69 bw_69_2
def cancelS_69 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_69_build0_refuted : ¬ InAffine Bank_69 ftgt_69 := by
  apply cancellation_refutes_free_build cancelS_69 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_70_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_70_0 (i : Fin 8) : Bool := w_70_0_list.getD i.1 false
def w_70_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_70_1 (i : Fin 8) : Bool := w_70_1_list.getD i.1 false
def w_70_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_70_2 (i : Fin 8) : Bool := w_70_2_list.getD i.1 false
def w_70_3 (x : Fin 8) : Bool := (xor true (w_70_1 x)) && (xor (xor false (w_70_0 x)) (w_70_2 x))
def tgt_70_0_list : List Bool := [false, false, true, false, true, true, true, false]
def tgt_70_0 (i : Fin 8) : Bool := tgt_70_0_list.getD i.1 false
def out_70_0 (x : Fin 8) : Bool := (xor (xor (xor false (w_70_1 x)) (w_70_2 x)) (w_70_3 x))
theorem j_70_build_target_0 : out_70_0 = tgt_70_0 := checkBoolEq_sound rfl

def cq_71_0_list : List Bool := [false, false, false, false, true, true, true, true]
def cq_71_0 (i : Fin 8) : Bool := cq_71_0_list.getD i.1 false
def cq_71_1_list : List Bool := [false, false, true, true, false, false, true, true]
def cq_71_1 (i : Fin 8) : Bool := cq_71_1_list.getD i.1 false
def cq_71_2_list : List Bool := [false, true, false, true, false, true, false, true]
def cq_71_2 (i : Fin 8) : Bool := cq_71_2_list.getD i.1 false
def csub_71 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_71_cancel_checked : (2 ≤ csub_71.length ∧ csub_71.length % 2 = 0) ∧ cancels csub_71 cq_71_0 = false ∧ cancels csub_71 cq_71_1 = false ∧ cancels csub_71 cq_71_2 = false := by decide

def w_72_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_72_0 (i : Fin 8) : Bool := w_72_0_list.getD i.1 false
def w_72_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_72_1 (i : Fin 8) : Bool := w_72_1_list.getD i.1 false
def w_72_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_72_2 (i : Fin 8) : Bool := w_72_2_list.getD i.1 false
def w_72_3 (x : Fin 8) : Bool := (xor true (w_72_1 x)) && (xor (xor false (w_72_0 x)) (w_72_2 x))
def tgt_72_0_list : List Bool := [false, false, true, false, true, true, true, false]
def tgt_72_0 (i : Fin 8) : Bool := tgt_72_0_list.getD i.1 false
def out_72_0 (x : Fin 8) : Bool := (xor (xor (xor false (w_72_1 x)) (w_72_2 x)) (w_72_3 x))
theorem j_72_build_target_0 : out_72_0 = tgt_72_0 := checkBoolEq_sound rfl

def epanel_72_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 0]
def epanel_72 (i : Fin 8) : Nat := epanel_72_list.getD i.1 0
def etgt_72_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 0]
def etgt_72 (i : Fin 8) : Nat := etgt_72_list.getD i.1 0
theorem j_72_encode_covers : ObeliskUnified.Covers epanel_72 etgt_72 := (fibre_iff epanel_72 etgt_72).mp (checkFibre_sound rfl)

def dtm_73_acc : List Bool := [false, true, true, false]
def dtm_73 : ObeliskStandardComplexity.DTM where
  numStates := 3
  workSyms := 0
  numTapes := 0
  isAccept q := dtm_73_acc.getD q.1 false
  trans q inS _ wRead :=
    if q.1 == 0 && inS == ObeliskStandardComplexity.InSym.startMarker then
      some (⟨1, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 1 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨1, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 1 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨2, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 2 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 2 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨2, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 3 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 3 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else none
theorem j_73_decide_checked : (dtm_73.isHalted [] [] (dtm_73.runSteps [] [] 2) = true ∧ dtm_73.acceptsAt [] [] 2 = true) ∧ (dtm_73.isHalted [false, false] [] (dtm_73.runSteps [false, false] [] 6) = true ∧ dtm_73.acceptsAt [false, false] [] 6 = true) ∧ (dtm_73.isHalted [false, true] [] (dtm_73.runSteps [false, true] [] 6) = true ∧ dtm_73.acceptsAt [false, true] [] 6 = true) ∧ (dtm_73.isHalted [true, false] [] (dtm_73.runSteps [true, false] [] 6) = true ∧ dtm_73.acceptsAt [true, false] [] 6 = false) ∧ (dtm_73.isHalted [true, true] [] (dtm_73.runSteps [true, true] [] 6) = true ∧ dtm_73.acceptsAt [true, true] [] 6 = true) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_covers_refuted
#print axioms j_17_derive_refuted
#print axioms j_18_covers_proved
#print axioms j_19_derive_proved
#print axioms j_20_build0_refuted
#print axioms j_21_build0_refuted
#print axioms j_22_build0_refuted
#print axioms j_23_build0_refuted
#print axioms j_24_build0_refuted
#print axioms j_25_build0_refuted
#print axioms j_26_build0_refuted
#print axioms j_27_cancel_checked
#print axioms j_28_cancel_checked
#print axioms j_29_cancel_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_covers_refuted
#print axioms j_42_covers_proved
#print axioms j_43_derive_proved
#print axioms j_44_covers_refuted
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_force_checked
#print axioms j_49_force_checked
#print axioms j_50_covers_proved
#print axioms j_51_covers_proved
#print axioms j_52_covers_proved
#print axioms j_53_covers_proved
#print axioms j_54_covers_proved
#print axioms j_55_covers_proved
#print axioms j_56_covers_refuted
#print axioms j_57_covers_proved
#print axioms j_58_covers_refuted
#print axioms j_59_covers_refuted
#print axioms j_60_covers_refuted
#print axioms j_61_covers_proved
#print axioms j_62_force_checked
#print axioms j_63_force_checked
#print axioms j_64_force_checked
#print axioms j_65_force_checked
#print axioms j_66_force_checked
#print axioms j_67_covers_refuted
#print axioms j_68_force_checked
#print axioms j_69_build0_refuted
#print axioms j_70_build_target_0
#print axioms j_71_cancel_checked
#print axioms j_72_build_target_0
#print axioms j_72_encode_covers
#print axioms j_73_decide_checked
end Cert_Study
