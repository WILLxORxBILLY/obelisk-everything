import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Normal
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 1, 0]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 0, 1]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 0, 1, 1]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 1, 0]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 0, 1]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 1, 0]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 1, 0]
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 1, 1]
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := [0, 0, 0, 0]
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false]
def fq_6 (i : Fin 4) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0]
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false]
def fq_7 (i : Fin 4) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0]
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0]
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, true]
def fq_9 (i : Fin 4) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_9 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_9 1 fq_9).mp (by decide)⟩

def fw_10_list : List Nat := [1, 0, 0, 0]
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, true, true, false]
def fq_10 (i : Fin 4) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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

def fw_13_list : List Nat := [0, 1, 1, 0]
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, true]
def fq_13 (i : Fin 4) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_14_list : List Nat := [0, 1, 1, 0]
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, true]
def fq_14 (i : Fin 4) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_15_list : List Nat := [0, 1, 1, 0]
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, true, false]
def fq_15 (i : Fin 4) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 1]
def fw_16 (i : Fin 4) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, true, true]
def fq_16 (i : Fin 4) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_17_list : List Nat := [0, 0, 0, 1]
def fw_17 (i : Fin 4) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, true, false, true]
def fq_17 (i : Fin 4) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_18_list : List Nat := [0, 0, 1, 1]
def fw_18 (i : Fin 4) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, true, false, false]
def fq_18 (i : Fin 4) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def r_19_list : List Nat := [0, 0, 1, 2]
def r_19 (i : Fin 4) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := [0, 1, 0, 1]
def q_19 (i : Fin 4) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def r_20_list : List Nat := [0, 1, 2, 3]
def r_20 (i : Fin 4) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := [0, 0, 0, 1]
def q_20 (i : Fin 4) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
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
#print axioms j_19_covers_refuted
#print axioms j_20_covers_proved
end Cert_Normal
