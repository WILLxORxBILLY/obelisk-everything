import ForceDictionary
set_option autoImplicit false
namespace Cert_Threshold
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false], [false, false, false, true], [true, false, false, false], [false, true, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_e01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e01_verified : ObeliskDictionary.SignedWord.eqWord alg_e01 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e02_verified : ObeliskDictionary.SignedWord.eqWord alg_e02 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e03_verified : ObeliskDictionary.SignedWord.eqWord alg_e03 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e02)
theorem alg_e12_verified : ObeliskDictionary.SignedWord.eqWord alg_e12 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e03)
theorem alg_e13_verified : ObeliskDictionary.SignedWord.eqWord alg_e13 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_z : Bool := (ObeliskDictionary.SignedWord.signBit alg_e01)
theorem alg_z_verified : alg_z = false := by decide

def alg_o : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_e01 alg_e01))
theorem alg_o_verified : alg_o = true := by decide

def alg_quiet : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e12) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e12 alg_e03)))
theorem alg_quiet_verified : ObeliskDictionary.SignedWord.eqWord alg_quiet (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_left : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e03) alg_e12)
theorem alg_left_verified : ObeliskDictionary.SignedWord.eqWord alg_left (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_baseXA : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e02 alg_e12)
theorem alg_baseXA_verified : ObeliskDictionary.SignedWord.eqWord alg_baseXA (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_changedXA : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e12 alg_e02)
theorem alg_changedXA_verified : ObeliskDictionary.SignedWord.eqWord alg_changedXA (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_baseRight : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_baseXA alg_e03)
theorem alg_baseRight_verified : ObeliskDictionary.SignedWord.eqWord alg_baseRight (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_changedXA alg_e03)
theorem alg_right_verified : ObeliskDictionary.SignedWord.eqWord alg_right (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_baseRatio : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left (ObeliskDictionary.SignedWord.inv alg_baseRight))
theorem alg_baseRatio_verified : ObeliskDictionary.SignedWord.eqWord alg_baseRatio (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left (ObeliskDictionary.SignedWord.inv alg_right))
theorem alg_ratio_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_leftRef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left (ObeliskDictionary.SignedWord.inv alg_e13))
theorem alg_leftRef_verified : ObeliskDictionary.SignedWord.eqWord alg_leftRef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rightRef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_right (ObeliskDictionary.SignedWord.inv alg_e13))
theorem alg_rightRef_verified : ObeliskDictionary.SignedWord.eqWord alg_rightRef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_quietBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_quiet)
theorem alg_quietBit_verified : alg_quietBit = false := by decide

def alg_baseBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_baseRatio)
theorem alg_baseBit_verified : alg_baseBit = false := by decide

def alg_errorBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio)
theorem alg_errorBit_verified : alg_errorBit = true := by decide

def alg_leftBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_leftRef)
theorem alg_leftBit_verified : alg_leftBit = false := by decide

def alg_rightBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_rightRef)
theorem alg_rightBit_verified : alg_rightBit = true := by decide

def alg_laterL : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_left)
theorem alg_laterL_verified : ObeliskDictionary.SignedWord.eqWord alg_laterL (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_laterR : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_right)
theorem alg_laterR_verified : ObeliskDictionary.SignedWord.eqWord alg_laterR (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_laterLRef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_laterL (ObeliskDictionary.SignedWord.inv alg_e01))
theorem alg_laterLRef_verified : ObeliskDictionary.SignedWord.eqWord alg_laterLRef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_laterRRef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_laterR (ObeliskDictionary.SignedWord.inv alg_e01))
theorem alg_laterRRef_verified : ObeliskDictionary.SignedWord.eqWord alg_laterRRef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_laterLBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_laterLRef)
theorem alg_laterLBit_verified : alg_laterLBit = true := by decide

def alg_laterRBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_laterRRef)
theorem alg_laterRBit_verified : alg_laterRBit = false := by decide

def alg_xx : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_xx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx) = [false, false, true, true] := by decide

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [true, true, false, false] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [true, false, true, true] := by decide

def alg_target : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_target_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_target) = [true, false, false, true] := by decide

def alg_twiceA : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e12 alg_e01) alg_e01)
theorem alg_twiceA_verified : ObeliskDictionary.SignedWord.eqWord alg_twiceA (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_twiceB : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e12) alg_e02)
theorem alg_twiceB_verified : ObeliskDictionary.SignedWord.eqWord alg_twiceB (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_twiceARef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_twiceA (ObeliskDictionary.SignedWord.inv alg_e12))
theorem alg_twiceARef_verified : ObeliskDictionary.SignedWord.eqWord alg_twiceARef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_twiceBRef : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_twiceB (ObeliskDictionary.SignedWord.inv alg_e12))
theorem alg_twiceBRef_verified : ObeliskDictionary.SignedWord.eqWord alg_twiceBRef (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_turnA : Bool := (ObeliskDictionary.SignedWord.signBit alg_twiceARef)
theorem alg_turnA_verified : alg_turnA = true := by decide

def alg_turnB : Bool := (ObeliskDictionary.SignedWord.signBit alg_twiceBRef)
theorem alg_turnB_verified : alg_turnB = false := by decide

def case_gaps : List (Fin 4 → Bool) := [alg_r, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_zz), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile alg_xx alg_zz), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), alg_target, alg_xx, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_zz, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_zz), (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_now : List (Fin 4 → Bool) := [alg_target]

def case_later : List (Fin 4 → Bool) := [alg_r]

def read_x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_gaps)

def read_x2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_gaps)

def read_z1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_gaps)

def read_z2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_gaps)

def read_exposed : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_gaps)

def read_seeNow : List Nat := (ObeliskDictionary.otherNatLists [(if alg_o then 1 else 0)] (ObeliskDictionary.compareProfileCases modelD alg_r case_now))

def read_seeLater : List Nat := (ObeliskDictionary.otherNatLists [(if alg_o then 1 else 0)] (ObeliskDictionary.compareProfileCases modelD alg_r case_later))

def read_diffNow : List Nat := (ObeliskDictionary.changeNatLists read_seeNow (ObeliskDictionary.otherNatLists [(if alg_leftBit then 1 else 0)] [(if alg_rightBit then 1 else 0)]))

def read_diffLater : List Nat := (ObeliskDictionary.changeNatLists read_seeLater (ObeliskDictionary.otherNatLists [(if alg_laterLBit then 1 else 0)] [(if alg_laterRBit then 1 else 0)]))

def fw_0_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_quietBit then 1 else 0), (if alg_baseBit then 1 else 0), (if alg_leftBit then 1 else 0)]
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_errorBit then 1 else 0), (if alg_rightBit then 1 else 0)]
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [(if alg_z then 1 else 0)]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_laterLBit then 1 else 0)]
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [(if alg_z then 1 else 0)]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_laterRBit then 1 else 0)]
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_x1, read_x2, read_z1, read_z2] 15)
def pr_4 (i : Fin 15) : Nat := pr_4_list.getD i.1 0
def pid_4 (i : Fin 15) : Nat := i.1
theorem j_4_perp_checked : ObeliskUnified.Covers pr_4 pid_4 := (fibre_iff pr_4 pid_4).mp (checkFibre_sound rfl)

def fw_5_list : List Nat := read_exposed
def fw_5 (i : Fin 15) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_z then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fq_5 (i : Fin 15) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_exposed
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_z then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_o then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fq_6 (i : Fin 15) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_7_list : List Nat := [(if alg_z then 1 else 0)]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_diffNow
def fq_7 (i : Fin 1) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [(if alg_z then 1 else 0)]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_diffLater
def fq_8 (i : Fin 1) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [(if alg_z then 1 else 0)]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_turnA then 1 else 0)]
def fq_9 (i : Fin 1) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [(if alg_z then 1 else 0)]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_turnB then 1 else 0)]
def fq_10 (i : Fin 1) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_e01_verified
#print axioms alg_e02_verified
#print axioms alg_e03_verified
#print axioms alg_e12_verified
#print axioms alg_e13_verified
#print axioms alg_z_verified
#print axioms alg_o_verified
#print axioms alg_quiet_verified
#print axioms alg_left_verified
#print axioms alg_baseXA_verified
#print axioms alg_changedXA_verified
#print axioms alg_baseRight_verified
#print axioms alg_right_verified
#print axioms alg_baseRatio_verified
#print axioms alg_ratio_verified
#print axioms alg_leftRef_verified
#print axioms alg_rightRef_verified
#print axioms alg_quietBit_verified
#print axioms alg_baseBit_verified
#print axioms alg_errorBit_verified
#print axioms alg_leftBit_verified
#print axioms alg_rightBit_verified
#print axioms alg_laterL_verified
#print axioms alg_laterR_verified
#print axioms alg_laterLRef_verified
#print axioms alg_laterRRef_verified
#print axioms alg_laterLBit_verified
#print axioms alg_laterRBit_verified
#print axioms alg_xx_verified
#print axioms alg_zz_verified
#print axioms alg_r_verified
#print axioms alg_target_verified
#print axioms alg_twiceA_verified
#print axioms alg_twiceB_verified
#print axioms alg_twiceARef_verified
#print axioms alg_twiceBRef_verified
#print axioms alg_turnA_verified
#print axioms alg_turnB_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_perp_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
end Cert_Threshold
