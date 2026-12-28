import ForceDictionary
set_option autoImplicit false
namespace Cert_Refuse
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, false, false, true, true, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, true, false, false, true, true, false]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 4 5) := by decide

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
end Cert_Refuse
