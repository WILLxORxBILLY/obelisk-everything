import ForceDictionary
set_option autoImplicit false
namespace Cert_Counts
open ObeliskFundamental

def alg_z0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0_verified : ObeliskDictionary.SignedWord.eqWord alg_z0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_z1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1_verified : ObeliskDictionary.SignedWord.eqWord alg_z1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_z2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z2_verified : ObeliskDictionary.SignedWord.eqWord alg_z2 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xx : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_xx_verified : ObeliskDictionary.SignedWord.eqWord alg_xx (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_zz : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_z0 alg_z1)
theorem alg_zz_verified : ObeliskDictionary.SignedWord.eqWord alg_zz (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_a : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a_verified : ObeliskDictionary.SignedWord.eqWord alg_a (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_c : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_c_verified : ObeliskDictionary.SignedWord.eqWord alg_c (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_b_verified : ObeliskDictionary.SignedWord.eqWord alg_b (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_a1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_a alg_b)
theorem alg_a1_verified : ObeliskDictionary.SignedWord.eqWord alg_a1 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_c1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_c alg_b)
theorem alg_c1_verified : ObeliskDictionary.SignedWord.eqWord alg_c1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_a2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_a1 alg_b)
theorem alg_a2_verified : ObeliskDictionary.SignedWord.eqWord alg_a2 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true]
def fq_0 (i : Fin 1) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0]
def fw_1 (i : Fin 1) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true]
def fq_1 (i : Fin 1) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false]
def fq_2 (i : Fin 1) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false]
def fq_3 (i : Fin 1) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false]
def fq_4 (i : Fin 1) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false]
def fq_5 (i : Fin 1) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false]
def fq_6 (i : Fin 1) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false]
def fq_7 (i : Fin 1) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true]
def fq_8 (i : Fin 1) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [true]
def fq_9 (i : Fin 1) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true]
def fq_10 (i : Fin 1) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [0]
def fw_11 (i : Fin 1) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false]
def fq_11 (i : Fin 1) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false]
def fq_12 (i : Fin 1) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms alg_z0_verified
#print axioms alg_z1_verified
#print axioms alg_z2_verified
#print axioms alg_xx_verified
#print axioms alg_zz_verified
#print axioms alg_a_verified
#print axioms alg_c_verified
#print axioms alg_b_verified
#print axioms alg_a1_verified
#print axioms alg_c1_verified
#print axioms alg_a2_verified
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
end Cert_Counts
