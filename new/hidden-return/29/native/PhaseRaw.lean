import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Phase
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0]
def r_0 (i : Fin 3) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1]
def q_0 (i : Fin 3) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 0, 1]
def r_1 (i : Fin 3) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1]
def q_1 (i : Fin 3) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 1]
def r_2 (i : Fin 3) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1]
def q_2 (i : Fin 3) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2]
def r_3 (i : Fin 3) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2]
def q_3 (i : Fin 3) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def dreads_mat_4 : List (List Bool) := [[false, false], [false, true], [true, true]]
def dreads_4 (x : Fin 3) (r : Fin 2) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [false, true, false]
def dtgt_4 (i : Fin 3) : Bool := dtgt_4_list.getD i.1 false
def dform_4 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_4_derive_proved : ∀ x : Fin 3, dform_4.eval (dreads_4 x) = dtgt_4 x := by decide

def fw_5_list : List Nat := [0, 0, 1]
def fw_5 (i : Fin 3) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, true]
def fq_5 (i : Fin 3) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_6_list : List Nat := [0, 0, 1]
def fw_6 (i : Fin 3) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false]
def fq_6 (i : Fin 3) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_7_list : List Nat := [0, 0, 1]
def fw_7 (i : Fin 3) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, true]
def fq_7 (i : Fin 3) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_8_list : List Nat := [0, 0, 1]
def fw_8 (i : Fin 3) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true, false]
def fq_8 (i : Fin 3) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 2 fq_8 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 3, fw_8 i ≠ 2) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_8 2 fq_8).mp (by decide)⟩

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_derive_proved
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
end Cert_Phase
