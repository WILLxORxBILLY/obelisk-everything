import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Pack
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_0 (i : Fin 24) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, true, true]
def fq_0 (i : Fin 24) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_1 (i : Fin 24) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_1 (i : Fin 24) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]
def fw_2 (i : Fin 24) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, true]
def fq_2 (i : Fin 24) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]
def fw_3 (i : Fin 24) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, true]
def fq_3 (i : Fin 24) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def r_4 (i : Fin 24) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]
def q_4 (i : Fin 24) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 24)) (y := (⟨5, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 1, 0, 1, 0, 2]
def r_5 (i : Fin 24) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 1, 0, 2, 0, 0, 1, 0, 1, 1, 0, 2, 0, 0, 1, 0, 1, 1, 0, 1, 0, 2, 0]
def q_5 (i : Fin 24) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨2, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 0, 1, 2, 3, 4, 5, 0, 1, 0, 1, 2, 3, 2, 3, 4, 5]
def r_6 (i : Fin 24) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 1, 0, 2, 3, 0, 1, 0, 1, 1, 0, 2, 3, 0, 1, 0, 1, 1, 0, 1, 0, 2, 3]
def q_6 (i : Fin 24) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]
def r_7 (i : Fin 24) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 4, 4, 2, 2]
def q_7 (i : Fin 24) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 1, 0, 1, 2, 3, 4, 5, 4, 5, 6, 7, 6, 8, 9, 10, 9, 10, 11, 12, 11, 12, 13, 14]
def r_8 (i : Fin 24) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 4, 4, 2, 2]
def q_8 (i : Fin 24) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨2, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 6, 7, 8, 9, 10, 11, 12, 13, 12, 13, 14, 15, 14, 15, 16, 17]
def r_9 (i : Fin 24) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
def q_9 (i : Fin 24) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨6, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 6, 7, 5, 0, 1, 2, 3, 4, 6, 7, 8, 9, 5]
def r_10 (i : Fin 24) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 2, 2, 0, 0, 3, 3, 1, 1, 4, 4, 2, 2]
def q_10 (i : Fin 24) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 24)) (y := (⟨8, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
end Cert_Pack
