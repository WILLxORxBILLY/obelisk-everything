import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Latch
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def r_0 (i : Fin 7) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [1, 0, 0, 0, 0, 0, 0]
def q_0 (i : Fin 7) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨1, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [1, 0, 0, 0, 0, 0, 0]
def r_1 (i : Fin 7) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 7) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def r_2 (i : Fin 7) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0, 0, 0, 0, 0, 0]
def q_2 (i : Fin 7) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨1, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 7) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, false, false, false, false, false, false]
def fq_3 (i : Fin 7) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 7) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, false, false, false, false, false, false]
def fq_4 (i : Fin 7) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 7, fw_4 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_4 1 fq_4).mp (by decide)⟩

def r_5_list : List Nat := [1, 0, 0, 0, 0, 0, 0]
def r_5 (i : Fin 7) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 1, 0, 1, 0, 1]
def q_5 (i : Fin 7) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 7)) (y := (⟨2, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 1, 2, 1, 2]
def r_6 (i : Fin 7) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 1, 0, 1, 0, 1]
def q_6 (i : Fin 7) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := [0, 1, 2, 3, 4, 4, 5]
def r_7 (i : Fin 7) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [1, 1, 1, 1, 1, 2, 1]
def q_7 (i : Fin 7) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 7)) (y := (⟨5, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def r_8 (i : Fin 7) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [1, 1, 1, 1, 1, 2, 1]
def q_8 (i : Fin 7) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := [1, 1, 1, 1, 1, 2, 1]
def fw_9 (i : Fin 7) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, true, false, true, false, true]
def fq_9 (i : Fin 7) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 2 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 5) := by decide

def fw_10_list : List Nat := [1, 1, 1, 1, 1, 2, 1]
def fw_10 (i : Fin 7) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, true, false, true, false, true]
def fq_10 (i : Fin 7) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def dreads_mat_11 : List (List Bool) := [[false], [false], [true], [false], [true], [false], [true]]
def dreads_11 (x : Fin 7) (r : Fin 1) : Bool := (dreads_mat_11.getD x.1 []).getD r.1 false
def dtgt_11_list : List Bool := [false, false, true, false, true, false, true]
def dtgt_11 (i : Fin 7) : Bool := dtgt_11_list.getD i.1 false
def dform_11 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_11_derive_proved : ∀ x : Fin 7, dform_11.eval (dreads_11 x) = dtgt_11 x := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_derive_proved
end Cert_Latch
