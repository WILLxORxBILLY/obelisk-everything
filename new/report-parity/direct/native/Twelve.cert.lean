import ForceDictionary
set_option autoImplicit false
namespace Cert_Twelve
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

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qZ_verified : ObeliskDictionary.SignedWord.eqWord alg_qZ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xy : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qX alg_qY) (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_xy_verified : alg_xy = false := by decide

def alg_yx : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qX) (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_yx_verified : alg_yx = true := by decide

def alg_xz : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qX alg_qZ) (ObeliskDictionary.SignedWord.inv alg_qY)))
theorem alg_xz_verified : alg_xz = true := by decide

def alg_yz : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qZ) (ObeliskDictionary.SignedWord.inv alg_qX)))
theorem alg_yz_verified : alg_yz = false := by decide

def alg_qB : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qX)
theorem alg_qB_verified : ObeliskDictionary.SignedWord.eqWord alg_qB (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qU : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX (ObeliskDictionary.SignedWord.mul alg_qX alg_qB))
theorem alg_qU_verified : ObeliskDictionary.SignedWord.eqWord alg_qU (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qV : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY (ObeliskDictionary.SignedWord.mul alg_qY alg_qZ))
theorem alg_qV_verified : ObeliskDictionary.SignedWord.eqWord alg_qV (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_uSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qU (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_uSign_verified : alg_uSign = false := by decide

def alg_vSign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qV (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_vSign_verified : alg_vSign = true := by decide

def case_direct : List (Fin 2 → Bool) := [alg_A, alg_B]

def case_longer : List (Fin 2 → Bool) := [alg_U, alg_V]

def case_rightBits : List (Fin 2 → Bool) := [alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_leftBits : List (Fin 2 → Bool) := [alg_I, alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_direct)

def read_one : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_direct)

def read_p : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_leftBits)

def read_q : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rightBits)

def read_roots : List Nat := (ObeliskDictionary.otherNatLists read_p read_q)

def read_directU : List Nat := (ObeliskDictionary.otherNatLists read_roots [(if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0)])

def read_directA : List Nat := (ObeliskDictionary.otherNatLists read_p read_q)

def read_innerU : List Nat := (ObeliskDictionary.otherNatLists read_roots [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])

def read_innerA : List Nat := (ObeliskDictionary.otherNatLists read_q read_p)

def read_middleU : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_p read_innerU) [(if alg_xz then 1 else 0), (if alg_yz then 1 else 0), (if alg_xz then 1 else 0), (if alg_yz then 1 else 0), (if alg_xz then 1 else 0), (if alg_yz then 1 else 0), (if alg_xz then 1 else 0), (if alg_yz then 1 else 0)])

def read_middleA : List Nat := (ObeliskDictionary.otherNatLists read_innerA (ObeliskDictionary.otherNatLists read_p read_innerU))

def read_finalU : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_p read_middleU) [(if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0)])

def read_finalA : List Nat := (ObeliskDictionary.otherNatLists read_middleA (ObeliskDictionary.otherNatLists read_p read_middleU))

def read_allZero : List Nat := (ObeliskDictionary.otherNatLists read_p read_p)

def read_delta : List Nat := (ObeliskDictionary.otherNatLists read_directA read_finalA)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_one
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_direct)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_longer)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_longer)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists [(if alg_xy then 1 else 0), (if alg_yx then 1 else 0)] [(if alg_uSign then 1 else 0), (if alg_vSign then 1 else 0)])
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_allZero
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_directU read_innerU)
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_allZero
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_directA read_innerA)
def fq_6 (i : Fin 8) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_allZero
def fw_7 (i : Fin 8) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_directU read_finalU)
def fq_7 (i : Fin 8) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [1, 0, 1, 1, 0, 0, 0, 1]
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_delta
def fq_8 (i : Fin 8) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_9_list : List Nat := [1, 0, 1, 1, 0, 0, 0, 1]
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_delta
def fq_9 (i : Fin 8) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0, 0, 1, 1, 0, 0, 0, 0]
def fw_10 (i : Fin 8) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_directA
def fq_10 (i : Fin 8) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_11_list : List Nat := [0, 0, 1, 1, 0, 0, 0, 0]
def fw_11 (i : Fin 8) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_finalA
def fq_11 (i : Fin 8) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_12_list : List Nat := [0, 0, 1, 1, 0, 0, 0, 0]
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_directU [(if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0), (if alg_xy then 1 else 0), (if alg_yx then 1 else 0)])
def fq_12 (i : Fin 8) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_A_verified
#print axioms alg_B_verified
#print axioms alg_D_verified
#print axioms alg_E_verified
#print axioms alg_U_verified
#print axioms alg_V_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qZ_verified
#print axioms alg_xy_verified
#print axioms alg_yx_verified
#print axioms alg_xz_verified
#print axioms alg_yz_verified
#print axioms alg_qB_verified
#print axioms alg_qU_verified
#print axioms alg_qV_verified
#print axioms alg_uSign_verified
#print axioms alg_vSign_verified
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
end Cert_Twelve
