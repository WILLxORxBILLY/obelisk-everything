import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Bound
open ObeliskFundamental

def alg_x1 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x1_verified : ObeliskDictionary.SignedWord.eqWord alg_x1 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x2 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x2_verified : ObeliskDictionary.SignedWord.eqWord alg_x2 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x3 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x3_verified : ObeliskDictionary.SignedWord.eqWord alg_x3 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x4 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x4_verified : ObeliskDictionary.SignedWord.eqWord alg_x4 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x5 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x1 alg_x2)
theorem alg_x5_verified : ObeliskDictionary.SignedWord.eqWord alg_x5 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x6 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x3 alg_x2)
theorem alg_x6_verified : ObeliskDictionary.SignedWord.eqWord alg_x6 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x7 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x2)
theorem alg_x7_verified : ObeliskDictionary.SignedWord.eqWord alg_x7 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x8 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x3 alg_x5)
theorem alg_x8_verified : ObeliskDictionary.SignedWord.eqWord alg_x8 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x9 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x3)
theorem alg_x9_verified : ObeliskDictionary.SignedWord.eqWord alg_x9 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x10 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x4 alg_x2)
theorem alg_x10_verified : ObeliskDictionary.SignedWord.eqWord alg_x10 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x11 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x6 alg_x10)
theorem alg_x11_verified : ObeliskDictionary.SignedWord.eqWord alg_x11 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x12 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x10 alg_x7)
theorem alg_x12_verified : ObeliskDictionary.SignedWord.eqWord alg_x12 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x13 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x11 alg_x12)
theorem alg_x13_verified : ObeliskDictionary.SignedWord.eqWord alg_x13 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x14 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x12)
theorem alg_x14_verified : ObeliskDictionary.SignedWord.eqWord alg_x14 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x15 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x12 alg_x8)
theorem alg_x15_verified : ObeliskDictionary.SignedWord.eqWord alg_x15 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x16 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x14 alg_x15)
theorem alg_x16_verified : ObeliskDictionary.SignedWord.eqWord alg_x16 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x17 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x15 alg_x3)
theorem alg_x17_verified : ObeliskDictionary.SignedWord.eqWord alg_x17 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x18 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x18_verified : ObeliskDictionary.SignedWord.eqWord alg_x18 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x19 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x18 alg_x13)
theorem alg_x19_verified : ObeliskDictionary.SignedWord.eqWord alg_x19 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x20 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x19)
theorem alg_x20_verified : alg_x20 = true := by decide

def alg_x21 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x4)
theorem alg_x21_verified : ObeliskDictionary.SignedWord.eqWord alg_x21 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x22 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x21 alg_x17)
theorem alg_x22_verified : ObeliskDictionary.SignedWord.eqWord alg_x22 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x23 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x22)
theorem alg_x23_verified : alg_x23 = true := by decide

def alg_x24 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x3)
theorem alg_x24_verified : ObeliskDictionary.SignedWord.eqWord alg_x24 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x25 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x17 alg_x24)
theorem alg_x25_verified : ObeliskDictionary.SignedWord.eqWord alg_x25 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x26 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x15)
theorem alg_x26_verified : ObeliskDictionary.SignedWord.eqWord alg_x26 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x27 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x16 alg_x26)
theorem alg_x27_verified : ObeliskDictionary.SignedWord.eqWord alg_x27 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x28 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x28_verified : ObeliskDictionary.SignedWord.eqWord alg_x28 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x29 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x25 alg_x28)
theorem alg_x29_verified : ObeliskDictionary.SignedWord.eqWord alg_x29 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x30 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x12)
theorem alg_x30_verified : ObeliskDictionary.SignedWord.eqWord alg_x30 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x31 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x27 alg_x30)
theorem alg_x31_verified : ObeliskDictionary.SignedWord.eqWord alg_x31 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x32 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x12)
theorem alg_x32_verified : ObeliskDictionary.SignedWord.eqWord alg_x32 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x33 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x13 alg_x32)
theorem alg_x33_verified : ObeliskDictionary.SignedWord.eqWord alg_x33 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x34 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x7)
theorem alg_x34_verified : ObeliskDictionary.SignedWord.eqWord alg_x34 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x35 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x29 alg_x34)
theorem alg_x35_verified : ObeliskDictionary.SignedWord.eqWord alg_x35 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x36 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x10)
theorem alg_x36_verified : ObeliskDictionary.SignedWord.eqWord alg_x36 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x37 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x33 alg_x36)
theorem alg_x37_verified : ObeliskDictionary.SignedWord.eqWord alg_x37 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x38 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x2)
theorem alg_x38_verified : ObeliskDictionary.SignedWord.eqWord alg_x38 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x39 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x35 alg_x38)
theorem alg_x39_verified : ObeliskDictionary.SignedWord.eqWord alg_x39 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x40 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x6)
theorem alg_x40_verified : ObeliskDictionary.SignedWord.eqWord alg_x40 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x41 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x40 alg_x37)
theorem alg_x41_verified : ObeliskDictionary.SignedWord.eqWord alg_x41 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x42 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x41)
theorem alg_x42_verified : alg_x42 = false := by decide

def alg_x43 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x4 alg_x3)
theorem alg_x43_verified : ObeliskDictionary.SignedWord.eqWord alg_x43 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x44 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x6 alg_x43)
theorem alg_x44_verified : ObeliskDictionary.SignedWord.eqWord alg_x44 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x45 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x43 alg_x9)
theorem alg_x45_verified : ObeliskDictionary.SignedWord.eqWord alg_x45 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x46 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x44 alg_x45)
theorem alg_x46_verified : ObeliskDictionary.SignedWord.eqWord alg_x46 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x47 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x45)
theorem alg_x47_verified : ObeliskDictionary.SignedWord.eqWord alg_x47 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x48 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x45 alg_x1)
theorem alg_x48_verified : ObeliskDictionary.SignedWord.eqWord alg_x48 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x49 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x47 alg_x48)
theorem alg_x49_verified : ObeliskDictionary.SignedWord.eqWord alg_x49 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x50 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x48 alg_x2)
theorem alg_x50_verified : ObeliskDictionary.SignedWord.eqWord alg_x50 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x51 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x51_verified : ObeliskDictionary.SignedWord.eqWord alg_x51 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x52 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x51 alg_x46)
theorem alg_x52_verified : ObeliskDictionary.SignedWord.eqWord alg_x52 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x53 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x52)
theorem alg_x53_verified : alg_x53 = false := by decide

def alg_x54 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x4)
theorem alg_x54_verified : ObeliskDictionary.SignedWord.eqWord alg_x54 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x55 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x54 alg_x50)
theorem alg_x55_verified : ObeliskDictionary.SignedWord.eqWord alg_x55 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x56 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x55)
theorem alg_x56_verified : alg_x56 = true := by decide

def alg_x57 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x2)
theorem alg_x57_verified : ObeliskDictionary.SignedWord.eqWord alg_x57 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x58 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x50 alg_x57)
theorem alg_x58_verified : ObeliskDictionary.SignedWord.eqWord alg_x58 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x59 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x48)
theorem alg_x59_verified : ObeliskDictionary.SignedWord.eqWord alg_x59 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x60 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x49 alg_x59)
theorem alg_x60_verified : ObeliskDictionary.SignedWord.eqWord alg_x60 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x61 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x61_verified : ObeliskDictionary.SignedWord.eqWord alg_x61 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x62 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x58 alg_x61)
theorem alg_x62_verified : ObeliskDictionary.SignedWord.eqWord alg_x62 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x63 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x45)
theorem alg_x63_verified : ObeliskDictionary.SignedWord.eqWord alg_x63 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x64 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x60 alg_x63)
theorem alg_x64_verified : ObeliskDictionary.SignedWord.eqWord alg_x64 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x65 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x45)
theorem alg_x65_verified : ObeliskDictionary.SignedWord.eqWord alg_x65 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x66 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x46 alg_x65)
theorem alg_x66_verified : ObeliskDictionary.SignedWord.eqWord alg_x66 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x67 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x9)
theorem alg_x67_verified : ObeliskDictionary.SignedWord.eqWord alg_x67 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x68 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x62 alg_x67)
theorem alg_x68_verified : ObeliskDictionary.SignedWord.eqWord alg_x68 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x69 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x43)
theorem alg_x69_verified : ObeliskDictionary.SignedWord.eqWord alg_x69 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x70 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x66 alg_x69)
theorem alg_x70_verified : ObeliskDictionary.SignedWord.eqWord alg_x70 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x71 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x3)
theorem alg_x71_verified : ObeliskDictionary.SignedWord.eqWord alg_x71 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x72 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x68 alg_x71)
theorem alg_x72_verified : ObeliskDictionary.SignedWord.eqWord alg_x72 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x73 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x6)
theorem alg_x73_verified : ObeliskDictionary.SignedWord.eqWord alg_x73 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x74 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x73 alg_x70)
theorem alg_x74_verified : ObeliskDictionary.SignedWord.eqWord alg_x74 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x75 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x74)
theorem alg_x75_verified : alg_x75 = false := by decide

def alg_x76 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x4 alg_x2)
theorem alg_x76_verified : ObeliskDictionary.SignedWord.eqWord alg_x76 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x77 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x6 alg_x76)
theorem alg_x77_verified : ObeliskDictionary.SignedWord.eqWord alg_x77 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x78 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x76 alg_x7)
theorem alg_x78_verified : ObeliskDictionary.SignedWord.eqWord alg_x78 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x79 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x78)
theorem alg_x79_verified : ObeliskDictionary.SignedWord.eqWord alg_x79 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x80 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x77 alg_x78)
theorem alg_x80_verified : ObeliskDictionary.SignedWord.eqWord alg_x80 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x81 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x78 alg_x9)
theorem alg_x81_verified : ObeliskDictionary.SignedWord.eqWord alg_x81 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x82 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x81 alg_x9)
theorem alg_x82_verified : ObeliskDictionary.SignedWord.eqWord alg_x82 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x83 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x82 alg_x1)
theorem alg_x83_verified : ObeliskDictionary.SignedWord.eqWord alg_x83 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x84 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x83 alg_x1)
theorem alg_x84_verified : ObeliskDictionary.SignedWord.eqWord alg_x84 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x85 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x84 alg_x8)
theorem alg_x85_verified : ObeliskDictionary.SignedWord.eqWord alg_x85 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x86 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x79 alg_x85)
theorem alg_x86_verified : ObeliskDictionary.SignedWord.eqWord alg_x86 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x87 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x85 alg_x3)
theorem alg_x87_verified : ObeliskDictionary.SignedWord.eqWord alg_x87 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x88 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x88_verified : ObeliskDictionary.SignedWord.eqWord alg_x88 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x89 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x88 alg_x80)
theorem alg_x89_verified : ObeliskDictionary.SignedWord.eqWord alg_x89 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x90 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x89)
theorem alg_x90_verified : alg_x90 = true := by decide

def alg_x91 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x4)
theorem alg_x91_verified : ObeliskDictionary.SignedWord.eqWord alg_x91 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x92 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x91 alg_x87)
theorem alg_x92_verified : ObeliskDictionary.SignedWord.eqWord alg_x92 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x93 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x92)
theorem alg_x93_verified : alg_x93 = true := by decide

def alg_x94 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x3)
theorem alg_x94_verified : ObeliskDictionary.SignedWord.eqWord alg_x94 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x95 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x87 alg_x94)
theorem alg_x95_verified : ObeliskDictionary.SignedWord.eqWord alg_x95 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x96 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x85)
theorem alg_x96_verified : ObeliskDictionary.SignedWord.eqWord alg_x96 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x97 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x86 alg_x96)
theorem alg_x97_verified : ObeliskDictionary.SignedWord.eqWord alg_x97 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x98 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x98_verified : ObeliskDictionary.SignedWord.eqWord alg_x98 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x99 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x95 alg_x98)
theorem alg_x99_verified : ObeliskDictionary.SignedWord.eqWord alg_x99 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x100 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x100_verified : ObeliskDictionary.SignedWord.eqWord alg_x100 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x101 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x99 alg_x100)
theorem alg_x101_verified : ObeliskDictionary.SignedWord.eqWord alg_x101 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x102 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x102_verified : ObeliskDictionary.SignedWord.eqWord alg_x102 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x103 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x101 alg_x102)
theorem alg_x103_verified : ObeliskDictionary.SignedWord.eqWord alg_x103 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x104 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x9)
theorem alg_x104_verified : ObeliskDictionary.SignedWord.eqWord alg_x104 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x105 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x103 alg_x104)
theorem alg_x105_verified : ObeliskDictionary.SignedWord.eqWord alg_x105 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x106 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x9)
theorem alg_x106_verified : ObeliskDictionary.SignedWord.eqWord alg_x106 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x107 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x105 alg_x106)
theorem alg_x107_verified : ObeliskDictionary.SignedWord.eqWord alg_x107 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x108 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x78)
theorem alg_x108_verified : ObeliskDictionary.SignedWord.eqWord alg_x108 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x109 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x80 alg_x108)
theorem alg_x109_verified : ObeliskDictionary.SignedWord.eqWord alg_x109 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x110 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x78)
theorem alg_x110_verified : ObeliskDictionary.SignedWord.eqWord alg_x110 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x111 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x97 alg_x110)
theorem alg_x111_verified : ObeliskDictionary.SignedWord.eqWord alg_x111 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x112 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x7)
theorem alg_x112_verified : ObeliskDictionary.SignedWord.eqWord alg_x112 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x113 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x107 alg_x112)
theorem alg_x113_verified : ObeliskDictionary.SignedWord.eqWord alg_x113 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x114 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x76)
theorem alg_x114_verified : ObeliskDictionary.SignedWord.eqWord alg_x114 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x115 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x109 alg_x114)
theorem alg_x115_verified : ObeliskDictionary.SignedWord.eqWord alg_x115 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x116 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x2)
theorem alg_x116_verified : ObeliskDictionary.SignedWord.eqWord alg_x116 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x117 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x113 alg_x116)
theorem alg_x117_verified : ObeliskDictionary.SignedWord.eqWord alg_x117 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x118 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x6)
theorem alg_x118_verified : ObeliskDictionary.SignedWord.eqWord alg_x118 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x119 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x118 alg_x115)
theorem alg_x119_verified : ObeliskDictionary.SignedWord.eqWord alg_x119 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x120 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x119)
theorem alg_x120_verified : alg_x120 = false := by decide

def alg_x121 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x4 alg_x3)
theorem alg_x121_verified : ObeliskDictionary.SignedWord.eqWord alg_x121 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x122 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x121 alg_x9)
theorem alg_x122_verified : ObeliskDictionary.SignedWord.eqWord alg_x122 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x123 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x122 alg_x1)
theorem alg_x123_verified : ObeliskDictionary.SignedWord.eqWord alg_x123 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x124 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x6 alg_x123)
theorem alg_x124_verified : ObeliskDictionary.SignedWord.eqWord alg_x124 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x125 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x123 alg_x7)
theorem alg_x125_verified : ObeliskDictionary.SignedWord.eqWord alg_x125 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x126 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x124 alg_x125)
theorem alg_x126_verified : ObeliskDictionary.SignedWord.eqWord alg_x126 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x127 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x5 alg_x125)
theorem alg_x127_verified : ObeliskDictionary.SignedWord.eqWord alg_x127 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x128 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x125 alg_x8)
theorem alg_x128_verified : ObeliskDictionary.SignedWord.eqWord alg_x128 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x129 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x127 alg_x128)
theorem alg_x129_verified : ObeliskDictionary.SignedWord.eqWord alg_x129 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x130 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x128 alg_x9)
theorem alg_x130_verified : ObeliskDictionary.SignedWord.eqWord alg_x130 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x131 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x130 alg_x1)
theorem alg_x131_verified : ObeliskDictionary.SignedWord.eqWord alg_x131 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x132 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x131 alg_x2)
theorem alg_x132_verified : ObeliskDictionary.SignedWord.eqWord alg_x132 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x133 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x133_verified : ObeliskDictionary.SignedWord.eqWord alg_x133 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x134 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x133 alg_x126)
theorem alg_x134_verified : ObeliskDictionary.SignedWord.eqWord alg_x134 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x135 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x134)
theorem alg_x135_verified : alg_x135 = true := by decide

def alg_x136 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x4)
theorem alg_x136_verified : ObeliskDictionary.SignedWord.eqWord alg_x136 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x137 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x136 alg_x132)
theorem alg_x137_verified : ObeliskDictionary.SignedWord.eqWord alg_x137 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x138 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x137)
theorem alg_x138_verified : alg_x138 = true := by decide

def alg_x139 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x2)
theorem alg_x139_verified : ObeliskDictionary.SignedWord.eqWord alg_x139 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x140 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x132 alg_x139)
theorem alg_x140_verified : ObeliskDictionary.SignedWord.eqWord alg_x140 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x141 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x141_verified : ObeliskDictionary.SignedWord.eqWord alg_x141 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x142 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x140 alg_x141)
theorem alg_x142_verified : ObeliskDictionary.SignedWord.eqWord alg_x142 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x143 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x9)
theorem alg_x143_verified : ObeliskDictionary.SignedWord.eqWord alg_x143 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x144 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x142 alg_x143)
theorem alg_x144_verified : ObeliskDictionary.SignedWord.eqWord alg_x144 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x145 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x128)
theorem alg_x145_verified : ObeliskDictionary.SignedWord.eqWord alg_x145 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x146 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x129 alg_x145)
theorem alg_x146_verified : ObeliskDictionary.SignedWord.eqWord alg_x146 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x147 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x8)
theorem alg_x147_verified : ObeliskDictionary.SignedWord.eqWord alg_x147 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x148 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x144 alg_x147)
theorem alg_x148_verified : ObeliskDictionary.SignedWord.eqWord alg_x148 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x149 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x125)
theorem alg_x149_verified : ObeliskDictionary.SignedWord.eqWord alg_x149 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x150 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x146 alg_x149)
theorem alg_x150_verified : ObeliskDictionary.SignedWord.eqWord alg_x150 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x151 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x125)
theorem alg_x151_verified : ObeliskDictionary.SignedWord.eqWord alg_x151 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x152 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x126 alg_x151)
theorem alg_x152_verified : ObeliskDictionary.SignedWord.eqWord alg_x152 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x153 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x7)
theorem alg_x153_verified : ObeliskDictionary.SignedWord.eqWord alg_x153 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x154 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x148 alg_x153)
theorem alg_x154_verified : ObeliskDictionary.SignedWord.eqWord alg_x154 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x155 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x123)
theorem alg_x155_verified : ObeliskDictionary.SignedWord.eqWord alg_x155 (⟨fun (i : Fin 8) => ([false, false, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x156 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x152 alg_x155)
theorem alg_x156_verified : ObeliskDictionary.SignedWord.eqWord alg_x156 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x157 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x1)
theorem alg_x157_verified : ObeliskDictionary.SignedWord.eqWord alg_x157 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x158 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x154 alg_x157)
theorem alg_x158_verified : ObeliskDictionary.SignedWord.eqWord alg_x158 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x159 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x9)
theorem alg_x159_verified : ObeliskDictionary.SignedWord.eqWord alg_x159 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x160 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x158 alg_x159)
theorem alg_x160_verified : ObeliskDictionary.SignedWord.eqWord alg_x160 (⟨fun (i : Fin 8) => ([true, false, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x161 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x3)
theorem alg_x161_verified : ObeliskDictionary.SignedWord.eqWord alg_x161 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x162 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x160 alg_x161)
theorem alg_x162_verified : ObeliskDictionary.SignedWord.eqWord alg_x162 (⟨fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x163 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_x6)
theorem alg_x163_verified : ObeliskDictionary.SignedWord.eqWord alg_x163 (⟨fun (i : Fin 8) => ([true, false, false, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, true, false, false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x164 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_x163 alg_x156)
theorem alg_x164_verified : ObeliskDictionary.SignedWord.eqWord alg_x164 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_x165 : Bool := (ObeliskDictionary.SignedWord.signBit alg_x164)
theorem alg_x165_verified : alg_x165 = false := by decide

def fw_0_list : List Nat := [1, 1, 1, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_x23 then 1 else 0), (if alg_x56 then 1 else 0), (if alg_x93 then 1 else 0), (if alg_x138 then 1 else 0)]
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_x42 then 1 else 0), (if alg_x75 then 1 else 0), (if alg_x120 then 1 else 0), (if alg_x165 then 1 else 0)]
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_x20 then 1 else 0), (if alg_x53 then 1 else 0), (if alg_x90 then 1 else 0), (if alg_x135 then 1 else 0)], [(if alg_x23 then 1 else 0), (if alg_x56 then 1 else 0), (if alg_x93 then 1 else 0), (if alg_x138 then 1 else 0)]] 4)
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 0, 1]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

#print axioms alg_x1_verified
#print axioms alg_x2_verified
#print axioms alg_x3_verified
#print axioms alg_x4_verified
#print axioms alg_x5_verified
#print axioms alg_x6_verified
#print axioms alg_x7_verified
#print axioms alg_x8_verified
#print axioms alg_x9_verified
#print axioms alg_x10_verified
#print axioms alg_x11_verified
#print axioms alg_x12_verified
#print axioms alg_x13_verified
#print axioms alg_x14_verified
#print axioms alg_x15_verified
#print axioms alg_x16_verified
#print axioms alg_x17_verified
#print axioms alg_x18_verified
#print axioms alg_x19_verified
#print axioms alg_x20_verified
#print axioms alg_x21_verified
#print axioms alg_x22_verified
#print axioms alg_x23_verified
#print axioms alg_x24_verified
#print axioms alg_x25_verified
#print axioms alg_x26_verified
#print axioms alg_x27_verified
#print axioms alg_x28_verified
#print axioms alg_x29_verified
#print axioms alg_x30_verified
#print axioms alg_x31_verified
#print axioms alg_x32_verified
#print axioms alg_x33_verified
#print axioms alg_x34_verified
#print axioms alg_x35_verified
#print axioms alg_x36_verified
#print axioms alg_x37_verified
#print axioms alg_x38_verified
#print axioms alg_x39_verified
#print axioms alg_x40_verified
#print axioms alg_x41_verified
#print axioms alg_x42_verified
#print axioms alg_x43_verified
#print axioms alg_x44_verified
#print axioms alg_x45_verified
#print axioms alg_x46_verified
#print axioms alg_x47_verified
#print axioms alg_x48_verified
#print axioms alg_x49_verified
#print axioms alg_x50_verified
#print axioms alg_x51_verified
#print axioms alg_x52_verified
#print axioms alg_x53_verified
#print axioms alg_x54_verified
#print axioms alg_x55_verified
#print axioms alg_x56_verified
#print axioms alg_x57_verified
#print axioms alg_x58_verified
#print axioms alg_x59_verified
#print axioms alg_x60_verified
#print axioms alg_x61_verified
#print axioms alg_x62_verified
#print axioms alg_x63_verified
#print axioms alg_x64_verified
#print axioms alg_x65_verified
#print axioms alg_x66_verified
#print axioms alg_x67_verified
#print axioms alg_x68_verified
#print axioms alg_x69_verified
#print axioms alg_x70_verified
#print axioms alg_x71_verified
#print axioms alg_x72_verified
#print axioms alg_x73_verified
#print axioms alg_x74_verified
#print axioms alg_x75_verified
#print axioms alg_x76_verified
#print axioms alg_x77_verified
#print axioms alg_x78_verified
#print axioms alg_x79_verified
#print axioms alg_x80_verified
#print axioms alg_x81_verified
#print axioms alg_x82_verified
#print axioms alg_x83_verified
#print axioms alg_x84_verified
#print axioms alg_x85_verified
#print axioms alg_x86_verified
#print axioms alg_x87_verified
#print axioms alg_x88_verified
#print axioms alg_x89_verified
#print axioms alg_x90_verified
#print axioms alg_x91_verified
#print axioms alg_x92_verified
#print axioms alg_x93_verified
#print axioms alg_x94_verified
#print axioms alg_x95_verified
#print axioms alg_x96_verified
#print axioms alg_x97_verified
#print axioms alg_x98_verified
#print axioms alg_x99_verified
#print axioms alg_x100_verified
#print axioms alg_x101_verified
#print axioms alg_x102_verified
#print axioms alg_x103_verified
#print axioms alg_x104_verified
#print axioms alg_x105_verified
#print axioms alg_x106_verified
#print axioms alg_x107_verified
#print axioms alg_x108_verified
#print axioms alg_x109_verified
#print axioms alg_x110_verified
#print axioms alg_x111_verified
#print axioms alg_x112_verified
#print axioms alg_x113_verified
#print axioms alg_x114_verified
#print axioms alg_x115_verified
#print axioms alg_x116_verified
#print axioms alg_x117_verified
#print axioms alg_x118_verified
#print axioms alg_x119_verified
#print axioms alg_x120_verified
#print axioms alg_x121_verified
#print axioms alg_x122_verified
#print axioms alg_x123_verified
#print axioms alg_x124_verified
#print axioms alg_x125_verified
#print axioms alg_x126_verified
#print axioms alg_x127_verified
#print axioms alg_x128_verified
#print axioms alg_x129_verified
#print axioms alg_x130_verified
#print axioms alg_x131_verified
#print axioms alg_x132_verified
#print axioms alg_x133_verified
#print axioms alg_x134_verified
#print axioms alg_x135_verified
#print axioms alg_x136_verified
#print axioms alg_x137_verified
#print axioms alg_x138_verified
#print axioms alg_x139_verified
#print axioms alg_x140_verified
#print axioms alg_x141_verified
#print axioms alg_x142_verified
#print axioms alg_x143_verified
#print axioms alg_x144_verified
#print axioms alg_x145_verified
#print axioms alg_x146_verified
#print axioms alg_x147_verified
#print axioms alg_x148_verified
#print axioms alg_x149_verified
#print axioms alg_x150_verified
#print axioms alg_x151_verified
#print axioms alg_x152_verified
#print axioms alg_x153_verified
#print axioms alg_x154_verified
#print axioms alg_x155_verified
#print axioms alg_x156_verified
#print axioms alg_x157_verified
#print axioms alg_x158_verified
#print axioms alg_x159_verified
#print axioms alg_x160_verified
#print axioms alg_x161_verified
#print axioms alg_x162_verified
#print axioms alg_x163_verified
#print axioms alg_x164_verified
#print axioms alg_x165_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
end Cert_Bound
