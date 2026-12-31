import ForceDictionary
set_option autoImplicit false
namespace Cert_Trade
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def dreads_mat_2 : List (List Bool) := [[false], [false], [false], [false], [true], [false], [false], [true], [true]]
def dreads_2 (x : Fin 9) (r : Fin 1) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, false, false, false, true, false, false, false, false]
def dtgt_2 (i : Fin 9) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 1, dreads_2 ⟨4, by decide⟩ r = dreads_2 ⟨7, by decide⟩ r) ∧ dtgt_2 ⟨4, by decide⟩ ≠ dtgt_2 ⟨7, by decide⟩ := by decide

def dreads_mat_3 : List (List Bool) := [[true], [true], [true], [true], [true], [true], [true], [false], [false]]
def dreads_3 (x : Fin 9) (r : Fin 1) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, false, true, false, false, false, false]
def dtgt_3 (i : Fin 9) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 1, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨4, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨4, by decide⟩ := by decide

def dreads_mat_4 : List (List Bool) := [[false, true], [false, true], [false, true], [false, true], [true, true], [false, true], [false, true], [true, false], [true, false]]
def dreads_4 (x : Fin 9) (r : Fin 2) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [false, false, false, false, true, false, false, false, false]
def dtgt_4 (i : Fin 9) : Bool := dtgt_4_list.getD i.1 false
def dform_4 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_4_derive_proved : ∀ x : Fin 9, dform_4.eval (dreads_4 x) = dtgt_4 x := by decide

#print axioms modelD_valid
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_derive_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_derive_proved
end Cert_Trade
