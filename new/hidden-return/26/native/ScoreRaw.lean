import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Score
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 0]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 0]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [1, 1, 0, 0, 0, 0, 0, 0]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 2, 3, 3, 3]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 0]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, false, false, false, false, false, false]
def fq_4 (i : Fin 8) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def fw_5_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_6_list : List Nat := [0, 1, 1, 2, 1, 2, 2, 3]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false, false, false, false, false, false]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 4 fq_6 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_6 i ≠ 4) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_6 4 fq_6).mp (by decide)⟩

def r_7_list : List Nat := [0, 1, 2, 3, 2, 3, 4, 5]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [2, 3, 1, 1, 0, 0, 0, 0]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [2, 3, 1, 1, 0, 0, 0, 0]
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0]
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [2, 3, 1, 1, 0, 0, 0, 0]
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [2, 3, 1, 1, 0, 0, 0, 0]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [1, 1, 0, 0, 0, 0, 0, 0]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
end Cert_Score
