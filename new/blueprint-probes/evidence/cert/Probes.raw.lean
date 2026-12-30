import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Probes
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 1, 2]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 1, 2]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 1, 2]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 2]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 1, 2]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 3]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := [0, 1, 1, 0]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, true, true]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false]
def fq_5 (i : Fin 4) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_6_list : List Nat := [0, 0, 0, 0]
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 0, 1]
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := [1, 0, 1, 0]
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, true, false]
def fq_7 (i : Fin 4) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_8_list : List Nat := [1, 0, 1, 0]
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, true, true]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_9_list : List Nat := [0, 1, 0, 1]
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, true, true, false]
def fq_9 (i : Fin 4) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 3 1) := by decide

def fw_10_list : List Nat := [0, 1, 0, 1]
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, true, true]
def fq_10 (i : Fin 4) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_11_list : List Nat := [0, 0, 1, 0]
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, true, true]
def fq_11 (i : Fin 4) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_12_list : List Nat := [0, 1, 0, 0]
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, true, true]
def fq_12 (i : Fin 4) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_13_list : List Nat := [0, 1, 2, 3]
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 1, 2, 3]
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def r_14_list : List Nat := [0, 1, 1, 0]
def r_14 (i : Fin 4) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 1, 0, 1]
def q_14 (i : Fin 4) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := [0, 0, 1, 1]
def r_15 (i : Fin 4) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := [0, 1, 0, 1]
def q_15 (i : Fin 4) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_proved
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
end Cert_Probes
