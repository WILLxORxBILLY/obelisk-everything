import ForceDictionary
set_option autoImplicit false
namespace Cert_Ports
open ObeliskFundamental

def alg_ra0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ra0_verified : ObeliskDictionary.SignedWord.eqWord alg_ra0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ra1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ra1_verified : ObeliskDictionary.SignedWord.eqWord alg_ra1 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ra2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ra2_verified : ObeliskDictionary.SignedWord.eqWord alg_ra2 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rb0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_rb0_verified : ObeliskDictionary.SignedWord.eqWord alg_rb0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rb1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_rb1_verified : ObeliskDictionary.SignedWord.eqWord alg_rb1 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rb2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_rb2_verified : ObeliskDictionary.SignedWord.eqWord alg_rb2 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ra1_1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_ra1 alg_ra0)
theorem alg_ra1_1_verified : ObeliskDictionary.SignedWord.eqWord alg_ra1_1 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rb2_1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_rb2 alg_rb1)
theorem alg_rb2_1_verified : ObeliskDictionary.SignedWord.eqWord alg_rb2_1 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_rb2_1_2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_rb2_1 alg_rb0)
theorem alg_rb2_1_2_verified : ObeliskDictionary.SignedWord.eqWord alg_rb2_1_2 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sa0_verified : ObeliskDictionary.SignedWord.eqWord alg_sa0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sa1_verified : ObeliskDictionary.SignedWord.eqWord alg_sa1 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sa2_verified : ObeliskDictionary.SignedWord.eqWord alg_sa2 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sb0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sb0_verified : ObeliskDictionary.SignedWord.eqWord alg_sb0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sb1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sb1_verified : ObeliskDictionary.SignedWord.eqWord alg_sb1 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sb2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_sb2_verified : ObeliskDictionary.SignedWord.eqWord alg_sb2 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa1_1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_sa1 alg_sa0)
theorem alg_sa1_1_verified : ObeliskDictionary.SignedWord.eqWord alg_sa1_1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa2_1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_sa2 alg_sa0)
theorem alg_sa2_1_verified : ObeliskDictionary.SignedWord.eqWord alg_sa2_1 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sb2_1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_sb2 alg_sb0)
theorem alg_sb2_1_verified : ObeliskDictionary.SignedWord.eqWord alg_sb2_1 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sa2_1_2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_sa2_1 alg_sa1_1)
theorem alg_sa2_1_2_verified : ObeliskDictionary.SignedWord.eqWord alg_sa2_1_2 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_dA : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_ra1_1 (ObeliskDictionary.SignedWord.inv alg_sa2_1_2))
theorem alg_dA_verified : ObeliskDictionary.SignedWord.eqWord alg_dA (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_dB : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_rb2_1_2 (ObeliskDictionary.SignedWord.inv alg_sb2_1))
theorem alg_dB_verified : ObeliskDictionary.SignedWord.eqWord alg_dB (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true]
def fq_0 (i : Fin 1) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0]
def fw_1 (i : Fin 1) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false]
def fq_1 (i : Fin 1) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_5_list : List Bool := [true]
def fq_5 (i : Fin 1) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_8_list : List Bool := [false]
def fq_8 (i : Fin 1) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [true]
def fq_9 (i : Fin 1) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false]
def fq_10 (i : Fin 1) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false]
def fq_13 (i : Fin 1) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true]
def fq_14 (i : Fin 1) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0]
def fw_15 (i : Fin 1) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false]
def fq_15 (i : Fin 1) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0]
def fw_16 (i : Fin 1) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false]
def fq_16 (i : Fin 1) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0]
def fw_17 (i : Fin 1) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false]
def fq_17 (i : Fin 1) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0]
def fw_18 (i : Fin 1) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false]
def fq_18 (i : Fin 1) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0]
def fw_19 (i : Fin 1) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false]
def fq_19 (i : Fin 1) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0]
def fw_20 (i : Fin 1) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false]
def fq_20 (i : Fin 1) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0]
def fw_21 (i : Fin 1) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false]
def fq_21 (i : Fin 1) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0]
def fw_22 (i : Fin 1) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false]
def fq_22 (i : Fin 1) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0]
def fw_23 (i : Fin 1) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false]
def fq_23 (i : Fin 1) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0]
def fw_24 (i : Fin 1) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false]
def fq_24 (i : Fin 1) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0]
def fw_25 (i : Fin 1) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false]
def fq_25 (i : Fin 1) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0]
def fw_26 (i : Fin 1) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false]
def fq_26 (i : Fin 1) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0]
def fw_27 (i : Fin 1) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false]
def fq_27 (i : Fin 1) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0]
def fw_28 (i : Fin 1) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false]
def fq_28 (i : Fin 1) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0]
def fw_29 (i : Fin 1) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false]
def fq_29 (i : Fin 1) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms alg_ra0_verified
#print axioms alg_ra1_verified
#print axioms alg_ra2_verified
#print axioms alg_rb0_verified
#print axioms alg_rb1_verified
#print axioms alg_rb2_verified
#print axioms alg_ra1_1_verified
#print axioms alg_rb2_1_verified
#print axioms alg_rb2_1_2_verified
#print axioms alg_sa0_verified
#print axioms alg_sa1_verified
#print axioms alg_sa2_verified
#print axioms alg_sb0_verified
#print axioms alg_sb1_verified
#print axioms alg_sb2_verified
#print axioms alg_sa1_1_verified
#print axioms alg_sa2_1_verified
#print axioms alg_sb2_1_verified
#print axioms alg_sa2_1_2_verified
#print axioms alg_dA_verified
#print axioms alg_dB_verified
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
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
end Cert_Ports
