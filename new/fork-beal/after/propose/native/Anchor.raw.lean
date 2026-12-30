import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Anchor
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 0, 0, 0, 0, 1, 1]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, false, false, false, false, true, true]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 0, 0, 0, 0, 1, 1]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 6) := by decide

def fw_2_list : List Nat := [1, 1, 0, 0, 0, 0, 1, 1]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 0 6) := by decide

def r_3_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def w_5_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_5_0 (i : Fin 8) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_5_1 (i : Fin 8) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [true, true, true, true, true, true, true, true]
def w_5_2 (i : Fin 8) : Bool := w_5_2_list.getD i.1 false
def tgt_5_0_list : List Bool := [true, true, false, false, false, false, true, true]
def tgt_5_0 (i : Fin 8) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 8) : Bool := (xor (xor true (w_5_0 x)) (w_5_1 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_6_0 (i : Fin 8) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_6_1 (i : Fin 8) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_6_2 (i : Fin 8) : Bool := w_6_2_list.getD i.1 false
def w_6_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_6_3 (i : Fin 8) : Bool := w_6_3_list.getD i.1 false
def w_6_4 (x : Fin 8) : Bool := (xor (xor false (w_6_0 x)) (w_6_1 x)) && (xor (xor false (w_6_0 x)) (w_6_2 x))
def tgt_6_0_list : List Bool := [false, false, false, true, false, true, true, true]
def tgt_6_0 (i : Fin 8) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 8) : Bool := (xor (xor false (w_6_0 x)) (w_6_4 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def bw_7_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_7_0 (i : Fin 8) : Bool := bw_7_0_list.getD i.1 false
def bw_7_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_7_1 (i : Fin 8) : Bool := bw_7_1_list.getD i.1 false
def bw_7_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_7_2 (i : Fin 8) : Bool := bw_7_2_list.getD i.1 false
def bw_7_3_list : List Bool := [true, true, true, true, true, true, true, true]
def bw_7_3 (i : Fin 8) : Bool := bw_7_3_list.getD i.1 false
def ftgt_7_list : List Bool := [false, false, false, true, false, true, true, true]
def ftgt_7 (i : Fin 8) : Bool := ftgt_7_list.getD i.1 false
inductive Bank_7 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_7 bw_7_0
  | w1 : Bank_7 bw_7_1
  | w2 : Bank_7 bw_7_2
  | w3 : Bank_7 bw_7_3
def cancelS_7 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_7_build0_refuted : ¬ InAffine Bank_7 ftgt_7 := by
  apply cancellation_refutes_free_build cancelS_7 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_8 (i : Fin 8) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_8 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_8 1 fq_8).mp (by decide)⟩

def fw_9_list : List Nat := [1, 1, 1, 0, 1, 0, 0, 0]
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, true, false, true, true, true]
def fq_9 (i : Fin 8) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [1, 1, 1, 0, 1, 0, 0, 0]
def fw_10 (i : Fin 8) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_10 (i : Fin 8) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_11_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def fw_11 (i : Fin 8) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_11 (i : Fin 8) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 3 5) := by decide

def r_12_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_13 (i : Fin 8) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def q_13 (i : Fin 8) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def w_14_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_14_0 (i : Fin 8) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_14_1 (i : Fin 8) : Bool := w_14_1_list.getD i.1 false
def w_14_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_14_2 (i : Fin 8) : Bool := w_14_2_list.getD i.1 false
def w_14_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_14_3 (i : Fin 8) : Bool := w_14_3_list.getD i.1 false
def tgt_14_0_list : List Bool := [false, false, false, false, true, true, true, true]
def tgt_14_0 (i : Fin 8) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 8) : Bool := (xor false (w_14_0 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

def w_15_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_15_0 (i : Fin 8) : Bool := w_15_0_list.getD i.1 false
def w_15_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_15_1 (i : Fin 8) : Bool := w_15_1_list.getD i.1 false
def w_15_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_15_2 (i : Fin 8) : Bool := w_15_2_list.getD i.1 false
def w_15_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_15_3 (i : Fin 8) : Bool := w_15_3_list.getD i.1 false
def tgt_15_0_list : List Bool := [false, false, false, false, true, true, true, true]
def tgt_15_0 (i : Fin 8) : Bool := tgt_15_0_list.getD i.1 false
def out_15_0 (x : Fin 8) : Bool := (xor false (w_15_0 x))
theorem j_15_build_target_0 : out_15_0 = tgt_15_0 := checkBoolEq_sound rfl

def fw_16_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, true, true, true, true, true, true, true]
def fq_16 (i : Fin 8) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 1]
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_17 (i : Fin 8) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_18_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_18 (i : Fin 8) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_19_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_19 (i : Fin 8) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_20_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_20 (i : Fin 8) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_20 (i : Fin 8) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 1]
def fw_21 (i : Fin 8) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_21 (i : Fin 8) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.free 5 6) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 1]
def fw_22 (i : Fin 8) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_22 (i : Fin 8) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.free 6 5) := by decide

def w_23_0_list : List Bool := [false, false, false, true, false, true, true, true]
def w_23_0 (i : Fin 8) : Bool := w_23_0_list.getD i.1 false
def w_23_1_list : List Bool := [false, false, false, false, true, true, true, true]
def w_23_1 (i : Fin 8) : Bool := w_23_1_list.getD i.1 false
def w_23_2_list : List Bool := [true, true, true, true, true, true, true, true]
def w_23_2 (i : Fin 8) : Bool := w_23_2_list.getD i.1 false
def w_23_3 (x : Fin 8) : Bool := (xor true (w_23_1 x)) && (xor true (w_23_0 x))
def tgt_23_0_list : List Bool := [false, false, false, false, false, true, true, true]
def tgt_23_0 (i : Fin 8) : Bool := tgt_23_0_list.getD i.1 false
def out_23_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_23_0 x)) (w_23_1 x)) (w_23_3 x))
theorem j_23_build_target_0 : out_23_0 = tgt_23_0 := checkBoolEq_sound rfl

def bw_24_0_list : List Bool := [false, false, false, true, false, true, true, true]
def bw_24_0 (i : Fin 8) : Bool := bw_24_0_list.getD i.1 false
def bw_24_1_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_24_1 (i : Fin 8) : Bool := bw_24_1_list.getD i.1 false
def bw_24_2_list : List Bool := [true, true, true, true, true, true, true, true]
def bw_24_2 (i : Fin 8) : Bool := bw_24_2_list.getD i.1 false
def ftgt_24_list : List Bool := [false, false, false, false, false, true, true, true]
def ftgt_24 (i : Fin 8) : Bool := ftgt_24_list.getD i.1 false
inductive Bank_24 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_24 bw_24_0
  | w1 : Bank_24 bw_24_1
  | w2 : Bank_24 bw_24_2
def cancelS_24 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8)]
theorem j_24_build0_refuted : ¬ InAffine Bank_24 ftgt_24 := by
  apply cancellation_refutes_free_build cancelS_24 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def r_25_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def r_25 (i : Fin 8) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_25 (i : Fin 8) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 1]
def fw_26 (i : Fin 8) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_26 (i : Fin 8) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_27 (i : Fin 8) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, true, false, true, true, true]
def fq_27 (i : Fin 8) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_28 (i : Fin 8) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_28 (i : Fin 8) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_29 (i : Fin 8) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_29 (i : Fin 8) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_30 (i : Fin 8) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_30 (i : Fin 8) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_31_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_31 (i : Fin 8) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_31 (i : Fin 8) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_32_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_32 (i : Fin 8) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_32 (i : Fin 8) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_33_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_33 (i : Fin 8) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_33 (i : Fin 8) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_34_list : List Nat := [1, 1, 1, 0, 0, 0, 0, 0]
def fw_34 (i : Fin 8) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_34 (i : Fin 8) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_35_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_35 (i : Fin 8) : Nat := r_35_list.getD i.1 0
def q_35_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_35 (i : Fin 8) : Nat := q_35_list.getD i.1 0
theorem j_35_covers_proved : ObeliskUnified.Covers r_35 q_35 := (fibre_iff r_35 q_35).mp (checkFibre_sound rfl)

def r_36_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_36 (i : Fin 8) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_36 (i : Fin 8) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_proved : ObeliskUnified.Covers r_36 q_36 := (fibre_iff r_36 q_36).mp (checkFibre_sound rfl)

def r_37_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_37 (i : Fin 8) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def q_37 (i : Fin 8) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_refuted : ¬ ObeliskUnified.Covers r_37 q_37 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_37 q_37).mpr h)

def w_38_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_38_0 (i : Fin 8) : Bool := w_38_0_list.getD i.1 false
def w_38_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_38_1 (i : Fin 8) : Bool := w_38_1_list.getD i.1 false
def w_38_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_38_2 (i : Fin 8) : Bool := w_38_2_list.getD i.1 false
def w_38_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_38_3 (i : Fin 8) : Bool := w_38_3_list.getD i.1 false
def tgt_38_0_list : List Bool := [false, false, false, false, true, true, true, true]
def tgt_38_0 (i : Fin 8) : Bool := tgt_38_0_list.getD i.1 false
def out_38_0 (x : Fin 8) : Bool := (xor false (w_38_0 x))
theorem j_38_build_target_0 : out_38_0 = tgt_38_0 := checkBoolEq_sound rfl

def fw_39_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def fw_39 (i : Fin 8) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [true, false, false, false, true, false, false, false]
def fq_39 (i : Fin 8) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 1 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_40_list : List Nat := [0, 0, 0, 1, 0, 1, 1, 1]
def fw_40 (i : Fin 8) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, true, true, true, false, true, true, true]
def fq_40 (i : Fin 8) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_41_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_41 (i : Fin 8) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [true, false, false, false, true, false, false, false]
def fq_41 (i : Fin 8) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_42_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_42 (i : Fin 8) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [true, false, false, false, false, true, true, true]
def fq_42 (i : Fin 8) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 1 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_43_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_43 (i : Fin 8) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, true, true, true, false, true, true, true]
def fq_43 (i : Fin 8) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 1 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_44_list : List Nat := [1, 1, 1, 0, 1, 0, 0, 0]
def fw_44 (i : Fin 8) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false, true, true, true, false, true, true, true]
def fq_44 (i : Fin 8) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 1 fq_44 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def w_45_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_45_0 (i : Fin 8) : Bool := w_45_0_list.getD i.1 false
def w_45_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_45_1 (i : Fin 8) : Bool := w_45_1_list.getD i.1 false
def w_45_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_45_2 (i : Fin 8) : Bool := w_45_2_list.getD i.1 false
def w_45_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_45_3 (i : Fin 8) : Bool := w_45_3_list.getD i.1 false
def w_45_4 (x : Fin 8) : Bool := (xor true (w_45_1 x)) && (xor true (w_45_2 x))
def tgt_45_0_list : List Bool := [true, false, false, false, false, true, true, true]
def tgt_45_0 (i : Fin 8) : Bool := tgt_45_0_list.getD i.1 false
def out_45_0 (x : Fin 8) : Bool := (xor (xor false (w_45_0 x)) (w_45_4 x))
theorem j_45_build_target_0 : out_45_0 = tgt_45_0 := checkBoolEq_sound rfl

def bw_46_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_46_0 (i : Fin 8) : Bool := bw_46_0_list.getD i.1 false
def bw_46_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_46_1 (i : Fin 8) : Bool := bw_46_1_list.getD i.1 false
def bw_46_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_46_2 (i : Fin 8) : Bool := bw_46_2_list.getD i.1 false
def bw_46_3_list : List Bool := [true, true, true, true, true, true, true, true]
def bw_46_3 (i : Fin 8) : Bool := bw_46_3_list.getD i.1 false
def ftgt_46_list : List Bool := [true, false, false, false, false, true, true, true]
def ftgt_46 (i : Fin 8) : Bool := ftgt_46_list.getD i.1 false
inductive Bank_46 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_46 bw_46_0
  | w1 : Bank_46 bw_46_1
  | w2 : Bank_46 bw_46_2
  | w3 : Bank_46 bw_46_3
def cancelS_46 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_46_build0_refuted : ¬ InAffine Bank_46 ftgt_46 := by
  apply cancellation_refutes_free_build cancelS_46 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def r_47_list : List Nat := [0, 0, 0, 1, 2, 3, 3, 3]
def r_47 (i : Fin 8) : Nat := r_47_list.getD i.1 0
def q_47_list : List Nat := [1, 0, 0, 0, 0, 1, 1, 1]
def q_47 (i : Fin 8) : Nat := q_47_list.getD i.1 0
theorem j_47_covers_refuted : ¬ ObeliskUnified.Covers r_47 q_47 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_47 q_47).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_build0_refuted
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_build_target_0
#print axioms j_15_build_target_0
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_build_target_0
#print axioms j_24_build0_refuted
#print axioms j_25_covers_refuted
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_covers_proved
#print axioms j_36_covers_proved
#print axioms j_37_covers_refuted
#print axioms j_38_build_target_0
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_build_target_0
#print axioms j_46_build0_refuted
#print axioms j_47_covers_refuted
end Cert_Anchor
