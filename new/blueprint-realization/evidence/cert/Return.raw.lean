import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Return
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 64) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 64) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 64) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, true, false, false, false, true]
def fq_1 (i : Fin 64) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 20) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 64) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, true, false, false, false, true]
def fq_2 (i : Fin 64) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 15 12) := by decide

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3, 8, 9, 10, 11, 12, 13, 14, 15, 12, 13, 14, 15, 8, 9, 10, 11, 8, 9, 10, 11, 12, 13, 14, 15, 12, 13, 14, 15, 8, 9, 10, 11, 0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 0, 1, 2, 3]
def r_3 (i : Fin 64) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def q_3 (i : Fin 64) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 64)) (y := (⟨12, by decide⟩ : Fin 64)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 2, 2, 2, 3, 0, 0, 0, 1, 4, 4, 4, 5, 4, 4, 4, 5, 0, 0, 0, 1, 0, 0, 0, 1, 4, 4, 4, 5, 4, 4, 4, 5, 0, 0, 0, 1, 2, 2, 2, 3, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def r_4 (i : Fin 64) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def q_4 (i : Fin 64) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def dreads_mat_5 : List (List Bool) := [[false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, true, false], [false, true, false], [false, true, false], [false, true, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [true, false, false], [true, false, false], [true, false, false], [true, false, true], [true, false, false], [true, false, false], [true, false, false], [true, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [true, false, false], [true, false, false], [true, false, false], [true, false, true], [true, false, false], [true, false, false], [true, false, false], [true, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, true, false], [false, true, false], [false, true, false], [false, true, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true], [false, false, false], [false, false, false], [false, false, false], [false, false, true]]
def dreads_5 (x : Fin 64) (r : Fin 3) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, true, false, false, false, true]
def dtgt_5 (i : Fin 64) : Bool := dtgt_5_list.getD i.1 false
def dform_5 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))))))
theorem j_5_derive_proved : ∀ x : Fin 64, dform_5.eval (dreads_5 x) = dtgt_5 x := by decide

def dreads_mat_6 : List (List Bool) := [[false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [true, false], [true, false], [true, false], [true, true], [true, false], [true, false], [true, false], [true, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [true, false], [true, false], [true, false], [true, true], [true, false], [true, false], [true, false], [true, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true], [false, false], [false, false], [false, false], [false, true]]
def dreads_6 (x : Fin 64) (r : Fin 2) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, false, false, false, true, false, false, false, true]
def dtgt_6 (i : Fin 64) : Bool := dtgt_6_list.getD i.1 false
theorem j_6_derive_refuted : (∀ r : Fin 2, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨12, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨12, by decide⟩ := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
#print axioms j_5_derive_proved
#print axioms j_6_derive_refuted
end Cert_Return
