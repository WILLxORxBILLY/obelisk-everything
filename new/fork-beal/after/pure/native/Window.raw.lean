import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Window
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.free 14 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 14) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_3 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_3 1 fq_3).mp (by decide)⟩

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 15 0) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 14) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 15) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def r_8_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7]
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨12, by decide⟩ : Fin 16)) (y := (⟨14, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨14, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3]
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1]
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def fw_14_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, false, false, true, true]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, true, true, true, true]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_18_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, true, true, true, true]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 12) := by decide

def fw_19_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_20_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def r_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def r_21 (i : Fin 16) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_21 (i : Fin 16) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_22 (i : Fin 16) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_22 (i : Fin 16) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_refuted : ¬ ObeliskUnified.Covers r_22 q_22 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨14, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_22 q_22).mpr h)

def r_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_23 (i : Fin 16) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def q_23 (i : Fin 16) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_refuted : ¬ ObeliskUnified.Covers r_23 q_23 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨14, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_23 q_23).mpr h)

def r_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 3, 3]
def r_24 (i : Fin 16) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_24 (i : Fin 16) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_proved : ObeliskUnified.Covers r_24 q_24 := (fibre_iff r_24 q_24).mp (checkFibre_sound rfl)

def fw_25_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.free 13 0) := by decide

def fw_26_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 13) := by decide

def fw_27_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def fq_27 (i : Fin 16) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_28_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def fq_28 (i : Fin 16) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 13) := by decide

def fw_29_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def fw_29 (i : Fin 16) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, false, true, false, true]
def fq_29 (i : Fin 16) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedTrue 13) := by decide

def fw_30_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_30 (i : Fin 16) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_30 (i : Fin 16) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1]
def r_31 (i : Fin 16) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def q_31 (i : Fin 16) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_proved : ObeliskUnified.Covers r_31 q_31 := (fibre_iff r_31 q_31).mp (checkFibre_sound rfl)

def r_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1]
def r_32 (i : Fin 16) : Nat := r_32_list.getD i.1 0
def q_32_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_32 (i : Fin 16) : Nat := q_32_list.getD i.1 0
theorem j_32_covers_refuted : ¬ ObeliskUnified.Covers r_32 q_32 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨14, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_32 q_32).mpr h)

def r_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_33 (i : Fin 16) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0]
def q_33 (i : Fin 16) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨13, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def w_34_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_34_0 (i : Fin 16) : Bool := w_34_0_list.getD i.1 false
def w_34_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_34_1 (i : Fin 16) : Bool := w_34_1_list.getD i.1 false
def w_34_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_34_2 (i : Fin 16) : Bool := w_34_2_list.getD i.1 false
def w_34_3 (x : Fin 16) : Bool := (xor true (w_34_0 x)) && (xor true (w_34_1 x))
def tgt_34_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_34_0 (i : Fin 16) : Bool := tgt_34_0_list.getD i.1 false
def out_34_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_34_0 x)) (w_34_1 x)) (w_34_3 x))
theorem j_34_build_target_0 : out_34_0 = tgt_34_0 := checkBoolEq_sound rfl

def bw_35_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def bw_35_0 (i : Fin 16) : Bool := bw_35_0_list.getD i.1 false
def bw_35_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def bw_35_1 (i : Fin 16) : Bool := bw_35_1_list.getD i.1 false
def bw_35_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_35_2 (i : Fin 16) : Bool := bw_35_2_list.getD i.1 false
def ftgt_35_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def ftgt_35 (i : Fin 16) : Bool := ftgt_35_list.getD i.1 false
inductive Bank_35 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_35 bw_35_0
  | w1 : Bank_35 bw_35_1
  | w2 : Bank_35 bw_35_2
def cancelS_35 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨4, by decide⟩ : Fin 16), (⟨8, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16)]
theorem j_35_build0_refuted : ¬ InAffine Bank_35 ftgt_35 := by
  apply cancellation_refutes_free_build cancelS_35 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_36_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_36_0 (i : Fin 16) : Bool := w_36_0_list.getD i.1 false
def w_36_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_36_1 (i : Fin 16) : Bool := w_36_1_list.getD i.1 false
def w_36_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_36_2 (i : Fin 16) : Bool := w_36_2_list.getD i.1 false
def w_36_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_36_3 (i : Fin 16) : Bool := w_36_3_list.getD i.1 false
def w_36_4 (x : Fin 16) : Bool := (xor true (w_36_0 x)) && (xor true (w_36_1 x))
def w_36_5 (x : Fin 16) : Bool := (xor (xor (xor false (w_36_0 x)) (w_36_1 x)) (w_36_4 x)) && (xor true (w_36_2 x))
def tgt_36_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def tgt_36_0 (i : Fin 16) : Bool := tgt_36_0_list.getD i.1 false
def out_36_0 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor true (w_36_0 x)) (w_36_1 x)) (w_36_2 x)) (w_36_4 x)) (w_36_5 x))
theorem j_36_build_target_0 : out_36_0 = tgt_36_0 := checkBoolEq_sound rfl

def og_gens_37 : List Nat := [65535, 65280, 61680, 52428, 65535]
def og_aff_37 (c : Nat) : Nat := (List.range 5).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_37.getD i 0) else acc) 0
def og_in_ext_37 (g t : Nat) : Bool := (List.range 32).any (fun c => let base := og_aff_37 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_37 : Bool := (List.range 32).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_37 a) &&& (og_aff_37 b); ([16383] : List Nat).all (fun t => og_in_ext_37 g t)))
theorem j_37_build1_refuted : og_one_gate_feasible_37 = false := by decide

def w_38_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def w_38_0 (i : Fin 16) : Bool := w_38_0_list.getD i.1 false
def tgt_38_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]
def tgt_38_0 (i : Fin 16) : Bool := tgt_38_0_list.getD i.1 false
def out_38_0 (x : Fin 16) : Bool := (xor false (w_38_0 x))
theorem j_38_build_target_0 : out_38_0 = tgt_38_0 := checkBoolEq_sound rfl

def w_39_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def w_39_0 (i : Fin 16) : Bool := w_39_0_list.getD i.1 false
def w_39_1_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, false, false, true, true]
def w_39_1 (i : Fin 16) : Bool := w_39_1_list.getD i.1 false
def w_39_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, true, true, true, true]
def w_39_2 (i : Fin 16) : Bool := w_39_2_list.getD i.1 false
def w_39_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_39_3 (i : Fin 16) : Bool := w_39_3_list.getD i.1 false
def tgt_39_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_39_0 (i : Fin 16) : Bool := tgt_39_0_list.getD i.1 false
def out_39_0 (x : Fin 16) : Bool := (xor (xor false (w_39_0 x)) (w_39_1 x))
theorem j_39_build_target_0 : out_39_0 = tgt_39_0 := checkBoolEq_sound rfl

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_proved
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_covers_proved
#print axioms j_22_covers_refuted
#print axioms j_23_covers_refuted
#print axioms j_24_covers_proved
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_covers_proved
#print axioms j_32_covers_refuted
#print axioms j_33_covers_refuted
#print axioms j_34_build_target_0
#print axioms j_35_build0_refuted
#print axioms j_36_build_target_0
#print axioms j_37_build1_refuted
#print axioms j_38_build_target_0
#print axioms j_39_build_target_0
end Cert_Window
