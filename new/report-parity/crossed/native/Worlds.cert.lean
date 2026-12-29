import ForceDictionary
set_option autoImplicit false
namespace Cert_Worlds
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, true], [true, false, true, false], [false, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_origin : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_origin_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_origin) = [false, false, false, false] := by decide

def alg_crossed : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_crossed_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossed) = [false, true, false, true] := by decide

def alg_midL : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_midL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midL) = [true, true, true, true] := by decide

def alg_endL : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_midL)
theorem alg_endL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_endL) = [true, false, true, true] := by decide

def alg_midR : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_midR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midR) = [true, true, true, false] := by decide

def alg_endR : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_crossed alg_midR)
theorem alg_endR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_endR) = [true, false, true, true] := by decide

def alg_silent : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_silent_verified : alg_silent = false := by decide

def alg_stepL : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_stepL_verified : alg_stepL = true := by decide

def alg_nextL : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_midL)
theorem alg_nextL_verified : alg_nextL = true := by decide

def alg_stepR : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_stepR_verified : alg_stepR = true := by decide

def alg_nextR : Bool := (ObeliskDictionary.pairD modelD alg_crossed alg_midR)
theorem alg_nextR_verified : alg_nextR = true := by decide

def alg_zero : Fin 4 → Bool := alg_origin
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false] := by decide

def alg_actorGap : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_crossed (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_actorGap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorGap) = [false, false, false, false] := by decide

def alg_finalGap : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_endL alg_endR)
theorem alg_finalGap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalGap) = [false, false, false, false] := by decide

def alg_midGap : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_midL alg_midR)
theorem alg_midGap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midGap) = [false, false, false, true] := by decide

def case_mids : List (Fin 4 → Bool) := [alg_midL, alg_midR]

def case_left : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_midL, alg_endL]

def case_right : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_midR, alg_endR]

def read_zero : List Nat := (ObeliskDictionary.profileToNatList modelD alg_origin)

def read_meetD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_mids)

def read_XL : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_left)

def read_YL : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_left)

def read_AL : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_left)

def read_DL : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_left)

def read_ML : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_midL case_left)

def read_EL : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_endL case_left)

def read_XR : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_right)

def read_YR : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_right)

def read_AR : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_right)

def read_DR : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_right)

def read_MR : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_midR case_right)

def read_ER : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_endR case_right)

def read_none : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_origin case_left)

def fw_0_list : List Nat := [0, 1, 1, 1, 1]
def fw_0 (i : Fin 5) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_silent then 1 else 0), (if alg_stepL then 1 else 0), (if alg_nextL then 1 else 0), (if alg_stepR then 1 else 0), (if alg_nextR then 1 else 0)]
def fq_0 (i : Fin 5) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 1, 1, 1, 1]
def fw_1 (i : Fin 5) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_silent then 1 else 0), (if alg_stepL then 1 else 0), (if alg_nextL then 1 else 0), (if alg_stepR then 1 else 0), (if alg_nextR then 1 else 0)]
def fq_1 (i : Fin 5) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_actorGap)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_finalGap)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_midGap)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_5_list : List Nat := [0, 1]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_meetD
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0, 1]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_meetD
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def pr_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_XL, read_YL, read_AL, read_DL] 6)
def pr_7 (i : Fin 6) : Nat := pr_7_list.getD i.1 0
def pid_7 (i : Fin 6) : Nat := i.1
theorem j_7_perp_checked : ObeliskUnified.Covers pr_7 pid_7 := (fibre_iff pr_7 pid_7).mp (checkFibre_sound rfl)

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_XR, read_YR, read_AR, read_DR] 6)
def pr_8 (i : Fin 6) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 6) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := read_none
def fw_9 (i : Fin 6) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_XL read_XR)
def fq_9 (i : Fin 6) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 6) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_YL read_YR)
def fq_10 (i : Fin 6) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 6) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_AL read_AR)
def fq_11 (i : Fin 6) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_none
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false]
def fq_12 (i : Fin 6) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_none
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false]
def fq_13 (i : Fin 6) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_none
def fw_14 (i : Fin 6) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_EL read_ER)
def fq_14 (i : Fin 6) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 1, 0]
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_DL
def fq_15 (i : Fin 6) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 1, 0]
def fw_16 (i : Fin 6) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_DR
def fq_16 (i : Fin 6) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

#print axioms modelD_valid
#print axioms alg_origin_verified
#print axioms alg_crossed_verified
#print axioms alg_midL_verified
#print axioms alg_endL_verified
#print axioms alg_midR_verified
#print axioms alg_endR_verified
#print axioms alg_silent_verified
#print axioms alg_stepL_verified
#print axioms alg_nextL_verified
#print axioms alg_stepR_verified
#print axioms alg_nextR_verified
#print axioms alg_zero_verified
#print axioms alg_actorGap_verified
#print axioms alg_finalGap_verified
#print axioms alg_midGap_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_perp_checked
#print axioms j_8_perp_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
end Cert_Worlds
