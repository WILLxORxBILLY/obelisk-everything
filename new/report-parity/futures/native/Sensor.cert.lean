import ForceDictionary
set_option autoImplicit false
namespace Cert_Sensor
open ObeliskFundamental

def alg_e01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e01_verified : ObeliskDictionary.SignedWord.eqWord alg_e01 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e02_verified : ObeliskDictionary.SignedWord.eqWord alg_e02 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e03_verified : ObeliskDictionary.SignedWord.eqWord alg_e03 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e04 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e04_verified : ObeliskDictionary.SignedWord.eqWord alg_e04 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e02)
theorem alg_e12_verified : ObeliskDictionary.SignedWord.eqWord alg_e12 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e03)
theorem alg_e13_verified : ObeliskDictionary.SignedWord.eqWord alg_e13 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e01) alg_e04)
theorem alg_e14_verified : ObeliskDictionary.SignedWord.eqWord alg_e14 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_minus : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e01 alg_e01)
theorem alg_minus_verified : ObeliskDictionary.SignedWord.eqWord alg_minus (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_n01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_minus alg_e01)
theorem alg_n01_verified : ObeliskDictionary.SignedWord.eqWord alg_n01 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_n12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_minus alg_e12)
theorem alg_n12_verified : ObeliskDictionary.SignedWord.eqWord alg_n12 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_n13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_minus alg_e13)
theorem alg_n13_verified : ObeliskDictionary.SignedWord.eqWord alg_n13 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_n14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_minus alg_e14)
theorem alg_n14_verified : ObeliskDictionary.SignedWord.eqWord alg_n14 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q132 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e13 alg_e02) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e02 alg_e13)))
theorem alg_q132_verified : ObeliskDictionary.SignedWord.eqWord alg_q132 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q142 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e14 alg_e02) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e02 alg_e14)))
theorem alg_q142_verified : ObeliskDictionary.SignedWord.eqWord alg_q142 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q143 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e14 alg_e03) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e03 alg_e14)))
theorem alg_q143_verified : ObeliskDictionary.SignedWord.eqWord alg_q143 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q122 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e12 alg_e02) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e02 alg_e12)))
theorem alg_q122_verified : ObeliskDictionary.SignedWord.eqWord alg_q122 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q133 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e13 alg_e03) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e03 alg_e13)))
theorem alg_q133_verified : ObeliskDictionary.SignedWord.eqWord alg_q133 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_q144 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e14 alg_e04) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e04 alg_e14)))
theorem alg_q144_verified : ObeliskDictionary.SignedWord.eqWord alg_q144 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_s132 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q132)
theorem alg_s132_verified : alg_s132 = false := by decide

def alg_s142 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q142)
theorem alg_s142_verified : alg_s142 = false := by decide

def alg_s143 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q143)
theorem alg_s143_verified : alg_s143 = false := by decide

def alg_s122 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q122)
theorem alg_s122_verified : alg_s122 = true := by decide

def alg_s133 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q133)
theorem alg_s133_verified : alg_s133 = true := by decide

def alg_s144 : Bool := (ObeliskDictionary.SignedWord.signBit alg_q144)
theorem alg_s144_verified : alg_s144 = true := by decide

def alg_p1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e12 alg_e02)
theorem alg_p1_verified : ObeliskDictionary.SignedWord.eqWord alg_p1 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_p2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e13 alg_e03)
theorem alg_p2_verified : ObeliskDictionary.SignedWord.eqWord alg_p2 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_p3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e14 alg_e04)
theorem alg_p3_verified : ObeliskDictionary.SignedWord.eqWord alg_p3 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_m1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_n12 alg_e02)
theorem alg_m1_verified : ObeliskDictionary.SignedWord.eqWord alg_m1 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_m2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_n13 alg_e03)
theorem alg_m2_verified : ObeliskDictionary.SignedWord.eqWord alg_m2 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_m3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_n14 alg_e04)
theorem alg_m3_verified : ObeliskDictionary.SignedWord.eqWord alg_m3 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_up0 : Bool := (ObeliskDictionary.SignedWord.signBit alg_e01)
theorem alg_up0_verified : alg_up0 = false := by decide

def alg_up1 : Bool := (ObeliskDictionary.SignedWord.signBit alg_p1)
theorem alg_up1_verified : alg_up1 = false := by decide

def alg_up2 : Bool := (ObeliskDictionary.SignedWord.signBit alg_p2)
theorem alg_up2_verified : alg_up2 = false := by decide

def alg_up3 : Bool := (ObeliskDictionary.SignedWord.signBit alg_p3)
theorem alg_up3_verified : alg_up3 = false := by decide

def alg_down0 : Bool := (ObeliskDictionary.SignedWord.signBit alg_n01)
theorem alg_down0_verified : alg_down0 = true := by decide

def alg_down1 : Bool := (ObeliskDictionary.SignedWord.signBit alg_m1)
theorem alg_down1_verified : alg_down1 = true := by decide

def alg_down2 : Bool := (ObeliskDictionary.SignedWord.signBit alg_m2)
theorem alg_down2_verified : alg_down2 = true := by decide

def alg_down3 : Bool := (ObeliskDictionary.SignedWord.signBit alg_m3)
theorem alg_down3_verified : alg_down3 = true := by decide

def fw_0_list : List Nat := [0, 0, 0]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_s132 then 1 else 0), (if alg_s142 then 1 else 0), (if alg_s143 then 1 else 0)]
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0]
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_s122 then 1 else 0), (if alg_s133 then 1 else 0), (if alg_s144 then 1 else 0)]
def fq_1 (i : Fin 3) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_up0 then 1 else 0), (if alg_up1 then 1 else 0), (if alg_up2 then 1 else 0), (if alg_up3 then 1 else 0)]
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_down0 then 1 else 0), (if alg_down1 then 1 else 0), (if alg_down2 then 1 else 0), (if alg_down3 then 1 else 0)]
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists [(if alg_up0 then 1 else 0), (if alg_up1 then 1 else 0), (if alg_up2 then 1 else 0), (if alg_up3 then 1 else 0)] [(if alg_down0 then 1 else 0), (if alg_down1 then 1 else 0), (if alg_down2 then 1 else 0), (if alg_down3 then 1 else 0)])
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_e01_verified
#print axioms alg_e02_verified
#print axioms alg_e03_verified
#print axioms alg_e04_verified
#print axioms alg_e12_verified
#print axioms alg_e13_verified
#print axioms alg_e14_verified
#print axioms alg_minus_verified
#print axioms alg_n01_verified
#print axioms alg_n12_verified
#print axioms alg_n13_verified
#print axioms alg_n14_verified
#print axioms alg_q132_verified
#print axioms alg_q142_verified
#print axioms alg_q143_verified
#print axioms alg_q122_verified
#print axioms alg_q133_verified
#print axioms alg_q144_verified
#print axioms alg_s132_verified
#print axioms alg_s142_verified
#print axioms alg_s143_verified
#print axioms alg_s122_verified
#print axioms alg_s133_verified
#print axioms alg_s144_verified
#print axioms alg_p1_verified
#print axioms alg_p2_verified
#print axioms alg_p3_verified
#print axioms alg_m1_verified
#print axioms alg_m2_verified
#print axioms alg_m3_verified
#print axioms alg_up0_verified
#print axioms alg_up1_verified
#print axioms alg_up2_verified
#print axioms alg_up3_verified
#print axioms alg_down0_verified
#print axioms alg_down1_verified
#print axioms alg_down2_verified
#print axioms alg_down3_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
end Cert_Sensor
