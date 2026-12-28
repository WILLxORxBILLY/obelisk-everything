import ForceDictionary
set_option autoImplicit false
namespace Cert_Unheard
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, true, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 6) := by decide

def r_1_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, true, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
end Cert_Unheard
