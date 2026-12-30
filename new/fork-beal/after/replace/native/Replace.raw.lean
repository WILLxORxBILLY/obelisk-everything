import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Replace
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_1_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 2 4) := by decide

def fw_2_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 4 2) := by decide

def fw_3_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def w_4_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_4_0 (i : Fin 8) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_4_1 (i : Fin 8) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_4_2 (i : Fin 8) : Bool := w_4_2_list.getD i.1 false
def w_4_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_4_3 (i : Fin 8) : Bool := w_4_3_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, false, true, true, true, true, false, false]
def tgt_4_0 (i : Fin 8) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 8) : Bool := (xor (xor false (w_4_0 x)) (w_4_1 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def r_5_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1]
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def fw_8_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, true, false, false, false, false, true, true]
def fq_8 (i : Fin 8) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_9_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [true, true, false, false, false, false, true, true]
def fq_9 (i : Fin 8) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_10_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_10 (i : Fin 8) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_10 (i : Fin 8) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_11_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_11 (i : Fin 8) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_11 (i : Fin 8) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_12 (i : Fin 8) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_12 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_12 1 fq_12).mp (by decide)⟩

def fw_13_list : List Nat := [0, 0, 1, 0, 1, 0, 0, 0]
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_13 (i : Fin 8) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_14_list : List Nat := [0, 0, 1, 0, 1, 0, 0, 0]
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_14 (i : Fin 8) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 2 4) := by decide

def fw_15_list : List Nat := [0, 0, 1, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_15 (i : Fin 8) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_16 (i : Fin 8) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def w_17_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_17_0 (i : Fin 8) : Bool := w_17_0_list.getD i.1 false
def w_17_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_17_1 (i : Fin 8) : Bool := w_17_1_list.getD i.1 false
def w_17_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_17_2 (i : Fin 8) : Bool := w_17_2_list.getD i.1 false
def w_17_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_17_3 (i : Fin 8) : Bool := w_17_3_list.getD i.1 false
def w_17_4 (x : Fin 8) : Bool := (xor (xor false (w_17_0 x)) (w_17_1 x)) && (xor true (w_17_2 x))
def tgt_17_0_list : List Bool := [false, false, true, false, true, false, false, false]
def tgt_17_0 (i : Fin 8) : Bool := tgt_17_0_list.getD i.1 false
def out_17_0 (x : Fin 8) : Bool := (xor false (w_17_4 x))
theorem j_17_build_target_0 : out_17_0 = tgt_17_0 := checkBoolEq_sound rfl

def bw_18_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_18_0 (i : Fin 8) : Bool := bw_18_0_list.getD i.1 false
def bw_18_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_18_1 (i : Fin 8) : Bool := bw_18_1_list.getD i.1 false
def bw_18_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_18_2 (i : Fin 8) : Bool := bw_18_2_list.getD i.1 false
def bw_18_3_list : List Bool := [true, true, true, true, true, true, true, true]
def bw_18_3 (i : Fin 8) : Bool := bw_18_3_list.getD i.1 false
def ftgt_18_list : List Bool := [false, false, true, false, true, false, false, false]
def ftgt_18 (i : Fin 8) : Bool := ftgt_18_list.getD i.1 false
inductive Bank_18 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_18 bw_18_0
  | w1 : Bank_18 bw_18_1
  | w2 : Bank_18 bw_18_2
  | w3 : Bank_18 bw_18_3
def cancelS_18 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_18_build0_refuted : ¬ InAffine Bank_18 ftgt_18 := by
  apply cancellation_refutes_free_build cancelS_18 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def fw_19_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 8) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_20_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_20 (i : Fin 8) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_20 (i : Fin 8) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_21_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_21 (i : Fin 8) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_21 (i : Fin 8) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_22_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_22 (i : Fin 8) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, true, true, true, true, false, false]
def fq_22 (i : Fin 8) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_23_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_23 (i : Fin 8) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [true, true, true, true, true, true, true, true]
def fq_23 (i : Fin 8) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def w_24_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_24_0 (i : Fin 8) : Bool := w_24_0_list.getD i.1 false
def w_24_1_list : List Bool := [true, true, true, true, true, true, true, true]
def w_24_1 (i : Fin 8) : Bool := w_24_1_list.getD i.1 false
def tgt_24_0_list : List Bool := [true, true, true, true, false, false, false, false]
def tgt_24_0 (i : Fin 8) : Bool := tgt_24_0_list.getD i.1 false
def out_24_0 (x : Fin 8) : Bool := (xor true (w_24_0 x))
theorem j_24_build_target_0 : out_24_0 = tgt_24_0 := checkBoolEq_sound rfl

def w_25_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_25_0 (i : Fin 8) : Bool := w_25_0_list.getD i.1 false
def w_25_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_25_1 (i : Fin 8) : Bool := w_25_1_list.getD i.1 false
def w_25_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_25_2 (i : Fin 8) : Bool := w_25_2_list.getD i.1 false
def w_25_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_25_3 (i : Fin 8) : Bool := w_25_3_list.getD i.1 false
def tgt_25_0_list : List Bool := [false, false, true, true, true, true, false, false]
def tgt_25_0 (i : Fin 8) : Bool := tgt_25_0_list.getD i.1 false
def out_25_0 (x : Fin 8) : Bool := (xor (xor false (w_25_0 x)) (w_25_1 x))
theorem j_25_build_target_0 : out_25_0 = tgt_25_0 := checkBoolEq_sound rfl

def w_26_0_list : List Bool := [false, false, true, true, false, false, true, true]
def w_26_0 (i : Fin 8) : Bool := w_26_0_list.getD i.1 false
def w_26_1_list : List Bool := [true, true, true, true, true, true, true, true]
def w_26_1 (i : Fin 8) : Bool := w_26_1_list.getD i.1 false
def tgt_26_0_list : List Bool := [true, true, false, false, true, true, false, false]
def tgt_26_0 (i : Fin 8) : Bool := tgt_26_0_list.getD i.1 false
def out_26_0 (x : Fin 8) : Bool := (xor true (w_26_0 x))
theorem j_26_build_target_0 : out_26_0 = tgt_26_0 := checkBoolEq_sound rfl

def w_27_0_list : List Bool := [false, true, false, true, false, true, false, true]
def w_27_0 (i : Fin 8) : Bool := w_27_0_list.getD i.1 false
def w_27_1_list : List Bool := [true, true, true, true, true, true, true, true]
def w_27_1 (i : Fin 8) : Bool := w_27_1_list.getD i.1 false
def tgt_27_0_list : List Bool := [true, false, true, false, true, false, true, false]
def tgt_27_0 (i : Fin 8) : Bool := tgt_27_0_list.getD i.1 false
def out_27_0 (x : Fin 8) : Bool := (xor true (w_27_0 x))
theorem j_27_build_target_0 : out_27_0 = tgt_27_0 := checkBoolEq_sound rfl

def w_28_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_28_0 (i : Fin 8) : Bool := w_28_0_list.getD i.1 false
def w_28_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_28_1 (i : Fin 8) : Bool := w_28_1_list.getD i.1 false
def w_28_2_list : List Bool := [true, true, true, true, true, true, true, true]
def w_28_2 (i : Fin 8) : Bool := w_28_2_list.getD i.1 false
def tgt_28_0_list : List Bool := [true, true, false, false, false, false, true, true]
def tgt_28_0 (i : Fin 8) : Bool := tgt_28_0_list.getD i.1 false
def out_28_0 (x : Fin 8) : Bool := (xor (xor true (w_28_0 x)) (w_28_1 x))
theorem j_28_build_target_0 : out_28_0 = tgt_28_0 := checkBoolEq_sound rfl

def r_29_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_29 (i : Fin 8) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_29 (i : Fin 8) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_30 (i : Fin 8) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_30 (i : Fin 8) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_refuted : ¬ ObeliskUnified.Covers r_30 q_30 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_30 q_30).mpr h)

def r_31_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_31 (i : Fin 8) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1]
def q_31 (i : Fin 8) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_proved : ObeliskUnified.Covers r_31 q_31 := (fibre_iff r_31 q_31).mp (checkFibre_sound rfl)

def fw_32_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_32 (i : Fin 8) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, true, false, true]
def fq_32 (i : Fin 8) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.free 2 5) := by decide

def fw_33_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_33 (i : Fin 8) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [true, true, true, true, true, true, true, true]
def fq_33 (i : Fin 8) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_34_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0]
def fw_34 (i : Fin 8) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_34 (i : Fin 8) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_35_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0]
def fw_35 (i : Fin 8) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_35 (i : Fin 8) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def fw_36_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0]
def fw_36 (i : Fin 8) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_36 (i : Fin 8) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def w_37_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_37_0 (i : Fin 8) : Bool := w_37_0_list.getD i.1 false
def w_37_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_37_1 (i : Fin 8) : Bool := w_37_1_list.getD i.1 false
def w_37_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_37_2 (i : Fin 8) : Bool := w_37_2_list.getD i.1 false
def w_37_3_list : List Bool := [true, true, true, true, true, true, true, true]
def w_37_3 (i : Fin 8) : Bool := w_37_3_list.getD i.1 false
def w_37_4 (x : Fin 8) : Bool := (xor true (w_37_0 x)) && (xor true (w_37_2 x))
def tgt_37_0_list : List Bool := [false, false, false, false, false, true, false, true]
def tgt_37_0 (i : Fin 8) : Bool := tgt_37_0_list.getD i.1 false
def out_37_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_37_0 x)) (w_37_2 x)) (w_37_4 x))
theorem j_37_build_target_0 : out_37_0 = tgt_37_0 := checkBoolEq_sound rfl

def bw_38_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_38_0 (i : Fin 8) : Bool := bw_38_0_list.getD i.1 false
def bw_38_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_38_1 (i : Fin 8) : Bool := bw_38_1_list.getD i.1 false
def bw_38_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_38_2 (i : Fin 8) : Bool := bw_38_2_list.getD i.1 false
def bw_38_3_list : List Bool := [true, true, true, true, true, true, true, true]
def bw_38_3 (i : Fin 8) : Bool := bw_38_3_list.getD i.1 false
def ftgt_38_list : List Bool := [false, false, false, false, false, true, false, true]
def ftgt_38 (i : Fin 8) : Bool := ftgt_38_list.getD i.1 false
inductive Bank_38 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_38 bw_38_0
  | w1 : Bank_38 bw_38_1
  | w2 : Bank_38 bw_38_2
  | w3 : Bank_38 bw_38_3
def cancelS_38 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8)]
theorem j_38_build0_refuted : ¬ InAffine Bank_38 ftgt_38 := by
  apply cancellation_refutes_free_build cancelS_38 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_39_0_list : List Bool := [true, true, true, true, true, true, true, true]
def w_39_0 (i : Fin 8) : Bool := w_39_0_list.getD i.1 false
def w_39_1_list : List Bool := [false, false, false, false, false, true, false, true]
def w_39_1 (i : Fin 8) : Bool := w_39_1_list.getD i.1 false
def tgt_39_0_list : List Bool := [true, true, true, true, true, false, true, false]
def tgt_39_0 (i : Fin 8) : Bool := tgt_39_0_list.getD i.1 false
def out_39_0 (x : Fin 8) : Bool := (xor true (w_39_1 x))
theorem j_39_build_target_0 : out_39_0 = tgt_39_0 := checkBoolEq_sound rfl

def w_40_0_list : List Bool := [false, false, true, true, true, true, false, false]
def w_40_0 (i : Fin 8) : Bool := w_40_0_list.getD i.1 false
def w_40_1_list : List Bool := [false, false, false, false, false, true, false, true]
def w_40_1 (i : Fin 8) : Bool := w_40_1_list.getD i.1 false
def w_40_2 (x : Fin 8) : Bool := (xor false (w_40_0 x)) && (xor true (w_40_1 x))
def tgt_40_0_list : List Bool := [false, false, false, false, false, true, false, false]
def tgt_40_0 (i : Fin 8) : Bool := tgt_40_0_list.getD i.1 false
def out_40_0 (x : Fin 8) : Bool := (xor (xor false (w_40_0 x)) (w_40_2 x))
theorem j_40_build_target_0 : out_40_0 = tgt_40_0 := checkBoolEq_sound rfl

def bw_41_0_list : List Bool := [false, false, true, true, true, true, false, false]
def bw_41_0 (i : Fin 8) : Bool := bw_41_0_list.getD i.1 false
def bw_41_1_list : List Bool := [false, false, false, false, false, true, false, true]
def bw_41_1 (i : Fin 8) : Bool := bw_41_1_list.getD i.1 false
def ftgt_41_list : List Bool := [false, false, false, false, false, true, false, false]
def ftgt_41 (i : Fin 8) : Bool := ftgt_41_list.getD i.1 false
inductive Bank_41 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_41 bw_41_0
  | w1 : Bank_41 bw_41_1
def cancelS_41 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8), (⟨7, by decide⟩ : Fin 8)]
theorem j_41_build0_refuted : ¬ InAffine Bank_41 ftgt_41 := by
  apply cancellation_refutes_free_build cancelS_41 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def r_42_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_42 (i : Fin 8) : Nat := r_42_list.getD i.1 0
def q_42_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1]
def q_42 (i : Fin 8) : Nat := q_42_list.getD i.1 0
theorem j_42_covers_refuted : ¬ ObeliskUnified.Covers r_42 q_42 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_42 q_42).mpr h)

def fw_43_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_43 (i : Fin 8) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_43 (i : Fin 8) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 1 fq_43 = (ObeliskDictionary.ForceVal.free 1 4) := by decide

def fw_44_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_44 (i : Fin 8) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_44 (i : Fin 8) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 1 fq_44 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_45_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_45 (i : Fin 8) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_45 (i : Fin 8) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 1 fq_45 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def fw_46_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_46 (i : Fin 8) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [true, false, false, true, false, true, true, false]
def fq_46 (i : Fin 8) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 1 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_47_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_47 (i : Fin 8) : Nat := fw_47_list.getD i.1 0
def fq_47_list : List Bool := [true, false, false, true, false, true, true, false]
def fq_47 (i : Fin 8) : Bool := fq_47_list.getD i.1 false
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 1 fq_47 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_48_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_48 (i : Fin 8) : Nat := fw_48_list.getD i.1 0
def fq_48_list : List Bool := [true, false, false, true, false, true, true, false]
def fq_48 (i : Fin 8) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 1 fq_48 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def w_49_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_49_0 (i : Fin 8) : Bool := w_49_0_list.getD i.1 false
def w_49_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_49_1 (i : Fin 8) : Bool := w_49_1_list.getD i.1 false
def w_49_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_49_2 (i : Fin 8) : Bool := w_49_2_list.getD i.1 false
def tgt_49_0_list : List Bool := [false, true, true, false, true, false, false, true]
def tgt_49_0 (i : Fin 8) : Bool := tgt_49_0_list.getD i.1 false
def out_49_0 (x : Fin 8) : Bool := (xor (xor (xor false (w_49_0 x)) (w_49_1 x)) (w_49_2 x))
theorem j_49_build_target_0 : out_49_0 = tgt_49_0 := checkBoolEq_sound rfl

def fw_50_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_50 (i : Fin 8) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [false, true, true, false, true, false, false, true]
def fq_50 (i : Fin 8) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 1 fq_50 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_51_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_51 (i : Fin 8) : Nat := fw_51_list.getD i.1 0
def fq_51_list : List Bool := [false, true, true, false, true, false, false, true]
def fq_51 (i : Fin 8) : Bool := fq_51_list.getD i.1 false
theorem j_51_force_checked : ObeliskDictionary.evalForce fw_51 1 fq_51 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_52_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_52 (i : Fin 8) : Nat := fw_52_list.getD i.1 0
def fq_52_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_52 (i : Fin 8) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 1 fq_52 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_53_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_53 (i : Fin 8) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_53 (i : Fin 8) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 1 fq_53 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_54_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def fw_54 (i : Fin 8) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [false, true, true, false, true, false, false, true]
def fq_54 (i : Fin 8) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 1 fq_54 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def w_55_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_55_0 (i : Fin 8) : Bool := w_55_0_list.getD i.1 false
def w_55_1_list : List Bool := [false, true, false, true, false, true, false, true]
def w_55_1 (i : Fin 8) : Bool := w_55_1_list.getD i.1 false
def tgt_55_0_list : List Bool := [false, true, false, true, true, false, true, false]
def tgt_55_0 (i : Fin 8) : Bool := tgt_55_0_list.getD i.1 false
def out_55_0 (x : Fin 8) : Bool := (xor (xor false (w_55_0 x)) (w_55_1 x))
theorem j_55_build_target_0 : out_55_0 = tgt_55_0 := checkBoolEq_sound rfl

def w_56_0_list : List Bool := [false, true, false, true, true, false, true, false]
def w_56_0 (i : Fin 8) : Bool := w_56_0_list.getD i.1 false
def w_56_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_56_1 (i : Fin 8) : Bool := w_56_1_list.getD i.1 false
def tgt_56_0_list : List Bool := [false, true, true, false, true, false, false, true]
def tgt_56_0 (i : Fin 8) : Bool := tgt_56_0_list.getD i.1 false
def out_56_0 (x : Fin 8) : Bool := (xor (xor false (w_56_0 x)) (w_56_1 x))
theorem j_56_build_target_0 : out_56_0 = tgt_56_0 := checkBoolEq_sound rfl

def r_57_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_57 (i : Fin 8) : Nat := r_57_list.getD i.1 0
def q_57_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_57 (i : Fin 8) : Nat := q_57_list.getD i.1 0
theorem j_57_covers_refuted : ¬ ObeliskUnified.Covers r_57 q_57 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_57 q_57).mpr h)

def r_58_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_58 (i : Fin 8) : Nat := r_58_list.getD i.1 0
def q_58_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1]
def q_58 (i : Fin 8) : Nat := q_58_list.getD i.1 0
theorem j_58_covers_refuted : ¬ ObeliskUnified.Covers r_58 q_58 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_58 q_58).mpr h)

def r_59_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_59 (i : Fin 8) : Nat := r_59_list.getD i.1 0
def q_59_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_59 (i : Fin 8) : Nat := q_59_list.getD i.1 0
theorem j_59_covers_refuted : ¬ ObeliskUnified.Covers r_59 q_59 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_59 q_59).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_build_target_0
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_build_target_0
#print axioms j_18_build0_refuted
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_build_target_0
#print axioms j_25_build_target_0
#print axioms j_26_build_target_0
#print axioms j_27_build_target_0
#print axioms j_28_build_target_0
#print axioms j_29_covers_refuted
#print axioms j_30_covers_refuted
#print axioms j_31_covers_proved
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_build_target_0
#print axioms j_38_build0_refuted
#print axioms j_39_build_target_0
#print axioms j_40_build_target_0
#print axioms j_41_build0_refuted
#print axioms j_42_covers_refuted
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_force_checked
#print axioms j_49_build_target_0
#print axioms j_50_force_checked
#print axioms j_51_force_checked
#print axioms j_52_force_checked
#print axioms j_53_force_checked
#print axioms j_54_force_checked
#print axioms j_55_build_target_0
#print axioms j_56_build_target_0
#print axioms j_57_covers_refuted
#print axioms j_58_covers_refuted
#print axioms j_59_covers_refuted
end Cert_Replace
