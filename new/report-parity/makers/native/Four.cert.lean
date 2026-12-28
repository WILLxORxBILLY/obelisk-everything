import ForceDictionary
set_option autoImplicit false
namespace Cert_Four
open ObeliskFundamental

def alg_e01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e01_verified : ObeliskDictionary.SignedWord.eqWord alg_e01 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e02_verified : ObeliskDictionary.SignedWord.eqWord alg_e02 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e03_verified : ObeliskDictionary.SignedWord.eqWord alg_e03 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e04 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e04_verified : ObeliskDictionary.SignedWord.eqWord alg_e04 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e05 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e05_verified : ObeliskDictionary.SignedWord.eqWord alg_e05 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e31 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e03) alg_e01)
theorem alg_e31_verified : ObeliskDictionary.SignedWord.eqWord alg_e31 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e04)
theorem alg_e14_verified : ObeliskDictionary.SignedWord.eqWord alg_e14 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_a0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_e31)
theorem alg_a0_verified : ObeliskDictionary.SignedWord.eqWord alg_a0 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_a1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e31 alg_e03)
theorem alg_a1_verified : ObeliskDictionary.SignedWord.eqWord alg_a1 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e31 alg_e14)
theorem alg_b0_verified : ObeliskDictionary.SignedWord.eqWord alg_b0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e14 alg_e31)
theorem alg_b1_verified : ObeliskDictionary.SignedWord.eqWord alg_b1 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_left0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_a0 alg_e14)
theorem alg_left0_verified : ObeliskDictionary.SignedWord.eqWord alg_left0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_left1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_a1 alg_e14)
theorem alg_left1_verified : ObeliskDictionary.SignedWord.eqWord alg_left1 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_b0)
theorem alg_right0_verified : ObeliskDictionary.SignedWord.eqWord alg_right0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_b1)
theorem alg_right1_verified : ObeliskDictionary.SignedWord.eqWord alg_right1 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_l0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left0 (ObeliskDictionary.SignedWord.inv alg_e04))
theorem alg_l0_verified : ObeliskDictionary.SignedWord.eqWord alg_l0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_l1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left1 (ObeliskDictionary.SignedWord.inv alg_e04))
theorem alg_l1_verified : ObeliskDictionary.SignedWord.eqWord alg_l1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_r0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_right0 (ObeliskDictionary.SignedWord.inv alg_e04))
theorem alg_r0_verified : ObeliskDictionary.SignedWord.eqWord alg_r0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_r1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_right1 (ObeliskDictionary.SignedWord.inv alg_e04))
theorem alg_r1_verified : ObeliskDictionary.SignedWord.eqWord alg_r1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sl0 : Bool := (ObeliskDictionary.SignedWord.signBit alg_l0)
theorem alg_sl0_verified : alg_sl0 = false := by decide

def alg_sl1 : Bool := (ObeliskDictionary.SignedWord.signBit alg_l1)
theorem alg_sl1_verified : alg_sl1 = true := by decide

def alg_sr0 : Bool := (ObeliskDictionary.SignedWord.signBit alg_r0)
theorem alg_sr0_verified : alg_sr0 = false := by decide

def alg_sr1 : Bool := (ObeliskDictionary.SignedWord.signBit alg_r1)
theorem alg_sr1_verified : alg_sr1 = true := by decide

def alg_ratio00 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left0 (ObeliskDictionary.SignedWord.inv alg_right0))
theorem alg_ratio00_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio00 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left0 (ObeliskDictionary.SignedWord.inv alg_right1))
theorem alg_ratio01_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio01 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio10 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left1 (ObeliskDictionary.SignedWord.inv alg_right0))
theorem alg_ratio10_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio10 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio11 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left1 (ObeliskDictionary.SignedWord.inv alg_right1))
theorem alg_ratio11_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio11 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_s00 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio00)
theorem alg_s00_verified : alg_s00 = false := by decide

def alg_s01 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio01)
theorem alg_s01_verified : alg_s01 = true := by decide

def alg_s10 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio10)
theorem alg_s10_verified : alg_s10 = true := by decide

def alg_s11 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio11)
theorem alg_s11_verified : alg_s11 = false := by decide

def alg_f01 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_f01_verified : ObeliskDictionary.SignedWord.eqWord alg_f01 (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f02 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_f02_verified : ObeliskDictionary.SignedWord.eqWord alg_f02 (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f03 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_f03_verified : ObeliskDictionary.SignedWord.eqWord alg_f03 (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f04 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_f04_verified : ObeliskDictionary.SignedWord.eqWord alg_f04 (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f05 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_f05_verified : ObeliskDictionary.SignedWord.eqWord alg_f05 (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_minus : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_f01 alg_f01)
theorem alg_minus_verified : ObeliskDictionary.SignedWord.eqWord alg_minus (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f13 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f01) alg_f03)
theorem alg_f13_verified : ObeliskDictionary.SignedWord.eqWord alg_f13 (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f31 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_minus alg_f13)
theorem alg_f31_verified : ObeliskDictionary.SignedWord.eqWord alg_f31 (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_f14 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f01) alg_f04)
theorem alg_f14_verified : ObeliskDictionary.SignedWord.eqWord alg_f14 (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_fLeft : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_f03 alg_f31) alg_f14)
theorem alg_fLeft_verified : ObeliskDictionary.SignedWord.eqWord alg_fLeft (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_fRight : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_f03 (ObeliskDictionary.SignedWord.mul alg_f31 alg_f14))
theorem alg_fRight_verified : ObeliskDictionary.SignedWord.eqWord alg_fRight (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_fL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_fLeft (ObeliskDictionary.SignedWord.inv alg_f04))
theorem alg_fL_verified : ObeliskDictionary.SignedWord.eqWord alg_fL (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_fR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_fRight (ObeliskDictionary.SignedWord.inv alg_f04))
theorem alg_fR_verified : ObeliskDictionary.SignedWord.eqWord alg_fR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_fRatio : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_fLeft (ObeliskDictionary.SignedWord.inv alg_fRight))
theorem alg_fRatio_verified : ObeliskDictionary.SignedWord.eqWord alg_fRatio (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_sfL : Bool := (ObeliskDictionary.SignedWord.signBit alg_fL)
theorem alg_sfL_verified : alg_sfL = true := by decide

def alg_sfR : Bool := (ObeliskDictionary.SignedWord.signBit alg_fR)
theorem alg_sfR_verified : alg_sfR = true := by decide

def alg_sfRatio : Bool := (ObeliskDictionary.SignedWord.signBit alg_fRatio)
theorem alg_sfRatio_verified : alg_sfRatio = false := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_sl0 then 1 else 0)]
def fq_0 (i : Fin 1) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0]
def fw_1 (i : Fin 1) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_sl1 then 1 else 0)]
def fq_1 (i : Fin 1) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_sr0 then 1 else 0)]
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_sr1 then 1 else 0)]
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := [(if alg_s00 then 1 else 0)]
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_s01 then 1 else 0)]
def fq_5 (i : Fin 1) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_s10 then 1 else 0)]
def fq_6 (i : Fin 1) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_s11 then 1 else 0)]
def fq_7 (i : Fin 1) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0]
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_sfL then 1 else 0)]
def fq_9 (i : Fin 1) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_sfR then 1 else 0)]
def fq_10 (i : Fin 1) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [0]
def fw_11 (i : Fin 1) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := [(if alg_sfRatio then 1 else 0)]
def fq_11 (i : Fin 1) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms alg_e01_verified
#print axioms alg_e02_verified
#print axioms alg_e03_verified
#print axioms alg_e04_verified
#print axioms alg_e05_verified
#print axioms alg_e31_verified
#print axioms alg_e14_verified
#print axioms alg_a0_verified
#print axioms alg_a1_verified
#print axioms alg_b0_verified
#print axioms alg_b1_verified
#print axioms alg_left0_verified
#print axioms alg_left1_verified
#print axioms alg_right0_verified
#print axioms alg_right1_verified
#print axioms alg_l0_verified
#print axioms alg_l1_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms alg_sl0_verified
#print axioms alg_sl1_verified
#print axioms alg_sr0_verified
#print axioms alg_sr1_verified
#print axioms alg_ratio00_verified
#print axioms alg_ratio01_verified
#print axioms alg_ratio10_verified
#print axioms alg_ratio11_verified
#print axioms alg_s00_verified
#print axioms alg_s01_verified
#print axioms alg_s10_verified
#print axioms alg_s11_verified
#print axioms alg_f01_verified
#print axioms alg_f02_verified
#print axioms alg_f03_verified
#print axioms alg_f04_verified
#print axioms alg_f05_verified
#print axioms alg_minus_verified
#print axioms alg_f13_verified
#print axioms alg_f31_verified
#print axioms alg_f14_verified
#print axioms alg_fLeft_verified
#print axioms alg_fRight_verified
#print axioms alg_fL_verified
#print axioms alg_fR_verified
#print axioms alg_fRatio_verified
#print axioms alg_sfL_verified
#print axioms alg_sfR_verified
#print axioms alg_sfRatio_verified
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
end Cert_Four
