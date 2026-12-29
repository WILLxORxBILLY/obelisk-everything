import ForceDictionary
set_option autoImplicit false
namespace Cert_Spectrum
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_A : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_A_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_A) = [true, true] := by decide

def alg_B : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_B_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_B) = [true, true] := by decide

def alg_W : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_A)
theorem alg_W_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_W) = [false, true] := by decide

def alg_H : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_A)
theorem alg_H_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_H) = [true, false] := by decide

def alg_J : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_B)
theorem alg_J_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_J) = [true, false] := by decide

def alg_P : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_W alg_H)
theorem alg_P_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_P) = [true, true] := by decide

def alg_Q : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_W alg_J)
theorem alg_Q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Q) = [true, true] := by decide

def alg_L : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_A alg_H)
theorem alg_L_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L) = [false, true] := by decide

def alg_M : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_A alg_J)
theorem alg_M_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_M) = [false, true] := by decide

def alg_S : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_L)
theorem alg_S_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_S) = [true, true] := by decide

def alg_T : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_M)
theorem alg_T_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_T) = [true, true] := by decide

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qA : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qA_verified : ObeliskDictionary.SignedWord.eqWord alg_qA (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qB : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qX)
theorem alg_qB_verified : ObeliskDictionary.SignedWord.eqWord alg_qB (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qW : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qA alg_qY)
theorem alg_qW_verified : ObeliskDictionary.SignedWord.eqWord alg_qW (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qH : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qA alg_qX)
theorem alg_qH_verified : ObeliskDictionary.SignedWord.eqWord alg_qH (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qJ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qB alg_qX)
theorem alg_qJ_verified : ObeliskDictionary.SignedWord.eqWord alg_qJ (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qP : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qH alg_qW)
theorem alg_qP_verified : ObeliskDictionary.SignedWord.eqWord alg_qP (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qQ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qJ alg_qW)
theorem alg_qQ_verified : ObeliskDictionary.SignedWord.eqWord alg_qQ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qS : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qH alg_qA) alg_qY)
theorem alg_qS_verified : ObeliskDictionary.SignedWord.eqWord alg_qS (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qT : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qJ alg_qA) alg_qY)
theorem alg_qT_verified : ObeliskDictionary.SignedWord.eqWord alg_qT (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_invA : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qA)
theorem alg_invA_verified : ObeliskDictionary.SignedWord.eqWord alg_invA (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qA alg_invA))
theorem alg_aSign_verified : alg_aSign = false := by decide

def alg_bSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qB alg_invA))
theorem alg_bSign_verified : alg_bSign = true := by decide

def alg_pSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qP alg_invA))
theorem alg_pSign_verified : alg_pSign = false := by decide

def alg_qSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qQ alg_invA))
theorem alg_qSign_verified : alg_qSign = true := by decide

def alg_sSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qS alg_invA))
theorem alg_sSign_verified : alg_sSign = false := by decide

def alg_tSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qT alg_invA))
theorem alg_tSign_verified : alg_tSign = true := by decide

def case_before : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_A, alg_A, alg_B, alg_H, alg_J, alg_H, alg_J, alg_L, alg_M]

def case_actor : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_W, alg_W, alg_A, alg_A, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_ends : List (Fin 2 → Bool) := [alg_A, alg_B, alg_P, alg_Q, alg_S, alg_T]

def case_levelTwo : List (Fin 2 → Bool) := [alg_H, alg_J]

def case_levelThree : List (Fin 2 → Bool) := [alg_L, alg_M]

def case_words : List (ObeliskDictionary.SignedWord 1) := [alg_qA, alg_qB, alg_qP, alg_qQ, alg_qS, alg_qT]

def read_endX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_ends)

def read_endY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_ends)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_endX
def fq_0 (i : Fin 6) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_endY
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_levelTwo)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 0]
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_levelTwo)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_levelThree)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_levelThree)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0, 1, 0, 1, 0, 1]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_aSign then 1 else 0), (if alg_bSign then 1 else 0), (if alg_pSign then 1 else 0), (if alg_qSign then 1 else 0), (if alg_sSign then 1 else 0), (if alg_tSign then 1 else 0)]
def fq_6 (i : Fin 6) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 1, 0, 1, 0, 1]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_aSign then 1 else 0), (if alg_bSign then 1 else 0), (if alg_pSign then 1 else 0), (if alg_qSign then 1 else 0), (if alg_sSign then 1 else 0), (if alg_tSign then 1 else 0)]
def fq_7 (i : Fin 6) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

#print axioms modelD_valid
#print axioms alg_A_verified
#print axioms alg_B_verified
#print axioms alg_W_verified
#print axioms alg_H_verified
#print axioms alg_J_verified
#print axioms alg_P_verified
#print axioms alg_Q_verified
#print axioms alg_L_verified
#print axioms alg_M_verified
#print axioms alg_S_verified
#print axioms alg_T_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qA_verified
#print axioms alg_qB_verified
#print axioms alg_qW_verified
#print axioms alg_qH_verified
#print axioms alg_qJ_verified
#print axioms alg_qP_verified
#print axioms alg_qQ_verified
#print axioms alg_qS_verified
#print axioms alg_qT_verified
#print axioms alg_invA_verified
#print axioms alg_aSign_verified
#print axioms alg_bSign_verified
#print axioms alg_pSign_verified
#print axioms alg_qSign_verified
#print axioms alg_sSign_verified
#print axioms alg_tSign_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
end Cert_Spectrum
