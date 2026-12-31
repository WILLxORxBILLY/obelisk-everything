import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Choose
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def fw_0_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 32) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 32) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_1_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 32) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_1 (i : Fin 32) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_2_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 32) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 32) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 32) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_3 (i : Fin 32) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 32) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 32) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_5_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 32) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 32) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_6_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_6 (i : Fin 32) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_6 (i : Fin 32) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_7 (i : Fin 32) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_7 (i : Fin 32) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_8 (i : Fin 32) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_8 (i : Fin 32) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_9_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_9 (i : Fin 32) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_9 (i : Fin 32) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 32, fw_9 i ≠ 0) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_9 0 fq_9).mp (by decide)⟩

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_10 (i : Fin 32) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, true, false, false, false, true, false, true, false, true, false, true, false, true, false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_10 (i : Fin 32) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 24) := by decide

def r_11_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3, 2, 3, 2, 3, 2, 3, 2, 3, 1, 1, 3, 3, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3]
def r_11 (i : Fin 32) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_11 (i : Fin 32) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 32)) (y := (⟨18, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 0, 0, 1, 2, 2, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3, 0, 0, 1, 1, 2, 2, 3, 3, 1, 1, 1, 1, 3, 3, 3, 3]
def r_12 (i : Fin 32) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def q_12 (i : Fin 32) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 32)) (y := (⟨9, by decide⟩ : Fin 32)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 2, 2, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def r_13 (i : Fin 32) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_13 (i : Fin 32) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def r_14_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 2, 0, 2, 0, 2, 0, 2, 0, 0, 1, 1, 0, 0, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2]
def r_14 (i : Fin 32) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_14 (i : Fin 32) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 8, 9, 10, 11, 8, 9, 10, 11, 12, 13, 14, 15, 12, 13, 14, 15]
def r_15 (i : Fin 32) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 2, 0, 2, 0, 2, 0, 2, 0, 0, 3, 3, 0, 0, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4]
def q_15 (i : Fin 32) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

#print axioms modelD_valid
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
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_proved
#print axioms j_14_covers_proved
#print axioms j_15_covers_proved
end Cert_Choose
