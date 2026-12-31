import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Counter
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, false, true, false, true, false, false, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_2 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_2 1 fq_2).mp (by decide)⟩

def fw_3_list : List Nat := [0, 0, 0, 1, 0, 1, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, false, true, false, true, false, false, false]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_4_list : List Nat := [0, 0, 0, 1, 0, 1, 0, 0]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [1, 0, 1, 0, 1, 0, 0, 0]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def fw_5_list : List Nat := [1, 0, 1, 1, 1, 1, 0, 0]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, false, true, false, true, false, false, false]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_6_list : List Nat := [1, 0, 1, 0, 1, 0, 0, 0]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false, true, true, true, true, false, false]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [1, 0, 1, 0, 1, 0, 0, 0]
def fw_7 (i : Fin 8) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 8) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [1, 0, 1, 0, 1, 0, 0, 0]
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 8) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

#print axioms modelD_valid
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
end Cert_Counter
