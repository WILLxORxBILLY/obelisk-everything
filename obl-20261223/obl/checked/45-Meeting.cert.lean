import ForceDictionary
set_option autoImplicit false
namespace Cert_Meeting
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 1, 3, 4, 2, 4, 5, 6, 7, 6, 8, 9, 8, 10, 11, 10, 2, 1, 0, 4, 3, 1, 5, 4, 2, 6, 8, 10, 7, 9, 11, 6, 8, 10, 12, 13, 12, 13, 14, 13, 12, 13, 12, 10, 8, 6, 11, 9, 7, 10, 8, 6, 2, 4, 5, 1, 3, 4, 0, 1, 2, 10, 11, 10, 8, 9, 8, 6, 7, 6, 5, 4, 2, 4, 3, 1, 2, 1, 0]
def r_0 (i : Fin 81) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 4, 1, 0, 1, 4, 1, 0, 1, 0, 1, 1, 0, 1, 1, 0, 1, 4, 1, 0, 1, 0, 1, 0, 1, 4, 1, 1, 1, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 4, 1, 0, 1, 0, 1, 0, 1, 4, 1, 0, 1, 1, 0, 1, 1, 0, 1, 0, 1, 4, 1, 0, 1, 4, 1, 0]
def q_0 (i : Fin 81) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 1, 3, 4, 2, 4, 5, 6, 7, 6, 8, 9, 8, 10, 11, 10, 2, 1, 0, 4, 3, 1, 5, 4, 2, 6, 8, 10, 7, 9, 11, 6, 8, 10, 12, 13, 12, 13, 14, 13, 12, 13, 12, 10, 8, 6, 11, 9, 7, 10, 8, 6, 2, 4, 5, 1, 3, 4, 0, 1, 2, 10, 11, 10, 8, 9, 8, 6, 7, 6, 5, 4, 2, 4, 3, 1, 2, 1, 0]
def r_1 (i : Fin 81) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 1, 3, 1, 2, 1, 0, 1, 3, 1, 4, 5, 4, 1, 3, 1, 2, 1, 0, 1, 3, 1, 0, 1, 2, 1, 4, 1, 3, 5, 3, 1, 4, 1, 3, 5, 3, 5, 6, 5, 3, 5, 3, 1, 4, 1, 3, 5, 3, 1, 4, 1, 2, 1, 0, 1, 3, 1, 0, 1, 2, 1, 3, 1, 4, 5, 4, 1, 3, 1, 0, 1, 2, 1, 3, 1, 2, 1, 0]
def q_1 (i : Fin 81) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 2, 6, 7, 8, 9, 10, 11, 12, 11, 13, 14, 15, 2, 16, 17, 18, 19, 20, 21, 22, 2, 23, 11, 24, 25, 26, 27, 28, 11, 29, 30, 31, 32, 33, 34, 33, 32, 31, 30, 29, 11, 28, 27, 26, 25, 24, 11, 23, 2, 22, 21, 20, 19, 18, 17, 16, 2, 15, 14, 13, 11, 12, 11, 10, 9, 8, 7, 6, 2, 5, 4, 3, 2, 1, 0]
def r_2 (i : Fin 81) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [2, 1, 0, 3, 2, 1, 4, 3, 2, 3, 2, 1, 3, 2, 1, 3, 2, 1, 4, 3, 2, 3, 2, 1, 2, 1, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 2, 2, 2, 1, 1, 1, 0, 1, 2, 1, 2, 3, 2, 3, 4, 1, 2, 3, 1, 2, 3, 1, 2, 3, 2, 3, 4, 1, 2, 3, 0, 1, 2]
def q_2 (i : Fin 81) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 81)) (y := (⟨6, by decide⟩ : Fin 81)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
def r_3 (i : Fin 81) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [2, 1, 0, 3, 2, 1, 4, 3, 2, 3, 2, 1, 3, 2, 1, 3, 2, 1, 4, 3, 2, 3, 2, 1, 2, 1, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 2, 2, 2, 1, 1, 1, 0, 1, 2, 1, 2, 3, 2, 3, 4, 1, 2, 3, 1, 2, 3, 1, 2, 3, 2, 3, 4, 1, 2, 3, 0, 1, 2]
def q_3 (i : Fin 81) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
end Cert_Meeting
