import ForceDictionary
set_option autoImplicit false
namespace Cert_Open
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false], [true, false, true], [false, true, false]]
def modelD (i j : Fin 3) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_became : List (Fin 3 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)))]

def case_stayed : List (Fin 3 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3))]

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_became)
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) case_became)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)) case_became)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_became), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) case_became), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)) case_became)] 2)
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := [0, 0]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_5_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)) case_stayed)
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1]
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
end Cert_Open
