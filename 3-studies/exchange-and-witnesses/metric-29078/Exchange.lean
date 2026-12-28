import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Clock
open ObeliskFundamental

def dreads_mat_0 : List (List Bool) := [[false, false, false, false], [false, false, false, true], [false, false, true, false], [false, false, true, true], [false, true, false, false], [false, true, false, true], [false, true, true, false], [false, true, true, true], [true, false, false, false], [true, false, false, true], [true, false, true, false], [true, false, true, true], [true, true, false, false], [true, true, false, true], [true, true, true, false], [true, true, true, true]]
def dreads_0 (x : Fin 16) (r : Fin 4) : Bool := (dreads_mat_0.getD x.1 []).getD r.1 false
def dtgt_0_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_0 (i : Fin 16) : Bool := dtgt_0_list.getD i.1 false
def dform_0 : ObeliskDictionary.Formula 4 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))))))))
theorem j_0_derive_proved : ∀ x : Fin 16, dform_0.eval (dreads_0 x) = dtgt_0 x := by decide

def r_1_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def r_1 (i : Fin 16) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def q_1 (i : Fin 16) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def dreads_mat_2 : List (List Bool) := [[true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true], [true]]
def dreads_2 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_2 (i : Fin 16) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 1, dreads_2 ⟨0, by decide⟩ r = dreads_2 ⟨1, by decide⟩ r) ∧ dtgt_2 ⟨0, by decide⟩ ≠ dtgt_2 ⟨1, by decide⟩ := by decide

def dreads_mat_3 : List (List Bool) := [[false, false, false], [false, false, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true], [false, false, false], [false, false, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true]]
def dreads_3 (x : Fin 16) (r : Fin 3) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_3 (i : Fin 16) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 3, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨8, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨8, by decide⟩ := by decide

def dreads_mat_4 : List (List Bool) := [[false, false, false], [false, false, true], [false, true, false], [false, true, true], [false, false, false], [false, false, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true]]
def dreads_4 (x : Fin 16) (r : Fin 3) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_4 (i : Fin 16) : Bool := dtgt_4_list.getD i.1 false
theorem j_4_derive_refuted : (∀ r : Fin 3, dreads_4 ⟨0, by decide⟩ r = dreads_4 ⟨4, by decide⟩ r) ∧ dtgt_4 ⟨0, by decide⟩ ≠ dtgt_4 ⟨4, by decide⟩ := by decide

def dreads_mat_5 : List (List Bool) := [[false, false, false], [false, false, true], [false, false, false], [false, false, true], [false, true, false], [false, true, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true], [true, true, false], [true, true, true]]
def dreads_5 (x : Fin 16) (r : Fin 3) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_5 (i : Fin 16) : Bool := dtgt_5_list.getD i.1 false
theorem j_5_derive_refuted : (∀ r : Fin 3, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨2, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨2, by decide⟩ := by decide

def dreads_mat_6 : List (List Bool) := [[false, false, false], [false, false, false], [false, false, true], [false, false, true], [false, true, false], [false, true, false], [false, true, true], [false, true, true], [true, false, false], [true, false, false], [true, false, true], [true, false, true], [true, true, false], [true, true, false], [true, true, true], [true, true, true]]
def dreads_6 (x : Fin 16) (r : Fin 3) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_6 (i : Fin 16) : Bool := dtgt_6_list.getD i.1 false
theorem j_6_derive_refuted : (∀ r : Fin 3, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨1, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨1, by decide⟩ := by decide

#print axioms j_0_derive_proved
#print axioms j_1_covers_proved
#print axioms j_2_derive_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_derive_refuted
#print axioms j_5_derive_refuted
#print axioms j_6_derive_refuted
end Cert_Clock
