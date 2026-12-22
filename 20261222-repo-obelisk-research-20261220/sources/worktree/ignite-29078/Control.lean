import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Clock
open ObeliskFundamental

def dreads_mat_0 : List (List Bool) := [[false], [false], [false], [false], [true], [true], [true], [true], [false], [false], [false], [false], [true], [true], [true], [true]]
def dreads_0 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_0.getD x.1 []).getD r.1 false
def dtgt_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def dtgt_0 (i : Fin 16) : Bool := dtgt_0_list.getD i.1 false
def dform_0 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_0_derive_proved : ∀ x : Fin 16, dform_0.eval (dreads_0 x) = dtgt_0 x := by decide

def dreads_mat_1 : List (List Bool) := [[false, false, false], [false, false, true], [false, true, false], [false, true, true], [false, false, false], [false, false, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true]]
def dreads_1 (x : Fin 16) (r : Fin 3) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def dtgt_1 (i : Fin 16) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 3, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨4, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨4, by decide⟩ := by decide

def dreads_mat_2 : List (List Bool) := [[false], [false], [false], [false], [true], [true], [true], [true], [false], [false], [false], [false], [true], [true], [true], [true]]
def dreads_2 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, false, false, false, true, false, false, true, false, false, false, false, false, true, true, true]
def dtgt_2 (i : Fin 16) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 1, dreads_2 ⟨4, by decide⟩ r = dreads_2 ⟨5, by decide⟩ r) ∧ dtgt_2 ⟨4, by decide⟩ ≠ dtgt_2 ⟨5, by decide⟩ := by decide

def dreads_mat_3 : List (List Bool) := [[false, false, false, false], [false, false, false, true], [false, false, true, false], [false, false, true, true], [false, true, false, false], [false, true, false, true], [false, true, true, false], [false, true, true, true], [true, false, false, false], [true, false, false, true], [true, false, true, false], [true, false, true, true], [true, true, false, false], [true, true, false, true], [true, true, true, false], [true, true, true, true]]
def dreads_3 (x : Fin 16) (r : Fin 4) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, false, true, false, false, true, false, false, false, false, false, true, true, true]
def dtgt_3 (i : Fin 16) : Bool := dtgt_3_list.getD i.1 false
def dform_3 : ObeliskDictionary.Formula 4 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))) (ObeliskDictionary.Formula.bit false)))))))
theorem j_3_derive_proved : ∀ x : Fin 16, dform_3.eval (dreads_3 x) = dtgt_3 x := by decide

#print axioms j_0_derive_proved
#print axioms j_1_derive_refuted
#print axioms j_2_derive_refuted
#print axioms j_3_derive_proved
end Cert_Clock
