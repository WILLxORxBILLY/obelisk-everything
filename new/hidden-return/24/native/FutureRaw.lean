import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Future
open ObeliskFundamental

def r_0_list : List Nat := [1, 2, 3, 3, 5, 5]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [3, 5, 5, 7, 8, 7]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [3, 5, 5, 7, 8, 7]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 2, 3, 3, 5, 5]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [3, 5, 5, 7, 8, 7]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def fw_3_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, true, true, true]
def fq_3 (i : Fin 6) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 3 fq_3 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def fw_4_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, true, true, true]
def fq_4 (i : Fin 6) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 5 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_5_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, true, true, true]
def fq_5 (i : Fin 6) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, true, true, true]
def fq_6 (i : Fin 6) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 4 fq_6 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 6, fw_6 i ≠ 4) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_6 4 fq_6).mp (by decide)⟩

def fw_7_list : List Nat := [3, 5, 5, 7, 8, 7]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, true, false, true]
def fq_7 (i : Fin 6) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 7 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def r_8_list : List Nat := [1, 1, 0, 0, 1, 1]
def r_8 (i : Fin 6) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 1, 0, 0]
def q_8 (i : Fin 6) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := [1, 1, 0, 0, 1, 1]
def fw_9 (i : Fin 6) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, true, false, false]
def fq_9 (i : Fin 6) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_10 : List (List Bool) := [[false, true], [false, true], [false, false], [true, true], [true, false], [true, false]]
def dreads_10 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_10.getD x.1 []).getD r.1 false
def dtgt_10_list : List Bool := [false, false, false, true, false, false]
def dtgt_10 (i : Fin 6) : Bool := dtgt_10_list.getD i.1 false
def dform_10 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_10_derive_proved : ∀ x : Fin 6, dform_10.eval (dreads_10 x) = dtgt_10 x := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_derive_proved
end Cert_Future
