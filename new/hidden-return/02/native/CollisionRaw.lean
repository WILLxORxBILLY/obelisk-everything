import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Collision
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 6) := by decide

def fw_2_list : List Nat := [0, 0, 0, 1, 0, 0, 1, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 6 3) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_4 (i : Fin 8) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, true, true, true, true]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def r_7_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 1, 2, 3, 2, 3, 0, 1]
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2]
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
end Cert_Collision
