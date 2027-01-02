import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Window
open ObeliskFundamental

def r_0_list : List Nat := [1, 2, 3, 2, 4]
def r_0 (i : Fin 5) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 1, 0]
def q_0 (i : Fin 5) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 5)) (y := (⟨3, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [1, 1, 2, 2, 2]
def r_1 (i : Fin 5) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1, 0]
def q_1 (i : Fin 5) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 5)) (y := (⟨4, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [2, 3, 1, 4, 2]
def r_2 (i : Fin 5) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1, 0]
def q_2 (i : Fin 5) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [1, 2, 3, 2, 4]
def r_3 (i : Fin 5) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 0, 1, 0]
def q_3 (i : Fin 5) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [2, 3, 1, 4, 2]
def r_4 (i : Fin 5) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 1, 0, 1]
def q_4 (i : Fin 5) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 5)) (y := (⟨4, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 2, 3, 4]
def r_5 (i : Fin 5) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [2, 3, 1, 4, 2]
def q_5 (i : Fin 5) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 1, 2, 3, 4]
def r_6 (i : Fin 5) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [1, 2, 3, 2, 4]
def q_6 (i : Fin 5) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def fw_7_list : List Nat := [1, 2, 3, 2, 4]
def fw_7 (i : Fin 5) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, true, true, false]
def fq_7 (i : Fin 5) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 2 fq_7 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_8_list : List Nat := [1, 2, 3, 2, 4]
def fw_8 (i : Fin 5) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, true, true, false]
def fq_8 (i : Fin 5) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [2, 3, 1, 4, 2]
def fw_9 (i : Fin 5) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, true, false, true]
def fq_9 (i : Fin 5) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 3 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_10_list : List Nat := [1, 1, 2, 2, 2]
def fw_10 (i : Fin 5) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, true, true, false]
def fq_10 (i : Fin 5) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 5, fw_10 i ≠ 0) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_10 0 fq_10).mp (by decide)⟩

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
end Cert_Window
