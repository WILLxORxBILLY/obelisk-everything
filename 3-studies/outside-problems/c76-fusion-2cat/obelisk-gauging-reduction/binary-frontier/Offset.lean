import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Offset
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 3, 3, 0, 0, 5, 6, 6, 5, 5, 6, 6, 5, 0, 0, 3, 3, 0, 0, 9, 10, 10, 9, 15, 12, 12, 15, 15, 12, 12, 9, 10, 10, 9, 9, 10, 10, 9, 12, 12, 15, 15, 12, 12, 15, 9, 10, 10, 9, 0, 0, 3, 3, 0, 0, 5, 6, 6, 5, 5, 6, 6, 5, 0, 0, 3, 3, 0, 0]
def r_0 (i : Fin 70) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_0 (i : Fin 70) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨24, by decide⟩ : Fin 70)) (y := (⟨27, by decide⟩ : Fin 70)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 2, 1, 0, 3, 4, 5, 6, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0, 7, 8, 9, 10, 11, 12, 13, 14, 14, 13, 12, 7, 8, 9, 10, 10, 9, 8, 7, 12, 13, 14, 14, 13, 12, 11, 10, 9, 8, 7, 0, 1, 2, 2, 1, 0, 3, 4, 5, 6, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0]
def r_1 (i : Fin 70) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_1 (i : Fin 70) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨27, by decide⟩ : Fin 70)) (y := (⟨28, by decide⟩ : Fin 70)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 0, 1, 4, 5, 6, 4, 4, 6, 5, 4, 1, 0, 3, 2, 1, 0, 7, 8, 9, 7, 10, 11, 12, 13, 10, 11, 12, 14, 9, 8, 14, 14, 8, 9, 14, 12, 11, 10, 13, 12, 11, 10, 7, 9, 8, 7, 0, 1, 2, 3, 0, 1, 4, 5, 6, 4, 4, 6, 5, 4, 1, 0, 3, 2, 1, 0]
def r_2 (i : Fin 70) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_2 (i : Fin 70) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨24, by decide⟩ : Fin 70)) (y := (⟨28, by decide⟩ : Fin 70)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
def r_3 (i : Fin 70) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_3 (i : Fin 70) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
end Cert_Offset
