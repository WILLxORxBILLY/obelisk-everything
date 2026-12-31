import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Buckets
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 8) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 12) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def r_8_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2]
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2]
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def w_12_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_12_0 (i : Fin 16) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_12_1 (i : Fin 16) : Bool := w_12_1_list.getD i.1 false
def w_12_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_12_2 (i : Fin 16) : Bool := w_12_2_list.getD i.1 false
def w_12_3 (x : Fin 16) : Bool := (xor true (w_12_0 x)) && (xor true (w_12_1 x))
def tgt_12_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def tgt_12_0 (i : Fin 16) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 16) : Bool := (xor (xor true (w_12_1 x)) (w_12_3 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

def bw_13_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def bw_13_0 (i : Fin 16) : Bool := bw_13_0_list.getD i.1 false
def bw_13_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def bw_13_1 (i : Fin 16) : Bool := bw_13_1_list.getD i.1 false
def bw_13_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_13_2 (i : Fin 16) : Bool := bw_13_2_list.getD i.1 false
def ftgt_13_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def ftgt_13 (i : Fin 16) : Bool := ftgt_13_list.getD i.1 false
inductive Bank_13 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_13 bw_13_0
  | w1 : Bank_13 bw_13_1
  | w2 : Bank_13 bw_13_2
def cancelS_13 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨4, by decide⟩ : Fin 16), (⟨8, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16)]
theorem j_13_build0_refuted : ¬ InAffine Bank_13 ftgt_13 := by
  apply cancellation_refutes_free_build cancelS_13 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1, 1]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, true]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def fw_16_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_17_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 0 15) := by decide

def fw_18_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_20_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1, 0]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def fw_22_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, true]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_23_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 0, 0]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_24_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, true]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, true]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_25 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_25 1 fq_25).mp (by decide)⟩

def r_26_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 4]
def r_26 (i : Fin 16) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_26 (i : Fin 16) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 4]
def r_27 (i : Fin 16) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0]
def q_27 (i : Fin 16) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_28 (i : Fin 16) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_28 (i : Fin 16) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_proved : ObeliskUnified.Covers r_28 q_28 := (fibre_iff r_28 q_28).mp (checkFibre_sound rfl)

def r_29_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_29 (i : Fin 16) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_29 (i : Fin 16) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_proved : ObeliskUnified.Covers r_29 q_29 := (fibre_iff r_29 q_29).mp (checkFibre_sound rfl)

def r_30_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 2]
def r_30 (i : Fin 16) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1, 0]
def q_30 (i : Fin 16) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_proved : ObeliskUnified.Covers r_30 q_30 := (fibre_iff r_30 q_30).mp (checkFibre_sound rfl)

def r_31_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 2, 1, 0, 0, 2, 0, 2, 2, 3]
def r_31 (i : Fin 16) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def q_31 (i : Fin 16) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_proved : ObeliskUnified.Covers r_31 q_31 := (fibre_iff r_31 q_31).mp (checkFibre_sound rfl)

def fw_32_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_32 (i : Fin 16) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 16) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_33 (i : Fin 16) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_33 (i : Fin 16) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_34 (i : Fin 16) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_34 (i : Fin 16) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_35 (i : Fin 16) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 16) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_36_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 4]
def r_36 (i : Fin 16) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 1, 1]
def q_36 (i : Fin 16) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_proved : ObeliskUnified.Covers r_36 q_36 := (fibre_iff r_36 q_36).mp (checkFibre_sound rfl)

def r_37_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 4]
def r_37 (i : Fin 16) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1]
def q_37 (i : Fin 16) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_proved : ObeliskUnified.Covers r_37 q_37 := (fibre_iff r_37 q_37).mp (checkFibre_sound rfl)

def r_38_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3, 1, 2, 2, 3, 2, 3, 3, 4]
def r_38 (i : Fin 16) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_38 (i : Fin 16) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_refuted : ¬ ObeliskUnified.Covers r_38 q_38 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_38 q_38).mpr h)

def w_39_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def w_39_0 (i : Fin 16) : Bool := w_39_0_list.getD i.1 false
def w_39_1_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, false]
def w_39_1 (i : Fin 16) : Bool := w_39_1_list.getD i.1 false
def w_39_2 (x : Fin 16) : Bool := (xor (xor false (w_39_0 x)) (w_39_1 x)) && (xor false (w_39_0 x))
def tgt_39_0_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, false]
def tgt_39_0 (i : Fin 16) : Bool := tgt_39_0_list.getD i.1 false
def out_39_0 (x : Fin 16) : Bool := (xor (xor false (w_39_0 x)) (w_39_2 x))
theorem j_39_build_target_0 : out_39_0 = tgt_39_0 := checkBoolEq_sound rfl

def bw_40_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def bw_40_0 (i : Fin 16) : Bool := bw_40_0_list.getD i.1 false
def bw_40_1_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, false]
def bw_40_1 (i : Fin 16) : Bool := bw_40_1_list.getD i.1 false
def ftgt_40_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, false]
def ftgt_40 (i : Fin 16) : Bool := ftgt_40_list.getD i.1 false
inductive Bank_40 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_40 bw_40_0
  | w1 : Bank_40 bw_40_1
def cancelS_40 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨1, by decide⟩ : Fin 16), (⟨3, by decide⟩ : Fin 16), (⟨7, by decide⟩ : Fin 16)]
theorem j_40_build0_refuted : ¬ InAffine Bank_40 ftgt_40 := by
  apply cancellation_refutes_free_build cancelS_40 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_41_0_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, false]
def w_41_0 (i : Fin 16) : Bool := w_41_0_list.getD i.1 false
def w_41_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def w_41_1 (i : Fin 16) : Bool := w_41_1_list.getD i.1 false
def tgt_41_0_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, true, true, true, true]
def tgt_41_0 (i : Fin 16) : Bool := tgt_41_0_list.getD i.1 false
def out_41_0 (x : Fin 16) : Bool := (xor (xor false (w_41_0 x)) (w_41_1 x))
theorem j_41_build_target_0 : out_41_0 = tgt_41_0 := checkBoolEq_sound rfl

def w_42_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_42_0 (i : Fin 16) : Bool := w_42_0_list.getD i.1 false
def w_42_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_42_1 (i : Fin 16) : Bool := w_42_1_list.getD i.1 false
def w_42_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_42_2 (i : Fin 16) : Bool := w_42_2_list.getD i.1 false
def w_42_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_42_3 (i : Fin 16) : Bool := w_42_3_list.getD i.1 false
def w_42_4_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_42_4 (i : Fin 16) : Bool := w_42_4_list.getD i.1 false
def tgt_42_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def tgt_42_0 (i : Fin 16) : Bool := tgt_42_0_list.getD i.1 false
def out_42_0 (x : Fin 16) : Bool := (xor (xor (xor (xor false (w_42_0 x)) (w_42_1 x)) (w_42_2 x)) (w_42_3 x))
theorem j_42_build_target_0 : out_42_0 = tgt_42_0 := checkBoolEq_sound rfl

def og_gens_43 : List Nat := [65535, 65280, 61680, 52428, 43690, 65535]
def og_aff_43 (c : Nat) : Nat := (List.range 6).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_43.getD i 0) else acc) 0
def og_in_ext_43 (g t : Nat) : Bool := (List.range 64).any (fun c => let base := og_aff_43 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_43 : Bool := (List.range 64).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_43 a) &&& (og_aff_43 b); ([32488] : List Nat).all (fun t => og_in_ext_43 g t)))
theorem j_43_build1_refuted : og_one_gate_feasible_43 = false := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_covers_proved
#print axioms j_12_build_target_0
#print axioms j_13_build0_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_proved
#print axioms j_29_covers_proved
#print axioms j_30_covers_proved
#print axioms j_31_covers_proved
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_covers_proved
#print axioms j_37_covers_proved
#print axioms j_38_covers_refuted
#print axioms j_39_build_target_0
#print axioms j_40_build0_refuted
#print axioms j_41_build_target_0
#print axioms j_42_build_target_0
#print axioms j_43_build1_refuted
end Cert_Buckets
