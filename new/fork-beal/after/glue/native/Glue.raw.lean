import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Glue
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_1_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_1_0 (i : Fin 16) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_1_1 (i : Fin 16) : Bool := w_1_1_list.getD i.1 false
def tgt_1_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def tgt_1_0 (i : Fin 16) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 16) : Bool := (xor (xor false (w_1_0 x)) (w_1_1 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def tgt_2_0_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor false (w_2_0 x)) (w_2_1 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def w_3_0 (i : Fin 16) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def w_3_1 (i : Fin 16) : Bool := w_3_1_list.getD i.1 false
def tgt_3_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def tgt_3_0 (i : Fin 16) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 16) : Bool := (xor (xor false (w_3_0 x)) (w_3_1 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def w_4_2 (i : Fin 16) : Bool := w_4_2_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def tgt_4_0 (i : Fin 16) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 16) : Bool := (xor (xor (xor false (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def r_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3]
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3]
def r_6 (i : Fin 16) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_6 (i : Fin 16) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2, 2, 3, 0, 1, 3, 2, 1, 0]
def r_7 (i : Fin 16) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_7 (i : Fin 16) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0]
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0]
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2, 2, 3, 0, 1, 3, 2, 1, 0]
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2, 2, 3, 0, 1, 3, 2, 1, 0]
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 2, 2, 3, 3, 2, 2, 3, 3]
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3]
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def fw_14_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def fw_15_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_16_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_17_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_18_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_19_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 4 8) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.free 8 4) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_23_list : List Nat := [0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.free 1 9) := by decide

def fw_24_list : List Nat := [0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.free 5 1) := by decide

def fw_25_list : List Nat := [0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.free 5 1) := by decide

def fw_26_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.free 1 13) := by decide

def fw_27_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_27 (i : Fin 16) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = (ObeliskDictionary.ForceVal.free 13 1) := by decide

def fw_28_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_28 (i : Fin 16) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def fw_29 (i : Fin 16) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_29 (i : Fin 16) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.free 5 9) := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def fw_30 (i : Fin 16) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_30 (i : Fin 16) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.free 5 9) := by decide

def fw_31_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def fw_31 (i : Fin 16) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_31 (i : Fin 16) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def fw_32_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def fw_32 (i : Fin 16) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_32 (i : Fin 16) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.free 10 2) := by decide

def fw_33_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def fw_33 (i : Fin 16) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_33 (i : Fin 16) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.free 2 6) := by decide

def fw_34_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def fw_34 (i : Fin 16) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_34 (i : Fin 16) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.free 6 2) := by decide

def fw_35_list : List Nat := [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_35 (i : Fin 16) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_35 (i : Fin 16) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.free 14 2) := by decide

def fw_36_list : List Nat := [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_36 (i : Fin 16) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_36 (i : Fin 16) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.free 2 14) := by decide

def fw_37_list : List Nat := [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_37 (i : Fin 16) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_37 (i : Fin 16) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def fw_38 (i : Fin 16) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_38 (i : Fin 16) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = (ObeliskDictionary.ForceVal.free 10 6) := by decide

def fw_39_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def fw_39 (i : Fin 16) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_39 (i : Fin 16) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 1 fq_39 = (ObeliskDictionary.ForceVal.free 10 6) := by decide

def fw_40_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def fw_40 (i : Fin 16) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_40 (i : Fin 16) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 6) := by decide

def fw_41_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def fw_41 (i : Fin 16) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_41 (i : Fin 16) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = (ObeliskDictionary.ForceVal.free 11 3) := by decide

def fw_42_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def fw_42 (i : Fin 16) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_42 (i : Fin 16) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 1 fq_42 = (ObeliskDictionary.ForceVal.free 7 3) := by decide

def fw_43_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def fw_43 (i : Fin 16) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_43 (i : Fin 16) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 1 fq_43 = (ObeliskDictionary.ForceVal.free 3 7) := by decide

def fw_44_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_44 (i : Fin 16) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_44 (i : Fin 16) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 1 fq_44 = (ObeliskDictionary.ForceVal.free 15 3) := by decide

def fw_45_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_45 (i : Fin 16) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_45 (i : Fin 16) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 1 fq_45 = (ObeliskDictionary.ForceVal.free 15 3) := by decide

def fw_46_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_46 (i : Fin 16) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_46 (i : Fin 16) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 1 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_47_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_47 (i : Fin 16) : Nat := fw_47_list.getD i.1 0
def fq_47_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_47 (i : Fin 16) : Bool := fq_47_list.getD i.1 false
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 1 fq_47 = (ObeliskDictionary.ForceVal.free 11 7) := by decide

def fw_48_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_48 (i : Fin 16) : Nat := fw_48_list.getD i.1 0
def fq_48_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_48 (i : Fin 16) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 1 fq_48 = (ObeliskDictionary.ForceVal.free 7 11) := by decide

def fw_49_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_49 (i : Fin 16) : Nat := fw_49_list.getD i.1 0
def fq_49_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_49 (i : Fin 16) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 1 fq_49 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def fw_50_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_50 (i : Fin 16) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_50 (i : Fin 16) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 1 fq_50 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_51_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_51 (i : Fin 16) : Nat := fw_51_list.getD i.1 0
def fq_51_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_51 (i : Fin 16) : Bool := fq_51_list.getD i.1 false
theorem j_51_force_checked : ObeliskDictionary.evalForce fw_51 1 fq_51 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_52_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_52 (i : Fin 16) : Nat := fw_52_list.getD i.1 0
def fq_52_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_52 (i : Fin 16) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 1 fq_52 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_53_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_53 (i : Fin 16) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_53 (i : Fin 16) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 1 fq_53 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_54_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_54 (i : Fin 16) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def fq_54 (i : Fin 16) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 1 fq_54 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_54 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_54 1 fq_54).mp (by decide)⟩

def fw_55_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_55 (i : Fin 16) : Nat := fw_55_list.getD i.1 0
def fq_55_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def fq_55 (i : Fin 16) : Bool := fq_55_list.getD i.1 false
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 1 fq_55 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_55 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_55 1 fq_55).mp (by decide)⟩

def fw_56_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_56 (i : Fin 16) : Nat := fw_56_list.getD i.1 0
def fq_56_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def fq_56 (i : Fin 16) : Bool := fq_56_list.getD i.1 false
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 1 fq_56 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_56 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_56 1 fq_56).mp (by decide)⟩

def fw_57_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_57 (i : Fin 16) : Nat := fw_57_list.getD i.1 0
def fq_57_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_57 (i : Fin 16) : Bool := fq_57_list.getD i.1 false
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 1 fq_57 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_58_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0]
def fw_58 (i : Fin 16) : Nat := fw_58_list.getD i.1 0
def fq_58_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_58 (i : Fin 16) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 1 fq_58 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_59_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
def fw_59 (i : Fin 16) : Nat := fw_59_list.getD i.1 0
def fq_59_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_59 (i : Fin 16) : Bool := fq_59_list.getD i.1 false
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 1 fq_59 = (ObeliskDictionary.ForceVal.free 8 4) := by decide

def w_60_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_60_0 (i : Fin 16) : Bool := w_60_0_list.getD i.1 false
def w_60_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_60_1 (i : Fin 16) : Bool := w_60_1_list.getD i.1 false
def w_60_2 (x : Fin 16) : Bool := (xor true (w_60_0 x)) && (xor true (w_60_1 x))
def tgt_60_0_list : List Bool := [true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false]
def tgt_60_0 (i : Fin 16) : Bool := tgt_60_0_list.getD i.1 false
def out_60_0 (x : Fin 16) : Bool := (xor false (w_60_2 x))
theorem j_60_build_target_0 : out_60_0 = tgt_60_0 := checkBoolEq_sound rfl

def bw_61_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def bw_61_0 (i : Fin 16) : Bool := bw_61_0_list.getD i.1 false
def bw_61_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def bw_61_1 (i : Fin 16) : Bool := bw_61_1_list.getD i.1 false
def ftgt_61_list : List Bool := [true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false]
def ftgt_61 (i : Fin 16) : Bool := ftgt_61_list.getD i.1 false
inductive Bank_61 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_61 bw_61_0
  | w1 : Bank_61 bw_61_1
def cancelS_61 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨1, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨3, by decide⟩ : Fin 16)]
theorem j_61_build0_refuted : ¬ InAffine Bank_61 ftgt_61 := by
  apply cancellation_refutes_free_build cancelS_61 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def fw_62_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_62 (i : Fin 16) : Nat := fw_62_list.getD i.1 0
def fq_62_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_62 (i : Fin 16) : Bool := fq_62_list.getD i.1 false
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 1 fq_62 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_63_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_63 (i : Fin 16) : Nat := fw_63_list.getD i.1 0
def fq_63_list : List Bool := [false, false, true, true, true, true, false, false, true, true, false, false, false, false, true, true]
def fq_63 (i : Fin 16) : Bool := fq_63_list.getD i.1 false
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 1 fq_63 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_64_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_64 (i : Fin 16) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [false, true, false, true, true, false, true, false, true, false, true, false, false, true, false, true]
def fq_64 (i : Fin 16) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 1 fq_64 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_65_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
def fw_65 (i : Fin 16) : Nat := fw_65_list.getD i.1 0
def fq_65_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def fq_65 (i : Fin 16) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 1 fq_65 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_66_list : List Nat := [0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def fw_66 (i : Fin 16) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def fq_66 (i : Fin 16) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 1 fq_66 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_67_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def fw_67 (i : Fin 16) : Nat := fw_67_list.getD i.1 0
def fq_67_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def fq_67 (i : Fin 16) : Bool := fq_67_list.getD i.1 false
theorem j_67_force_checked : ObeliskDictionary.evalForce fw_67 1 fq_67 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_68_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def fw_68 (i : Fin 16) : Nat := fw_68_list.getD i.1 0
def fq_68_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def fq_68 (i : Fin 16) : Bool := fq_68_list.getD i.1 false
theorem j_68_force_checked : ObeliskDictionary.evalForce fw_68 1 fq_68 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def r_69_list : List Nat := [0, 1, 2, 3, 3, 2, 1, 0, 3, 2, 1, 0, 0, 1, 2, 3]
def r_69 (i : Fin 16) : Nat := r_69_list.getD i.1 0
def q_69_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_69 (i : Fin 16) : Nat := q_69_list.getD i.1 0
theorem j_69_covers_proved : ObeliskUnified.Covers r_69 q_69 := (fibre_iff r_69 q_69).mp (checkFibre_sound rfl)

def r_70_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1]
def r_70 (i : Fin 16) : Nat := r_70_list.getD i.1 0
def q_70_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_70 (i : Fin 16) : Nat := q_70_list.getD i.1 0
theorem j_70_covers_refuted : ¬ ObeliskUnified.Covers r_70 q_70 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_70 q_70).mpr h)

def r_71_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1]
def r_71 (i : Fin 16) : Nat := r_71_list.getD i.1 0
def q_71_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_71 (i : Fin 16) : Nat := q_71_list.getD i.1 0
theorem j_71_covers_refuted : ¬ ObeliskUnified.Covers r_71 q_71 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_71 q_71).mpr h)

def r_72_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3]
def r_72 (i : Fin 16) : Nat := r_72_list.getD i.1 0
def q_72_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_72 (i : Fin 16) : Nat := q_72_list.getD i.1 0
theorem j_72_covers_refuted : ¬ ObeliskUnified.Covers r_72 q_72 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_72 q_72).mpr h)

def r_73_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3]
def r_73 (i : Fin 16) : Nat := r_73_list.getD i.1 0
def q_73_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_73 (i : Fin 16) : Nat := q_73_list.getD i.1 0
theorem j_73_covers_refuted : ¬ ObeliskUnified.Covers r_73 q_73 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_73 q_73).mpr h)

def r_74_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 2, 2, 3, 3, 0, 0, 1, 1]
def r_74 (i : Fin 16) : Nat := r_74_list.getD i.1 0
def q_74_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def q_74 (i : Fin 16) : Nat := q_74_list.getD i.1 0
theorem j_74_covers_proved : ObeliskUnified.Covers r_74 q_74 := (fibre_iff r_74 q_74).mp (checkFibre_sound rfl)

def r_75_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3, 2, 3, 2, 3, 0, 1, 0, 1]
def r_75 (i : Fin 16) : Nat := r_75_list.getD i.1 0
def q_75_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def q_75 (i : Fin 16) : Nat := q_75_list.getD i.1 0
theorem j_75_covers_proved : ObeliskUnified.Covers r_75 q_75 := (fibre_iff r_75 q_75).mp (checkFibre_sound rfl)

def w_76_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_76_0 (i : Fin 16) : Bool := w_76_0_list.getD i.1 false
def w_76_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_76_1 (i : Fin 16) : Bool := w_76_1_list.getD i.1 false
def w_76_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_76_2 (i : Fin 16) : Bool := w_76_2_list.getD i.1 false
def tgt_76_0_list : List Bool := [false, false, true, true, true, true, false, false, true, true, false, false, false, false, true, true]
def tgt_76_0 (i : Fin 16) : Bool := tgt_76_0_list.getD i.1 false
def out_76_0 (x : Fin 16) : Bool := (xor (xor (xor false (w_76_0 x)) (w_76_1 x)) (w_76_2 x))
theorem j_76_build_target_0 : out_76_0 = tgt_76_0 := checkBoolEq_sound rfl

def w_77_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_77_0 (i : Fin 16) : Bool := w_77_0_list.getD i.1 false
def w_77_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_77_1 (i : Fin 16) : Bool := w_77_1_list.getD i.1 false
def w_77_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_77_2 (i : Fin 16) : Bool := w_77_2_list.getD i.1 false
def tgt_77_0_list : List Bool := [false, true, false, true, true, false, true, false, true, false, true, false, false, true, false, true]
def tgt_77_0 (i : Fin 16) : Bool := tgt_77_0_list.getD i.1 false
def out_77_0 (x : Fin 16) : Bool := (xor (xor (xor false (w_77_0 x)) (w_77_1 x)) (w_77_2 x))
theorem j_77_build_target_0 : out_77_0 = tgt_77_0 := checkBoolEq_sound rfl

#print axioms j_0_force_checked
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
#print axioms j_13_covers_proved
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
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_force_checked
#print axioms j_49_force_checked
#print axioms j_50_force_checked
#print axioms j_51_force_checked
#print axioms j_52_force_checked
#print axioms j_53_force_checked
#print axioms j_54_force_checked
#print axioms j_55_force_checked
#print axioms j_56_force_checked
#print axioms j_57_force_checked
#print axioms j_58_force_checked
#print axioms j_59_force_checked
#print axioms j_60_build_target_0
#print axioms j_61_build0_refuted
#print axioms j_62_force_checked
#print axioms j_63_force_checked
#print axioms j_64_force_checked
#print axioms j_65_force_checked
#print axioms j_66_force_checked
#print axioms j_67_force_checked
#print axioms j_68_force_checked
#print axioms j_69_covers_proved
#print axioms j_70_covers_refuted
#print axioms j_71_covers_refuted
#print axioms j_72_covers_refuted
#print axioms j_73_covers_refuted
#print axioms j_74_covers_proved
#print axioms j_75_covers_proved
#print axioms j_76_build_target_0
#print axioms j_77_build_target_0
end Cert_Glue
