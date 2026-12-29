import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_TurnRead
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [true, false, false, true] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, false, true, false] := by decide

def case_origin : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, alg_ad, alg_acd]

def case_one : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_r alg_ac), (ObeliskDictionary.turnProfile modelD alg_r alg_ad), (ObeliskDictionary.turnProfile modelD alg_r alg_acd)]

def case_two : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_r alg_ac)), (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_r alg_ad)), (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_r alg_acd))]

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_origin)

def read_k : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_origin)

def read_l : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_origin)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_one)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_two)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_initial read_initial)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_initial
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_k read_u)
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l read_v)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def pr_3 (i : Fin 4) : Nat := pr_3_list.getD i.1 0
def pid_3 (i : Fin 4) : Nat := i.1
theorem j_3_perp_checked : ObeliskUnified.Covers pr_3 pid_3 := (fibre_iff pr_3 pid_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u] 4)
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_l] 4)
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_v] 4)
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_l] 4)
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u, read_v] 4)
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_l] 4)
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def fw_7_list : List Nat := read_initial
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_origin)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 2 0) := by decide

def fw_8_list : List Nat := read_initial
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_s case_one)
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_acd_verified
#print axioms alg_r_verified
#print axioms alg_s_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_perp_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_force_checked
#print axioms j_8_force_checked
end Cert_TurnRead
