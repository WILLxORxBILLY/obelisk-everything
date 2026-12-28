import ForceDictionary
set_option autoImplicit false
namespace Cert_Three
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, false, true, true, false, false, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 6) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, true, true, false, true]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 6 7) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, true, true, false, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, false, true, true, true, false, true]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, true, true, false, true]
def fq_4 (i : Fin 8) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 1]
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 0, 1, 1, 0, 1]
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨6, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
end Cert_Three
