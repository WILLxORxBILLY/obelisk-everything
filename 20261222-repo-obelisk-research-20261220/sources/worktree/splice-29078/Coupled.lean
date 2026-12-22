import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Clock
open ObeliskFundamental

def dreads_mat_0 : List (List Bool) := [[false, false], [true, true], [false, true], [true, false], [true, false], [false, true], [true, true], [false, false]]
def dreads_0 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_0.getD x.1 []).getD r.1 false
def dtgt_0_list : List Bool := [false, false, false, false, true, true, true, true]
def dtgt_0 (i : Fin 8) : Bool := dtgt_0_list.getD i.1 false
theorem j_0_derive_refuted : (∀ r : Fin 2, dreads_0 ⟨0, by decide⟩ r = dreads_0 ⟨7, by decide⟩ r) ∧ dtgt_0 ⟨0, by decide⟩ ≠ dtgt_0 ⟨7, by decide⟩ := by decide

def dreads_mat_1 : List (List Bool) := [[false, false], [true, true], [false, true], [true, false], [true, false], [false, true], [true, true], [false, false]]
def dreads_1 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [false, false, true, true, false, false, true, true]
def dtgt_1 (i : Fin 8) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 2, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨7, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨7, by decide⟩ := by decide

def dreads_mat_2 : List (List Bool) := [[false, false], [true, true], [false, true], [true, false], [true, false], [false, true], [true, true], [false, false]]
def dreads_2 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, true, false, true, false, true, false, true]
def dtgt_2 (i : Fin 8) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 2, dreads_2 ⟨0, by decide⟩ r = dreads_2 ⟨7, by decide⟩ r) ∧ dtgt_2 ⟨0, by decide⟩ ≠ dtgt_2 ⟨7, by decide⟩ := by decide

def dreads_mat_3 : List (List Bool) := [[false, false, false], [true, true, true], [false, true, false], [true, false, true], [true, false, false], [false, true, true], [true, true, false], [false, false, true]]
def dreads_3 (x : Fin 8) (r : Fin 3) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, false, true, true, true, true]
def dtgt_3 (i : Fin 8) : Bool := dtgt_3_list.getD i.1 false
def dform_3 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)))))
theorem j_3_derive_proved : ∀ x : Fin 8, dform_3.eval (dreads_3 x) = dtgt_3 x := by decide

def dreads_mat_4 : List (List Bool) := [[false, false, false], [true, true, true], [false, true, false], [true, false, true], [true, false, false], [false, true, true], [true, true, false], [false, false, true]]
def dreads_4 (x : Fin 8) (r : Fin 3) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [false, false, true, true, false, false, true, true]
def dtgt_4 (i : Fin 8) : Bool := dtgt_4_list.getD i.1 false
def dform_4 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)))))
theorem j_4_derive_proved : ∀ x : Fin 8, dform_4.eval (dreads_4 x) = dtgt_4 x := by decide

#print axioms j_0_derive_refuted
#print axioms j_1_derive_refuted
#print axioms j_2_derive_refuted
#print axioms j_3_derive_proved
#print axioms j_4_derive_proved
end Cert_Clock
