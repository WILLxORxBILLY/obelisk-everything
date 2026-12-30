import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Doors
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 0, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_2_list : List Nat := [0, 1, 2, 2]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 0, 1, 1]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 0, 0]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 2, 3]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 0, 0]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def fw_5_list : List Nat := [1, 1, 1, 1]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false]
def fq_5 (i : Fin 4) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [1, 1, 1, 1]
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, true, true, true]
def fq_6 (i : Fin 4) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_7_list : List Nat := [0, 1, 0, 1]
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 1, 1]
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
end Cert_Doors
