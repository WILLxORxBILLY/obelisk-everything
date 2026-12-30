import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Arms
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 8, 9, 9]
def r_0 (i : Fin 46) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 2, 2, 3, 3, 3, 4, 5, 0, 1, 0, 2, 2, 3, 3, 3, 4, 5, 5, 0, 1, 0, 2, 2, 3, 3, 3, 3, 4, 4, 5, 0, 1, 0, 2, 2, 3, 3, 3, 3, 4, 4, 5, 5]
def q_0 (i : Fin 46) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 10]
def r_1 (i : Fin 46) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7, 4, 7, 5, 0, 0, 1, 1, 2, 2, 3, 4, 7, 4, 7, 5, 6]
def q_1 (i : Fin 46) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 0, 2, 2, 3, 3, 4, 5, 6, 0, 1, 0, 2, 2, 3, 3, 4, 5, 6, 6, 0, 1, 0, 2, 2, 3, 3, 4, 4, 5, 5, 6, 0, 1, 0, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6]
def r_2 (i : Fin 46) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7, 4, 7, 5, 0, 0, 1, 1, 2, 2, 3, 4, 7, 4, 7, 5, 6]
def q_2 (i : Fin 46) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 46)) (y := (⟨2, by decide⟩ : Fin 46)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 8, 9, 9]
def r_3 (i : Fin 46) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_3 (i : Fin 46) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨7, by decide⟩ : Fin 46)) (y := (⟨29, by decide⟩ : Fin 46)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 10]
def r_4 (i : Fin 46) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_4 (i : Fin 46) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 46)) (y := (⟨21, by decide⟩ : Fin 46)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 0, 1, 2, 3, 4, 5, 6, 7, 11, 8, 12, 9, 10]
def r_5 (i : Fin 46) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def q_5 (i : Fin 46) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 46)) (y := (⟨10, by decide⟩ : Fin 46)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 46) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 46) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 10) := by decide

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_force_checked
end Cert_Arms
