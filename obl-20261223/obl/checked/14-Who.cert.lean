import ForceDictionary
set_option autoImplicit false
namespace Cert_Who
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 1, 1, 1, 2, 2, 2]
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 0, 1, 2, 0, 1, 2]
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 0, 1, 1, 0, 1, 1]
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 0, 0]
def fw_2 (i : Fin 9) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, false, false, false, false, false, false]
def fq_2 (i : Fin 9) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 0, 0]
def fw_3 (i : Fin 9) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, true, false, false, true, false, false]
def fq_3 (i : Fin 9) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 0, 0]
def fw_4 (i : Fin 9) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, true, true, false, false, true, false, false]
def fq_4 (i : Fin 9) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 9) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 9) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, true, false, false, false, false, false, false]
def fq_6 (i : Fin 9) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_7_list : List Nat := [0, 1, 1, 0, 1, 1, 0, 1, 1]
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, true, false, false, true, false, false]
def fq_7 (i : Fin 9) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_8_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1]
def fw_8 (i : Fin 9) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, true, true, false, true, true]
def fq_8 (i : Fin 9) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := [0, 1, 1, 2, 3, 3, 2, 3, 3]
def r_9 (i : Fin 9) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 2, 0, 0, 2, 0, 0]
def q_9 (i : Fin 9) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 0, 0, 1, 1, 1, 2, 2, 2]
def r_10 (i : Fin 9) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 1, 0, 0, 1, 0, 0]
def q_10 (i : Fin 9) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 9)) (y := (⟨4, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 2, 0, 1, 2, 0, 1, 2]
def r_11 (i : Fin 9) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 1, 0, 0, 1, 0, 0]
def q_11 (i : Fin 9) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 9) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 9) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 9) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 9) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_14_list : List Nat := [0, 1, 1, 2, 3, 3, 4, 5, 5]
def r_14 (i : Fin 9) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_14 (i : Fin 9) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1, 0]
def fw_15 (i : Fin 9) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true, false, true, true, false, false, false, false]
def fq_15 (i : Fin 9) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1, 0]
def fw_16 (i : Fin 9) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, false, true, false, false, false, true, false, true]
def fq_16 (i : Fin 9) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1, 0]
def fw_17 (i : Fin 9) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, true, true, true, false, false, true, false, false]
def fq_17 (i : Fin 9) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_covers_proved
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
end Cert_Who
