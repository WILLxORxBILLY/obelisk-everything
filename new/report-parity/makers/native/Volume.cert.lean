import ForceDictionary
set_option autoImplicit false
namespace Cert_Volume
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

def alg_e34 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e03) alg_e04)
theorem alg_e34_verified : ObeliskDictionary.SignedWord.eqWord alg_e34 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e03) alg_e05)
theorem alg_e35_verified : ObeliskDictionary.SignedWord.eqWord alg_e35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_e45 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_e04) alg_e05)
theorem alg_e45_verified : ObeliskDictionary.SignedWord.eqWord alg_e45 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_order12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e01 alg_e02) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e02 alg_e01)))
theorem alg_order12_verified : ObeliskDictionary.SignedWord.eqWord alg_order12 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder12 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order12)
theorem alg_sorder12_verified : alg_sorder12 = true := by decide

def alg_order13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e01 alg_e03) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e03 alg_e01)))
theorem alg_order13_verified : ObeliskDictionary.SignedWord.eqWord alg_order13 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder13 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order13)
theorem alg_sorder13_verified : alg_sorder13 = true := by decide

def alg_order14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e01 alg_e04) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e04 alg_e01)))
theorem alg_order14_verified : ObeliskDictionary.SignedWord.eqWord alg_order14 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder14 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order14)
theorem alg_sorder14_verified : alg_sorder14 = true := by decide

def alg_order15 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e01 alg_e05) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e05 alg_e01)))
theorem alg_order15_verified : ObeliskDictionary.SignedWord.eqWord alg_order15 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder15 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order15)
theorem alg_sorder15_verified : alg_sorder15 = true := by decide

def alg_order23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e03) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e03 alg_e02)))
theorem alg_order23_verified : ObeliskDictionary.SignedWord.eqWord alg_order23 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder23 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order23)
theorem alg_sorder23_verified : alg_sorder23 = true := by decide

def alg_order24 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e04) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e04 alg_e02)))
theorem alg_order24_verified : ObeliskDictionary.SignedWord.eqWord alg_order24 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder24 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order24)
theorem alg_sorder24_verified : alg_sorder24 = true := by decide

def alg_order25 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e05) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e05 alg_e02)))
theorem alg_order25_verified : ObeliskDictionary.SignedWord.eqWord alg_order25 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder25 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order25)
theorem alg_sorder25_verified : alg_sorder25 = true := by decide

def alg_order34 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e04) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e04 alg_e03)))
theorem alg_order34_verified : ObeliskDictionary.SignedWord.eqWord alg_order34 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder34 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order34)
theorem alg_sorder34_verified : alg_sorder34 = true := by decide

def alg_order35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e03 alg_e05) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e05 alg_e03)))
theorem alg_order35_verified : ObeliskDictionary.SignedWord.eqWord alg_order35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder35 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order35)
theorem alg_sorder35_verified : alg_sorder35 = true := by decide

def alg_order45 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e04 alg_e05) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e05 alg_e04)))
theorem alg_order45_verified : ObeliskDictionary.SignedWord.eqWord alg_order45 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sorder45 : Bool := (ObeliskDictionary.SignedWord.signBit alg_order45)
theorem alg_sorder45_verified : alg_sorder45 = true := by decide

def alg_omega : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e01 alg_e02) alg_e03) alg_e04) alg_e05)
theorem alg_omega_verified : ObeliskDictionary.SignedWord.eqWord alg_omega (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_swapped : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e02 alg_e01) alg_e03) alg_e04) alg_e05)
theorem alg_swapped_verified : ObeliskDictionary.SignedWord.eqWord alg_swapped (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_lastJ : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_lastJ_verified : ObeliskDictionary.SignedWord.eqWord alg_lastJ (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_reference : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega (ObeliskDictionary.SignedWord.inv alg_lastJ))
theorem alg_reference_verified : ObeliskDictionary.SignedWord.eqWord alg_reference (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sreference : Bool := (ObeliskDictionary.SignedWord.signBit alg_reference)
theorem alg_sreference_verified : alg_sreference = false := by decide

def alg_changeOrder : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_swapped (ObeliskDictionary.SignedWord.inv alg_omega))
theorem alg_changeOrder_verified : ObeliskDictionary.SignedWord.eqWord alg_changeOrder (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_schangeOrder : Bool := (ObeliskDictionary.SignedWord.signBit alg_changeOrder)
theorem alg_schangeOrder_verified : alg_schangeOrder = true := by decide

def alg_volumeSquare : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_omega)
theorem alg_volumeSquare_verified : ObeliskDictionary.SignedWord.eqWord alg_volumeSquare (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_svolumeSquare : Bool := (ObeliskDictionary.SignedWord.signBit alg_volumeSquare)
theorem alg_svolumeSquare_verified : alg_svolumeSquare = true := by decide

def alg_commute1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_omega alg_e01) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e01 alg_omega)))
theorem alg_commute1_verified : ObeliskDictionary.SignedWord.eqWord alg_commute1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scommute1 : Bool := (ObeliskDictionary.SignedWord.signBit alg_commute1)
theorem alg_scommute1_verified : alg_scommute1 = false := by decide

def alg_commute2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_omega alg_e02) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e02 alg_omega)))
theorem alg_commute2_verified : ObeliskDictionary.SignedWord.eqWord alg_commute2 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scommute2 : Bool := (ObeliskDictionary.SignedWord.signBit alg_commute2)
theorem alg_scommute2_verified : alg_scommute2 = false := by decide

def alg_commute3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_omega alg_e03) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e03 alg_omega)))
theorem alg_commute3_verified : ObeliskDictionary.SignedWord.eqWord alg_commute3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scommute3 : Bool := (ObeliskDictionary.SignedWord.signBit alg_commute3)
theorem alg_scommute3_verified : alg_scommute3 = false := by decide

def alg_commute4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_omega alg_e04) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e04 alg_omega)))
theorem alg_commute4_verified : ObeliskDictionary.SignedWord.eqWord alg_commute4 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scommute4 : Bool := (ObeliskDictionary.SignedWord.signBit alg_commute4)
theorem alg_scommute4_verified : alg_scommute4 = false := by decide

def alg_commute5 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_omega alg_e05) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_e05 alg_omega)))
theorem alg_commute5_verified : ObeliskDictionary.SignedWord.eqWord alg_commute5 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scommute5 : Bool := (ObeliskDictionary.SignedWord.signBit alg_commute5)
theorem alg_scommute5_verified : alg_scommute5 = false := by decide

def alg_comp01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e01)
theorem alg_comp01_verified : ObeliskDictionary.SignedWord.eqWord alg_comp01 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e01 alg_e01)
theorem alg_edgeSquare01_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare01 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare01 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare01)
theorem alg_sedgeSquare01_verified : alg_sedgeSquare01 = true := by decide

def alg_compSquare01 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp01 alg_comp01)
theorem alg_compSquare01_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare01 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare01 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare01)
theorem alg_scompSquare01_verified : alg_scompSquare01 = false := by decide

def alg_comp02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e02)
theorem alg_comp02_verified : ObeliskDictionary.SignedWord.eqWord alg_comp02 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e02 alg_e02)
theorem alg_edgeSquare02_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare02 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare02 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare02)
theorem alg_sedgeSquare02_verified : alg_sedgeSquare02 = true := by decide

def alg_compSquare02 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp02 alg_comp02)
theorem alg_compSquare02_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare02 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare02 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare02)
theorem alg_scompSquare02_verified : alg_scompSquare02 = false := by decide

def alg_comp03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e03)
theorem alg_comp03_verified : ObeliskDictionary.SignedWord.eqWord alg_comp03 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e03 alg_e03)
theorem alg_edgeSquare03_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare03 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare03 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare03)
theorem alg_sedgeSquare03_verified : alg_sedgeSquare03 = true := by decide

def alg_compSquare03 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp03 alg_comp03)
theorem alg_compSquare03_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare03 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare03 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare03)
theorem alg_scompSquare03_verified : alg_scompSquare03 = false := by decide

def alg_comp04 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e04)
theorem alg_comp04_verified : ObeliskDictionary.SignedWord.eqWord alg_comp04 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare04 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e04 alg_e04)
theorem alg_edgeSquare04_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare04 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare04 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare04)
theorem alg_sedgeSquare04_verified : alg_sedgeSquare04 = true := by decide

def alg_compSquare04 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp04 alg_comp04)
theorem alg_compSquare04_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare04 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare04 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare04)
theorem alg_scompSquare04_verified : alg_scompSquare04 = false := by decide

def alg_comp05 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e05)
theorem alg_comp05_verified : ObeliskDictionary.SignedWord.eqWord alg_comp05 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare05 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e05 alg_e05)
theorem alg_edgeSquare05_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare05 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare05 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare05)
theorem alg_sedgeSquare05_verified : alg_sedgeSquare05 = true := by decide

def alg_compSquare05 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp05 alg_comp05)
theorem alg_compSquare05_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare05 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare05 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare05)
theorem alg_scompSquare05_verified : alg_scompSquare05 = false := by decide

def alg_comp12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e12)
theorem alg_comp12_verified : ObeliskDictionary.SignedWord.eqWord alg_comp12 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e12 alg_e12)
theorem alg_edgeSquare12_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare12 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare12 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare12)
theorem alg_sedgeSquare12_verified : alg_sedgeSquare12 = true := by decide

def alg_compSquare12 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp12 alg_comp12)
theorem alg_compSquare12_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare12 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare12 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare12)
theorem alg_scompSquare12_verified : alg_scompSquare12 = false := by decide

def alg_comp13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e13)
theorem alg_comp13_verified : ObeliskDictionary.SignedWord.eqWord alg_comp13 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e13 alg_e13)
theorem alg_edgeSquare13_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare13 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare13 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare13)
theorem alg_sedgeSquare13_verified : alg_sedgeSquare13 = true := by decide

def alg_compSquare13 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp13 alg_comp13)
theorem alg_compSquare13_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare13 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare13 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare13)
theorem alg_scompSquare13_verified : alg_scompSquare13 = false := by decide

def alg_comp14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e14)
theorem alg_comp14_verified : ObeliskDictionary.SignedWord.eqWord alg_comp14 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e14 alg_e14)
theorem alg_edgeSquare14_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare14 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare14 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare14)
theorem alg_sedgeSquare14_verified : alg_sedgeSquare14 = true := by decide

def alg_compSquare14 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp14 alg_comp14)
theorem alg_compSquare14_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare14 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare14 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare14)
theorem alg_scompSquare14_verified : alg_scompSquare14 = false := by decide

def alg_comp15 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e15)
theorem alg_comp15_verified : ObeliskDictionary.SignedWord.eqWord alg_comp15 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare15 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e15 alg_e15)
theorem alg_edgeSquare15_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare15 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare15 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare15)
theorem alg_sedgeSquare15_verified : alg_sedgeSquare15 = true := by decide

def alg_compSquare15 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp15 alg_comp15)
theorem alg_compSquare15_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare15 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare15 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare15)
theorem alg_scompSquare15_verified : alg_scompSquare15 = false := by decide

def alg_comp23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e23)
theorem alg_comp23_verified : ObeliskDictionary.SignedWord.eqWord alg_comp23 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e23 alg_e23)
theorem alg_edgeSquare23_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare23 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare23 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare23)
theorem alg_sedgeSquare23_verified : alg_sedgeSquare23 = true := by decide

def alg_compSquare23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp23 alg_comp23)
theorem alg_compSquare23_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare23 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare23 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare23)
theorem alg_scompSquare23_verified : alg_scompSquare23 = false := by decide

def alg_comp24 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e24)
theorem alg_comp24_verified : ObeliskDictionary.SignedWord.eqWord alg_comp24 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare24 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e24 alg_e24)
theorem alg_edgeSquare24_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare24 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare24 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare24)
theorem alg_sedgeSquare24_verified : alg_sedgeSquare24 = true := by decide

def alg_compSquare24 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp24 alg_comp24)
theorem alg_compSquare24_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare24 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare24 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare24)
theorem alg_scompSquare24_verified : alg_scompSquare24 = false := by decide

def alg_comp25 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e25)
theorem alg_comp25_verified : ObeliskDictionary.SignedWord.eqWord alg_comp25 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare25 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e25 alg_e25)
theorem alg_edgeSquare25_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare25 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare25 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare25)
theorem alg_sedgeSquare25_verified : alg_sedgeSquare25 = true := by decide

def alg_compSquare25 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp25 alg_comp25)
theorem alg_compSquare25_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare25 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare25 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare25)
theorem alg_scompSquare25_verified : alg_scompSquare25 = false := by decide

def alg_comp34 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e34)
theorem alg_comp34_verified : ObeliskDictionary.SignedWord.eqWord alg_comp34 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare34 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e34 alg_e34)
theorem alg_edgeSquare34_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare34 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare34 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare34)
theorem alg_sedgeSquare34_verified : alg_sedgeSquare34 = true := by decide

def alg_compSquare34 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp34 alg_comp34)
theorem alg_compSquare34_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare34 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare34 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare34)
theorem alg_scompSquare34_verified : alg_scompSquare34 = false := by decide

def alg_comp35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e35)
theorem alg_comp35_verified : ObeliskDictionary.SignedWord.eqWord alg_comp35 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e35 alg_e35)
theorem alg_edgeSquare35_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare35 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare35)
theorem alg_sedgeSquare35_verified : alg_sedgeSquare35 = true := by decide

def alg_compSquare35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp35 alg_comp35)
theorem alg_compSquare35_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare35 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare35)
theorem alg_scompSquare35_verified : alg_scompSquare35 = false := by decide

def alg_comp45 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_omega alg_e45)
theorem alg_comp45_verified : ObeliskDictionary.SignedWord.eqWord alg_comp45 (⟨fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_edgeSquare45 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_e45 alg_e45)
theorem alg_edgeSquare45_verified : ObeliskDictionary.SignedWord.eqWord alg_edgeSquare45 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_sedgeSquare45 : Bool := (ObeliskDictionary.SignedWord.signBit alg_edgeSquare45)
theorem alg_sedgeSquare45_verified : alg_sedgeSquare45 = true := by decide

def alg_compSquare45 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_comp45 alg_comp45)
theorem alg_compSquare45_verified : ObeliskDictionary.SignedWord.eqWord alg_compSquare45 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_scompSquare45 : Bool := (ObeliskDictionary.SignedWord.signBit alg_compSquare45)
theorem alg_scompSquare45_verified : alg_scompSquare45 = false := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_sorder12 then 1 else 0)]
def fq_0 (i : Fin 1) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0]
def fw_1 (i : Fin 1) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_sorder13 then 1 else 0)]
def fq_1 (i : Fin 1) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_sorder14 then 1 else 0)]
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_sorder15 then 1 else 0)]
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := [(if alg_sorder23 then 1 else 0)]
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_sorder24 then 1 else 0)]
def fq_5 (i : Fin 1) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_sorder25 then 1 else 0)]
def fq_6 (i : Fin 1) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_sorder34 then 1 else 0)]
def fq_7 (i : Fin 1) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := [(if alg_sorder35 then 1 else 0)]
def fq_8 (i : Fin 1) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_sorder45 then 1 else 0)]
def fq_9 (i : Fin 1) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_sreference then 1 else 0)]
def fq_10 (i : Fin 1) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0]
def fw_11 (i : Fin 1) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := [(if alg_schangeOrder then 1 else 0)]
def fq_11 (i : Fin 1) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := [(if alg_svolumeSquare then 1 else 0)]
def fq_12 (i : Fin 1) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := [(if alg_scommute1 then 1 else 0)]
def fq_13 (i : Fin 1) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := [(if alg_scommute2 then 1 else 0)]
def fq_14 (i : Fin 1) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0]
def fw_15 (i : Fin 1) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := [(if alg_scommute3 then 1 else 0)]
def fq_15 (i : Fin 1) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0]
def fw_16 (i : Fin 1) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := [(if alg_scommute4 then 1 else 0)]
def fq_16 (i : Fin 1) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0]
def fw_17 (i : Fin 1) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := [(if alg_scommute5 then 1 else 0)]
def fq_17 (i : Fin 1) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0]
def fw_18 (i : Fin 1) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := [(if alg_sedgeSquare01 then 1 else 0)]
def fq_18 (i : Fin 1) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_19_list : List Nat := [0]
def fw_19 (i : Fin 1) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := [(if alg_scompSquare01 then 1 else 0)]
def fq_19 (i : Fin 1) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0]
def fw_20 (i : Fin 1) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := [(if alg_sedgeSquare02 then 1 else 0)]
def fq_20 (i : Fin 1) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_21_list : List Nat := [0]
def fw_21 (i : Fin 1) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := [(if alg_scompSquare02 then 1 else 0)]
def fq_21 (i : Fin 1) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0]
def fw_22 (i : Fin 1) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := [(if alg_sedgeSquare03 then 1 else 0)]
def fq_22 (i : Fin 1) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_23_list : List Nat := [0]
def fw_23 (i : Fin 1) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := [(if alg_scompSquare03 then 1 else 0)]
def fq_23 (i : Fin 1) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0]
def fw_24 (i : Fin 1) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := [(if alg_sedgeSquare04 then 1 else 0)]
def fq_24 (i : Fin 1) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_25_list : List Nat := [0]
def fw_25 (i : Fin 1) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := [(if alg_scompSquare04 then 1 else 0)]
def fq_25 (i : Fin 1) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0]
def fw_26 (i : Fin 1) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := [(if alg_sedgeSquare05 then 1 else 0)]
def fq_26 (i : Fin 1) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_27_list : List Nat := [0]
def fw_27 (i : Fin 1) : Nat := fw_27_list.getD i.1 0
def fq_27_nat_list : List Nat := [(if alg_scompSquare05 then 1 else 0)]
def fq_27 (i : Fin 1) : Bool := (fq_27_nat_list.getD i.1 0) != 0
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0]
def fw_28 (i : Fin 1) : Nat := fw_28_list.getD i.1 0
def fq_28_nat_list : List Nat := [(if alg_sedgeSquare12 then 1 else 0)]
def fq_28 (i : Fin 1) : Bool := (fq_28_nat_list.getD i.1 0) != 0
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_29_list : List Nat := [0]
def fw_29 (i : Fin 1) : Nat := fw_29_list.getD i.1 0
def fq_29_nat_list : List Nat := [(if alg_scompSquare12 then 1 else 0)]
def fq_29 (i : Fin 1) : Bool := (fq_29_nat_list.getD i.1 0) != 0
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [0]
def fw_30 (i : Fin 1) : Nat := fw_30_list.getD i.1 0
def fq_30_nat_list : List Nat := [(if alg_sedgeSquare13 then 1 else 0)]
def fq_30 (i : Fin 1) : Bool := (fq_30_nat_list.getD i.1 0) != 0
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_31_list : List Nat := [0]
def fw_31 (i : Fin 1) : Nat := fw_31_list.getD i.1 0
def fq_31_nat_list : List Nat := [(if alg_scompSquare13 then 1 else 0)]
def fq_31 (i : Fin 1) : Bool := (fq_31_nat_list.getD i.1 0) != 0
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [0]
def fw_32 (i : Fin 1) : Nat := fw_32_list.getD i.1 0
def fq_32_nat_list : List Nat := [(if alg_sedgeSquare14 then 1 else 0)]
def fq_32 (i : Fin 1) : Bool := (fq_32_nat_list.getD i.1 0) != 0
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_33_list : List Nat := [0]
def fw_33 (i : Fin 1) : Nat := fw_33_list.getD i.1 0
def fq_33_nat_list : List Nat := [(if alg_scompSquare14 then 1 else 0)]
def fq_33 (i : Fin 1) : Bool := (fq_33_nat_list.getD i.1 0) != 0
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0]
def fw_34 (i : Fin 1) : Nat := fw_34_list.getD i.1 0
def fq_34_nat_list : List Nat := [(if alg_sedgeSquare15 then 1 else 0)]
def fq_34 (i : Fin 1) : Bool := (fq_34_nat_list.getD i.1 0) != 0
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_35_list : List Nat := [0]
def fw_35 (i : Fin 1) : Nat := fw_35_list.getD i.1 0
def fq_35_nat_list : List Nat := [(if alg_scompSquare15 then 1 else 0)]
def fq_35 (i : Fin 1) : Bool := (fq_35_nat_list.getD i.1 0) != 0
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := [0]
def fw_36 (i : Fin 1) : Nat := fw_36_list.getD i.1 0
def fq_36_nat_list : List Nat := [(if alg_sedgeSquare23 then 1 else 0)]
def fq_36 (i : Fin 1) : Bool := (fq_36_nat_list.getD i.1 0) != 0
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_37_list : List Nat := [0]
def fw_37 (i : Fin 1) : Nat := fw_37_list.getD i.1 0
def fq_37_nat_list : List Nat := [(if alg_scompSquare23 then 1 else 0)]
def fq_37 (i : Fin 1) : Bool := (fq_37_nat_list.getD i.1 0) != 0
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0]
def fw_38 (i : Fin 1) : Nat := fw_38_list.getD i.1 0
def fq_38_nat_list : List Nat := [(if alg_sedgeSquare24 then 1 else 0)]
def fq_38 (i : Fin 1) : Bool := (fq_38_nat_list.getD i.1 0) != 0
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 0 fq_38 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_39_list : List Nat := [0]
def fw_39 (i : Fin 1) : Nat := fw_39_list.getD i.1 0
def fq_39_nat_list : List Nat := [(if alg_scompSquare24 then 1 else 0)]
def fq_39 (i : Fin 1) : Bool := (fq_39_nat_list.getD i.1 0) != 0
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_40_list : List Nat := [0]
def fw_40 (i : Fin 1) : Nat := fw_40_list.getD i.1 0
def fq_40_nat_list : List Nat := [(if alg_sedgeSquare25 then 1 else 0)]
def fq_40 (i : Fin 1) : Bool := (fq_40_nat_list.getD i.1 0) != 0
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_41_list : List Nat := [0]
def fw_41 (i : Fin 1) : Nat := fw_41_list.getD i.1 0
def fq_41_nat_list : List Nat := [(if alg_scompSquare25 then 1 else 0)]
def fq_41 (i : Fin 1) : Bool := (fq_41_nat_list.getD i.1 0) != 0
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 0 fq_41 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_42_list : List Nat := [0]
def fw_42 (i : Fin 1) : Nat := fw_42_list.getD i.1 0
def fq_42_nat_list : List Nat := [(if alg_sedgeSquare34 then 1 else 0)]
def fq_42 (i : Fin 1) : Bool := (fq_42_nat_list.getD i.1 0) != 0
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_43_list : List Nat := [0]
def fw_43 (i : Fin 1) : Nat := fw_43_list.getD i.1 0
def fq_43_nat_list : List Nat := [(if alg_scompSquare34 then 1 else 0)]
def fq_43 (i : Fin 1) : Bool := (fq_43_nat_list.getD i.1 0) != 0
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_44_list : List Nat := [0]
def fw_44 (i : Fin 1) : Nat := fw_44_list.getD i.1 0
def fq_44_nat_list : List Nat := [(if alg_sedgeSquare35 then 1 else 0)]
def fq_44 (i : Fin 1) : Bool := (fq_44_nat_list.getD i.1 0) != 0
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_45_list : List Nat := [0]
def fw_45 (i : Fin 1) : Nat := fw_45_list.getD i.1 0
def fq_45_nat_list : List Nat := [(if alg_scompSquare35 then 1 else 0)]
def fq_45 (i : Fin 1) : Bool := (fq_45_nat_list.getD i.1 0) != 0
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_46_list : List Nat := [0]
def fw_46 (i : Fin 1) : Nat := fw_46_list.getD i.1 0
def fq_46_nat_list : List Nat := [(if alg_sedgeSquare45 then 1 else 0)]
def fq_46 (i : Fin 1) : Bool := (fq_46_nat_list.getD i.1 0) != 0
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_47_list : List Nat := [0]
def fw_47 (i : Fin 1) : Nat := fw_47_list.getD i.1 0
def fq_47_nat_list : List Nat := [(if alg_scompSquare45 then 1 else 0)]
def fq_47 (i : Fin 1) : Bool := (fq_47_nat_list.getD i.1 0) != 0
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 0 fq_47 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
#print axioms alg_e34_verified
#print axioms alg_e35_verified
#print axioms alg_e45_verified
#print axioms alg_order12_verified
#print axioms alg_sorder12_verified
#print axioms alg_order13_verified
#print axioms alg_sorder13_verified
#print axioms alg_order14_verified
#print axioms alg_sorder14_verified
#print axioms alg_order15_verified
#print axioms alg_sorder15_verified
#print axioms alg_order23_verified
#print axioms alg_sorder23_verified
#print axioms alg_order24_verified
#print axioms alg_sorder24_verified
#print axioms alg_order25_verified
#print axioms alg_sorder25_verified
#print axioms alg_order34_verified
#print axioms alg_sorder34_verified
#print axioms alg_order35_verified
#print axioms alg_sorder35_verified
#print axioms alg_order45_verified
#print axioms alg_sorder45_verified
#print axioms alg_omega_verified
#print axioms alg_swapped_verified
#print axioms alg_lastJ_verified
#print axioms alg_reference_verified
#print axioms alg_sreference_verified
#print axioms alg_changeOrder_verified
#print axioms alg_schangeOrder_verified
#print axioms alg_volumeSquare_verified
#print axioms alg_svolumeSquare_verified
#print axioms alg_commute1_verified
#print axioms alg_scommute1_verified
#print axioms alg_commute2_verified
#print axioms alg_scommute2_verified
#print axioms alg_commute3_verified
#print axioms alg_scommute3_verified
#print axioms alg_commute4_verified
#print axioms alg_scommute4_verified
#print axioms alg_commute5_verified
#print axioms alg_scommute5_verified
#print axioms alg_comp01_verified
#print axioms alg_edgeSquare01_verified
#print axioms alg_sedgeSquare01_verified
#print axioms alg_compSquare01_verified
#print axioms alg_scompSquare01_verified
#print axioms alg_comp02_verified
#print axioms alg_edgeSquare02_verified
#print axioms alg_sedgeSquare02_verified
#print axioms alg_compSquare02_verified
#print axioms alg_scompSquare02_verified
#print axioms alg_comp03_verified
#print axioms alg_edgeSquare03_verified
#print axioms alg_sedgeSquare03_verified
#print axioms alg_compSquare03_verified
#print axioms alg_scompSquare03_verified
#print axioms alg_comp04_verified
#print axioms alg_edgeSquare04_verified
#print axioms alg_sedgeSquare04_verified
#print axioms alg_compSquare04_verified
#print axioms alg_scompSquare04_verified
#print axioms alg_comp05_verified
#print axioms alg_edgeSquare05_verified
#print axioms alg_sedgeSquare05_verified
#print axioms alg_compSquare05_verified
#print axioms alg_scompSquare05_verified
#print axioms alg_comp12_verified
#print axioms alg_edgeSquare12_verified
#print axioms alg_sedgeSquare12_verified
#print axioms alg_compSquare12_verified
#print axioms alg_scompSquare12_verified
#print axioms alg_comp13_verified
#print axioms alg_edgeSquare13_verified
#print axioms alg_sedgeSquare13_verified
#print axioms alg_compSquare13_verified
#print axioms alg_scompSquare13_verified
#print axioms alg_comp14_verified
#print axioms alg_edgeSquare14_verified
#print axioms alg_sedgeSquare14_verified
#print axioms alg_compSquare14_verified
#print axioms alg_scompSquare14_verified
#print axioms alg_comp15_verified
#print axioms alg_edgeSquare15_verified
#print axioms alg_sedgeSquare15_verified
#print axioms alg_compSquare15_verified
#print axioms alg_scompSquare15_verified
#print axioms alg_comp23_verified
#print axioms alg_edgeSquare23_verified
#print axioms alg_sedgeSquare23_verified
#print axioms alg_compSquare23_verified
#print axioms alg_scompSquare23_verified
#print axioms alg_comp24_verified
#print axioms alg_edgeSquare24_verified
#print axioms alg_sedgeSquare24_verified
#print axioms alg_compSquare24_verified
#print axioms alg_scompSquare24_verified
#print axioms alg_comp25_verified
#print axioms alg_edgeSquare25_verified
#print axioms alg_sedgeSquare25_verified
#print axioms alg_compSquare25_verified
#print axioms alg_scompSquare25_verified
#print axioms alg_comp34_verified
#print axioms alg_edgeSquare34_verified
#print axioms alg_sedgeSquare34_verified
#print axioms alg_compSquare34_verified
#print axioms alg_scompSquare34_verified
#print axioms alg_comp35_verified
#print axioms alg_edgeSquare35_verified
#print axioms alg_sedgeSquare35_verified
#print axioms alg_compSquare35_verified
#print axioms alg_scompSquare35_verified
#print axioms alg_comp45_verified
#print axioms alg_edgeSquare45_verified
#print axioms alg_sedgeSquare45_verified
#print axioms alg_compSquare45_verified
#print axioms alg_scompSquare45_verified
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
end Cert_Volume
