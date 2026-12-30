import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Route
open ObeliskFundamental

def fw_0_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_0 (i : Fin 32) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_0 (i : Fin 32) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_1_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_1 (i : Fin 32) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_1 (i : Fin 32) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 10 1) := by decide

def fw_2_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_2 (i : Fin 32) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_2 (i : Fin 32) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 20) := by decide

def fw_3_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_3 (i : Fin 32) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def fq_3 (i : Fin 32) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 1 10) := by decide

def fw_4_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_4 (i : Fin 32) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, true, true, true, true, false, false, true, true, true, true, false, false]
def fq_4 (i : Fin 32) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 1 10) := by decide

def r_5_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 4, 5, 4, 5, 0, 1, 2, 3, 4, 5, 6, 7]
def r_5 (i : Fin 32) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def q_5 (i : Fin 32) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3, 0, 1, 2, 3, 2, 3, 0, 1]
def r_6 (i : Fin 32) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def q_6 (i : Fin 32) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3, 0, 1, 2, 3, 2, 3, 0, 1]
def r_7 (i : Fin 32) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0]
def q_7 (i : Fin 32) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 2, 2, 2, 2, 0, 0, 1, 1, 2, 2, 3, 3]
def r_8 (i : Fin 32) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def q_8 (i : Fin 32) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 32)) (y := (⟨1, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3, 0, 1, 2, 3, 2, 3, 0, 1]
def r_9 (i : Fin 32) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_9 (i : Fin 32) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 32)) (y := (⟨30, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 4, 5, 4, 5, 0, 1, 2, 3, 4, 5, 6, 7]
def r_10 (i : Fin 32) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_10 (i : Fin 32) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 32)) (y := (⟨16, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 4, 5, 4, 5, 0, 1, 2, 3, 4, 5, 6, 7]
def r_11 (i : Fin 32) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_11 (i : Fin 32) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 32)) (y := (⟨2, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def fw_12_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 32) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_12 (i : Fin 32) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_13_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 32) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_13 (i : Fin 32) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_14_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 32) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_14 (i : Fin 32) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_15_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 32) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_15 (i : Fin 32) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_16_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 32) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_16 (i : Fin 32) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.free 1 5) := by decide

def fw_17_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 32) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_17 (i : Fin 32) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_18_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 32) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_18 (i : Fin 32) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_19_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 32) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_19 (i : Fin 32) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_20_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 32) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_20 (i : Fin 32) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_21_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 32) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_21 (i : Fin 32) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_22_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 32) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_22 (i : Fin 32) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_23_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 32) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_23 (i : Fin 32) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_24_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 32) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_24 (i : Fin 32) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 32) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_25 (i : Fin 32) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 32, fw_25 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_25 1 fq_25).mp (by decide)⟩

def r_26_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_26 (i : Fin 32) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_26 (i : Fin 32) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 32)) (y := (⟨3, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := [0, 1, 2, 3, 2, 3, 2, 3, 0, 0, 2, 2, 2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 2]
def r_27 (i : Fin 32) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_27 (i : Fin 32) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_proved : ObeliskUnified.Covers r_27 q_27 := (fibre_iff r_27 q_27).mp (checkFibre_sound rfl)

def fw_28_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_28 (i : Fin 32) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_28 (i : Fin 32) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_29 (i : Fin 32) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_29 (i : Fin 32) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_30_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_30 (i : Fin 32) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_30 (i : Fin 32) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_31_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_31 (i : Fin 32) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_31 (i : Fin 32) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_32 (i : Fin 32) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_32 (i : Fin 32) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.forcedTrue 9) := by decide

def fw_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_33 (i : Fin 32) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_33 (i : Fin 32) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedTrue 17) := by decide

def fw_34_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_34 (i : Fin 32) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_34 (i : Fin 32) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 25) := by decide

def fw_35_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_35 (i : Fin 32) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, true, false, true, false, false, true]
def fq_35 (i : Fin 32) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedTrue 9) := by decide

def fw_36_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_36 (i : Fin 32) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, true, false, true, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 32) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 9) := by decide

def fw_37_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 1]
def fw_37 (i : Fin 32) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_37 (i : Fin 32) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.free 10 9) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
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
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_covers_refuted
#print axioms j_27_covers_proved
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
end Cert_Route
