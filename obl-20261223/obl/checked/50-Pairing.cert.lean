import ForceDictionary
set_option autoImplicit false
namespace Cert_Pairing
open ObeliskFundamental

def alg_e0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e0_verified : ObeliskDictionary.SignedWord.eqWord alg_e0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e1_verified : ObeliskDictionary.SignedWord.eqWord alg_e1 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e2_verified : ObeliskDictionary.SignedWord.eqWord alg_e2 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e3_verified : ObeliskDictionary.SignedWord.eqWord alg_e3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_i0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_i0_verified : ObeliskDictionary.SignedWord.eqWord alg_i0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_i1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_i1_verified : ObeliskDictionary.SignedWord.eqWord alg_i1 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_i2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_i2_verified : ObeliskDictionary.SignedWord.eqWord alg_i2 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_i3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_i3_verified : ObeliskDictionary.SignedWord.eqWord alg_i3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1) alg_e2) alg_e3)
theorem alg_g1_verified : ObeliskDictionary.SignedWord.eqWord alg_g1 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1) alg_i0) alg_i1)
theorem alg_g2_verified : ObeliskDictionary.SignedWord.eqWord alg_g2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e0 alg_e2) alg_i0) alg_i2)
theorem alg_g3_verified : ObeliskDictionary.SignedWord.eqWord alg_g3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e1 alg_e2) alg_i0) alg_i3)
theorem alg_g4_verified : ObeliskDictionary.SignedWord.eqWord alg_g4 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l01 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1)
theorem alg_l01_verified : ObeliskDictionary.SignedWord.eqWord alg_l01 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l02 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_e2)
theorem alg_l02_verified : ObeliskDictionary.SignedWord.eqWord alg_l02 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l03 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_e3)
theorem alg_l03_verified : ObeliskDictionary.SignedWord.eqWord alg_l03 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l04 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_i0)
theorem alg_l04_verified : ObeliskDictionary.SignedWord.eqWord alg_l04 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l05 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_i1)
theorem alg_l05_verified : ObeliskDictionary.SignedWord.eqWord alg_l05 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l06 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_i2)
theorem alg_l06_verified : ObeliskDictionary.SignedWord.eqWord alg_l06 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l07 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_i3)
theorem alg_l07_verified : ObeliskDictionary.SignedWord.eqWord alg_l07 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l12 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_e2)
theorem alg_l12_verified : ObeliskDictionary.SignedWord.eqWord alg_l12 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l13 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_e3)
theorem alg_l13_verified : ObeliskDictionary.SignedWord.eqWord alg_l13 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l14 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_i0)
theorem alg_l14_verified : ObeliskDictionary.SignedWord.eqWord alg_l14 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l15 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_i1)
theorem alg_l15_verified : ObeliskDictionary.SignedWord.eqWord alg_l15 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l16 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_i2)
theorem alg_l16_verified : ObeliskDictionary.SignedWord.eqWord alg_l16 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l17 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e1 alg_i3)
theorem alg_l17_verified : ObeliskDictionary.SignedWord.eqWord alg_l17 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l23 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e2 alg_e3)
theorem alg_l23_verified : ObeliskDictionary.SignedWord.eqWord alg_l23 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l24 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e2 alg_i0)
theorem alg_l24_verified : ObeliskDictionary.SignedWord.eqWord alg_l24 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l25 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e2 alg_i1)
theorem alg_l25_verified : ObeliskDictionary.SignedWord.eqWord alg_l25 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l26 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e2 alg_i2)
theorem alg_l26_verified : ObeliskDictionary.SignedWord.eqWord alg_l26 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l27 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e2 alg_i3)
theorem alg_l27_verified : ObeliskDictionary.SignedWord.eqWord alg_l27 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l34 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e3 alg_i0)
theorem alg_l34_verified : ObeliskDictionary.SignedWord.eqWord alg_l34 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e3 alg_i1)
theorem alg_l35_verified : ObeliskDictionary.SignedWord.eqWord alg_l35 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l36 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e3 alg_i2)
theorem alg_l36_verified : ObeliskDictionary.SignedWord.eqWord alg_l36 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l37 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_e3 alg_i3)
theorem alg_l37_verified : ObeliskDictionary.SignedWord.eqWord alg_l37 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l45 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i0 alg_i1)
theorem alg_l45_verified : ObeliskDictionary.SignedWord.eqWord alg_l45 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l46 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i0 alg_i2)
theorem alg_l46_verified : ObeliskDictionary.SignedWord.eqWord alg_l46 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l47 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i0 alg_i3)
theorem alg_l47_verified : ObeliskDictionary.SignedWord.eqWord alg_l47 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l56 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i1 alg_i2)
theorem alg_l56_verified : ObeliskDictionary.SignedWord.eqWord alg_l56 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l57 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i1 alg_i3)
theorem alg_l57_verified : ObeliskDictionary.SignedWord.eqWord alg_l57 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l67 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_i2 alg_i3)
theorem alg_l67_verified : ObeliskDictionary.SignedWord.eqWord alg_l67 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false]
def fq_0 (i : Fin 1) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_4_list : List Bool := [true]
def fq_4 (i : Fin 1) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true]
def fq_5 (i : Fin 1) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true]
def fq_6 (i : Fin 1) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true]
def fq_7 (i : Fin 1) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_11_list : List Bool := [true]
def fq_11 (i : Fin 1) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true]
def fq_12 (i : Fin 1) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [true]
def fq_13 (i : Fin 1) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true]
def fq_14 (i : Fin 1) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0]
def fw_15 (i : Fin 1) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true]
def fq_15 (i : Fin 1) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [0]
def fw_16 (i : Fin 1) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true]
def fq_16 (i : Fin 1) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := [0]
def fw_17 (i : Fin 1) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [true]
def fq_17 (i : Fin 1) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_18_list : List Nat := [0]
def fw_18 (i : Fin 1) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [true]
def fq_18 (i : Fin 1) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_19_list : List Nat := [0]
def fw_19 (i : Fin 1) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [true]
def fq_19 (i : Fin 1) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_20_list : List Nat := [0]
def fw_20 (i : Fin 1) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [true]
def fq_20 (i : Fin 1) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_21_list : List Nat := [0]
def fw_21 (i : Fin 1) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [true]
def fq_21 (i : Fin 1) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_22_list : List Nat := [0]
def fw_22 (i : Fin 1) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [true]
def fq_22 (i : Fin 1) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_23_list : List Nat := [0]
def fw_23 (i : Fin 1) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [true]
def fq_23 (i : Fin 1) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_24_list : List Nat := [0]
def fw_24 (i : Fin 1) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [true]
def fq_24 (i : Fin 1) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_25_list : List Nat := [0]
def fw_25 (i : Fin 1) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [true]
def fq_25 (i : Fin 1) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_26_list : List Nat := [0]
def fw_26 (i : Fin 1) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [true]
def fq_26 (i : Fin 1) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_27_list : List Nat := [0]
def fw_27 (i : Fin 1) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [true]
def fq_27 (i : Fin 1) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_28_list : List Nat := [0]
def fw_28 (i : Fin 1) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [true]
def fq_28 (i : Fin 1) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_29_list : List Nat := [0]
def fw_29 (i : Fin 1) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [true]
def fq_29 (i : Fin 1) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_30_list : List Nat := [0]
def fw_30 (i : Fin 1) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [true]
def fq_30 (i : Fin 1) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_31_list : List Nat := [0]
def fw_31 (i : Fin 1) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [true]
def fq_31 (i : Fin 1) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_32_list : List Nat := [0]
def fw_32 (i : Fin 1) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [true]
def fq_32 (i : Fin 1) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_33_list : List Nat := [0]
def fw_33 (i : Fin 1) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [true]
def fq_33 (i : Fin 1) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_34_list : List Nat := [0]
def fw_34 (i : Fin 1) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [true]
def fq_34 (i : Fin 1) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_35_list : List Nat := [0]
def fw_35 (i : Fin 1) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [true]
def fq_35 (i : Fin 1) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_36_list : List Nat := [0]
def fw_36 (i : Fin 1) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false]
def fq_36 (i : Fin 1) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [0]
def fw_37 (i : Fin 1) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false]
def fq_37 (i : Fin 1) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0]
def fw_38 (i : Fin 1) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false]
def fq_38 (i : Fin 1) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 0 fq_38 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_39_list : List Nat := [0]
def fw_39 (i : Fin 1) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false]
def fq_39 (i : Fin 1) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_40_list : List Nat := [0]
def fw_40 (i : Fin 1) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false]
def fq_40 (i : Fin 1) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_41_list : List Nat := [0]
def fw_41 (i : Fin 1) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [false]
def fq_41 (i : Fin 1) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 0 fq_41 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_42_list : List Nat := [0]
def fw_42 (i : Fin 1) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false]
def fq_42 (i : Fin 1) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_43_list : List Nat := [0]
def fw_43 (i : Fin 1) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false]
def fq_43 (i : Fin 1) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_44_list : List Nat := [0]
def fw_44 (i : Fin 1) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false]
def fq_44 (i : Fin 1) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_45_list : List Nat := [0]
def fw_45 (i : Fin 1) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [false]
def fq_45 (i : Fin 1) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_46_list : List Nat := [0]
def fw_46 (i : Fin 1) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [true]
def fq_46 (i : Fin 1) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_47_list : List Nat := [0]
def fw_47 (i : Fin 1) : Nat := fw_47_list.getD i.1 0
def fq_47_list : List Bool := [true]
def fq_47 (i : Fin 1) : Bool := fq_47_list.getD i.1 false
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 0 fq_47 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_48_list : List Nat := [0]
def fw_48 (i : Fin 1) : Nat := fw_48_list.getD i.1 0
def fq_48_list : List Bool := [true]
def fq_48 (i : Fin 1) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 0 fq_48 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_49_list : List Nat := [0]
def fw_49 (i : Fin 1) : Nat := fw_49_list.getD i.1 0
def fq_49_list : List Bool := [true]
def fq_49 (i : Fin 1) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 0 fq_49 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_50_list : List Nat := [0]
def fw_50 (i : Fin 1) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [true]
def fq_50 (i : Fin 1) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 0 fq_50 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_51_list : List Nat := [0]
def fw_51 (i : Fin 1) : Nat := fw_51_list.getD i.1 0
def fq_51_list : List Bool := [true]
def fq_51 (i : Fin 1) : Bool := fq_51_list.getD i.1 false
theorem j_51_force_checked : ObeliskDictionary.evalForce fw_51 0 fq_51 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_52_list : List Nat := [0]
def fw_52 (i : Fin 1) : Nat := fw_52_list.getD i.1 0
def fq_52_list : List Bool := [false]
def fq_52 (i : Fin 1) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 0 fq_52 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_53_list : List Nat := [0]
def fw_53 (i : Fin 1) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [true]
def fq_53 (i : Fin 1) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 0 fq_53 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_54_list : List Nat := [0]
def fw_54 (i : Fin 1) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [false]
def fq_54 (i : Fin 1) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_55_list : List Nat := [0]
def fw_55 (i : Fin 1) : Nat := fw_55_list.getD i.1 0
def fq_55_list : List Bool := [true]
def fq_55 (i : Fin 1) : Bool := fq_55_list.getD i.1 false
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_56_list : List Nat := [0]
def fw_56 (i : Fin 1) : Nat := fw_56_list.getD i.1 0
def fq_56_list : List Bool := [false]
def fq_56 (i : Fin 1) : Bool := fq_56_list.getD i.1 false
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 0 fq_56 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_57_list : List Nat := [0]
def fw_57 (i : Fin 1) : Nat := fw_57_list.getD i.1 0
def fq_57_list : List Bool := [true]
def fq_57 (i : Fin 1) : Bool := fq_57_list.getD i.1 false
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 0 fq_57 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_58_list : List Nat := [0]
def fw_58 (i : Fin 1) : Nat := fw_58_list.getD i.1 0
def fq_58_list : List Bool := [false]
def fq_58 (i : Fin 1) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_59_list : List Nat := [0]
def fw_59 (i : Fin 1) : Nat := fw_59_list.getD i.1 0
def fq_59_list : List Bool := [true]
def fq_59 (i : Fin 1) : Bool := fq_59_list.getD i.1 false
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 0 fq_59 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_60_list : List Nat := [0]
def fw_60 (i : Fin 1) : Nat := fw_60_list.getD i.1 0
def fq_60_list : List Bool := [true]
def fq_60 (i : Fin 1) : Bool := fq_60_list.getD i.1 false
theorem j_60_force_checked : ObeliskDictionary.evalForce fw_60 0 fq_60 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_61_list : List Nat := [0]
def fw_61 (i : Fin 1) : Nat := fw_61_list.getD i.1 0
def fq_61_list : List Bool := [true]
def fq_61 (i : Fin 1) : Bool := fq_61_list.getD i.1 false
theorem j_61_force_checked : ObeliskDictionary.evalForce fw_61 0 fq_61 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_62_list : List Nat := [0]
def fw_62 (i : Fin 1) : Nat := fw_62_list.getD i.1 0
def fq_62_list : List Bool := [true]
def fq_62 (i : Fin 1) : Bool := fq_62_list.getD i.1 false
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 0 fq_62 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_63_list : List Nat := [0]
def fw_63 (i : Fin 1) : Nat := fw_63_list.getD i.1 0
def fq_63_list : List Bool := [true]
def fq_63 (i : Fin 1) : Bool := fq_63_list.getD i.1 false
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 0 fq_63 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_64_list : List Nat := [0]
def fw_64 (i : Fin 1) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [false]
def fq_64 (i : Fin 1) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 0 fq_64 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_65_list : List Nat := [0]
def fw_65 (i : Fin 1) : Nat := fw_65_list.getD i.1 0
def fq_65_list : List Bool := [true]
def fq_65 (i : Fin 1) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 0 fq_65 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_66_list : List Nat := [0]
def fw_66 (i : Fin 1) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [false]
def fq_66 (i : Fin 1) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 0 fq_66 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_67_list : List Nat := [0]
def fw_67 (i : Fin 1) : Nat := fw_67_list.getD i.1 0
def fq_67_list : List Bool := [true]
def fq_67 (i : Fin 1) : Bool := fq_67_list.getD i.1 false
theorem j_67_force_checked : ObeliskDictionary.evalForce fw_67 0 fq_67 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_68_list : List Nat := [0]
def fw_68 (i : Fin 1) : Nat := fw_68_list.getD i.1 0
def fq_68_list : List Bool := [false]
def fq_68 (i : Fin 1) : Bool := fq_68_list.getD i.1 false
theorem j_68_force_checked : ObeliskDictionary.evalForce fw_68 0 fq_68 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_69_list : List Nat := [0]
def fw_69 (i : Fin 1) : Nat := fw_69_list.getD i.1 0
def fq_69_list : List Bool := [true]
def fq_69 (i : Fin 1) : Bool := fq_69_list.getD i.1 false
theorem j_69_force_checked : ObeliskDictionary.evalForce fw_69 0 fq_69 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_70_list : List Nat := [0]
def fw_70 (i : Fin 1) : Nat := fw_70_list.getD i.1 0
def fq_70_list : List Bool := [false]
def fq_70 (i : Fin 1) : Bool := fq_70_list.getD i.1 false
theorem j_70_force_checked : ObeliskDictionary.evalForce fw_70 0 fq_70 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_71_list : List Nat := [0]
def fw_71 (i : Fin 1) : Nat := fw_71_list.getD i.1 0
def fq_71_list : List Bool := [true]
def fq_71 (i : Fin 1) : Bool := fq_71_list.getD i.1 false
theorem j_71_force_checked : ObeliskDictionary.evalForce fw_71 0 fq_71 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_72_list : List Nat := [0]
def fw_72 (i : Fin 1) : Nat := fw_72_list.getD i.1 0
def fq_72_list : List Bool := [true]
def fq_72 (i : Fin 1) : Bool := fq_72_list.getD i.1 false
theorem j_72_force_checked : ObeliskDictionary.evalForce fw_72 0 fq_72 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_73_list : List Nat := [0]
def fw_73 (i : Fin 1) : Nat := fw_73_list.getD i.1 0
def fq_73_list : List Bool := [true]
def fq_73 (i : Fin 1) : Bool := fq_73_list.getD i.1 false
theorem j_73_force_checked : ObeliskDictionary.evalForce fw_73 0 fq_73 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_74_list : List Nat := [0]
def fw_74 (i : Fin 1) : Nat := fw_74_list.getD i.1 0
def fq_74_list : List Bool := [false]
def fq_74 (i : Fin 1) : Bool := fq_74_list.getD i.1 false
theorem j_74_force_checked : ObeliskDictionary.evalForce fw_74 0 fq_74 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_75_list : List Nat := [0]
def fw_75 (i : Fin 1) : Nat := fw_75_list.getD i.1 0
def fq_75_list : List Bool := [true]
def fq_75 (i : Fin 1) : Bool := fq_75_list.getD i.1 false
theorem j_75_force_checked : ObeliskDictionary.evalForce fw_75 0 fq_75 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_76_list : List Nat := [0]
def fw_76 (i : Fin 1) : Nat := fw_76_list.getD i.1 0
def fq_76_list : List Bool := [false]
def fq_76 (i : Fin 1) : Bool := fq_76_list.getD i.1 false
theorem j_76_force_checked : ObeliskDictionary.evalForce fw_76 0 fq_76 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_77_list : List Nat := [0]
def fw_77 (i : Fin 1) : Nat := fw_77_list.getD i.1 0
def fq_77_list : List Bool := [true]
def fq_77 (i : Fin 1) : Bool := fq_77_list.getD i.1 false
theorem j_77_force_checked : ObeliskDictionary.evalForce fw_77 0 fq_77 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_78_list : List Nat := [0]
def fw_78 (i : Fin 1) : Nat := fw_78_list.getD i.1 0
def fq_78_list : List Bool := [false]
def fq_78 (i : Fin 1) : Bool := fq_78_list.getD i.1 false
theorem j_78_force_checked : ObeliskDictionary.evalForce fw_78 0 fq_78 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_79_list : List Nat := [0]
def fw_79 (i : Fin 1) : Nat := fw_79_list.getD i.1 0
def fq_79_list : List Bool := [true]
def fq_79 (i : Fin 1) : Bool := fq_79_list.getD i.1 false
theorem j_79_force_checked : ObeliskDictionary.evalForce fw_79 0 fq_79 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_80_list : List Nat := [0]
def fw_80 (i : Fin 1) : Nat := fw_80_list.getD i.1 0
def fq_80_list : List Bool := [false]
def fq_80 (i : Fin 1) : Bool := fq_80_list.getD i.1 false
theorem j_80_force_checked : ObeliskDictionary.evalForce fw_80 0 fq_80 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_81_list : List Nat := [0]
def fw_81 (i : Fin 1) : Nat := fw_81_list.getD i.1 0
def fq_81_list : List Bool := [true]
def fq_81 (i : Fin 1) : Bool := fq_81_list.getD i.1 false
theorem j_81_force_checked : ObeliskDictionary.evalForce fw_81 0 fq_81 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_82_list : List Nat := [0]
def fw_82 (i : Fin 1) : Nat := fw_82_list.getD i.1 0
def fq_82_list : List Bool := [false]
def fq_82 (i : Fin 1) : Bool := fq_82_list.getD i.1 false
theorem j_82_force_checked : ObeliskDictionary.evalForce fw_82 0 fq_82 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_83_list : List Nat := [0]
def fw_83 (i : Fin 1) : Nat := fw_83_list.getD i.1 0
def fq_83_list : List Bool := [true]
def fq_83 (i : Fin 1) : Bool := fq_83_list.getD i.1 false
theorem j_83_force_checked : ObeliskDictionary.evalForce fw_83 0 fq_83 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_84_list : List Nat := [0]
def fw_84 (i : Fin 1) : Nat := fw_84_list.getD i.1 0
def fq_84_list : List Bool := [false]
def fq_84 (i : Fin 1) : Bool := fq_84_list.getD i.1 false
theorem j_84_force_checked : ObeliskDictionary.evalForce fw_84 0 fq_84 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_85_list : List Nat := [0]
def fw_85 (i : Fin 1) : Nat := fw_85_list.getD i.1 0
def fq_85_list : List Bool := [true]
def fq_85 (i : Fin 1) : Bool := fq_85_list.getD i.1 false
theorem j_85_force_checked : ObeliskDictionary.evalForce fw_85 0 fq_85 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_86_list : List Nat := [0]
def fw_86 (i : Fin 1) : Nat := fw_86_list.getD i.1 0
def fq_86_list : List Bool := [false]
def fq_86 (i : Fin 1) : Bool := fq_86_list.getD i.1 false
theorem j_86_force_checked : ObeliskDictionary.evalForce fw_86 0 fq_86 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_87_list : List Nat := [0]
def fw_87 (i : Fin 1) : Nat := fw_87_list.getD i.1 0
def fq_87_list : List Bool := [true]
def fq_87 (i : Fin 1) : Bool := fq_87_list.getD i.1 false
theorem j_87_force_checked : ObeliskDictionary.evalForce fw_87 0 fq_87 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_88_list : List Nat := [0]
def fw_88 (i : Fin 1) : Nat := fw_88_list.getD i.1 0
def fq_88_list : List Bool := [false]
def fq_88 (i : Fin 1) : Bool := fq_88_list.getD i.1 false
theorem j_88_force_checked : ObeliskDictionary.evalForce fw_88 0 fq_88 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_89_list : List Nat := [0]
def fw_89 (i : Fin 1) : Nat := fw_89_list.getD i.1 0
def fq_89_list : List Bool := [true]
def fq_89 (i : Fin 1) : Bool := fq_89_list.getD i.1 false
theorem j_89_force_checked : ObeliskDictionary.evalForce fw_89 0 fq_89 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_90_list : List Nat := [0]
def fw_90 (i : Fin 1) : Nat := fw_90_list.getD i.1 0
def fq_90_list : List Bool := [true]
def fq_90 (i : Fin 1) : Bool := fq_90_list.getD i.1 false
theorem j_90_force_checked : ObeliskDictionary.evalForce fw_90 0 fq_90 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_91_list : List Nat := [0]
def fw_91 (i : Fin 1) : Nat := fw_91_list.getD i.1 0
def fq_91_list : List Bool := [true]
def fq_91 (i : Fin 1) : Bool := fq_91_list.getD i.1 false
theorem j_91_force_checked : ObeliskDictionary.evalForce fw_91 0 fq_91 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_92_list : List Nat := [0]
def fw_92 (i : Fin 1) : Nat := fw_92_list.getD i.1 0
def fq_92_list : List Bool := [true]
def fq_92 (i : Fin 1) : Bool := fq_92_list.getD i.1 false
theorem j_92_force_checked : ObeliskDictionary.evalForce fw_92 0 fq_92 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_93_list : List Nat := [0]
def fw_93 (i : Fin 1) : Nat := fw_93_list.getD i.1 0
def fq_93_list : List Bool := [true]
def fq_93 (i : Fin 1) : Bool := fq_93_list.getD i.1 false
theorem j_93_force_checked : ObeliskDictionary.evalForce fw_93 0 fq_93 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_94_list : List Nat := [0]
def fw_94 (i : Fin 1) : Nat := fw_94_list.getD i.1 0
def fq_94_list : List Bool := [true]
def fq_94 (i : Fin 1) : Bool := fq_94_list.getD i.1 false
theorem j_94_force_checked : ObeliskDictionary.evalForce fw_94 0 fq_94 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_95_list : List Nat := [0]
def fw_95 (i : Fin 1) : Nat := fw_95_list.getD i.1 0
def fq_95_list : List Bool := [true]
def fq_95 (i : Fin 1) : Bool := fq_95_list.getD i.1 false
theorem j_95_force_checked : ObeliskDictionary.evalForce fw_95 0 fq_95 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_96_list : List Nat := [0]
def fw_96 (i : Fin 1) : Nat := fw_96_list.getD i.1 0
def fq_96_list : List Bool := [true]
def fq_96 (i : Fin 1) : Bool := fq_96_list.getD i.1 false
theorem j_96_force_checked : ObeliskDictionary.evalForce fw_96 0 fq_96 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_97_list : List Nat := [0]
def fw_97 (i : Fin 1) : Nat := fw_97_list.getD i.1 0
def fq_97_list : List Bool := [true]
def fq_97 (i : Fin 1) : Bool := fq_97_list.getD i.1 false
theorem j_97_force_checked : ObeliskDictionary.evalForce fw_97 0 fq_97 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_98_list : List Nat := [0]
def fw_98 (i : Fin 1) : Nat := fw_98_list.getD i.1 0
def fq_98_list : List Bool := [true]
def fq_98 (i : Fin 1) : Bool := fq_98_list.getD i.1 false
theorem j_98_force_checked : ObeliskDictionary.evalForce fw_98 0 fq_98 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_99_list : List Nat := [0]
def fw_99 (i : Fin 1) : Nat := fw_99_list.getD i.1 0
def fq_99_list : List Bool := [true]
def fq_99 (i : Fin 1) : Bool := fq_99_list.getD i.1 false
theorem j_99_force_checked : ObeliskDictionary.evalForce fw_99 0 fq_99 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_100_list : List Nat := [0]
def fw_100 (i : Fin 1) : Nat := fw_100_list.getD i.1 0
def fq_100_list : List Bool := [true]
def fq_100 (i : Fin 1) : Bool := fq_100_list.getD i.1 false
theorem j_100_force_checked : ObeliskDictionary.evalForce fw_100 0 fq_100 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_101_list : List Nat := [0]
def fw_101 (i : Fin 1) : Nat := fw_101_list.getD i.1 0
def fq_101_list : List Bool := [true]
def fq_101 (i : Fin 1) : Bool := fq_101_list.getD i.1 false
theorem j_101_force_checked : ObeliskDictionary.evalForce fw_101 0 fq_101 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_102_list : List Nat := [0]
def fw_102 (i : Fin 1) : Nat := fw_102_list.getD i.1 0
def fq_102_list : List Bool := [false]
def fq_102 (i : Fin 1) : Bool := fq_102_list.getD i.1 false
theorem j_102_force_checked : ObeliskDictionary.evalForce fw_102 0 fq_102 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_103_list : List Nat := [0]
def fw_103 (i : Fin 1) : Nat := fw_103_list.getD i.1 0
def fq_103_list : List Bool := [false]
def fq_103 (i : Fin 1) : Bool := fq_103_list.getD i.1 false
theorem j_103_force_checked : ObeliskDictionary.evalForce fw_103 0 fq_103 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_104_list : List Nat := [0]
def fw_104 (i : Fin 1) : Nat := fw_104_list.getD i.1 0
def fq_104_list : List Bool := [false]
def fq_104 (i : Fin 1) : Bool := fq_104_list.getD i.1 false
theorem j_104_force_checked : ObeliskDictionary.evalForce fw_104 0 fq_104 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_105_list : List Nat := [0]
def fw_105 (i : Fin 1) : Nat := fw_105_list.getD i.1 0
def fq_105_list : List Bool := [false]
def fq_105 (i : Fin 1) : Bool := fq_105_list.getD i.1 false
theorem j_105_force_checked : ObeliskDictionary.evalForce fw_105 0 fq_105 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_106_list : List Nat := [0]
def fw_106 (i : Fin 1) : Nat := fw_106_list.getD i.1 0
def fq_106_list : List Bool := [false]
def fq_106 (i : Fin 1) : Bool := fq_106_list.getD i.1 false
theorem j_106_force_checked : ObeliskDictionary.evalForce fw_106 0 fq_106 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_107_list : List Nat := [0]
def fw_107 (i : Fin 1) : Nat := fw_107_list.getD i.1 0
def fq_107_list : List Bool := [false]
def fq_107 (i : Fin 1) : Bool := fq_107_list.getD i.1 false
theorem j_107_force_checked : ObeliskDictionary.evalForce fw_107 0 fq_107 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_108_list : List Nat := [0]
def fw_108 (i : Fin 1) : Nat := fw_108_list.getD i.1 0
def fq_108_list : List Bool := [true]
def fq_108 (i : Fin 1) : Bool := fq_108_list.getD i.1 false
theorem j_108_force_checked : ObeliskDictionary.evalForce fw_108 0 fq_108 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_109_list : List Nat := [0]
def fw_109 (i : Fin 1) : Nat := fw_109_list.getD i.1 0
def fq_109_list : List Bool := [true]
def fq_109 (i : Fin 1) : Bool := fq_109_list.getD i.1 false
theorem j_109_force_checked : ObeliskDictionary.evalForce fw_109 0 fq_109 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_110_list : List Nat := [0]
def fw_110 (i : Fin 1) : Nat := fw_110_list.getD i.1 0
def fq_110_list : List Bool := [true]
def fq_110 (i : Fin 1) : Bool := fq_110_list.getD i.1 false
theorem j_110_force_checked : ObeliskDictionary.evalForce fw_110 0 fq_110 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_111_list : List Nat := [0]
def fw_111 (i : Fin 1) : Nat := fw_111_list.getD i.1 0
def fq_111_list : List Bool := [true]
def fq_111 (i : Fin 1) : Bool := fq_111_list.getD i.1 false
theorem j_111_force_checked : ObeliskDictionary.evalForce fw_111 0 fq_111 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_e0_verified
#print axioms alg_e1_verified
#print axioms alg_e2_verified
#print axioms alg_e3_verified
#print axioms alg_i0_verified
#print axioms alg_i1_verified
#print axioms alg_i2_verified
#print axioms alg_i3_verified
#print axioms alg_g1_verified
#print axioms alg_g2_verified
#print axioms alg_g3_verified
#print axioms alg_g4_verified
#print axioms alg_l01_verified
#print axioms alg_l02_verified
#print axioms alg_l03_verified
#print axioms alg_l04_verified
#print axioms alg_l05_verified
#print axioms alg_l06_verified
#print axioms alg_l07_verified
#print axioms alg_l12_verified
#print axioms alg_l13_verified
#print axioms alg_l14_verified
#print axioms alg_l15_verified
#print axioms alg_l16_verified
#print axioms alg_l17_verified
#print axioms alg_l23_verified
#print axioms alg_l24_verified
#print axioms alg_l25_verified
#print axioms alg_l26_verified
#print axioms alg_l27_verified
#print axioms alg_l34_verified
#print axioms alg_l35_verified
#print axioms alg_l36_verified
#print axioms alg_l37_verified
#print axioms alg_l45_verified
#print axioms alg_l46_verified
#print axioms alg_l47_verified
#print axioms alg_l56_verified
#print axioms alg_l57_verified
#print axioms alg_l67_verified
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
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_force_checked
#print axioms j_49_force_checked
#print axioms j_50_force_checked
#print axioms j_51_force_checked
#print axioms j_52_force_checked
#print axioms j_53_force_checked
#print axioms j_54_force_checked
#print axioms j_55_force_checked
#print axioms j_56_force_checked
#print axioms j_57_force_checked
#print axioms j_58_force_checked
#print axioms j_59_force_checked
#print axioms j_60_force_checked
#print axioms j_61_force_checked
#print axioms j_62_force_checked
#print axioms j_63_force_checked
#print axioms j_64_force_checked
#print axioms j_65_force_checked
#print axioms j_66_force_checked
#print axioms j_67_force_checked
#print axioms j_68_force_checked
#print axioms j_69_force_checked
#print axioms j_70_force_checked
#print axioms j_71_force_checked
#print axioms j_72_force_checked
#print axioms j_73_force_checked
#print axioms j_74_force_checked
#print axioms j_75_force_checked
#print axioms j_76_force_checked
#print axioms j_77_force_checked
#print axioms j_78_force_checked
#print axioms j_79_force_checked
#print axioms j_80_force_checked
#print axioms j_81_force_checked
#print axioms j_82_force_checked
#print axioms j_83_force_checked
#print axioms j_84_force_checked
#print axioms j_85_force_checked
#print axioms j_86_force_checked
#print axioms j_87_force_checked
#print axioms j_88_force_checked
#print axioms j_89_force_checked
#print axioms j_90_force_checked
#print axioms j_91_force_checked
#print axioms j_92_force_checked
#print axioms j_93_force_checked
#print axioms j_94_force_checked
#print axioms j_95_force_checked
#print axioms j_96_force_checked
#print axioms j_97_force_checked
#print axioms j_98_force_checked
#print axioms j_99_force_checked
#print axioms j_100_force_checked
#print axioms j_101_force_checked
#print axioms j_102_force_checked
#print axioms j_103_force_checked
#print axioms j_104_force_checked
#print axioms j_105_force_checked
#print axioms j_106_force_checked
#print axioms j_107_force_checked
#print axioms j_108_force_checked
#print axioms j_109_force_checked
#print axioms j_110_force_checked
#print axioms j_111_force_checked
end Cert_Pairing
