import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Choice
open ObeliskFundamental

def r_0_list : List Nat := [1, 2, 3, 4, 4, 5, 6, 7, 6, 7, 8, 9]
def r_0 (i : Fin 12) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_0 (i : Fin 12) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 12)) (y := (⟨4, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_1 (i : Fin 12) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def q_1 (i : Fin 12) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨2, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def r_2 (i : Fin 12) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def q_2 (i : Fin 12) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 12)) (y := (⟨3, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [1, 1, 1, 5, 4, 1, 4, 11, 9, 5, 1, 9]
def r_3 (i : Fin 12) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_3 (i : Fin 12) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨2, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def r_4 (i : Fin 12) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def q_4 (i : Fin 12) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := [0, 0, 1, 2, 0, 0, 1, 2, 0, 0, 1, 2]
def r_5 (i : Fin 12) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def q_5 (i : Fin 12) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def fw_6_list : List Nat := [1, 2, 3, 4, 4, 5, 6, 7, 6, 7, 8, 9]
def fw_6 (i : Fin 12) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, true, false, false, false, true, false, false, false, true, false]
def fq_6 (i : Fin 12) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 6 fq_6 = (ObeliskDictionary.ForceVal.free 8 6) := by decide

def fw_7_list : List Nat := [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0]
def fw_7 (i : Fin 12) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true]
def fq_7 (i : Fin 12) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_8_list : List Nat := [1, 2, 3, 4, 4, 5, 6, 7, 6, 7, 8, 9]
def fw_8 (i : Fin 12) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true]
def fq_8 (i : Fin 12) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 10 fq_8 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 12, fw_8 i ≠ 10) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_8 10 fq_8).mp (by decide)⟩

def fw_9_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]
def fw_9 (i : Fin 12) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, true, false, false, false, true, false, false, false, true, false]
def fq_9 (i : Fin 12) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def dreads_mat_10 : List (List Bool) := [[false, false], [false, false], [true, false], [false, true], [false, false], [false, false], [true, false], [false, true], [false, false], [false, false], [true, false], [false, true]]
def dreads_10 (x : Fin 12) (r : Fin 2) : Bool := (dreads_mat_10.getD x.1 []).getD r.1 false
def dtgt_10_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true]
def dtgt_10 (i : Fin 12) : Bool := dtgt_10_list.getD i.1 false
def dform_10 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_10_derive_proved : ∀ x : Fin 12, dform_10.eval (dreads_10 x) = dtgt_10 x := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_derive_proved
end Cert_Choice
