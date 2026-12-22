import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Residue
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 0, 1, 0]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 0, 0, 1, 0]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 1, 0, 1, 1, 0]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [1, 1, 0, 1, 1, 0]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 1, 1, 1]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def dreads_mat_3 : List (List Bool) := [[false, false], [false, true], [false, false], [false, false], [false, true], [false, false]]
def dreads_3 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [true, true, false, true, true, false]
def dtgt_3 (i : Fin 6) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨2, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨2, by decide⟩ := by decide

def r_4_list : List Nat := [0, 1, 0, 0, 1, 0]
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 0, 0, 1, 0]
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_covers_proved
end Cert_Residue
