import ForceDictionary
set_option autoImplicit false
namespace Cert_Distance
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

def alg_e12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e02)
theorem alg_e12_verified : ObeliskDictionary.SignedWord.eqWord alg_e12 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e03)
theorem alg_e13_verified : ObeliskDictionary.SignedWord.eqWord alg_e13 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e04)
theorem alg_e14_verified : ObeliskDictionary.SignedWord.eqWord alg_e14 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e15 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e05)
theorem alg_e15_verified : ObeliskDictionary.SignedWord.eqWord alg_e15 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e02) alg_e03)
theorem alg_e23_verified : ObeliskDictionary.SignedWord.eqWord alg_e23 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e24 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e02) alg_e04)
theorem alg_e24_verified : ObeliskDictionary.SignedWord.eqWord alg_e24 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e25 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e02) alg_e05)
theorem alg_e25_verified : ObeliskDictionary.SignedWord.eqWord alg_e25 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_z : Bool := (ObeliskDictionary.SignedWord.signBit alg_e01)
theorem alg_z_verified : alg_z = false := by decide

def alg_o : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_e01 alg_e01))
theorem alg_o_verified : alg_o = true := by decide

def alg_original : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e02 alg_e12)
theorem alg_original_verified : ObeliskDictionary.SignedWord.eqWord alg_original (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_switched : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e12 alg_e02)
theorem alg_switched_verified : ObeliskDictionary.SignedWord.eqWord alg_switched (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_switchRatio : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_switched (ObeliskDictionary.SignedWord.inv alg_original))
theorem alg_switchRatio_verified : ObeliskDictionary.SignedWord.eqWord alg_switchRatio (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_switchBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_switchRatio)
theorem alg_switchBit_verified : alg_switchBit = true := by decide

def alg_silentOrder : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e12) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e12 alg_e03)))
theorem alg_silentOrder_verified : ObeliskDictionary.SignedWord.eqWord alg_silentOrder (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_left4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e03) alg_e12)
theorem alg_left4_verified : ObeliskDictionary.SignedWord.eqWord alg_left4 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_control4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_original alg_e03)
theorem alg_control4_verified : ObeliskDictionary.SignedWord.eqWord alg_control4 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_switched alg_e03)
theorem alg_right4_verified : ObeliskDictionary.SignedWord.eqWord alg_right4 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left4 (ObeliskDictionary.SignedWord.inv alg_right4))
theorem alg_ratio4_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio4 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_unmodified4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left4 (ObeliskDictionary.SignedWord.inv alg_control4))
theorem alg_unmodified4_verified : ObeliskDictionary.SignedWord.eqWord alg_unmodified4 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_quietBit : Bool := (ObeliskDictionary.SignedWord.signBit alg_silentOrder)
theorem alg_quietBit_verified : alg_quietBit = false := by decide

def alg_bad4 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio4)
theorem alg_bad4_verified : alg_bad4 = true := by decide

def alg_good4 : Bool := (ObeliskDictionary.SignedWord.signBit alg_unmodified4)
theorem alg_good4_verified : alg_good4 = false := by decide

def alg_left3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e01 alg_e02)
theorem alg_left3_verified : ObeliskDictionary.SignedWord.eqWord alg_left3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_first3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e01 alg_e12)
theorem alg_first3_verified : ObeliskDictionary.SignedWord.eqWord alg_first3 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_control3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_first3 alg_original)
theorem alg_control3_verified : ObeliskDictionary.SignedWord.eqWord alg_control3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_first3 alg_switched)
theorem alg_right3_verified : ObeliskDictionary.SignedWord.eqWord alg_right3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ratio3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left3 (ObeliskDictionary.SignedWord.inv alg_right3))
theorem alg_ratio3_verified : ObeliskDictionary.SignedWord.eqWord alg_ratio3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_unmodified3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left3 (ObeliskDictionary.SignedWord.inv alg_control3))
theorem alg_unmodified3_verified : ObeliskDictionary.SignedWord.eqWord alg_unmodified3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bad3 : Bool := (ObeliskDictionary.SignedWord.signBit alg_ratio3)
theorem alg_bad3_verified : alg_bad3 = true := by decide

def alg_good3 : Bool := (ObeliskDictionary.SignedWord.signBit alg_unmodified3)
theorem alg_good3_verified : alg_good3 = false := by decide

def alg_a02 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e02)))
theorem alg_a02_verified : alg_a02 = true := by decide

def alg_a03 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e03)))
theorem alg_a03_verified : alg_a03 = true := by decide

def alg_a04 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e04 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e04)))
theorem alg_a04_verified : alg_a04 = true := by decide

def alg_a05 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e05 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e05)))
theorem alg_a05_verified : alg_a05 = true := by decide

def alg_a12 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e12 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e12)))
theorem alg_a12_verified : alg_a12 = true := by decide

def alg_a13 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e13 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e13)))
theorem alg_a13_verified : alg_a13 = true := by decide

def alg_a14 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e14 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e14)))
theorem alg_a14_verified : alg_a14 = true := by decide

def alg_a15 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e15 alg_e01) alg_e01) (ObeliskDictionary.SignedWord.inv alg_e15)))
theorem alg_a15_verified : alg_a15 = true := by decide

def alg_b01 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 (ObeliskDictionary.SignedWord.mul alg_e01 alg_e02)) (ObeliskDictionary.SignedWord.inv alg_e01)))
theorem alg_b01_verified : alg_b01 = false := by decide

def alg_b12 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e12) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e12)))
theorem alg_b12_verified : alg_b12 = false := by decide

def alg_b03 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e03)))
theorem alg_b03_verified : alg_b03 = true := by decide

def alg_b04 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e04 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e04)))
theorem alg_b04_verified : alg_b04 = true := by decide

def alg_b05 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e05 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e05)))
theorem alg_b05_verified : alg_b05 = true := by decide

def alg_b23 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e23 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e23)))
theorem alg_b23_verified : alg_b23 = true := by decide

def alg_b24 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e24 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e24)))
theorem alg_b24_verified : alg_b24 = true := by decide

def alg_b25 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e25 alg_e02) alg_e02) (ObeliskDictionary.SignedWord.inv alg_e25)))
theorem alg_b25_verified : alg_b25 = true := by decide

def fw_0_list : List Nat := [(if alg_z then 1 else 0)]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_switchBit then 1 else 0)]
def fq_0 (i : Fin 1) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_quietBit then 1 else 0), (if alg_good4 then 1 else 0)]
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [(if alg_z then 1 else 0)]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_bad4 then 1 else 0)]
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [(if alg_z then 1 else 0)]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_good3 then 1 else 0)]
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [(if alg_z then 1 else 0)]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := [(if alg_bad3 then 1 else 0)]
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_a02 then 1 else 0), (if alg_a03 then 1 else 0), (if alg_a04 then 1 else 0), (if alg_a05 then 1 else 0), (if alg_a12 then 1 else 0), (if alg_a13 then 1 else 0), (if alg_a14 then 1 else 0), (if alg_a15 then 1 else 0)]
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_b01 then 1 else 0), (if alg_b12 then 1 else 0)]
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [(if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_b03 then 1 else 0), (if alg_b04 then 1 else 0), (if alg_b05 then 1 else 0), (if alg_b23 then 1 else 0), (if alg_b24 then 1 else 0), (if alg_b25 then 1 else 0)]
def fq_7 (i : Fin 6) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_8_list : List Nat := [(if alg_z then 1 else 0), (if alg_a02 then 1 else 0), (if alg_a03 then 1 else 0), (if alg_a04 then 1 else 0), (if alg_a05 then 1 else 0), (if alg_a12 then 1 else 0), (if alg_a13 then 1 else 0), (if alg_a14 then 1 else 0), (if alg_a15 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def r_8 (i : Fin 15) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [(if alg_b01 then 1 else 0), (if alg_z then 1 else 0), (if alg_b03 then 1 else 0), (if alg_b04 then 1 else 0), (if alg_b05 then 1 else 0), (if alg_b12 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_b23 then 1 else 0), (if alg_b24 then 1 else 0), (if alg_b25 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def q_8 (i : Fin 15) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 15)) (y := (⟨9, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [(if alg_b01 then 1 else 0), (if alg_z then 1 else 0), (if alg_b03 then 1 else 0), (if alg_b04 then 1 else 0), (if alg_b05 then 1 else 0), (if alg_b12 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_b23 then 1 else 0), (if alg_b24 then 1 else 0), (if alg_b25 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def r_9 (i : Fin 15) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [(if alg_z then 1 else 0), (if alg_a02 then 1 else 0), (if alg_a03 then 1 else 0), (if alg_a04 then 1 else 0), (if alg_a05 then 1 else 0), (if alg_a12 then 1 else 0), (if alg_a13 then 1 else 0), (if alg_a14 then 1 else 0), (if alg_a15 then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0), (if alg_z then 1 else 0)]
def q_9 (i : Fin 15) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 15)) (y := (⟨1, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

#print axioms alg_e01_verified
#print axioms alg_e02_verified
#print axioms alg_e03_verified
#print axioms alg_e04_verified
#print axioms alg_e05_verified
#print axioms alg_e12_verified
#print axioms alg_e13_verified
#print axioms alg_e14_verified
#print axioms alg_e15_verified
#print axioms alg_e23_verified
#print axioms alg_e24_verified
#print axioms alg_e25_verified
#print axioms alg_z_verified
#print axioms alg_o_verified
#print axioms alg_original_verified
#print axioms alg_switched_verified
#print axioms alg_switchRatio_verified
#print axioms alg_switchBit_verified
#print axioms alg_silentOrder_verified
#print axioms alg_left4_verified
#print axioms alg_control4_verified
#print axioms alg_right4_verified
#print axioms alg_ratio4_verified
#print axioms alg_unmodified4_verified
#print axioms alg_quietBit_verified
#print axioms alg_bad4_verified
#print axioms alg_good4_verified
#print axioms alg_left3_verified
#print axioms alg_first3_verified
#print axioms alg_control3_verified
#print axioms alg_right3_verified
#print axioms alg_ratio3_verified
#print axioms alg_unmodified3_verified
#print axioms alg_bad3_verified
#print axioms alg_good3_verified
#print axioms alg_a02_verified
#print axioms alg_a03_verified
#print axioms alg_a04_verified
#print axioms alg_a05_verified
#print axioms alg_a12_verified
#print axioms alg_a13_verified
#print axioms alg_a14_verified
#print axioms alg_a15_verified
#print axioms alg_b01_verified
#print axioms alg_b12_verified
#print axioms alg_b03_verified
#print axioms alg_b04_verified
#print axioms alg_b05_verified
#print axioms alg_b23_verified
#print axioms alg_b24_verified
#print axioms alg_b25_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
end Cert_Distance
