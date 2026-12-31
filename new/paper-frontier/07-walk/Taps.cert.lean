import ForceDictionary
set_option autoImplicit false
namespace Cert_Taps
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def r_0_list : List Nat := [0, 1, 2, 3, 0, 4, 5, 6, 7, 0, 8]
def r_0 (i : Fin 11) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def q_0 (i : Fin 11) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 11)) (y := (⟨4, by decide⟩ : Fin 11)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 0, 1, 0, 1, 0, 1, 0, 0, 2, 0]
def r_1 (i : Fin 11) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 11) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 11)) (y := (⟨4, by decide⟩ : Fin 11)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def r_2 (i : Fin 11) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0]
def q_2 (i : Fin 11) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def r_3 (i : Fin 11) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def q_3 (i : Fin 11) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def r_4 (i : Fin 11) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def q_4 (i : Fin 11) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
end Cert_Taps
