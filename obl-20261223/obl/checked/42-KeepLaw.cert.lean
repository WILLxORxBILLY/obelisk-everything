import ForceDictionary
set_option autoImplicit false
namespace Cert_KeepLaw
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_0 (i : Fin 16) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_0 (i : Fin 16) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0, 2, 2, 3, 3, 3, 3, 2, 2]
def r_1 (i : Fin 16) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_1 (i : Fin 16) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 2, 3, 0, 1, 6, 7, 4, 5]
def r_2 (i : Fin 16) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_2 (i : Fin 16) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3]
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 2, 3, 2, 3, 0, 1, 2, 3, 0, 1, 0, 1, 2, 3]
def r_4 (i : Fin 16) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_4 (i : Fin 16) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 0, 1, 2, 3, 4, 5, 6, 7]
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
def r_6 (i : Fin 16) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_6 (i : Fin 16) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
end Cert_KeepLaw
