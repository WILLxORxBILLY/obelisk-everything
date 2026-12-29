import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_AccessTest
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, false, false, true, false], [true, false, false, false, false, false, false, false], [true, false, false, true, false, false, false, false], [false, false, true, false, true, false, false, false], [false, false, false, true, false, true, false, false], [false, false, false, false, true, false, false, false], [true, false, false, false, false, false, false, true], [false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, true, false, false, false, true, false] := by decide

def alg_pc : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [false, true, true, true, false, false, true, false] := by decide

def alg_pcd : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_pcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pcd) = [false, true, false, true, true, false, true, false] := by decide

def alg_pcdg : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_pcd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_pcdg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pcdg) = [false, true, false, false, true, true, true, false] := by decide

def alg_z : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [true, false, true, false, true, true, false, false] := by decide

def alg_direct : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_z)
theorem alg_direct_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_direct) = [false, true, false, false, true, true, true, false] := by decide

def alg_ba : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_ba_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ba) = [false, true, true, false, false, false, true, false] := by decide

def alg_ab : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, false, false, false, false, false, false, false] := by decide

def alg_back : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_ab alg_p)
theorem alg_back_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back) = [false, true, true, false, false, false, true, false] := by decide

def case_same : List (Fin 8 → Bool) := [alg_pcdg, alg_direct]

def case_first : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), alg_z]

def case_names : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), alg_z]

def case_end : List (Fin 8 → Bool) := [alg_ba, alg_back]

def case_begin : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8))]

def case_second : List (Fin 8 → Bool) := [alg_ab, alg_ab]

def case_recovered : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_p alg_pcdg), (ObeliskDictionary.otherProfile alg_p alg_direct)]

def case_contributed : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))), alg_z]

def read_all : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_same), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_same)] 2)

def read_startHit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_first)

def read_anticipates : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_first)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_startHit read_startHit)

def read_opens : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_names)

def read_closes : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_names)

def read_both : List Nat := (ObeliskDictionary.changeNatLists read_opens read_closes)

def read_target : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_end)] 2)

def read_hit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_begin)

def read_which : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_begin)

def read_blank : List Nat := (ObeliskDictionary.otherNatLists read_hit read_hit)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_startHit
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_same)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_2_list : List Nat := read_zero
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_all
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_all
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_anticipates
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := read_opens
def fw_4 (i : Fin 5) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_closes
def fq_4 (i : Fin 5) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_5_list : List Nat := read_closes
def fw_5 (i : Fin 5) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_opens
def fq_5 (i : Fin 5) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 2 4) := by decide

def fw_6_list : List Nat := read_both
def fw_6 (i : Fin 5) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_names)
def fq_6 (i : Fin 5) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_7_list : List Nat := read_blank
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_hit
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := read_blank
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_second)
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_9_list : List Nat := read_blank
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_target
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := read_target
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_which
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_contributed))
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_contributed))
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_contributed))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_contributed))
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_contributed))
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_contributed))
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_contributed))
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_zero
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_recovered) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_contributed))
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_pc_verified
#print axioms alg_pcd_verified
#print axioms alg_pcdg_verified
#print axioms alg_z_verified
#print axioms alg_direct_verified
#print axioms alg_ba_verified
#print axioms alg_ab_verified
#print axioms alg_back_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
end Cert_AccessTest
