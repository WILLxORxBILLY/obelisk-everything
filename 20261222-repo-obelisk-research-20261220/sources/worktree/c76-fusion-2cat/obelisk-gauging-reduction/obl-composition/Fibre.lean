import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fibre
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 1, 1, 1]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 1]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 0, 0, 0]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def dreads_mat_3 : List (List Bool) := [[false, false], [false, true], [true, false], [false, false], [true, false], [true, true]]
def dreads_3 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, true, true, true]
def dtgt_3 (i : Fin 6) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨3, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨3, by decide⟩ := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_derive_refuted
end Cert_Fibre
