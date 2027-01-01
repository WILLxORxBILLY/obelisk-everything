import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Edge
open ObeliskFundamental

def r_0_list : List Nat := [1, 2, 3, 3, 5, 5]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [1, 1, 1, 1, 1, 0]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 2, 3, 4]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 1, 1, 1, 1, 0]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, false]
def fq_2 (i : Fin 6) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 5 fq_2 = (ObeliskDictionary.ForceVal.free 5 4) := by decide

def fw_3_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, false]
def fq_3 (i : Fin 6) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [1, 2, 3, 3, 5, 5]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true, true, true, true, false]
def fq_4 (i : Fin 6) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 4 fq_4 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 6, fw_4 i ≠ 4) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_4 4 fq_4).mp (by decide)⟩

def fw_5_list : List Nat := [0, 1, 1, 1, 1, 0]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, true, true, true, true, false]
def fq_5 (i : Fin 6) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_6_list : List Nat := [1, 1, 1, 1, 1, 0]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, true, true, true, false]
def fq_6 (i : Fin 6) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def r_7_list : List Nat := [1, 1, 1, 1, 1, 0]
def r_7 (i : Fin 6) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 1, 1, 1, 0]
def q_7 (i : Fin 6) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [1, 1, 0, 0, 1, 1]
def r_8 (i : Fin 6) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 1, 0, 0]
def q_8 (i : Fin 6) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def dreads_mat_9 : List (List Bool) := [[false, true], [false, true], [false, false], [true, true], [true, false], [true, false]]
def dreads_9 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_list : List Bool := [false, false, false, true, false, false]
def dtgt_9 (i : Fin 6) : Bool := dtgt_9_list.getD i.1 false
def dform_9 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_9_derive_proved : ∀ x : Fin 6, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_derive_proved
end Cert_Edge
