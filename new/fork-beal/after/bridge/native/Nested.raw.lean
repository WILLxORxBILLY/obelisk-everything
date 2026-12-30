import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Nested
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 1, 1, 0, 1]
def fw_0 (i : Fin 24) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_0 (i : Fin 24) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1]
def fw_1 (i : Fin 24) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_1 (i : Fin 24) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
def fw_2 (i : Fin 24) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_2 (i : Fin 24) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
def fw_3 (i : Fin 24) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_3 (i : Fin 24) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_4 (i : Fin 24) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_4 (i : Fin 24) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_5 (i : Fin 24) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_5 (i : Fin 24) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 23) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_6 (i : Fin 24) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_6 (i : Fin 24) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_7 (i : Fin 24) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_7 (i : Fin 24) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 23) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_8 (i : Fin 24) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_8 (i : Fin 24) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_9 (i : Fin 24) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_9 (i : Fin 24) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 23) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_10 (i : Fin 24) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true]
def fq_10 (i : Fin 24) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_11 (i : Fin 24) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def fq_11 (i : Fin 24) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_12 (i : Fin 24) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_12 (i : Fin 24) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_13 (i : Fin 24) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_13 (i : Fin 24) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_14 (i : Fin 24) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_14 (i : Fin 24) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 8) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_15 (i : Fin 24) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_15 (i : Fin 24) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_16 (i : Fin 24) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_16 (i : Fin 24) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 16) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_17 (i : Fin 24) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_17 (i : Fin 24) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_18 (i : Fin 24) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_18 (i : Fin 24) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 16) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 24) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_19 (i : Fin 24) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 24, fw_19 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_19 1 fq_19).mp (by decide)⟩

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 24) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_20 (i : Fin 24) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 24, fw_20 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_20 1 fq_20).mp (by decide)⟩

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 24) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_21 (i : Fin 24) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 8) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 24) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_22 (i : Fin 24) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def r_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_23 (i : Fin 24) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_23 (i : Fin 24) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_refuted : ¬ ObeliskUnified.Covers r_23 q_23 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_23 q_23).mpr h)

def r_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_24 (i : Fin 24) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def q_24 (i : Fin 24) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_refuted : ¬ ObeliskUnified.Covers r_24 q_24 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_24 q_24).mpr h)

def r_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_25 (i : Fin 24) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_25 (i : Fin 24) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨16, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

def r_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_26 (i : Fin 24) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_26 (i : Fin 24) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_27 (i : Fin 24) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_27 (i : Fin 24) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨16, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def w_28_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_28_0 (i : Fin 24) : Bool := w_28_0_list.getD i.1 false
def tgt_28_0_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def tgt_28_0 (i : Fin 24) : Bool := tgt_28_0_list.getD i.1 false
def out_28_0 (x : Fin 24) : Bool := (xor true (w_28_0 x))
theorem j_28_build_target_0 : out_28_0 = tgt_28_0 := checkBoolEq_sound rfl

def r_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def r_29 (i : Fin 24) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_29 (i : Fin 24) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_proved : ObeliskUnified.Covers r_29 q_29 := (fibre_iff r_29 q_29).mp (checkFibre_sound rfl)

def r_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_30 (i : Fin 24) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_30 (i : Fin 24) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_refuted : ¬ ObeliskUnified.Covers r_30 q_30 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_30 q_30).mpr h)

def fw_31_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_31 (i : Fin 24) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_31 (i : Fin 24) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_32 (i : Fin 24) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 24) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_33_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_33 (i : Fin 24) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_33 (i : Fin 24) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.free 8 16) := by decide

def w_34_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_34_0 (i : Fin 24) : Bool := w_34_0_list.getD i.1 false
def w_34_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_34_1 (i : Fin 24) : Bool := w_34_1_list.getD i.1 false
def tgt_34_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def tgt_34_0 (i : Fin 24) : Bool := tgt_34_0_list.getD i.1 false
def out_34_0 (x : Fin 24) : Bool := (xor false (w_34_1 x))
theorem j_34_build_target_0 : out_34_0 = tgt_34_0 := checkBoolEq_sound rfl

def w_35_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_35_0 (i : Fin 24) : Bool := w_35_0_list.getD i.1 false
def w_35_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_35_1 (i : Fin 24) : Bool := w_35_1_list.getD i.1 false
def tgt_35_0_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def tgt_35_0 (i : Fin 24) : Bool := tgt_35_0_list.getD i.1 false
def out_35_0 (x : Fin 24) : Bool := (xor true (w_35_0 x))
theorem j_35_build_target_0 : out_35_0 = tgt_35_0 := checkBoolEq_sound rfl

def w_36_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_36_0 (i : Fin 24) : Bool := w_36_0_list.getD i.1 false
def w_36_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_36_1 (i : Fin 24) : Bool := w_36_1_list.getD i.1 false
def tgt_36_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def tgt_36_0 (i : Fin 24) : Bool := tgt_36_0_list.getD i.1 false
def out_36_0 (x : Fin 24) : Bool := (xor (xor false (w_36_0 x)) (w_36_1 x))
theorem j_36_build_target_0 : out_36_0 = tgt_36_0 := checkBoolEq_sound rfl

def fw_37_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_37 (i : Fin 24) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_37 (i : Fin 24) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_38 (i : Fin 24) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_38 (i : Fin 24) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = (ObeliskDictionary.ForceVal.forcedFalse 16) := by decide

def fw_39_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_39 (i : Fin 24) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_39 (i : Fin 24) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 1 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_40_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_40 (i : Fin 24) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_40 (i : Fin 24) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_41_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_41 (i : Fin 24) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_41 (i : Fin 24) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = (ObeliskDictionary.ForceVal.forcedFalse 16) := by decide

def fw_42_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_42 (i : Fin 24) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_42 (i : Fin 24) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 1 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_43_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_43 (i : Fin 24) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_43 (i : Fin 24) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 1 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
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
#print axioms j_23_covers_refuted
#print axioms j_24_covers_refuted
#print axioms j_25_covers_refuted
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_build_target_0
#print axioms j_29_covers_proved
#print axioms j_30_covers_refuted
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_build_target_0
#print axioms j_35_build_target_0
#print axioms j_36_build_target_0
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
end Cert_Nested
