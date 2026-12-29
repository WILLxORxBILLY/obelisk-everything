import ForceDictionary
set_option autoImplicit false
namespace Cert_Path
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, true], [true, false, true, false], [false, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_X : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_X_verified : ObeliskDictionary.SignedWord.eqWord alg_X (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_Y : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_Y_verified : ObeliskDictionary.SignedWord.eqWord alg_Y (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_A : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_A_verified : ObeliskDictionary.SignedWord.eqWord alg_A (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_D : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_D_verified : ObeliskDictionary.SignedWord.eqWord alg_D (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_ML : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_Y alg_X)
theorem alg_ML_verified : ObeliskDictionary.SignedWord.eqWord alg_ML (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_EL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_ML alg_A)
theorem alg_EL_verified : ObeliskDictionary.SignedWord.eqWord alg_EL (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_MR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_Y alg_A)
theorem alg_MR_verified : ObeliskDictionary.SignedWord.eqWord alg_MR (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_ER : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_MR alg_X)
theorem alg_ER_verified : ObeliskDictionary.SignedWord.eqWord alg_ER (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_ratio : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_EL (ObeliskDictionary.SignedWord.inv alg_ER))
theorem alg_ratio_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def case_left : List (ObeliskDictionary.SignedWord 2) := [alg_X, alg_Y, alg_A, alg_D, alg_ML, alg_EL]

def case_right : List (ObeliskDictionary.SignedWord 2) := [alg_X, alg_Y, alg_A, alg_D, alg_MR, alg_ER]

def case_bank : List (ObeliskDictionary.SignedWord 2) := [alg_X, alg_Y, alg_A, alg_D, alg_ML, alg_EL, alg_MR, alg_ER]

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 1]
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, false]
def fq_1 (i : Fin 3) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0, 1]
def fw_2 (i : Fin 3) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, false]
def fq_2 (i : Fin 3) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 15) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 15) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_4 (i : Fin 15) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, true, true, true]
def fq_4 (i : Fin 15) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 12) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_5 (i : Fin 15) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, false, true, true]
def fq_5 (i : Fin 15) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 12) := by decide

def fw_6_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, true, true, true]
def fq_6 (i : Fin 15) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_7_list : List Nat := [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 15) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, false, true, true]
def fq_7 (i : Fin 15) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_8_list : List Nat := [1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_8 (i : Fin 15) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, true, true, true]
def fq_8 (i : Fin 15) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_9 (i : Fin 15) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [true, false, true, true, true, true, false, true, false, false, true, true, false, true, true]
def fq_9 (i : Fin 15) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_X_verified
#print axioms alg_Y_verified
#print axioms alg_A_verified
#print axioms alg_D_verified
#print axioms alg_ML_verified
#print axioms alg_EL_verified
#print axioms alg_MR_verified
#print axioms alg_ER_verified
#print axioms alg_ratio_verified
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
end Cert_Path
