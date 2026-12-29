import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_GrowthPaths
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, false, false, false, false], [false, false, false, true, false, false], [false, false, true, false, false, false], [false, false, false, false, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false, false, false] := by decide

def alg_bc : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true, false, false] := by decide

def alg_be : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_be_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_be) = [true, false, false, false, false, true] := by decide

def alg_u : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_bc)
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [false, true, false, true, false, false] := by decide

def alg_v : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_be)
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, true, false, true, false, true] := by decide

def alg_w : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_u (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_w_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w) = [false, true, true, true, false, false] := by decide

def alg_h : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [true, true, true, true, false, true] := by decide

def alg_i : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_w alg_be)
theorem alg_i_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i) = [true, true, true, true, false, true] := by decide

def alg_j : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [true, true, true, true, true, true] := by decide

def alg_k : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_i (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [true, true, true, true, true, true] := by decide

def case_first : List (Fin 6 → Bool) := [alg_bc]

def case_second : List (Fin 6 → Bool) := [alg_be, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))]

def case_third : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), alg_be]

def case_fourth : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))]

def case_results : List (Fin 6 → Bool) := [alg_j, alg_k]

def case_left : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))]

def case_right : List (Fin 6 → Bool) := [alg_be]

def read_one : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_first)

def read_both : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_second)

def read_lastA : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_h case_fourth)

def read_lastB : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_i case_fourth)

def read_visibleSecond : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_second)

def read_visibleThird : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_third)

def read_net : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_results), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_results), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_results), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_results), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_results), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_results)] 2)

def fw_0_list : List Nat := (ObeliskDictionary.otherNatLists read_one read_one)
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_one
def fq_0 (i : Fin 1) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := (ObeliskDictionary.otherNatLists read_both read_both)
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_both
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_one
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v case_left)
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_one
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w case_right)
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_one
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_lastA
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_one
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_lastB
def fq_5 (i : Fin 1) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_both
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_visibleSecond
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_7_list : List Nat := read_both
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_visibleSecond read_visibleThird)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := read_one
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_fourth)
def fq_8 (i : Fin 1) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_9_list : List Nat := (ObeliskDictionary.otherNatLists read_both read_both)
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_net
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := read_net
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_visibleSecond
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := read_visibleSecond
def r_11 (i : Fin 2) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_visibleThird
def q_11 (i : Fin 2) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_bc_verified
#print axioms alg_be_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_w_verified
#print axioms alg_h_verified
#print axioms alg_i_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
end Cert_GrowthPaths
