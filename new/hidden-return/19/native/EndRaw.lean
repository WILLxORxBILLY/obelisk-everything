import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_End
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1]
def fw_0 (i : Fin 11) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, true, true, false, false]
def fq_0 (i : Fin 11) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := [0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0]
def r_1 (i : Fin 11) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 11) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 11)) (y := (⟨7, by decide⟩ : Fin 11)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := [0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 11) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, false, false, false, false, true, true, false, false]
def fq_2 (i : Fin 11) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

#print axioms modelD_valid
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
end Cert_End
