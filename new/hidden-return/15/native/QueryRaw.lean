import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Query
open ObeliskFundamental

def r_0_list : List Nat := [10, 21, 0, 18, 3, 15, 5, 12, 8, 20, 1, 17, 4, 14, 6, 19, 2, 11, 9, 13, 7, 16]
def r_0 (i : Fin 22) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [11, 21, 0, 20, 1, 19, 2, 18, 4, 17, 5, 16, 6, 15, 7, 14, 8, 13, 9, 12, 10, 3]
def q_0 (i : Fin 22) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [4, 4, 4, 8, 0, 4, 4, 6, 2, 4, 4, 7, 1, 4, 4, 4, 4, 5, 3, 4, 4, 4]
def r_1 (i : Fin 22) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [11, 21, 0, 20, 1, 19, 2, 18, 4, 17, 5, 16, 6, 15, 7, 14, 8, 13, 9, 12, 10, 3]
def q_1 (i : Fin 22) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 22)) (y := (⟨1, by decide⟩ : Fin 22)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [4, 4, 4, 8, 0, 4, 4, 6, 2, 4, 4, 7, 1, 4, 4, 4, 4, 5, 3, 4, 4, 4]
def r_2 (i : Fin 22) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 1, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 1, 1, 1]
def q_2 (i : Fin 22) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [1, 1, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 1, 1, 1]
def r_3 (i : Fin 22) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [1, 1, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 1, 1, 1]
def q_3 (i : Fin 22) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [3, 3, 3, 5, 1, 3, 3, 4, 2, 3, 3, 6, 0, 3, 3, 3, 3, 5, 1, 3, 3, 3]
def r_4 (i : Fin 22) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [1, 1, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 1, 1, 1]
def q_4 (i : Fin 22) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 22)) (y := (⟨17, by decide⟩ : Fin 22)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [4, 4, 4, 8, 0, 4, 4, 6, 2, 4, 4, 7, 1, 4, 4, 4, 4, 5, 3, 4, 4, 4]
def r_5 (i : Fin 22) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [4, 8, 0, 4, 4, 7, 1, 4, 4, 8, 0, 4, 4, 5, 3, 6, 2, 4, 4, 4, 4, 4]
def q_5 (i : Fin 22) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 22)) (y := (⟨1, by decide⟩ : Fin 22)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [4, 4, 4, 8, 0, 4, 4, 6, 2, 4, 4, 7, 1, 4, 4, 4, 4, 5, 3, 4, 4, 4]
def r_6 (i : Fin 22) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [5, 5, 5, 9, 0, 5, 5, 7, 2, 5, 5, 8, 1, 5, 5, 5, 5, 6, 3, 5, 5, 4]
def q_6 (i : Fin 22) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 22)) (y := (⟨21, by decide⟩ : Fin 22)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [10, 21, 0, 18, 3, 15, 5, 12, 8, 20, 1, 17, 4, 14, 6, 19, 2, 11, 9, 13, 7, 16]
def r_7 (i : Fin 22) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [5, 5, 5, 9, 0, 5, 5, 7, 2, 5, 5, 8, 1, 5, 5, 5, 5, 6, 3, 5, 5, 4]
def q_7 (i : Fin 22) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
end Cert_Query
