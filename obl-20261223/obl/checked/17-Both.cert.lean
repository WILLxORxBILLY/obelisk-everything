import ForceDictionary
set_option autoImplicit false
namespace Cert_Both
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, true], [true, false, true, true, false, true], [false, true, false, false, false, false], [false, true, false, false, false, false], [false, false, false, false, false, false], [true, true, false, false, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_first : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))]

def case_second : List (Fin 6 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))]

def read_c1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_first)

def read_c2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_second)

def read_d1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_first)

def read_e1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_first)

def read_e2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_second)

def read_f1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_first)

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true]
def fq_0 (i : Fin 2) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := [0, 0]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2] 2)
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_f1
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_e1, read_e2] 2)
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1]
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def fw_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_e1, read_e2] 2)
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_6_list : List Nat := read_c1
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_c1
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true]
def fq_7 (i : Fin 2) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_8_list : List Nat := [0, 0]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true]
def fq_8 (i : Fin 2) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_9_list : List Nat := [0, 0]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_c1
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_10_list : List Nat := [0, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_d1
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_11_list : List Nat := [0, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_c1 read_d1)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0]
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true, true, false]
def fq_12 (i : Fin 4) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms modelD_valid
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_Both
