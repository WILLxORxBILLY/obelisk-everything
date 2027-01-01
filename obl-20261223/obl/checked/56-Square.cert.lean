import ForceDictionary
set_option autoImplicit false
namespace Cert_Square
open ObeliskFundamental

def alg_ae0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae0_verified : ObeliskDictionary.SignedWord.eqWord alg_ae0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae1_verified : ObeliskDictionary.SignedWord.eqWord alg_ae1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae2_verified : ObeliskDictionary.SignedWord.eqWord alg_ae2 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae3_verified : ObeliskDictionary.SignedWord.eqWord alg_ae3 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae4_verified : ObeliskDictionary.SignedWord.eqWord alg_ae4 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae5 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae5_verified : ObeliskDictionary.SignedWord.eqWord alg_ae5 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae6 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae6_verified : ObeliskDictionary.SignedWord.eqWord alg_ae6 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ae7 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ae7_verified : ObeliskDictionary.SignedWord.eqWord alg_ae7 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apX0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apX0_verified : ObeliskDictionary.SignedWord.eqWord alg_apX0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apZ0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apZ0_verified : ObeliskDictionary.SignedWord.eqWord alg_apZ0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apX1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apX1_verified : ObeliskDictionary.SignedWord.eqWord alg_apX1 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apZ1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apZ1_verified : ObeliskDictionary.SignedWord.eqWord alg_apZ1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apX2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apX2_verified : ObeliskDictionary.SignedWord.eqWord alg_apX2 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apZ2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apZ2_verified : ObeliskDictionary.SignedWord.eqWord alg_apZ2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apX3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apX3_verified : ObeliskDictionary.SignedWord.eqWord alg_apX3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_apZ3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_apZ3_verified : ObeliskDictionary.SignedWord.eqWord alg_apZ3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ag7 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ae0 alg_ae1) alg_ae2)
theorem alg_ag7_verified : ObeliskDictionary.SignedWord.eqWord alg_ag7 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ag39 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ae0 alg_ae1) alg_ae2) alg_ae5)
theorem alg_ag39_verified : ObeliskDictionary.SignedWord.eqWord alg_ag39 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ae0 alg_ae1)
theorem alg_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_ag3 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ae0 alg_ae1) alg_ae5)
theorem alg_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_ag35 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a103 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag39 alg_ae6)
theorem alg_a103_verified : ObeliskDictionary.SignedWord.eqWord alg_a103 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a71 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a103 alg_ae5)
theorem alg_a71_verified : ObeliskDictionary.SignedWord.eqWord alg_a71 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a7b : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a71 alg_ae6)
theorem alg_a7b_verified : ObeliskDictionary.SignedWord.eqWord alg_a7b (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_aback : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a7b (ObeliskDictionary.SignedWord.inv alg_ag7))
theorem alg_aback_verified : ObeliskDictionary.SignedWord.eqWord alg_aback (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_a103 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag39 alg_a103)
theorem alg_xag39_a103_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_a103 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag39 alg_ag3)
theorem alg_xag39_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_ag3 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag39 alg_ag35)
theorem alg_xag39_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_ag35 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa103_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a103 alg_ag3)
theorem alg_xa103_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xa103_ag3 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa103_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a103 alg_ag35)
theorem alg_xa103_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa103_ag35 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag3 alg_ag35)
theorem alg_xag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xag3_ag35 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_a103_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ag39 alg_a103) alg_ag3)
theorem alg_xag39_a103_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_a103_ag3 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_a103_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ag39 alg_a103) alg_ag35)
theorem alg_xag39_a103_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_a103_ag35 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ag39 alg_ag3) alg_ag35)
theorem alg_xag39_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_ag3_ag35 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa103_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a103 alg_ag3) alg_ag35)
theorem alg_xa103_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa103_ag3_ag35 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xag39_a103_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ag39 alg_a103) alg_ag3) alg_ag35)
theorem alg_xag39_a103_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xag39_a103_ag3_ag35 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_a7b : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a71 alg_a7b)
theorem alg_xa71_a7b_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_a7b (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a71 alg_ag3)
theorem alg_xa71_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_ag3 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a71 alg_ag35)
theorem alg_xa71_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_ag35 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa7b_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a7b alg_ag3)
theorem alg_xa7b_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xa7b_ag3 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa7b_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a7b alg_ag35)
theorem alg_xa7b_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa7b_ag35 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_a7b_ag3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a71 alg_a7b) alg_ag3)
theorem alg_xa71_a7b_ag3_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_a7b_ag3 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_a7b_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a71 alg_a7b) alg_ag35)
theorem alg_xa71_a7b_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_a7b_ag35 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a71 alg_ag3) alg_ag35)
theorem alg_xa71_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_ag3_ag35 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa7b_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a7b alg_ag3) alg_ag35)
theorem alg_xa7b_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa7b_ag3_ag35 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xa71_a7b_ag3_ag35 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_a71 alg_a7b) alg_ag3) alg_ag35)
theorem alg_xa71_a7b_ag3_ag35_verified : ObeliskDictionary.SignedWord.eqWord alg_xa71_a7b_ag3_ag35 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_at32 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))) alg_ag35) alg_ag3)
theorem alg_at32_verified : ObeliskDictionary.SignedWord.eqWord alg_at32 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ad32 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_at32 (ObeliskDictionary.SignedWord.inv alg_ae5))
theorem alg_ad32_verified : ObeliskDictionary.SignedWord.eqWord alg_ad32 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_alR : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ag35 alg_at32)
theorem alg_alR_verified : ObeliskDictionary.SignedWord.eqWord alg_alR (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_alS : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_a103 alg_ag39)
theorem alg_alS_verified : ObeliskDictionary.SignedWord.eqWord alg_alS (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ag35o : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))) alg_ag35)
theorem alg_ag35o_verified : ObeliskDictionary.SignedWord.eqWord alg_ag35o (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a103o : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))) alg_a103)
theorem alg_a103o_verified : ObeliskDictionary.SignedWord.eqWord alg_a103o (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_be0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be0_verified : ObeliskDictionary.SignedWord.eqWord alg_be0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_be1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be1_verified : ObeliskDictionary.SignedWord.eqWord alg_be1 (⟨fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_be2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be2_verified : ObeliskDictionary.SignedWord.eqWord alg_be2 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_be3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be3_verified : ObeliskDictionary.SignedWord.eqWord alg_be3 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_be4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be4_verified : ObeliskDictionary.SignedWord.eqWord alg_be4 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_be5 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_be5_verified : ObeliskDictionary.SignedWord.eqWord alg_be5 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpX0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpX0_verified : ObeliskDictionary.SignedWord.eqWord alg_bpX0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpZ0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpZ0_verified : ObeliskDictionary.SignedWord.eqWord alg_bpZ0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpX1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpX1_verified : ObeliskDictionary.SignedWord.eqWord alg_bpX1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpZ1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpZ1_verified : ObeliskDictionary.SignedWord.eqWord alg_bpZ1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpX2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpX2_verified : ObeliskDictionary.SignedWord.eqWord alg_bpX2 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bpZ2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_bpZ2_verified : ObeliskDictionary.SignedWord.eqWord alg_bpZ2 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bg7 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_be0 alg_be1) alg_be2)
theorem alg_bg7_verified : ObeliskDictionary.SignedWord.eqWord alg_bg7 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bg39 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_be0 alg_be1) alg_be2) alg_be5)
theorem alg_bg39_verified : ObeliskDictionary.SignedWord.eqWord alg_bg39 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_be0 alg_be1)
theorem alg_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_bg3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_be0 alg_be1) alg_be5)
theorem alg_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b55 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_bg39 alg_be4)
theorem alg_b55_verified : ObeliskDictionary.SignedWord.eqWord alg_b55 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b23 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b55 alg_be5)
theorem alg_b23_verified : ObeliskDictionary.SignedWord.eqWord alg_b23 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_b7b : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b23 alg_be4)
theorem alg_b7b_verified : ObeliskDictionary.SignedWord.eqWord alg_b7b (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_b55 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_bg39 alg_b55)
theorem alg_xbg39_b55_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_b55 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_bg39 alg_bg3)
theorem alg_xbg39_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_bg3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_bg39 alg_bg35)
theorem alg_xbg39_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb55_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b55 alg_bg3)
theorem alg_xb55_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xb55_bg3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb55_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b55 alg_bg35)
theorem alg_xb55_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb55_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_bg3 alg_bg35)
theorem alg_xbg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg3_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_b55_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_bg39 alg_b55) alg_bg3)
theorem alg_xbg39_b55_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_b55_bg3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_b55_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_bg39 alg_b55) alg_bg35)
theorem alg_xbg39_b55_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_b55_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_bg39 alg_bg3) alg_bg35)
theorem alg_xbg39_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_bg3_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb55_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b55 alg_bg3) alg_bg35)
theorem alg_xb55_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb55_bg3_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xbg39_b55_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_bg39 alg_b55) alg_bg3) alg_bg35)
theorem alg_xbg39_b55_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xbg39_b55_bg3_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_b7b : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b23 alg_b7b)
theorem alg_xb23_b7b_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_b7b (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b23 alg_bg3)
theorem alg_xb23_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_bg3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b23 alg_bg35)
theorem alg_xb23_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb7b_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b7b alg_bg3)
theorem alg_xb7b_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xb7b_bg3 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb7b_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_b7b alg_bg35)
theorem alg_xb7b_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb7b_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_b7b_bg3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b23 alg_b7b) alg_bg3)
theorem alg_xb23_b7b_bg3_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_b7b_bg3 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_b7b_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b23 alg_b7b) alg_bg35)
theorem alg_xb23_b7b_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_b7b_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b23 alg_bg3) alg_bg35)
theorem alg_xb23_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_bg3_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb7b_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b7b alg_bg3) alg_bg35)
theorem alg_xb7b_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb7b_bg3_bg35 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_xb23_b7b_bg3_bg35 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b23 alg_b7b) alg_bg3) alg_bg35)
theorem alg_xb23_b7b_bg3_bg35_verified : ObeliskDictionary.SignedWord.eqWord alg_xb23_b7b_bg3_bg35 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bd0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_bg39 alg_b55) alg_bg3) alg_bg35)
theorem alg_bd0_verified : ObeliskDictionary.SignedWord.eqWord alg_bd0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_bd1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_b23 alg_b7b) alg_bg3) alg_bg35)
theorem alg_bd1_verified : ObeliskDictionary.SignedWord.eqWord alg_bd1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_ce0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce0_verified : ObeliskDictionary.SignedWord.eqWord alg_ce0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce1_verified : ObeliskDictionary.SignedWord.eqWord alg_ce1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce2_verified : ObeliskDictionary.SignedWord.eqWord alg_ce2 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_ce3 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce4_verified : ObeliskDictionary.SignedWord.eqWord alg_ce4 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce5 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce5_verified : ObeliskDictionary.SignedWord.eqWord alg_ce5 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce6 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce6_verified : ObeliskDictionary.SignedWord.eqWord alg_ce6 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_ce7 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_ce7_verified : ObeliskDictionary.SignedWord.eqWord alg_ce7 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpX0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpX0_verified : ObeliskDictionary.SignedWord.eqWord alg_cpX0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpZ0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpZ0_verified : ObeliskDictionary.SignedWord.eqWord alg_cpZ0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpX1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpX1_verified : ObeliskDictionary.SignedWord.eqWord alg_cpX1 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpZ1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpZ1_verified : ObeliskDictionary.SignedWord.eqWord alg_cpZ1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpX2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpX2_verified : ObeliskDictionary.SignedWord.eqWord alg_cpX2 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpZ2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpZ2_verified : ObeliskDictionary.SignedWord.eqWord alg_cpZ2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpX3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpX3_verified : ObeliskDictionary.SignedWord.eqWord alg_cpX3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cpZ3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_cpZ3_verified : ObeliskDictionary.SignedWord.eqWord alg_cpZ3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce1)
theorem alg_xce0_ce1_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce1 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce2)
theorem alg_xce0_ce2_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce2 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce3)
theorem alg_xce0_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce3 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce1_ce2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce1 alg_ce2)
theorem alg_xce1_ce2_verified : ObeliskDictionary.SignedWord.eqWord alg_xce1_ce2 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce1_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce1 alg_ce3)
theorem alg_xce1_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce1_ce3 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce2_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_ce2 alg_ce3)
theorem alg_xce2_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce2_ce3 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce1_ce2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce1) alg_ce2)
theorem alg_xce0_ce1_ce2_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce1_ce2 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce1_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce1) alg_ce3)
theorem alg_xce0_ce1_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce1_ce3 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce2_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce2) alg_ce3)
theorem alg_xce0_ce2_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce2_ce3 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce1_ce2_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce1 alg_ce2) alg_ce3)
theorem alg_xce1_ce2_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce1_ce2_ce3 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xce0_ce1_ce2_ce3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce1) alg_ce2) alg_ce3)
theorem alg_xce0_ce1_ce2_ce3_verified : ObeliskDictionary.SignedWord.eqWord alg_xce0_ce1_ce2_ce3 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_cd : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_ce0 alg_ce1) alg_ce2) alg_ce3)
theorem alg_cd_verified : ObeliskDictionary.SignedWord.eqWord alg_cd (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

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
def fq_3_list : List Bool := [true]
def fq_3 (i : Fin 1) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_9_list : List Bool := [false]
def fq_9 (i : Fin 1) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [true]
def fq_13 (i : Fin 1) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false]
def fq_14 (i : Fin 1) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0]
def fw_15 (i : Fin 1) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false]
def fq_15 (i : Fin 1) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0]
def fw_16 (i : Fin 1) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true]
def fq_16 (i : Fin 1) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_32_list : List Bool := [false]
def fq_32 (i : Fin 1) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [0]
def fw_33 (i : Fin 1) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false]
def fq_33 (i : Fin 1) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0]
def fw_34 (i : Fin 1) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false]
def fq_34 (i : Fin 1) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [0]
def fw_35 (i : Fin 1) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false]
def fq_35 (i : Fin 1) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_40_list : List Bool := [true]
def fq_40 (i : Fin 1) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_41_list : List Nat := [0]
def fw_41 (i : Fin 1) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [true]
def fq_41 (i : Fin 1) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 0 fq_41 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_42_list : List Nat := [0]
def fw_42 (i : Fin 1) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [true]
def fq_42 (i : Fin 1) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_43_list : List Nat := [0]
def fw_43 (i : Fin 1) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [true]
def fq_43 (i : Fin 1) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_44_list : List Nat := [0]
def fw_44 (i : Fin 1) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [true]
def fq_44 (i : Fin 1) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_45_list : List Nat := [0]
def fw_45 (i : Fin 1) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [true]
def fq_45 (i : Fin 1) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_52_list : List Bool := [true]
def fq_52 (i : Fin 1) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 0 fq_52 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_53_list : List Nat := [0]
def fw_53 (i : Fin 1) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [true]
def fq_53 (i : Fin 1) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 0 fq_53 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_54_list : List Nat := [0]
def fw_54 (i : Fin 1) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [true]
def fq_54 (i : Fin 1) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_55_list : List Nat := [0]
def fw_55 (i : Fin 1) : Nat := fw_55_list.getD i.1 0
def fq_55_list : List Bool := [true]
def fq_55 (i : Fin 1) : Bool := fq_55_list.getD i.1 false
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_56_list : List Nat := [0]
def fw_56 (i : Fin 1) : Nat := fw_56_list.getD i.1 0
def fq_56_list : List Bool := [true]
def fq_56 (i : Fin 1) : Bool := fq_56_list.getD i.1 false
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 0 fq_56 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_57_list : List Nat := [0]
def fw_57 (i : Fin 1) : Nat := fw_57_list.getD i.1 0
def fq_57_list : List Bool := [true]
def fq_57 (i : Fin 1) : Bool := fq_57_list.getD i.1 false
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 0 fq_57 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_58_list : List Nat := [0]
def fw_58 (i : Fin 1) : Nat := fw_58_list.getD i.1 0
def fq_58_list : List Bool := [true]
def fq_58 (i : Fin 1) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_64_list : List Bool := [true]
def fq_64 (i : Fin 1) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 0 fq_64 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_65_list : List Nat := [0]
def fw_65 (i : Fin 1) : Nat := fw_65_list.getD i.1 0
def fq_65_list : List Bool := [true]
def fq_65 (i : Fin 1) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 0 fq_65 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_66_list : List Nat := [0]
def fw_66 (i : Fin 1) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [true]
def fq_66 (i : Fin 1) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 0 fq_66 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_73_list : List Bool := [false]
def fq_73 (i : Fin 1) : Bool := fq_73_list.getD i.1 false
theorem j_73_force_checked : ObeliskDictionary.evalForce fw_73 0 fq_73 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_74_list : List Nat := [0]
def fw_74 (i : Fin 1) : Nat := fw_74_list.getD i.1 0
def fq_74_list : List Bool := [true]
def fq_74 (i : Fin 1) : Bool := fq_74_list.getD i.1 false
theorem j_74_force_checked : ObeliskDictionary.evalForce fw_74 0 fq_74 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_75_list : List Nat := [0]
def fw_75 (i : Fin 1) : Nat := fw_75_list.getD i.1 0
def fq_75_list : List Bool := [false]
def fq_75 (i : Fin 1) : Bool := fq_75_list.getD i.1 false
theorem j_75_force_checked : ObeliskDictionary.evalForce fw_75 0 fq_75 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_76_list : List Nat := [0]
def fw_76 (i : Fin 1) : Nat := fw_76_list.getD i.1 0
def fq_76_list : List Bool := [false]
def fq_76 (i : Fin 1) : Bool := fq_76_list.getD i.1 false
theorem j_76_force_checked : ObeliskDictionary.evalForce fw_76 0 fq_76 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_77_list : List Nat := [0]
def fw_77 (i : Fin 1) : Nat := fw_77_list.getD i.1 0
def fq_77_list : List Bool := [false]
def fq_77 (i : Fin 1) : Bool := fq_77_list.getD i.1 false
theorem j_77_force_checked : ObeliskDictionary.evalForce fw_77 0 fq_77 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_78_list : List Nat := [0]
def fw_78 (i : Fin 1) : Nat := fw_78_list.getD i.1 0
def fq_78_list : List Bool := [false]
def fq_78 (i : Fin 1) : Bool := fq_78_list.getD i.1 false
theorem j_78_force_checked : ObeliskDictionary.evalForce fw_78 0 fq_78 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_79_list : List Nat := [0]
def fw_79 (i : Fin 1) : Nat := fw_79_list.getD i.1 0
def fq_79_list : List Bool := [false]
def fq_79 (i : Fin 1) : Bool := fq_79_list.getD i.1 false
theorem j_79_force_checked : ObeliskDictionary.evalForce fw_79 0 fq_79 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_80_list : List Nat := [0]
def fw_80 (i : Fin 1) : Nat := fw_80_list.getD i.1 0
def fq_80_list : List Bool := [false]
def fq_80 (i : Fin 1) : Bool := fq_80_list.getD i.1 false
theorem j_80_force_checked : ObeliskDictionary.evalForce fw_80 0 fq_80 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_81_list : List Nat := [0]
def fw_81 (i : Fin 1) : Nat := fw_81_list.getD i.1 0
def fq_81_list : List Bool := [false]
def fq_81 (i : Fin 1) : Bool := fq_81_list.getD i.1 false
theorem j_81_force_checked : ObeliskDictionary.evalForce fw_81 0 fq_81 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_82_list : List Nat := [0]
def fw_82 (i : Fin 1) : Nat := fw_82_list.getD i.1 0
def fq_82_list : List Bool := [false]
def fq_82 (i : Fin 1) : Bool := fq_82_list.getD i.1 false
theorem j_82_force_checked : ObeliskDictionary.evalForce fw_82 0 fq_82 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_83_list : List Nat := [0]
def fw_83 (i : Fin 1) : Nat := fw_83_list.getD i.1 0
def fq_83_list : List Bool := [false]
def fq_83 (i : Fin 1) : Bool := fq_83_list.getD i.1 false
theorem j_83_force_checked : ObeliskDictionary.evalForce fw_83 0 fq_83 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_84_list : List Nat := [0]
def fw_84 (i : Fin 1) : Nat := fw_84_list.getD i.1 0
def fq_84_list : List Bool := [true]
def fq_84 (i : Fin 1) : Bool := fq_84_list.getD i.1 false
theorem j_84_force_checked : ObeliskDictionary.evalForce fw_84 0 fq_84 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_85_list : List Nat := [0]
def fw_85 (i : Fin 1) : Nat := fw_85_list.getD i.1 0
def fq_85_list : List Bool := [true]
def fq_85 (i : Fin 1) : Bool := fq_85_list.getD i.1 false
theorem j_85_force_checked : ObeliskDictionary.evalForce fw_85 0 fq_85 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_86_list : List Nat := [0]
def fw_86 (i : Fin 1) : Nat := fw_86_list.getD i.1 0
def fq_86_list : List Bool := [true]
def fq_86 (i : Fin 1) : Bool := fq_86_list.getD i.1 false
theorem j_86_force_checked : ObeliskDictionary.evalForce fw_86 0 fq_86 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_93_list : List Bool := [false]
def fq_93 (i : Fin 1) : Bool := fq_93_list.getD i.1 false
theorem j_93_force_checked : ObeliskDictionary.evalForce fw_93 0 fq_93 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_94_list : List Nat := [0]
def fw_94 (i : Fin 1) : Nat := fw_94_list.getD i.1 0
def fq_94_list : List Bool := [true]
def fq_94 (i : Fin 1) : Bool := fq_94_list.getD i.1 false
theorem j_94_force_checked : ObeliskDictionary.evalForce fw_94 0 fq_94 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_95_list : List Nat := [0]
def fw_95 (i : Fin 1) : Nat := fw_95_list.getD i.1 0
def fq_95_list : List Bool := [false]
def fq_95 (i : Fin 1) : Bool := fq_95_list.getD i.1 false
theorem j_95_force_checked : ObeliskDictionary.evalForce fw_95 0 fq_95 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_96_list : List Nat := [0]
def fw_96 (i : Fin 1) : Nat := fw_96_list.getD i.1 0
def fq_96_list : List Bool := [false]
def fq_96 (i : Fin 1) : Bool := fq_96_list.getD i.1 false
theorem j_96_force_checked : ObeliskDictionary.evalForce fw_96 0 fq_96 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_99_list : List Bool := [false]
def fq_99 (i : Fin 1) : Bool := fq_99_list.getD i.1 false
theorem j_99_force_checked : ObeliskDictionary.evalForce fw_99 0 fq_99 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_100_list : List Nat := [0]
def fw_100 (i : Fin 1) : Nat := fw_100_list.getD i.1 0
def fq_100_list : List Bool := [true]
def fq_100 (i : Fin 1) : Bool := fq_100_list.getD i.1 false
theorem j_100_force_checked : ObeliskDictionary.evalForce fw_100 0 fq_100 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_101_list : List Nat := [0]
def fw_101 (i : Fin 1) : Nat := fw_101_list.getD i.1 0
def fq_101_list : List Bool := [false]
def fq_101 (i : Fin 1) : Bool := fq_101_list.getD i.1 false
theorem j_101_force_checked : ObeliskDictionary.evalForce fw_101 0 fq_101 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_102_list : List Nat := [0]
def fw_102 (i : Fin 1) : Nat := fw_102_list.getD i.1 0
def fq_102_list : List Bool := [true]
def fq_102 (i : Fin 1) : Bool := fq_102_list.getD i.1 false
theorem j_102_force_checked : ObeliskDictionary.evalForce fw_102 0 fq_102 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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

def fw_112_list : List Nat := [0]
def fw_112 (i : Fin 1) : Nat := fw_112_list.getD i.1 0
def fq_112_list : List Bool := [true]
def fq_112 (i : Fin 1) : Bool := fq_112_list.getD i.1 false
theorem j_112_force_checked : ObeliskDictionary.evalForce fw_112 0 fq_112 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_113_list : List Nat := [0]
def fw_113 (i : Fin 1) : Nat := fw_113_list.getD i.1 0
def fq_113_list : List Bool := [true]
def fq_113 (i : Fin 1) : Bool := fq_113_list.getD i.1 false
theorem j_113_force_checked : ObeliskDictionary.evalForce fw_113 0 fq_113 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_114_list : List Nat := [0]
def fw_114 (i : Fin 1) : Nat := fw_114_list.getD i.1 0
def fq_114_list : List Bool := [true]
def fq_114 (i : Fin 1) : Bool := fq_114_list.getD i.1 false
theorem j_114_force_checked : ObeliskDictionary.evalForce fw_114 0 fq_114 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_115_list : List Nat := [0]
def fw_115 (i : Fin 1) : Nat := fw_115_list.getD i.1 0
def fq_115_list : List Bool := [true]
def fq_115 (i : Fin 1) : Bool := fq_115_list.getD i.1 false
theorem j_115_force_checked : ObeliskDictionary.evalForce fw_115 0 fq_115 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_116_list : List Nat := [0]
def fw_116 (i : Fin 1) : Nat := fw_116_list.getD i.1 0
def fq_116_list : List Bool := [true]
def fq_116 (i : Fin 1) : Bool := fq_116_list.getD i.1 false
theorem j_116_force_checked : ObeliskDictionary.evalForce fw_116 0 fq_116 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_117_list : List Nat := [0]
def fw_117 (i : Fin 1) : Nat := fw_117_list.getD i.1 0
def fq_117_list : List Bool := [true]
def fq_117 (i : Fin 1) : Bool := fq_117_list.getD i.1 false
theorem j_117_force_checked : ObeliskDictionary.evalForce fw_117 0 fq_117 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_118_list : List Nat := [0]
def fw_118 (i : Fin 1) : Nat := fw_118_list.getD i.1 0
def fq_118_list : List Bool := [true]
def fq_118 (i : Fin 1) : Bool := fq_118_list.getD i.1 false
theorem j_118_force_checked : ObeliskDictionary.evalForce fw_118 0 fq_118 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_119_list : List Nat := [0]
def fw_119 (i : Fin 1) : Nat := fw_119_list.getD i.1 0
def fq_119_list : List Bool := [true]
def fq_119 (i : Fin 1) : Bool := fq_119_list.getD i.1 false
theorem j_119_force_checked : ObeliskDictionary.evalForce fw_119 0 fq_119 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_120_list : List Nat := [0]
def fw_120 (i : Fin 1) : Nat := fw_120_list.getD i.1 0
def fq_120_list : List Bool := [true]
def fq_120 (i : Fin 1) : Bool := fq_120_list.getD i.1 false
theorem j_120_force_checked : ObeliskDictionary.evalForce fw_120 0 fq_120 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_121_list : List Nat := [0]
def fw_121 (i : Fin 1) : Nat := fw_121_list.getD i.1 0
def fq_121_list : List Bool := [true]
def fq_121 (i : Fin 1) : Bool := fq_121_list.getD i.1 false
theorem j_121_force_checked : ObeliskDictionary.evalForce fw_121 0 fq_121 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_122_list : List Nat := [0]
def fw_122 (i : Fin 1) : Nat := fw_122_list.getD i.1 0
def fq_122_list : List Bool := [true]
def fq_122 (i : Fin 1) : Bool := fq_122_list.getD i.1 false
theorem j_122_force_checked : ObeliskDictionary.evalForce fw_122 0 fq_122 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_123_list : List Nat := [0]
def fw_123 (i : Fin 1) : Nat := fw_123_list.getD i.1 0
def fq_123_list : List Bool := [true]
def fq_123 (i : Fin 1) : Bool := fq_123_list.getD i.1 false
theorem j_123_force_checked : ObeliskDictionary.evalForce fw_123 0 fq_123 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_124_list : List Nat := [0]
def fw_124 (i : Fin 1) : Nat := fw_124_list.getD i.1 0
def fq_124_list : List Bool := [true]
def fq_124 (i : Fin 1) : Bool := fq_124_list.getD i.1 false
theorem j_124_force_checked : ObeliskDictionary.evalForce fw_124 0 fq_124 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_125_list : List Nat := [0]
def fw_125 (i : Fin 1) : Nat := fw_125_list.getD i.1 0
def fq_125_list : List Bool := [true]
def fq_125 (i : Fin 1) : Bool := fq_125_list.getD i.1 false
theorem j_125_force_checked : ObeliskDictionary.evalForce fw_125 0 fq_125 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_126_list : List Nat := [0]
def fw_126 (i : Fin 1) : Nat := fw_126_list.getD i.1 0
def fq_126_list : List Bool := [true]
def fq_126 (i : Fin 1) : Bool := fq_126_list.getD i.1 false
theorem j_126_force_checked : ObeliskDictionary.evalForce fw_126 0 fq_126 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_127_list : List Nat := [0]
def fw_127 (i : Fin 1) : Nat := fw_127_list.getD i.1 0
def fq_127_list : List Bool := [true]
def fq_127 (i : Fin 1) : Bool := fq_127_list.getD i.1 false
theorem j_127_force_checked : ObeliskDictionary.evalForce fw_127 0 fq_127 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_128_list : List Nat := [0]
def fw_128 (i : Fin 1) : Nat := fw_128_list.getD i.1 0
def fq_128_list : List Bool := [true]
def fq_128 (i : Fin 1) : Bool := fq_128_list.getD i.1 false
theorem j_128_force_checked : ObeliskDictionary.evalForce fw_128 0 fq_128 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_129_list : List Nat := [0]
def fw_129 (i : Fin 1) : Nat := fw_129_list.getD i.1 0
def fq_129_list : List Bool := [true]
def fq_129 (i : Fin 1) : Bool := fq_129_list.getD i.1 false
theorem j_129_force_checked : ObeliskDictionary.evalForce fw_129 0 fq_129 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_130_list : List Nat := [0]
def fw_130 (i : Fin 1) : Nat := fw_130_list.getD i.1 0
def fq_130_list : List Bool := [true]
def fq_130 (i : Fin 1) : Bool := fq_130_list.getD i.1 false
theorem j_130_force_checked : ObeliskDictionary.evalForce fw_130 0 fq_130 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_131_list : List Nat := [0]
def fw_131 (i : Fin 1) : Nat := fw_131_list.getD i.1 0
def fq_131_list : List Bool := [true]
def fq_131 (i : Fin 1) : Bool := fq_131_list.getD i.1 false
theorem j_131_force_checked : ObeliskDictionary.evalForce fw_131 0 fq_131 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_132_list : List Nat := [0]
def fw_132 (i : Fin 1) : Nat := fw_132_list.getD i.1 0
def fq_132_list : List Bool := [true]
def fq_132 (i : Fin 1) : Bool := fq_132_list.getD i.1 false
theorem j_132_force_checked : ObeliskDictionary.evalForce fw_132 0 fq_132 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_133_list : List Nat := [0]
def fw_133 (i : Fin 1) : Nat := fw_133_list.getD i.1 0
def fq_133_list : List Bool := [true]
def fq_133 (i : Fin 1) : Bool := fq_133_list.getD i.1 false
theorem j_133_force_checked : ObeliskDictionary.evalForce fw_133 0 fq_133 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_134_list : List Nat := [0]
def fw_134 (i : Fin 1) : Nat := fw_134_list.getD i.1 0
def fq_134_list : List Bool := [true]
def fq_134 (i : Fin 1) : Bool := fq_134_list.getD i.1 false
theorem j_134_force_checked : ObeliskDictionary.evalForce fw_134 0 fq_134 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_135_list : List Nat := [0]
def fw_135 (i : Fin 1) : Nat := fw_135_list.getD i.1 0
def fq_135_list : List Bool := [true]
def fq_135 (i : Fin 1) : Bool := fq_135_list.getD i.1 false
theorem j_135_force_checked : ObeliskDictionary.evalForce fw_135 0 fq_135 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_136_list : List Nat := [0]
def fw_136 (i : Fin 1) : Nat := fw_136_list.getD i.1 0
def fq_136_list : List Bool := [true]
def fq_136 (i : Fin 1) : Bool := fq_136_list.getD i.1 false
theorem j_136_force_checked : ObeliskDictionary.evalForce fw_136 0 fq_136 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_137_list : List Nat := [0]
def fw_137 (i : Fin 1) : Nat := fw_137_list.getD i.1 0
def fq_137_list : List Bool := [true]
def fq_137 (i : Fin 1) : Bool := fq_137_list.getD i.1 false
theorem j_137_force_checked : ObeliskDictionary.evalForce fw_137 0 fq_137 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_138_list : List Nat := [0]
def fw_138 (i : Fin 1) : Nat := fw_138_list.getD i.1 0
def fq_138_list : List Bool := [true]
def fq_138 (i : Fin 1) : Bool := fq_138_list.getD i.1 false
theorem j_138_force_checked : ObeliskDictionary.evalForce fw_138 0 fq_138 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_139_list : List Nat := [0]
def fw_139 (i : Fin 1) : Nat := fw_139_list.getD i.1 0
def fq_139_list : List Bool := [true]
def fq_139 (i : Fin 1) : Bool := fq_139_list.getD i.1 false
theorem j_139_force_checked : ObeliskDictionary.evalForce fw_139 0 fq_139 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_140_list : List Nat := [0]
def fw_140 (i : Fin 1) : Nat := fw_140_list.getD i.1 0
def fq_140_list : List Bool := [true]
def fq_140 (i : Fin 1) : Bool := fq_140_list.getD i.1 false
theorem j_140_force_checked : ObeliskDictionary.evalForce fw_140 0 fq_140 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_141_list : List Nat := [0]
def fw_141 (i : Fin 1) : Nat := fw_141_list.getD i.1 0
def fq_141_list : List Bool := [false]
def fq_141 (i : Fin 1) : Bool := fq_141_list.getD i.1 false
theorem j_141_force_checked : ObeliskDictionary.evalForce fw_141 0 fq_141 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_142_list : List Nat := [0]
def fw_142 (i : Fin 1) : Nat := fw_142_list.getD i.1 0
def fq_142_list : List Bool := [false]
def fq_142 (i : Fin 1) : Bool := fq_142_list.getD i.1 false
theorem j_142_force_checked : ObeliskDictionary.evalForce fw_142 0 fq_142 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_143_list : List Nat := [0]
def fw_143 (i : Fin 1) : Nat := fw_143_list.getD i.1 0
def fq_143_list : List Bool := [true]
def fq_143 (i : Fin 1) : Bool := fq_143_list.getD i.1 false
theorem j_143_force_checked : ObeliskDictionary.evalForce fw_143 0 fq_143 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_144_list : List Nat := [0]
def fw_144 (i : Fin 1) : Nat := fw_144_list.getD i.1 0
def fq_144_list : List Bool := [true]
def fq_144 (i : Fin 1) : Bool := fq_144_list.getD i.1 false
theorem j_144_force_checked : ObeliskDictionary.evalForce fw_144 0 fq_144 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_145_list : List Nat := [0]
def fw_145 (i : Fin 1) : Nat := fw_145_list.getD i.1 0
def fq_145_list : List Bool := [false]
def fq_145 (i : Fin 1) : Bool := fq_145_list.getD i.1 false
theorem j_145_force_checked : ObeliskDictionary.evalForce fw_145 0 fq_145 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_146_list : List Nat := [0]
def fw_146 (i : Fin 1) : Nat := fw_146_list.getD i.1 0
def fq_146_list : List Bool := [false]
def fq_146 (i : Fin 1) : Bool := fq_146_list.getD i.1 false
theorem j_146_force_checked : ObeliskDictionary.evalForce fw_146 0 fq_146 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_147_list : List Nat := [0]
def fw_147 (i : Fin 1) : Nat := fw_147_list.getD i.1 0
def fq_147_list : List Bool := [true]
def fq_147 (i : Fin 1) : Bool := fq_147_list.getD i.1 false
theorem j_147_force_checked : ObeliskDictionary.evalForce fw_147 0 fq_147 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_148_list : List Nat := [0]
def fw_148 (i : Fin 1) : Nat := fw_148_list.getD i.1 0
def fq_148_list : List Bool := [false]
def fq_148 (i : Fin 1) : Bool := fq_148_list.getD i.1 false
theorem j_148_force_checked : ObeliskDictionary.evalForce fw_148 0 fq_148 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_149_list : List Nat := [0]
def fw_149 (i : Fin 1) : Nat := fw_149_list.getD i.1 0
def fq_149_list : List Bool := [false]
def fq_149 (i : Fin 1) : Bool := fq_149_list.getD i.1 false
theorem j_149_force_checked : ObeliskDictionary.evalForce fw_149 0 fq_149 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_150_list : List Nat := [0]
def fw_150 (i : Fin 1) : Nat := fw_150_list.getD i.1 0
def fq_150_list : List Bool := [false]
def fq_150 (i : Fin 1) : Bool := fq_150_list.getD i.1 false
theorem j_150_force_checked : ObeliskDictionary.evalForce fw_150 0 fq_150 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_151_list : List Nat := [0]
def fw_151 (i : Fin 1) : Nat := fw_151_list.getD i.1 0
def fq_151_list : List Bool := [false]
def fq_151 (i : Fin 1) : Bool := fq_151_list.getD i.1 false
theorem j_151_force_checked : ObeliskDictionary.evalForce fw_151 0 fq_151 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_152_list : List Nat := [0]
def fw_152 (i : Fin 1) : Nat := fw_152_list.getD i.1 0
def fq_152_list : List Bool := [true]
def fq_152 (i : Fin 1) : Bool := fq_152_list.getD i.1 false
theorem j_152_force_checked : ObeliskDictionary.evalForce fw_152 0 fq_152 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_153_list : List Nat := [0]
def fw_153 (i : Fin 1) : Nat := fw_153_list.getD i.1 0
def fq_153_list : List Bool := [false]
def fq_153 (i : Fin 1) : Bool := fq_153_list.getD i.1 false
theorem j_153_force_checked : ObeliskDictionary.evalForce fw_153 0 fq_153 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_154_list : List Nat := [0]
def fw_154 (i : Fin 1) : Nat := fw_154_list.getD i.1 0
def fq_154_list : List Bool := [false]
def fq_154 (i : Fin 1) : Bool := fq_154_list.getD i.1 false
theorem j_154_force_checked : ObeliskDictionary.evalForce fw_154 0 fq_154 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_155_list : List Nat := [0]
def fw_155 (i : Fin 1) : Nat := fw_155_list.getD i.1 0
def fq_155_list : List Bool := [false]
def fq_155 (i : Fin 1) : Bool := fq_155_list.getD i.1 false
theorem j_155_force_checked : ObeliskDictionary.evalForce fw_155 0 fq_155 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_156_list : List Nat := [0]
def fw_156 (i : Fin 1) : Nat := fw_156_list.getD i.1 0
def fq_156_list : List Bool := [false]
def fq_156 (i : Fin 1) : Bool := fq_156_list.getD i.1 false
theorem j_156_force_checked : ObeliskDictionary.evalForce fw_156 0 fq_156 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_157_list : List Nat := [0]
def fw_157 (i : Fin 1) : Nat := fw_157_list.getD i.1 0
def fq_157_list : List Bool := [true]
def fq_157 (i : Fin 1) : Bool := fq_157_list.getD i.1 false
theorem j_157_force_checked : ObeliskDictionary.evalForce fw_157 0 fq_157 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_158_list : List Nat := [0]
def fw_158 (i : Fin 1) : Nat := fw_158_list.getD i.1 0
def fq_158_list : List Bool := [true]
def fq_158 (i : Fin 1) : Bool := fq_158_list.getD i.1 false
theorem j_158_force_checked : ObeliskDictionary.evalForce fw_158 0 fq_158 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_159_list : List Nat := [0]
def fw_159 (i : Fin 1) : Nat := fw_159_list.getD i.1 0
def fq_159_list : List Bool := [true]
def fq_159 (i : Fin 1) : Bool := fq_159_list.getD i.1 false
theorem j_159_force_checked : ObeliskDictionary.evalForce fw_159 0 fq_159 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_160_list : List Nat := [0]
def fw_160 (i : Fin 1) : Nat := fw_160_list.getD i.1 0
def fq_160_list : List Bool := [false]
def fq_160 (i : Fin 1) : Bool := fq_160_list.getD i.1 false
theorem j_160_force_checked : ObeliskDictionary.evalForce fw_160 0 fq_160 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_161_list : List Nat := [0]
def fw_161 (i : Fin 1) : Nat := fw_161_list.getD i.1 0
def fq_161_list : List Bool := [true]
def fq_161 (i : Fin 1) : Bool := fq_161_list.getD i.1 false
theorem j_161_force_checked : ObeliskDictionary.evalForce fw_161 0 fq_161 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_162_list : List Nat := [0]
def fw_162 (i : Fin 1) : Nat := fw_162_list.getD i.1 0
def fq_162_list : List Bool := [false]
def fq_162 (i : Fin 1) : Bool := fq_162_list.getD i.1 false
theorem j_162_force_checked : ObeliskDictionary.evalForce fw_162 0 fq_162 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_163_list : List Nat := [0]
def fw_163 (i : Fin 1) : Nat := fw_163_list.getD i.1 0
def fq_163_list : List Bool := [false]
def fq_163 (i : Fin 1) : Bool := fq_163_list.getD i.1 false
theorem j_163_force_checked : ObeliskDictionary.evalForce fw_163 0 fq_163 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_164_list : List Nat := [0]
def fw_164 (i : Fin 1) : Nat := fw_164_list.getD i.1 0
def fq_164_list : List Bool := [false]
def fq_164 (i : Fin 1) : Bool := fq_164_list.getD i.1 false
theorem j_164_force_checked : ObeliskDictionary.evalForce fw_164 0 fq_164 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_165_list : List Nat := [0]
def fw_165 (i : Fin 1) : Nat := fw_165_list.getD i.1 0
def fq_165_list : List Bool := [false]
def fq_165 (i : Fin 1) : Bool := fq_165_list.getD i.1 false
theorem j_165_force_checked : ObeliskDictionary.evalForce fw_165 0 fq_165 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_166_list : List Nat := [0]
def fw_166 (i : Fin 1) : Nat := fw_166_list.getD i.1 0
def fq_166_list : List Bool := [true]
def fq_166 (i : Fin 1) : Bool := fq_166_list.getD i.1 false
theorem j_166_force_checked : ObeliskDictionary.evalForce fw_166 0 fq_166 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_167_list : List Nat := [0]
def fw_167 (i : Fin 1) : Nat := fw_167_list.getD i.1 0
def fq_167_list : List Bool := [false]
def fq_167 (i : Fin 1) : Bool := fq_167_list.getD i.1 false
theorem j_167_force_checked : ObeliskDictionary.evalForce fw_167 0 fq_167 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_168_list : List Nat := [0]
def fw_168 (i : Fin 1) : Nat := fw_168_list.getD i.1 0
def fq_168_list : List Bool := [true]
def fq_168 (i : Fin 1) : Bool := fq_168_list.getD i.1 false
theorem j_168_force_checked : ObeliskDictionary.evalForce fw_168 0 fq_168 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_169_list : List Nat := [0]
def fw_169 (i : Fin 1) : Nat := fw_169_list.getD i.1 0
def fq_169_list : List Bool := [false]
def fq_169 (i : Fin 1) : Bool := fq_169_list.getD i.1 false
theorem j_169_force_checked : ObeliskDictionary.evalForce fw_169 0 fq_169 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_170_list : List Nat := [0]
def fw_170 (i : Fin 1) : Nat := fw_170_list.getD i.1 0
def fq_170_list : List Bool := [false]
def fq_170 (i : Fin 1) : Bool := fq_170_list.getD i.1 false
theorem j_170_force_checked : ObeliskDictionary.evalForce fw_170 0 fq_170 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_171_list : List Nat := [0]
def fw_171 (i : Fin 1) : Nat := fw_171_list.getD i.1 0
def fq_171_list : List Bool := [true]
def fq_171 (i : Fin 1) : Bool := fq_171_list.getD i.1 false
theorem j_171_force_checked : ObeliskDictionary.evalForce fw_171 0 fq_171 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_172_list : List Nat := [0]
def fw_172 (i : Fin 1) : Nat := fw_172_list.getD i.1 0
def fq_172_list : List Bool := [false]
def fq_172 (i : Fin 1) : Bool := fq_172_list.getD i.1 false
theorem j_172_force_checked : ObeliskDictionary.evalForce fw_172 0 fq_172 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_173_list : List Nat := [0]
def fw_173 (i : Fin 1) : Nat := fw_173_list.getD i.1 0
def fq_173_list : List Bool := [false]
def fq_173 (i : Fin 1) : Bool := fq_173_list.getD i.1 false
theorem j_173_force_checked : ObeliskDictionary.evalForce fw_173 0 fq_173 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_174_list : List Nat := [0]
def fw_174 (i : Fin 1) : Nat := fw_174_list.getD i.1 0
def fq_174_list : List Bool := [true]
def fq_174 (i : Fin 1) : Bool := fq_174_list.getD i.1 false
theorem j_174_force_checked : ObeliskDictionary.evalForce fw_174 0 fq_174 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_175_list : List Nat := [0]
def fw_175 (i : Fin 1) : Nat := fw_175_list.getD i.1 0
def fq_175_list : List Bool := [false]
def fq_175 (i : Fin 1) : Bool := fq_175_list.getD i.1 false
theorem j_175_force_checked : ObeliskDictionary.evalForce fw_175 0 fq_175 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_176_list : List Nat := [0]
def fw_176 (i : Fin 1) : Nat := fw_176_list.getD i.1 0
def fq_176_list : List Bool := [false]
def fq_176 (i : Fin 1) : Bool := fq_176_list.getD i.1 false
theorem j_176_force_checked : ObeliskDictionary.evalForce fw_176 0 fq_176 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_177_list : List Nat := [0]
def fw_177 (i : Fin 1) : Nat := fw_177_list.getD i.1 0
def fq_177_list : List Bool := [false]
def fq_177 (i : Fin 1) : Bool := fq_177_list.getD i.1 false
theorem j_177_force_checked : ObeliskDictionary.evalForce fw_177 0 fq_177 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_178_list : List Nat := [0]
def fw_178 (i : Fin 1) : Nat := fw_178_list.getD i.1 0
def fq_178_list : List Bool := [false]
def fq_178 (i : Fin 1) : Bool := fq_178_list.getD i.1 false
theorem j_178_force_checked : ObeliskDictionary.evalForce fw_178 0 fq_178 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_179_list : List Nat := [0]
def fw_179 (i : Fin 1) : Nat := fw_179_list.getD i.1 0
def fq_179_list : List Bool := [true]
def fq_179 (i : Fin 1) : Bool := fq_179_list.getD i.1 false
theorem j_179_force_checked : ObeliskDictionary.evalForce fw_179 0 fq_179 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_180_list : List Nat := [0]
def fw_180 (i : Fin 1) : Nat := fw_180_list.getD i.1 0
def fq_180_list : List Bool := [true]
def fq_180 (i : Fin 1) : Bool := fq_180_list.getD i.1 false
theorem j_180_force_checked : ObeliskDictionary.evalForce fw_180 0 fq_180 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_181_list : List Nat := [0]
def fw_181 (i : Fin 1) : Nat := fw_181_list.getD i.1 0
def fq_181_list : List Bool := [true]
def fq_181 (i : Fin 1) : Bool := fq_181_list.getD i.1 false
theorem j_181_force_checked : ObeliskDictionary.evalForce fw_181 0 fq_181 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_182_list : List Nat := [0]
def fw_182 (i : Fin 1) : Nat := fw_182_list.getD i.1 0
def fq_182_list : List Bool := [false]
def fq_182 (i : Fin 1) : Bool := fq_182_list.getD i.1 false
theorem j_182_force_checked : ObeliskDictionary.evalForce fw_182 0 fq_182 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_183_list : List Nat := [0]
def fw_183 (i : Fin 1) : Nat := fw_183_list.getD i.1 0
def fq_183_list : List Bool := [false]
def fq_183 (i : Fin 1) : Bool := fq_183_list.getD i.1 false
theorem j_183_force_checked : ObeliskDictionary.evalForce fw_183 0 fq_183 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_184_list : List Nat := [0]
def fw_184 (i : Fin 1) : Nat := fw_184_list.getD i.1 0
def fq_184_list : List Bool := [true]
def fq_184 (i : Fin 1) : Bool := fq_184_list.getD i.1 false
theorem j_184_force_checked : ObeliskDictionary.evalForce fw_184 0 fq_184 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_185_list : List Nat := [0]
def fw_185 (i : Fin 1) : Nat := fw_185_list.getD i.1 0
def fq_185_list : List Bool := [true]
def fq_185 (i : Fin 1) : Bool := fq_185_list.getD i.1 false
theorem j_185_force_checked : ObeliskDictionary.evalForce fw_185 0 fq_185 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_186_list : List Nat := [0]
def fw_186 (i : Fin 1) : Nat := fw_186_list.getD i.1 0
def fq_186_list : List Bool := [true]
def fq_186 (i : Fin 1) : Bool := fq_186_list.getD i.1 false
theorem j_186_force_checked : ObeliskDictionary.evalForce fw_186 0 fq_186 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_187_list : List Nat := [0]
def fw_187 (i : Fin 1) : Nat := fw_187_list.getD i.1 0
def fq_187_list : List Bool := [true]
def fq_187 (i : Fin 1) : Bool := fq_187_list.getD i.1 false
theorem j_187_force_checked : ObeliskDictionary.evalForce fw_187 0 fq_187 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_188_list : List Nat := [0]
def fw_188 (i : Fin 1) : Nat := fw_188_list.getD i.1 0
def fq_188_list : List Bool := [true]
def fq_188 (i : Fin 1) : Bool := fq_188_list.getD i.1 false
theorem j_188_force_checked : ObeliskDictionary.evalForce fw_188 0 fq_188 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_189_list : List Nat := [0]
def fw_189 (i : Fin 1) : Nat := fw_189_list.getD i.1 0
def fq_189_list : List Bool := [true]
def fq_189 (i : Fin 1) : Bool := fq_189_list.getD i.1 false
theorem j_189_force_checked : ObeliskDictionary.evalForce fw_189 0 fq_189 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_190_list : List Nat := [0]
def fw_190 (i : Fin 1) : Nat := fw_190_list.getD i.1 0
def fq_190_list : List Bool := [true]
def fq_190 (i : Fin 1) : Bool := fq_190_list.getD i.1 false
theorem j_190_force_checked : ObeliskDictionary.evalForce fw_190 0 fq_190 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_191_list : List Nat := [0]
def fw_191 (i : Fin 1) : Nat := fw_191_list.getD i.1 0
def fq_191_list : List Bool := [true]
def fq_191 (i : Fin 1) : Bool := fq_191_list.getD i.1 false
theorem j_191_force_checked : ObeliskDictionary.evalForce fw_191 0 fq_191 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_192_list : List Nat := [0]
def fw_192 (i : Fin 1) : Nat := fw_192_list.getD i.1 0
def fq_192_list : List Bool := [true]
def fq_192 (i : Fin 1) : Bool := fq_192_list.getD i.1 false
theorem j_192_force_checked : ObeliskDictionary.evalForce fw_192 0 fq_192 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_193_list : List Nat := [0]
def fw_193 (i : Fin 1) : Nat := fw_193_list.getD i.1 0
def fq_193_list : List Bool := [true]
def fq_193 (i : Fin 1) : Bool := fq_193_list.getD i.1 false
theorem j_193_force_checked : ObeliskDictionary.evalForce fw_193 0 fq_193 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_194_list : List Nat := [0]
def fw_194 (i : Fin 1) : Nat := fw_194_list.getD i.1 0
def fq_194_list : List Bool := [true]
def fq_194 (i : Fin 1) : Bool := fq_194_list.getD i.1 false
theorem j_194_force_checked : ObeliskDictionary.evalForce fw_194 0 fq_194 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_195_list : List Nat := [0]
def fw_195 (i : Fin 1) : Nat := fw_195_list.getD i.1 0
def fq_195_list : List Bool := [true]
def fq_195 (i : Fin 1) : Bool := fq_195_list.getD i.1 false
theorem j_195_force_checked : ObeliskDictionary.evalForce fw_195 0 fq_195 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_196_list : List Nat := [0]
def fw_196 (i : Fin 1) : Nat := fw_196_list.getD i.1 0
def fq_196_list : List Bool := [true]
def fq_196 (i : Fin 1) : Bool := fq_196_list.getD i.1 false
theorem j_196_force_checked : ObeliskDictionary.evalForce fw_196 0 fq_196 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_197_list : List Nat := [0]
def fw_197 (i : Fin 1) : Nat := fw_197_list.getD i.1 0
def fq_197_list : List Bool := [true]
def fq_197 (i : Fin 1) : Bool := fq_197_list.getD i.1 false
theorem j_197_force_checked : ObeliskDictionary.evalForce fw_197 0 fq_197 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_198_list : List Nat := [0]
def fw_198 (i : Fin 1) : Nat := fw_198_list.getD i.1 0
def fq_198_list : List Bool := [true]
def fq_198 (i : Fin 1) : Bool := fq_198_list.getD i.1 false
theorem j_198_force_checked : ObeliskDictionary.evalForce fw_198 0 fq_198 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_199_list : List Nat := [0]
def fw_199 (i : Fin 1) : Nat := fw_199_list.getD i.1 0
def fq_199_list : List Bool := [true]
def fq_199 (i : Fin 1) : Bool := fq_199_list.getD i.1 false
theorem j_199_force_checked : ObeliskDictionary.evalForce fw_199 0 fq_199 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_200_list : List Nat := [0]
def fw_200 (i : Fin 1) : Nat := fw_200_list.getD i.1 0
def fq_200_list : List Bool := [true]
def fq_200 (i : Fin 1) : Bool := fq_200_list.getD i.1 false
theorem j_200_force_checked : ObeliskDictionary.evalForce fw_200 0 fq_200 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_201_list : List Nat := [0]
def fw_201 (i : Fin 1) : Nat := fw_201_list.getD i.1 0
def fq_201_list : List Bool := [false]
def fq_201 (i : Fin 1) : Bool := fq_201_list.getD i.1 false
theorem j_201_force_checked : ObeliskDictionary.evalForce fw_201 0 fq_201 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_202_list : List Nat := [0]
def fw_202 (i : Fin 1) : Nat := fw_202_list.getD i.1 0
def fq_202_list : List Bool := [false]
def fq_202 (i : Fin 1) : Bool := fq_202_list.getD i.1 false
theorem j_202_force_checked : ObeliskDictionary.evalForce fw_202 0 fq_202 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_203_list : List Nat := [0]
def fw_203 (i : Fin 1) : Nat := fw_203_list.getD i.1 0
def fq_203_list : List Bool := [false]
def fq_203 (i : Fin 1) : Bool := fq_203_list.getD i.1 false
theorem j_203_force_checked : ObeliskDictionary.evalForce fw_203 0 fq_203 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_204_list : List Nat := [0]
def fw_204 (i : Fin 1) : Nat := fw_204_list.getD i.1 0
def fq_204_list : List Bool := [false]
def fq_204 (i : Fin 1) : Bool := fq_204_list.getD i.1 false
theorem j_204_force_checked : ObeliskDictionary.evalForce fw_204 0 fq_204 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_205_list : List Nat := [0]
def fw_205 (i : Fin 1) : Nat := fw_205_list.getD i.1 0
def fq_205_list : List Bool := [true]
def fq_205 (i : Fin 1) : Bool := fq_205_list.getD i.1 false
theorem j_205_force_checked : ObeliskDictionary.evalForce fw_205 0 fq_205 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_ae0_verified
#print axioms alg_ae1_verified
#print axioms alg_ae2_verified
#print axioms alg_ae3_verified
#print axioms alg_ae4_verified
#print axioms alg_ae5_verified
#print axioms alg_ae6_verified
#print axioms alg_ae7_verified
#print axioms alg_apX0_verified
#print axioms alg_apZ0_verified
#print axioms alg_apX1_verified
#print axioms alg_apZ1_verified
#print axioms alg_apX2_verified
#print axioms alg_apZ2_verified
#print axioms alg_apX3_verified
#print axioms alg_apZ3_verified
#print axioms alg_ag7_verified
#print axioms alg_ag39_verified
#print axioms alg_ag3_verified
#print axioms alg_ag35_verified
#print axioms alg_a103_verified
#print axioms alg_a71_verified
#print axioms alg_a7b_verified
#print axioms alg_aback_verified
#print axioms alg_xag39_a103_verified
#print axioms alg_xag39_ag3_verified
#print axioms alg_xag39_ag35_verified
#print axioms alg_xa103_ag3_verified
#print axioms alg_xa103_ag35_verified
#print axioms alg_xag3_ag35_verified
#print axioms alg_xag39_a103_ag3_verified
#print axioms alg_xag39_a103_ag35_verified
#print axioms alg_xag39_ag3_ag35_verified
#print axioms alg_xa103_ag3_ag35_verified
#print axioms alg_xag39_a103_ag3_ag35_verified
#print axioms alg_xa71_a7b_verified
#print axioms alg_xa71_ag3_verified
#print axioms alg_xa71_ag35_verified
#print axioms alg_xa7b_ag3_verified
#print axioms alg_xa7b_ag35_verified
#print axioms alg_xa71_a7b_ag3_verified
#print axioms alg_xa71_a7b_ag35_verified
#print axioms alg_xa71_ag3_ag35_verified
#print axioms alg_xa7b_ag3_ag35_verified
#print axioms alg_xa71_a7b_ag3_ag35_verified
#print axioms alg_at32_verified
#print axioms alg_ad32_verified
#print axioms alg_alR_verified
#print axioms alg_alS_verified
#print axioms alg_ag35o_verified
#print axioms alg_a103o_verified
#print axioms alg_be0_verified
#print axioms alg_be1_verified
#print axioms alg_be2_verified
#print axioms alg_be3_verified
#print axioms alg_be4_verified
#print axioms alg_be5_verified
#print axioms alg_bpX0_verified
#print axioms alg_bpZ0_verified
#print axioms alg_bpX1_verified
#print axioms alg_bpZ1_verified
#print axioms alg_bpX2_verified
#print axioms alg_bpZ2_verified
#print axioms alg_bg7_verified
#print axioms alg_bg39_verified
#print axioms alg_bg3_verified
#print axioms alg_bg35_verified
#print axioms alg_b55_verified
#print axioms alg_b23_verified
#print axioms alg_b7b_verified
#print axioms alg_xbg39_b55_verified
#print axioms alg_xbg39_bg3_verified
#print axioms alg_xbg39_bg35_verified
#print axioms alg_xb55_bg3_verified
#print axioms alg_xb55_bg35_verified
#print axioms alg_xbg3_bg35_verified
#print axioms alg_xbg39_b55_bg3_verified
#print axioms alg_xbg39_b55_bg35_verified
#print axioms alg_xbg39_bg3_bg35_verified
#print axioms alg_xb55_bg3_bg35_verified
#print axioms alg_xbg39_b55_bg3_bg35_verified
#print axioms alg_xb23_b7b_verified
#print axioms alg_xb23_bg3_verified
#print axioms alg_xb23_bg35_verified
#print axioms alg_xb7b_bg3_verified
#print axioms alg_xb7b_bg35_verified
#print axioms alg_xb23_b7b_bg3_verified
#print axioms alg_xb23_b7b_bg35_verified
#print axioms alg_xb23_bg3_bg35_verified
#print axioms alg_xb7b_bg3_bg35_verified
#print axioms alg_xb23_b7b_bg3_bg35_verified
#print axioms alg_bd0_verified
#print axioms alg_bd1_verified
#print axioms alg_ce0_verified
#print axioms alg_ce1_verified
#print axioms alg_ce2_verified
#print axioms alg_ce3_verified
#print axioms alg_ce4_verified
#print axioms alg_ce5_verified
#print axioms alg_ce6_verified
#print axioms alg_ce7_verified
#print axioms alg_cpX0_verified
#print axioms alg_cpZ0_verified
#print axioms alg_cpX1_verified
#print axioms alg_cpZ1_verified
#print axioms alg_cpX2_verified
#print axioms alg_cpZ2_verified
#print axioms alg_cpX3_verified
#print axioms alg_cpZ3_verified
#print axioms alg_xce0_ce1_verified
#print axioms alg_xce0_ce2_verified
#print axioms alg_xce0_ce3_verified
#print axioms alg_xce1_ce2_verified
#print axioms alg_xce1_ce3_verified
#print axioms alg_xce2_ce3_verified
#print axioms alg_xce0_ce1_ce2_verified
#print axioms alg_xce0_ce1_ce3_verified
#print axioms alg_xce0_ce2_ce3_verified
#print axioms alg_xce1_ce2_ce3_verified
#print axioms alg_xce0_ce1_ce2_ce3_verified
#print axioms alg_cd_verified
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
#print axioms j_112_force_checked
#print axioms j_113_force_checked
#print axioms j_114_force_checked
#print axioms j_115_force_checked
#print axioms j_116_force_checked
#print axioms j_117_force_checked
#print axioms j_118_force_checked
#print axioms j_119_force_checked
#print axioms j_120_force_checked
#print axioms j_121_force_checked
#print axioms j_122_force_checked
#print axioms j_123_force_checked
#print axioms j_124_force_checked
#print axioms j_125_force_checked
#print axioms j_126_force_checked
#print axioms j_127_force_checked
#print axioms j_128_force_checked
#print axioms j_129_force_checked
#print axioms j_130_force_checked
#print axioms j_131_force_checked
#print axioms j_132_force_checked
#print axioms j_133_force_checked
#print axioms j_134_force_checked
#print axioms j_135_force_checked
#print axioms j_136_force_checked
#print axioms j_137_force_checked
#print axioms j_138_force_checked
#print axioms j_139_force_checked
#print axioms j_140_force_checked
#print axioms j_141_force_checked
#print axioms j_142_force_checked
#print axioms j_143_force_checked
#print axioms j_144_force_checked
#print axioms j_145_force_checked
#print axioms j_146_force_checked
#print axioms j_147_force_checked
#print axioms j_148_force_checked
#print axioms j_149_force_checked
#print axioms j_150_force_checked
#print axioms j_151_force_checked
#print axioms j_152_force_checked
#print axioms j_153_force_checked
#print axioms j_154_force_checked
#print axioms j_155_force_checked
#print axioms j_156_force_checked
#print axioms j_157_force_checked
#print axioms j_158_force_checked
#print axioms j_159_force_checked
#print axioms j_160_force_checked
#print axioms j_161_force_checked
#print axioms j_162_force_checked
#print axioms j_163_force_checked
#print axioms j_164_force_checked
#print axioms j_165_force_checked
#print axioms j_166_force_checked
#print axioms j_167_force_checked
#print axioms j_168_force_checked
#print axioms j_169_force_checked
#print axioms j_170_force_checked
#print axioms j_171_force_checked
#print axioms j_172_force_checked
#print axioms j_173_force_checked
#print axioms j_174_force_checked
#print axioms j_175_force_checked
#print axioms j_176_force_checked
#print axioms j_177_force_checked
#print axioms j_178_force_checked
#print axioms j_179_force_checked
#print axioms j_180_force_checked
#print axioms j_181_force_checked
#print axioms j_182_force_checked
#print axioms j_183_force_checked
#print axioms j_184_force_checked
#print axioms j_185_force_checked
#print axioms j_186_force_checked
#print axioms j_187_force_checked
#print axioms j_188_force_checked
#print axioms j_189_force_checked
#print axioms j_190_force_checked
#print axioms j_191_force_checked
#print axioms j_192_force_checked
#print axioms j_193_force_checked
#print axioms j_194_force_checked
#print axioms j_195_force_checked
#print axioms j_196_force_checked
#print axioms j_197_force_checked
#print axioms j_198_force_checked
#print axioms j_199_force_checked
#print axioms j_200_force_checked
#print axioms j_201_force_checked
#print axioms j_202_force_checked
#print axioms j_203_force_checked
#print axioms j_204_force_checked
#print axioms j_205_force_checked
end Cert_Square
