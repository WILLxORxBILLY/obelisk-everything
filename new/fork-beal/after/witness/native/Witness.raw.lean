import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Witness
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_0_0 (i : Fin 8) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_0_1 (i : Fin 8) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_0_2 (i : Fin 8) : Bool := w_0_2_list.getD i.1 false
def tgt_0_0_list : List Bool := [true, false, false, true, true, false, false, true]
def tgt_0_0 (i : Fin 8) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 8) : Bool := (xor (xor true (w_0_1 x)) (w_0_2 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def bw_1_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_1_0 (i : Fin 8) : Bool := bw_1_0_list.getD i.1 false
def bw_1_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_1_1 (i : Fin 8) : Bool := bw_1_1_list.getD i.1 false
def bw_1_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_1_2 (i : Fin 8) : Bool := bw_1_2_list.getD i.1 false
def ftgt_1_list : List Bool := [true, false, false, true, false, false, false, false]
def ftgt_1 (i : Fin 8) : Bool := ftgt_1_list.getD i.1 false
inductive Bank_1 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_1 bw_1_0
  | w1 : Bank_1 bw_1_1
  | w2 : Bank_1 bw_1_2
def cancelS_1 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8)]
theorem j_1_build0_refuted : ¬ InAffine Bank_1 ftgt_1 := by
  apply cancellation_refutes_free_build cancelS_1 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def bw_2_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_2_0 (i : Fin 8) : Bool := bw_2_0_list.getD i.1 false
def bw_2_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_2_1 (i : Fin 8) : Bool := bw_2_1_list.getD i.1 false
def bw_2_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_2_2 (i : Fin 8) : Bool := bw_2_2_list.getD i.1 false
def ftgt_2_list : List Bool := [false, false, false, false, true, false, false, true]
def ftgt_2 (i : Fin 8) : Bool := ftgt_2_list.getD i.1 false
inductive Bank_2 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_2 bw_2_0
  | w1 : Bank_2 bw_2_1
  | w2 : Bank_2 bw_2_2
def cancelS_2 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8)]
theorem j_2_build0_refuted : ¬ InAffine Bank_2 ftgt_2 := by
  apply cancellation_refutes_free_build cancelS_2 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_3_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_3_0 (i : Fin 8) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_3_1 (i : Fin 8) : Bool := w_3_1_list.getD i.1 false
def w_3_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_3_2 (i : Fin 8) : Bool := w_3_2_list.getD i.1 false
def w_3_3 (x : Fin 8) : Bool := (xor true (w_3_0 x)) && (xor (xor false (w_3_1 x)) (w_3_2 x))
def tgt_3_0_list : List Bool := [false, false, false, false, true, false, false, true]
def tgt_3_0 (i : Fin 8) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 8) : Bool := (xor (xor (xor (xor false (w_3_0 x)) (w_3_1 x)) (w_3_2 x)) (w_3_3 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_4_0 (i : Fin 8) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_4_1 (i : Fin 8) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_4_2 (i : Fin 8) : Bool := w_4_2_list.getD i.1 false
def w_4_3_list : List Bool := [false, false, false, false, true, false, false, true]
def w_4_3 (i : Fin 8) : Bool := w_4_3_list.getD i.1 false
def tgt_4_0_list : List Bool := [true, false, false, true, false, false, false, false]
def tgt_4_0 (i : Fin 8) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_4_1 x)) (w_4_2 x)) (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_5_0 (i : Fin 8) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_5_1 (i : Fin 8) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_5_2 (i : Fin 8) : Bool := w_5_2_list.getD i.1 false
def w_5_3_list : List Bool := [false, false, false, false, true, false, false, true]
def w_5_3 (i : Fin 8) : Bool := w_5_3_list.getD i.1 false
def w_5_4 (x : Fin 8) : Bool := (xor true (w_5_1 x)) && (xor (xor false (w_5_1 x)) (w_5_3 x))
def tgt_5_0_list : List Bool := [false, false, false, false, true, false, false, false]
def tgt_5_0 (i : Fin 8) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 8) : Bool := (xor false (w_5_4 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_6_0 (i : Fin 8) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_6_1 (i : Fin 8) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_6_2 (i : Fin 8) : Bool := w_6_2_list.getD i.1 false
def w_6_3_list : List Bool := [false, false, false, false, true, false, false, true]
def w_6_3 (i : Fin 8) : Bool := w_6_3_list.getD i.1 false
def w_6_4_list : List Bool := [false, false, false, false, true, false, false, false]
def w_6_4 (i : Fin 8) : Bool := w_6_4_list.getD i.1 false
def w_6_5 (x : Fin 8) : Bool := (xor (xor (xor true (w_6_1 x)) (w_6_2 x)) (w_6_3 x)) && (xor (xor true (w_6_1 x)) (w_6_4 x))
def tgt_6_0_list : List Bool := [true, false, false, false, false, false, false, false]
def tgt_6_0 (i : Fin 8) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 8) : Bool := (xor false (w_6_5 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_7_0 (i : Fin 8) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_7_1 (i : Fin 8) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_7_2 (i : Fin 8) : Bool := w_7_2_list.getD i.1 false
def w_7_3_list : List Bool := [false, false, false, false, true, false, false, true]
def w_7_3 (i : Fin 8) : Bool := w_7_3_list.getD i.1 false
def w_7_4_list : List Bool := [false, false, false, false, true, false, false, false]
def w_7_4 (i : Fin 8) : Bool := w_7_4_list.getD i.1 false
def w_7_5_list : List Bool := [true, false, false, false, false, false, false, false]
def w_7_5 (i : Fin 8) : Bool := w_7_5_list.getD i.1 false
def tgt_7_0_list : List Bool := [false, false, false, true, false, false, false, false]
def tgt_7_0 (i : Fin 8) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 8) : Bool := (xor (xor (xor (xor true (w_7_1 x)) (w_7_2 x)) (w_7_3 x)) (w_7_5 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_8_0 (i : Fin 8) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_8_1 (i : Fin 8) : Bool := w_8_1_list.getD i.1 false
def w_8_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_8_2 (i : Fin 8) : Bool := w_8_2_list.getD i.1 false
def w_8_3_list : List Bool := [false, false, false, false, true, false, false, true]
def w_8_3 (i : Fin 8) : Bool := w_8_3_list.getD i.1 false
def w_8_4_list : List Bool := [false, false, false, false, true, false, false, false]
def w_8_4 (i : Fin 8) : Bool := w_8_4_list.getD i.1 false
def w_8_5_list : List Bool := [true, false, false, false, false, false, false, false]
def w_8_5 (i : Fin 8) : Bool := w_8_5_list.getD i.1 false
def tgt_8_0_list : List Bool := [false, false, false, false, false, false, false, true]
def tgt_8_0 (i : Fin 8) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 8) : Bool := (xor (xor false (w_8_3 x)) (w_8_4 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def r_9_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2]
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [1, 0, 0, 1, 0, 0, 0, 0]
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0]
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def fw_13_list : List Nat := [1, 0, 0, 1, 0, 0, 0, 0]
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_13 (i : Fin 8) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_14 (i : Fin 8) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_15_list : List Nat := [1, 0, 0, 1, 0, 0, 0, 0]
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_15 (i : Fin 8) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_16_list : List Nat := [1, 0, 0, 1, 0, 0, 0, 0]
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_16 (i : Fin 8) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_17 (i : Fin 8) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 4 7) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 1]
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_18 (i : Fin 8) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.free 4 7) := by decide

def fw_19_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_19 (i : Fin 8) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_20 (i : Fin 8) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_20 (i : Fin 8) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_21_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_21 (i : Fin 8) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_21 (i : Fin 8) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def fw_22 (i : Fin 8) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_22 (i : Fin 8) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def fw_23_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 8) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_23 (i : Fin 8) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0]
def fw_24 (i : Fin 8) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_24 (i : Fin 8) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_25_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_25 (i : Fin 8) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_25 (i : Fin 8) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def fw_26 (i : Fin 8) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_26 (i : Fin 8) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_27 (i : Fin 8) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_27 (i : Fin 8) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_27 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_27 1 fq_27).mp (by decide)⟩

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_28 (i : Fin 8) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_28 (i : Fin 8) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_28 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_28 1 fq_28).mp (by decide)⟩

def fw_29_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_29 (i : Fin 8) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_29 (i : Fin 8) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_30 (i : Fin 8) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_30 (i : Fin 8) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_31 (i : Fin 8) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_31 (i : Fin 8) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_32 (i : Fin 8) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_32 (i : Fin 8) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def r_33 (i : Fin 8) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def q_33 (i : Fin 8) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def r_34_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_34 (i : Fin 8) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def q_34 (i : Fin 8) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_proved : ObeliskUnified.Covers r_34 q_34 := (fibre_iff r_34 q_34).mp (checkFibre_sound rfl)

def fw_35_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_35 (i : Fin 8) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 8) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_36 (i : Fin 8) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 8) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_37 (i : Fin 8) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_37 (i : Fin 8) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def fw_38 (i : Fin 8) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_38 (i : Fin 8) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def r_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def r_39 (i : Fin 8) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_39 (i : Fin 8) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_refuted : ¬ ObeliskUnified.Covers r_39 q_39 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_39 q_39).mpr h)

def r_40_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_40 (i : Fin 8) : Nat := r_40_list.getD i.1 0
def q_40_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def q_40 (i : Fin 8) : Nat := q_40_list.getD i.1 0
theorem j_40_covers_proved : ObeliskUnified.Covers r_40 q_40 := (fibre_iff r_40 q_40).mp (checkFibre_sound rfl)

#print axioms j_0_build_target_0
#print axioms j_1_build0_refuted
#print axioms j_2_build0_refuted
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_build_target_0
#print axioms j_8_build_target_0
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_force_checked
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
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_covers_refuted
#print axioms j_34_covers_proved
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_covers_refuted
#print axioms j_40_covers_proved
end Cert_Witness
