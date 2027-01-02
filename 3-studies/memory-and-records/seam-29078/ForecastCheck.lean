import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Clock
open ObeliskFundamental

def r_0_list : List Nat := [1, 0, 0, 0]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [1, 0, 0, 0]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def dreads_mat_1 : List (List Bool) := [[false], [false], [false], [false]]
def dreads_1 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [true, false, false, false]
def dtgt_1 (i : Fin 4) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 1, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨1, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨1, by decide⟩ := by decide

def r_2_list : List Nat := [0, 1, 0, 0]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 0]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def dreads_mat_3 : List (List Bool) := [[false], [false], [false], [false]]
def dreads_3 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, true, false, false]
def dtgt_3 (i : Fin 4) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 1, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨1, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨1, by decide⟩ := by decide

def r_4_list : List Nat := [0, 0, 1, 0]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 1, 0]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def dreads_mat_5 : List (List Bool) := [[false], [false], [false], [false]]
def dreads_5 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, false, true, false]
def dtgt_5 (i : Fin 4) : Bool := dtgt_5_list.getD i.1 false
theorem j_5_derive_refuted : (∀ r : Fin 1, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨2, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨2, by decide⟩ := by decide

#print axioms j_0_covers_proved
#print axioms j_1_derive_refuted
#print axioms j_2_covers_proved
#print axioms j_3_derive_refuted
#print axioms j_4_covers_proved
#print axioms j_5_derive_refuted
end Cert_Clock
