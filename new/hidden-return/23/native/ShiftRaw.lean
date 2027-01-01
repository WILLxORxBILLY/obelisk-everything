import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Shift
open ObeliskFundamental

def fw_0_list : List Nat := [2, 3, 3, 4]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, true, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 3 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_1_list : List Nat := [2, 3, 3, 4]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, true, false]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 2 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [2, 3, 3, 4]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, false]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 4 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_3_list : List Nat := [2, 3, 3, 4]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, true, true]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 3 fq_3 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_4_list : List Nat := [2, 3, 3, 4]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, true, false]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 5 fq_4 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_4 i ≠ 5) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_4 5 fq_4).mp (by decide)⟩

def r_5_list : List Nat := [2, 3, 3, 4]
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 1, 1]
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 0, 1, 1]
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 1, 0]
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [2, 3, 3, 4]
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 1, 0]
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def dreads_mat_8 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_8 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_8.getD x.1 []).getD r.1 false
def dtgt_8_list : List Bool := [false, true, true, false]
def dtgt_8 (i : Fin 4) : Bool := dtgt_8_list.getD i.1 false
def dform_8 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_8_derive_proved : ∀ x : Fin 4, dform_8.eval (dreads_8 x) = dtgt_8 x := by decide

def dreads_mat_9 : List (List Bool) := [[false], [true], [true], [false]]
def dreads_9 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_list : List Bool := [false, false, false, true]
def dtgt_9 (i : Fin 4) : Bool := dtgt_9_list.getD i.1 false
theorem j_9_derive_refuted : (∀ r : Fin 1, dreads_9 ⟨0, by decide⟩ r = dreads_9 ⟨3, by decide⟩ r) ∧ dtgt_9 ⟨0, by decide⟩ ≠ dtgt_9 ⟨3, by decide⟩ := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_derive_proved
#print axioms j_9_derive_refuted
end Cert_Shift
