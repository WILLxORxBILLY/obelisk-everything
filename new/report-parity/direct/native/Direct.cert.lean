import ForceDictionary
set_option autoImplicit false
namespace Cert_Direct
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false] := by decide

def alg_A : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_A_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_A) = [true, true] := by decide

def alg_B : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_B_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_B) = [true, true] := by decide

def alg_D : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_B (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_D_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_D) = [true, false] := by decide

def alg_E : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_A (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_E_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_E) = [false, true] := by decide

def alg_U : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_D (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_U_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_U) = [true, true] := by decide

def alg_V : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_E (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_V_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_V) = [true, true] := by decide

def alg_C : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_A (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_C_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_C) = [true, false] := by decide

def alg_F : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_B (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_F_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_F) = [false, true] := by decide

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qA : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qA_verified : ObeliskDictionary.SignedWord.eqWord alg_qA (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qB : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qX)
theorem alg_qB_verified : ObeliskDictionary.SignedWord.eqWord alg_qB (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qD : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qB)
theorem alg_qD_verified : ObeliskDictionary.SignedWord.eqWord alg_qD (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qE : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qA)
theorem alg_qE_verified : ObeliskDictionary.SignedWord.eqWord alg_qE (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qU : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qD)
theorem alg_qU_verified : ObeliskDictionary.SignedWord.eqWord alg_qU (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qV : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qE)
theorem alg_qV_verified : ObeliskDictionary.SignedWord.eqWord alg_qV (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qC : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qA)
theorem alg_qC_verified : ObeliskDictionary.SignedWord.eqWord alg_qC (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qF : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qB)
theorem alg_qF_verified : ObeliskDictionary.SignedWord.eqWord alg_qF (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_invX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qX)
theorem alg_invX_verified : ObeliskDictionary.SignedWord.eqWord alg_invX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_invY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qY)
theorem alg_invY_verified : ObeliskDictionary.SignedWord.eqWord alg_invY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_invZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qA)
theorem alg_invZ_verified : ObeliskDictionary.SignedWord.eqWord alg_invZ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_sX : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qX alg_invX))
theorem alg_sX_verified : alg_sX = false := by decide

def alg_sY : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qY alg_invY))
theorem alg_sY_verified : alg_sY = false := by decide

def alg_sA : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qA alg_invZ))
theorem alg_sA_verified : alg_sA = false := by decide

def alg_sU : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qU alg_invZ))
theorem alg_sU_verified : alg_sU = false := by decide

def alg_sB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qB alg_invZ))
theorem alg_sB_verified : alg_sB = true := by decide

def alg_sV : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qV alg_invZ))
theorem alg_sV_verified : alg_sV = true := by decide

def alg_sE : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qE alg_invX))
theorem alg_sE_verified : alg_sE = false := by decide

def alg_sF : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qF alg_invX))
theorem alg_sF_verified : alg_sF = true := by decide

def alg_sD : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qD alg_invY))
theorem alg_sD_verified : alg_sD = false := by decide

def alg_sC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qC alg_invY))
theorem alg_sC_verified : alg_sC = true := by decide

def case_bank : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_A, alg_U, alg_B, alg_V, alg_E, alg_F, alg_D, alg_C]

def case_pairs : List (Fin 2 → Bool) := [alg_A, alg_U, alg_B, alg_V]

def case_leaf : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_I, alg_I, alg_I, alg_I, alg_I, alg_I, alg_I, alg_I]

def case_leftLeaf : List (Fin 2 → Bool) := [alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_rightLeaf : List (Fin 2 → Bool) := [alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_I, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_I, alg_I, alg_I, alg_I, alg_I]

def case_words : List (ObeliskDictionary.SignedWord 1) := [alg_qX, alg_qY, alg_qA, alg_qU, alg_qB, alg_qV, alg_qE, alg_qF, alg_qD, alg_qC]

def read_bx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_bank)

def read_byY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bank)

def read_none : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_bank)

def read_seedX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_leaf)

def read_seedY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_leaf)

def read_m00 : List Nat := (ObeliskDictionary.otherNatLists read_seedX read_seedY)

def read_directXY : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_leftLeaf) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rightLeaf))

def read_directYX : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_leftLeaf) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rightLeaf))

def read_m10 : List Nat := (ObeliskDictionary.otherNatLists read_m00 read_directXY)

def read_m01 : List Nat := (ObeliskDictionary.otherNatLists read_m00 read_directYX)

def read_m11 : List Nat := (ObeliskDictionary.otherNatLists read_m10 read_directYX)

def read_isZ : List Nat := (ObeliskDictionary.changeNatLists read_bx read_byY)

def read_positiveZ : List Nat := (ObeliskDictionary.otherNatLists read_isZ (ObeliskDictionary.changeNatLists read_isZ [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0), (if alg_sE then 1 else 0), (if alg_sF then 1 else 0), (if alg_sD then 1 else 0), (if alg_sC then 1 else 0)]))

def read_negativeZ : List Nat := (ObeliskDictionary.changeNatLists read_isZ [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0), (if alg_sE then 1 else 0), (if alg_sF then 1 else 0), (if alg_sD then 1 else 0), (if alg_sC then 1 else 0)])

def fw_0_list : List Nat := [0, 0, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pairs)
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_pairs)
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_none
def fw_2 (i : Fin 10) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_directXY read_directYX)
def fq_2 (i : Fin 10) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_none
def fw_3 (i : Fin 10) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_m00 (ObeliskDictionary.otherNatLists read_directXY read_directYX))
def fq_3 (i : Fin 10) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_none
def fw_4 (i : Fin 10) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_m11 (ObeliskDictionary.otherNatLists read_m01 read_directXY))
def fq_4 (i : Fin 10) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 1, 1]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0)]
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 1, 1]
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0)]
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_7_list : List Nat := read_isZ
def fw_7 (i : Fin 10) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_m00
def fq_7 (i : Fin 10) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_8_list : List Nat := read_positiveZ
def fw_8 (i : Fin 10) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_m10
def fq_8 (i : Fin 10) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def fw_9_list : List Nat := read_positiveZ
def fw_9 (i : Fin 10) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_m01
def fq_9 (i : Fin 10) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_10_list : List Nat := read_negativeZ
def fw_10 (i : Fin 10) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_m10
def fq_10 (i : Fin 10) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_11_list : List Nat := read_negativeZ
def fw_11 (i : Fin 10) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_m01
def fq_11 (i : Fin 10) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 5 4) := by decide

def fw_12_list : List Nat := read_positiveZ
def fw_12 (i : Fin 10) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_m11
def fq_12 (i : Fin 10) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def fw_13_list : List Nat := read_negativeZ
def fw_13 (i : Fin 10) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_m11
def fq_13 (i : Fin 10) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.free 5 4) := by decide

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_bx, read_byY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0), (if alg_sE then 1 else 0), (if alg_sF then 1 else 0), (if alg_sD then 1 else 0), (if alg_sC then 1 else 0)], read_m01] 10)
def r_14 (i : Fin 10) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_m10
def q_14 (i : Fin 10) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 10)) (y := (⟨3, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_bx, read_byY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0), (if alg_sE then 1 else 0), (if alg_sF then 1 else 0), (if alg_sD then 1 else 0), (if alg_sC then 1 else 0)], read_m10] 10)
def r_15 (i : Fin 10) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_m01
def q_15 (i : Fin 10) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 10)) (y := (⟨5, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def pr_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_bx, read_byY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sA then 1 else 0), (if alg_sU then 1 else 0), (if alg_sB then 1 else 0), (if alg_sV then 1 else 0), (if alg_sE then 1 else 0), (if alg_sF then 1 else 0), (if alg_sD then 1 else 0), (if alg_sC then 1 else 0)], read_m11] 10)
def pr_16 (i : Fin 10) : Nat := pr_16_list.getD i.1 0
def pid_16 (i : Fin 10) : Nat := i.1
theorem j_16_perp_checked : ObeliskUnified.Covers pr_16 pid_16 := (fibre_iff pr_16 pid_16).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_A_verified
#print axioms alg_B_verified
#print axioms alg_D_verified
#print axioms alg_E_verified
#print axioms alg_U_verified
#print axioms alg_V_verified
#print axioms alg_C_verified
#print axioms alg_F_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qA_verified
#print axioms alg_qB_verified
#print axioms alg_qD_verified
#print axioms alg_qE_verified
#print axioms alg_qU_verified
#print axioms alg_qV_verified
#print axioms alg_qC_verified
#print axioms alg_qF_verified
#print axioms alg_invX_verified
#print axioms alg_invY_verified
#print axioms alg_invZ_verified
#print axioms alg_sX_verified
#print axioms alg_sY_verified
#print axioms alg_sA_verified
#print axioms alg_sU_verified
#print axioms alg_sB_verified
#print axioms alg_sV_verified
#print axioms alg_sE_verified
#print axioms alg_sF_verified
#print axioms alg_sD_verified
#print axioms alg_sC_verified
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
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
#print axioms j_16_perp_checked
end Cert_Direct
