import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Scores
open ObeliskFundamental

def r_0_list : List Nat := [256, 256]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [1, 0]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [256, 2304]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 0]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1]
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 0]
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [1, 0]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := [256, 256]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, false]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 256 fq_4 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_5_list : List Nat := [256, 2304]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, false]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 256 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [256, 2304]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 2304 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
end Cert_Scores
