import ForceDictionary
set_option autoImplicit false
namespace Cert_Sync
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true], [true, false, true, true, true], [true, true, false, true, true], [true, true, true, false, true], [true, true, true, true, false]]
def modelD (i j : Fin 5) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, false, false, false] := by decide

def alg_BC : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [false, true, true, false, false] := by decide

def alg_CD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, false, true, true, false] := by decide

def alg_DE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, false, true, true] := by decide

def alg_EA : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)))
theorem alg_EA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EA) = [true, false, false, false, true] := by decide

def alg_w0 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB)
theorem alg_w0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0) = [true, false, true, true, true] := by decide

def alg_w1 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_BC)
theorem alg_w1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1) = [true, false, true, false, false] := by decide

def alg_w2 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_CD)
theorem alg_w2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2) = [false, true, false, true, false] := by decide

def alg_w3 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_w3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3) = [true, true, false, true, true] := by decide

def alg_w4 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)))
theorem alg_w4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w4) = [true, false, false, true, false] := by decide

def alg_sumL : Fin 5 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))))))
theorem alg_sumL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sumL) = [false, false, false, false, false] := by decide

def alg_sumR : Fin 5 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.otherProfile alg_AB (ObeliskDictionary.otherProfile alg_BC (ObeliskDictionary.otherProfile alg_CD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))))))
theorem alg_sumR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sumR) = [false, false, false, false, false] := by decide

def case_rolesL : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))]

def case_rolesR : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), alg_AB, alg_BC, alg_CD, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))]

def case_bankL : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EA]

def case_bankR : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), alg_AB, alg_BC, alg_CD, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), alg_w0, alg_w1, alg_w2, alg_w3, alg_w4]

def read_totalL : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_sumL case_rolesL)

def read_totalR : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_sumR case_rolesL)

def read_l0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_bankL)

def read_r0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_bankR)

def read_j0 : List Nat := (ObeliskDictionary.changeNatLists read_l0 read_r0)

def read_l1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_bankL)

def read_r1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_bankR)

def read_j1 : List Nat := (ObeliskDictionary.changeNatLists read_l1 read_r1)

def read_l2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_bankL)

def read_r2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BC case_bankR)

def read_j2 : List Nat := (ObeliskDictionary.changeNatLists read_l2 read_r2)

def read_l3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_bankL)

def read_r3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CD case_bankR)

def read_j3 : List Nat := (ObeliskDictionary.changeNatLists read_l3 read_r3)

def read_l4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_bankL)

def read_r4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_bankR)

def read_j4 : List Nat := (ObeliskDictionary.changeNatLists read_l4 read_r4)

def read_l5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_bankL)

def read_r5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w0 case_bankR)

def read_j5 : List Nat := (ObeliskDictionary.changeNatLists read_l5 read_r5)

def read_l6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BC case_bankL)

def read_r6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w1 case_bankR)

def read_j6 : List Nat := (ObeliskDictionary.changeNatLists read_l6 read_r6)

def read_l7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CD case_bankL)

def read_r7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w2 case_bankR)

def read_j7 : List Nat := (ObeliskDictionary.changeNatLists read_l7 read_r7)

def read_l8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_bankL)

def read_r8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w3 case_bankR)

def read_j8 : List Nat := (ObeliskDictionary.changeNatLists read_l8 read_r8)

def read_l9 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_EA case_bankL)

def read_r9 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w4 case_bankR)

def read_j9 : List Nat := (ObeliskDictionary.changeNatLists read_l9 read_r9)

def fw_0_list : List Nat := [0, 0, 0, 0, 0]
def fw_0 (i : Fin 5) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_totalL
def fq_0 (i : Fin 5) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0]
def fw_1 (i : Fin 5) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_totalR
def fq_1 (i : Fin 5) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 0]
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true]
def fq_3 (i : Fin 2) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [0, 0]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, true]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0, 0]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, true]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [1, 0]
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, false]
def fq_7 (i : Fin 2) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [1, 0]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, false]
def fq_8 (i : Fin 2) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_9_list : List Nat := [1, 0]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [true, false]
def fq_9 (i : Fin 2) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [1, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true, false]
def fq_10 (i : Fin 2) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_11_list : List Nat := [1, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true, false]
def fq_11 (i : Fin 2) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [1, 0]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, false]
def fq_12 (i : Fin 2) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_13_list : List Nat := [1, 0]
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [true, false]
def fq_13 (i : Fin 2) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [1, 0]
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, false]
def fq_14 (i : Fin 2) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_15_list : List Nat := [1, 0]
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, false]
def fq_15 (i : Fin 2) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [1, 0]
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, false]
def fq_16 (i : Fin 2) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_17_list : List Nat := [1, 0]
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [true, false]
def fq_17 (i : Fin 2) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_18_list : List Nat := [1, 0]
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [true, false]
def fq_18 (i : Fin 2) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0]
def fw_19 (i : Fin 4) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [true, true, true, true]
def fq_19 (i : Fin 4) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0]
def fw_20 (i : Fin 4) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [true, true, true, true]
def fq_20 (i : Fin 4) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0]
def fw_21 (i : Fin 4) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [true, true, true, true]
def fq_21 (i : Fin 4) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0]
def fw_22 (i : Fin 4) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [true, true, true, true]
def fq_22 (i : Fin 4) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0]
def fw_23 (i : Fin 4) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [true, true, true, true]
def fq_23 (i : Fin 4) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_24_list : List Nat := [1, 0]
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, true]
def fq_24 (i : Fin 2) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [1, 0]
def fw_25 (i : Fin 2) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, true]
def fq_25 (i : Fin 2) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def pr_26_list : List Nat := (ObeliskDictionary.packJointReadings [read_l0, read_l1, read_l2, read_l3, read_l4, read_l5, read_l6, read_l7, read_l8, read_l9] 10)
def pr_26 (i : Fin 10) : Nat := pr_26_list.getD i.1 0
def pid_26 (i : Fin 10) : Nat := i.1
theorem j_26_perp_checked : ObeliskUnified.Covers pr_26 pid_26 := (fibre_iff pr_26 pid_26).mp (checkFibre_sound rfl)

def pr_27_list : List Nat := (ObeliskDictionary.packJointReadings [read_r0, read_r1, read_r2, read_r3, read_r4, read_r5, read_r6, read_r7, read_r8, read_r9] 10)
def pr_27 (i : Fin 10) : Nat := pr_27_list.getD i.1 0
def pid_27 (i : Fin 10) : Nat := i.1
theorem j_27_perp_checked : ObeliskUnified.Covers pr_27 pid_27 := (fibre_iff pr_27 pid_27).mp (checkFibre_sound rfl)

def pr_28_list : List Nat := (ObeliskDictionary.packJointReadings [read_j0, read_j1, read_j2, read_j3, read_j4, read_j5, read_j6, read_j7, read_j8, read_j9] 10)
def pr_28 (i : Fin 10) : Nat := pr_28_list.getD i.1 0
def pid_28 (i : Fin 10) : Nat := i.1
theorem j_28_perp_checked : ObeliskUnified.Covers pr_28 pid_28 := (fibre_iff pr_28 pid_28).mp (checkFibre_sound rfl)

def pr_29_list : List Nat := (ObeliskDictionary.packJointReadings [read_l0, read_l1, read_l2, read_l3, read_l4] 10)
def pr_29 (i : Fin 10) : Nat := pr_29_list.getD i.1 0
def pid_29 (i : Fin 10) : Nat := i.1
theorem j_29_perp_checked : ObeliskUnified.Covers pr_29 pid_29 := (fibre_iff pr_29 pid_29).mp (checkFibre_sound rfl)

def pr_30_list : List Nat := (ObeliskDictionary.packJointReadings [read_r0, read_r1, read_r2, read_r3, read_r4] 10)
def pr_30 (i : Fin 10) : Nat := pr_30_list.getD i.1 0
def pid_30 (i : Fin 10) : Nat := i.1
theorem j_30_perp_checked : ObeliskUnified.Covers pr_30 pid_30 := (fibre_iff pr_30 pid_30).mp (checkFibre_sound rfl)

def pr_31_list : List Nat := (ObeliskDictionary.packJointReadings [read_j0, read_j1, read_j2, read_j3, read_j4] 10)
def pr_31 (i : Fin 10) : Nat := pr_31_list.getD i.1 0
def pid_31 (i : Fin 10) : Nat := i.1
theorem j_31_perp_checked : ObeliskUnified.Covers pr_31 pid_31 := (fibre_iff pr_31 pid_31).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_BC_verified
#print axioms alg_CD_verified
#print axioms alg_DE_verified
#print axioms alg_EA_verified
#print axioms alg_w0_verified
#print axioms alg_w1_verified
#print axioms alg_w2_verified
#print axioms alg_w3_verified
#print axioms alg_w4_verified
#print axioms alg_sumL_verified
#print axioms alg_sumR_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_perp_checked
#print axioms j_27_perp_checked
#print axioms j_28_perp_checked
#print axioms j_29_perp_checked
#print axioms j_30_perp_checked
#print axioms j_31_perp_checked
end Cert_Sync
