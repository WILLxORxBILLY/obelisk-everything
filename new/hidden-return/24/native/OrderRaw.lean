import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Order
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 1, 0]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 0]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 1, 2]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 0]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := [0, 1, 1, 2]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, false]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_3_list : List Nat := [0, 1, 1, 2]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, true, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 1, 1, 2]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, true, false]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 2 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_5_list : List Nat := [0, 1, 1, 2]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, true, false]
def fq_5 (i : Fin 4) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 3 fq_5 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_5 i ≠ 3) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_5 3 fq_5).mp (by decide)⟩

def dreads_mat_6 : List (List Bool) := [[false], [true], [true], [false]]
def dreads_6 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, false, true, false]
def dtgt_6 (i : Fin 4) : Bool := dtgt_6_list.getD i.1 false
theorem j_6_derive_refuted : (∀ r : Fin 1, dreads_6 ⟨1, by decide⟩ r = dreads_6 ⟨2, by decide⟩ r) ∧ dtgt_6 ⟨1, by decide⟩ ≠ dtgt_6 ⟨2, by decide⟩ := by decide

def dreads_mat_7 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_7 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, false, true, false]
def dtgt_7 (i : Fin 4) : Bool := dtgt_7_list.getD i.1 false
def dform_7 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.bit false))))
theorem j_7_derive_proved : ∀ x : Fin 4, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_derive_refuted
#print axioms j_7_derive_proved
end Cert_Order
