import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Journal
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
def r_0 (i : Fin 27) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 1, 0, 3, 2, 3, 0, 1, 0, 3, 0, 1, 2, 3, 2, 1, 2, 3, 0, 3, 2, 1, 0, 1, 2]
def q_0 (i : Fin 27) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7, 8, 8, 8]
def r_1 (i : Fin 27) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def q_1 (i : Fin 27) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 27)) (y := (⟨1, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 1, 1, 3, 2, 3, 2, 1, 1, 3, 1, 1, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 2, 3, 2]
def r_2 (i : Fin 27) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def q_2 (i : Fin 27) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 27)) (y := (⟨4, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 1, 3, 4, 2, 4, 5, 1, 3, 4, 3, 6, 7, 4, 7, 8, 2, 4, 5, 4, 7, 8, 5, 8, 9]
def r_3 (i : Fin 27) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 1, 0, 3, 2, 3, 0, 1, 0, 3, 0, 1, 2, 3, 2, 1, 2, 3, 0, 3, 2, 1, 0, 1, 2]
def q_3 (i : Fin 27) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 2, 1, 3, 4, 2, 4, 5, 1, 3, 4, 3, 6, 7, 4, 7, 8, 2, 4, 5, 4, 7, 8, 5, 8, 9]
def r_4 (i : Fin 27) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def q_4 (i : Fin 27) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 27)) (y := (⟨9, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 2, 1, 0, 3, 2, 3, 0, 1, 0, 3, 0, 1, 2, 3, 2, 1, 2, 3, 0, 3, 2, 1, 0, 1, 2]
def r_5 (i : Fin 27) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_5 (i : Fin 27) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 27)) (y := (⟨4, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 1, 1, 3, 2, 3, 2, 1, 1, 3, 1, 1, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 2, 3, 2]
def r_6 (i : Fin 27) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_6 (i : Fin 27) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := [0, 1, 2, 1, 0, 3, 2, 3, 0, 1, 0, 3, 0, 1, 2, 3, 2, 1, 2, 3, 0, 3, 2, 1, 0, 1, 2]
def r_7 (i : Fin 27) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def q_7 (i : Fin 27) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
def r_8 (i : Fin 27) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 2, 1, 0, 3, 2, 3, 0, 1, 0, 3, 0, 1, 2, 3, 2, 1, 2, 3, 0, 3, 2, 1, 0, 1, 2]
def q_8 (i : Fin 27) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 27)) (y := (⟨2, by decide⟩ : Fin 27)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
end Cert_Journal
