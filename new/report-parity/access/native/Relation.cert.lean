import ForceDictionary
set_option autoImplicit false
namespace Cert_Relation
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true, true, true], [true, false, true, true, true, true, true], [true, true, false, true, true, true, true], [true, true, true, false, true, true, true], [true, true, true, true, false, true, true], [true, true, true, true, true, false, true], [true, true, true, true, true, true, false]]
def modelD (i j : Fin 7) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, false, false, false, false, false] := by decide

def alg_DE : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, false, true, true, false, false] := by decide

def alg_DF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_DF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DF) = [false, false, false, true, false, true, false] := by decide

def alg_DG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_DG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DG) = [false, false, false, true, false, false, true] := by decide

def alg_EF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_EF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EF) = [false, false, false, false, true, true, false] := by decide

def alg_topL : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7))))
theorem alg_topL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_topL) = [false, false, false, true, true, true, true] := by decide

def alg_topR : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) alg_AB))
theorem alg_topR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_topR) = [false, false, false, false, false, false, false] := by decide

def alg_sumL : Fin 7 → Bool := (ObeliskDictionary.otherProfile alg_topL (ObeliskDictionary.otherProfile alg_DE (ObeliskDictionary.otherProfile alg_DF alg_DG)))
theorem alg_sumL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sumL) = [false, false, false, false, false, false, false] := by decide

def alg_sumR : Fin 7 → Bool := (ObeliskDictionary.otherProfile alg_topR (ObeliskDictionary.otherProfile alg_DE (ObeliskDictionary.otherProfile alg_DF alg_EF)))
theorem alg_sumR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sumR) = [false, false, false, false, false, false, false] := by decide

def case_rosterL : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), alg_DE, alg_DF, alg_DG]

def case_rosterR : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)), alg_AB, alg_DE, alg_DF, alg_EF]

def case_seeds : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7))]

def case_third : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), alg_AB]

def read_l1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) case_rosterL)

def read_l2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) case_rosterL)

def read_l3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) case_rosterL)

def read_l4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_rosterL)

def read_l5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DF case_rosterL)

def read_l6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DG case_rosterL)

def read_r1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) case_rosterR)

def read_r2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) case_rosterR)

def read_r3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_rosterR)

def read_r4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_rosterR)

def read_r5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DF case_rosterR)

def read_r6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_EF case_rosterR)

def read_silenceL : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_sumL case_seeds)

def read_silenceR : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_sumR case_seeds)

def read_d : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_third)

def read_dl : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_rosterL)

def read_el : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) case_rosterL)

def read_dr : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_rosterR)

def read_er : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) case_rosterR)

def read_abl : List Nat := (ObeliskDictionary.changeNatLists read_l1 read_l2)

def read_del : List Nat := (ObeliskDictionary.changeNatLists read_dl read_el)

def read_abr : List Nat := (ObeliskDictionary.changeNatLists read_r1 read_r2)

def read_der : List Nat := (ObeliskDictionary.changeNatLists read_dr read_er)

def read_sl : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_abl (ObeliskDictionary.otherNatLists read_dl read_el)) (ObeliskDictionary.changeNatLists read_del (ObeliskDictionary.otherNatLists read_l1 read_l2))) (ObeliskDictionary.changeNatLists read_abl read_del))

def read_sr : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_abr (ObeliskDictionary.otherNatLists read_dr read_er)) (ObeliskDictionary.changeNatLists read_der (ObeliskDictionary.otherNatLists read_r1 read_r2))) (ObeliskDictionary.changeNatLists read_abr read_der))

def read_coeffL : List Nat := (ObeliskDictionary.otherNatLists read_sl read_l3)

def read_coeffR : List Nat := (ObeliskDictionary.otherNatLists read_sr (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) case_rosterR))

def fw_0_list : List Nat := [0, 0, 0, 0, 0]
def fw_0 (i : Fin 5) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true]
def fq_0 (i : Fin 5) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l1 read_r1)
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l2 read_r2)
def fq_2 (i : Fin 6) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l3 read_r3)
def fq_3 (i : Fin 6) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l4 read_r4)
def fq_4 (i : Fin 6) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l5 read_r5)
def fq_5 (i : Fin 6) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l6 read_r6)
def fq_6 (i : Fin 6) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_l1, read_l2, read_l3, read_l4, read_l5, read_l6] 6)
def pr_7 (i : Fin 6) : Nat := pr_7_list.getD i.1 0
def pid_7 (i : Fin 6) : Nat := i.1
theorem j_7_perp_checked : ObeliskUnified.Covers pr_7 pid_7 := (fibre_iff pr_7 pid_7).mp (checkFibre_sound rfl)

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 7) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_silenceL
def fq_8 (i : Fin 7) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 7) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_silenceR
def fq_9 (i : Fin 7) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [1, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_d
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [1, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_d
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_12_list : List Nat := [0, 0]
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_d
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def fw_13_list : List Nat := [0, 0, 1, 0, 0, 0]
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_coeffL
def fq_13 (i : Fin 6) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 1, 0, 0, 0]
def fw_14 (i : Fin 6) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_coeffL
def fq_14 (i : Fin 6) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_coeffR
def fq_15 (i : Fin 6) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_DE_verified
#print axioms alg_DF_verified
#print axioms alg_DG_verified
#print axioms alg_EF_verified
#print axioms alg_topL_verified
#print axioms alg_topR_verified
#print axioms alg_sumL_verified
#print axioms alg_sumR_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_perp_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_covers_refuted
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
end Cert_Relation
