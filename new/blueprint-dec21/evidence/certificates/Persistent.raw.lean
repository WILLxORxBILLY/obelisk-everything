import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Persistent
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 9) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, true, true, true]
def fq_0 (i : Fin 9) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.free 3 6) := by decide

def fw_1_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 9) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, true, true, true]
def fq_1 (i : Fin 9) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 9) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, true, true, true, true, true, true]
def fq_2 (i : Fin 9) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 9, fw_2 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_2 1 fq_2).mp (by decide)⟩

def fw_3_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 9) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true, true, true, true]
def fq_3 (i : Fin 9) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_4_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 9) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, false, false, false, true, false, false, false, true]
def fq_4 (i : Fin 9) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 3 4) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 9) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, true, true, true, true, true, true]
def fq_5 (i : Fin 9) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_6_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, true, true, true, true, true, true]
def fq_6 (i : Fin 9) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_7_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, true, true, true]
def fq_7 (i : Fin 9) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 3 6) := by decide

def r_8_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def r_8 (i : Fin 9) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 1]
def q_8 (i : Fin 9) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 9)) (y := (⟨6, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 0, 0, 1, 1, 1, 2, 2, 2]
def r_9 (i : Fin 9) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 1]
def q_9 (i : Fin 9) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 1, 0]
def fw_10 (i : Fin 9) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, true, true, true]
def fq_10 (i : Fin 9) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 5 6) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_11 (i : Fin 9) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, true, true, true]
def fq_11 (i : Fin 9) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 6) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_12 (i : Fin 9) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true, true, false, true, true, false, true, true]
def fq_12 (i : Fin 9) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 6) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_Persistent
