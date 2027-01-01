import ForceDictionary
set_option autoImplicit false
namespace Cert_Return
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_minusI : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_minusI_verified : ObeliskDictionary.SignedWord.eqWord alg_minusI (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_plusI : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_plusI_verified : ObeliskDictionary.SignedWord.eqWord alg_plusI (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w2_verified : ObeliskDictionary.SignedWord.eqWord alg_w2 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w3_verified : ObeliskDictionary.SignedWord.eqWord alg_w3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w4_verified : ObeliskDictionary.SignedWord.eqWord alg_w4 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w5 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w5_verified : ObeliskDictionary.SignedWord.eqWord alg_w5 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w6 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w6_verified : ObeliskDictionary.SignedWord.eqWord alg_w6 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7_verified : ObeliskDictionary.SignedWord.eqWord alg_w7 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w8 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w8_verified : ObeliskDictionary.SignedWord.eqWord alg_w8 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w9 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w9_verified : ObeliskDictionary.SignedWord.eqWord alg_w9 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_unit : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_unit_verified : alg_unit = true := by decide

def alg_w10 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w2 alg_w3)
theorem alg_w10_verified : ObeliskDictionary.SignedWord.eqWord alg_w10 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w11 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w10 alg_w8)
theorem alg_w11_verified : ObeliskDictionary.SignedWord.eqWord alg_w11 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w12 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7 alg_w11)
theorem alg_w12_verified : ObeliskDictionary.SignedWord.eqWord alg_w12 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w13 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w3 alg_w2)
theorem alg_w13_verified : ObeliskDictionary.SignedWord.eqWord alg_w13 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w14 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w13 alg_w12)
theorem alg_w14_verified : ObeliskDictionary.SignedWord.eqWord alg_w14 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w15 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w4 alg_w14)
theorem alg_w15_verified : ObeliskDictionary.SignedWord.eqWord alg_w15 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w16 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w8 alg_w15)
theorem alg_w16_verified : ObeliskDictionary.SignedWord.eqWord alg_w16 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g3166 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_g3166_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3166) = [false, true, true, false, false, true, true, true] := by decide

def alg_g3167 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_g3167_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3167) = [true, false, false, true, true, false, true, true] := by decide

def alg_g3168 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_g3168_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3168) = [true, false, false, true, true, true, false, true] := by decide

def alg_g3169 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_g3169_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3169) = [false, true, true, false, true, true, true, false] := by decide

def alg_w7148 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7148_verified : ObeliskDictionary.SignedWord.eqWord alg_w7148 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7149 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7149_verified : ObeliskDictionary.SignedWord.eqWord alg_w7149 (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7150 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7150_verified : ObeliskDictionary.SignedWord.eqWord alg_w7150 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7151 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7151_verified : ObeliskDictionary.SignedWord.eqWord alg_w7151 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7152 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7152_verified : ObeliskDictionary.SignedWord.eqWord alg_w7152 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7153 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7153_verified : ObeliskDictionary.SignedWord.eqWord alg_w7153 (⟨fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7154 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7154_verified : ObeliskDictionary.SignedWord.eqWord alg_w7154 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7155 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w7155_verified : ObeliskDictionary.SignedWord.eqWord alg_w7155 (⟨fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g3174 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g3166 alg_g3167)
theorem alg_g3174_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3174) = [true, true, true, true, true, true, false, false] := by decide

def alg_w7156 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7148 alg_w7149)
theorem alg_w7156_verified : ObeliskDictionary.SignedWord.eqWord alg_w7156 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7157 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7156 alg_w7154)
theorem alg_w7157_verified : ObeliskDictionary.SignedWord.eqWord alg_w7157 (⟨fun (i : Fin 4) => ([false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7158 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7153 alg_w7157)
theorem alg_w7158_verified : ObeliskDictionary.SignedWord.eqWord alg_w7158 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7159 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7151 alg_w7158)
theorem alg_w7159_verified : ObeliskDictionary.SignedWord.eqWord alg_w7159 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7160 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7154 alg_w7159)
theorem alg_w7160_verified : ObeliskDictionary.SignedWord.eqWord alg_w7160 (⟨fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g3179 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_g3166 alg_g3167)
theorem alg_g3179_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3179) = [true, true, true, true, true, true, false, false] := by decide

def alg_w7161 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7149 alg_w7148)
theorem alg_w7161_verified : ObeliskDictionary.SignedWord.eqWord alg_w7161 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w7162 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w7161 alg_w7158)
theorem alg_w7162_verified : ObeliskDictionary.SignedWord.eqWord alg_w7162 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_h0l0r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l0r0_verified : alg_h0l0r0 = false := by decide

def alg_h0l0r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16)))
theorem alg_h0l0r1_verified : alg_h0l0r1 = true := by decide

def alg_h0l0r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l0r2_verified : alg_h0l0r2 = true := by decide

def alg_h0l0r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l0r3_verified : alg_h0l0r3 = true := by decide

def alg_h0l0r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11) alg_w16) alg_w16) alg_w11) alg_w11)))
theorem alg_h0l0r4_verified : alg_h0l0r4 = false := by decide

def alg_h0l0r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16)))
theorem alg_h0l0r5_verified : alg_h0l0r5 = true := by decide

def alg_h0l0r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w11) alg_w11) alg_w16) alg_w16)))
theorem alg_h0l0r6_verified : alg_h0l0r6 = false := by decide

def alg_h0l0r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l0r7_verified : alg_h0l0r7 = false := by decide

def alg_h0l0r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w14) alg_w14) alg_w16)))
theorem alg_h0l0r8_verified : alg_h0l0r8 = false := by decide

def alg_h0l0r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l0r9_verified : alg_h0l0r9 = false := by decide

def alg_h0l1r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w12) alg_w16) alg_w16)))
theorem alg_h0l1r0_verified : alg_h0l1r0 = false := by decide

def alg_h0l1r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w16) alg_w14) alg_w14) alg_w16)))
theorem alg_h0l1r1_verified : alg_h0l1r1 = false := by decide

def alg_h0l1r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l1r2_verified : alg_h0l1r2 = true := by decide

def alg_h0l1r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l1r3_verified : alg_h0l1r3 = false := by decide

def alg_h0l1r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w12) alg_w16) alg_w16) alg_w12) alg_w11)))
theorem alg_h0l1r4_verified : alg_h0l1r4 = false := by decide

def alg_h0l1r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16)))
theorem alg_h0l1r5_verified : alg_h0l1r5 = true := by decide

def alg_h0l1r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l1r6_verified : alg_h0l1r6 = false := by decide

def alg_h0l1r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l1r7_verified : alg_h0l1r7 = false := by decide

def alg_h0l1r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w12) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16)))
theorem alg_h0l1r8_verified : alg_h0l1r8 = true := by decide

def alg_h0l1r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l1r9_verified : alg_h0l1r9 = true := by decide

def alg_h0l2r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16)))
theorem alg_h0l2r0_verified : alg_h0l2r0 = true := by decide

def alg_h0l2r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16)))
theorem alg_h0l2r1_verified : alg_h0l2r1 = true := by decide

def alg_h0l2r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l2r2_verified : alg_h0l2r2 = false := by decide

def alg_h0l2r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l2r3_verified : alg_h0l2r3 = false := by decide

def alg_h0l2r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11) alg_w16) alg_w16) alg_w11) alg_w11)))
theorem alg_h0l2r4_verified : alg_h0l2r4 = false := by decide

def alg_h0l2r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16)))
theorem alg_h0l2r5_verified : alg_h0l2r5 = true := by decide

def alg_h0l2r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w16) alg_w16)))
theorem alg_h0l2r6_verified : alg_h0l2r6 = false := by decide

def alg_h0l2r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16)))
theorem alg_h0l2r7_verified : alg_h0l2r7 = true := by decide

def alg_h0l2r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w14) alg_w14) alg_w16)))
theorem alg_h0l2r8_verified : alg_h0l2r8 = false := by decide

def alg_h0l2r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w11) alg_w11) alg_w14) alg_w14)))
theorem alg_h0l2r9_verified : alg_h0l2r9 = false := by decide

def alg_h0l3r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w16) alg_w16)))
theorem alg_h0l3r0_verified : alg_h0l3r0 = false := by decide

def alg_h0l3r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w16) alg_w14) alg_w14) alg_w16)))
theorem alg_h0l3r1_verified : alg_h0l3r1 = false := by decide

def alg_h0l3r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l3r2_verified : alg_h0l3r2 = false := by decide

def alg_h0l3r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w12) alg_w12) alg_w14) alg_w14)))
theorem alg_h0l3r3_verified : alg_h0l3r3 = false := by decide

def alg_h0l3r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w12) alg_w16) alg_w16) alg_w12) alg_w11)))
theorem alg_h0l3r4_verified : alg_h0l3r4 = false := by decide

def alg_h0l3r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16)))
theorem alg_h0l3r5_verified : alg_h0l3r5 = true := by decide

def alg_h0l3r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16)))
theorem alg_h0l3r6_verified : alg_h0l3r6 = true := by decide

def alg_h0l3r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16)))
theorem alg_h0l3r7_verified : alg_h0l3r7 = true := by decide

def alg_h0l3r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w12) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16)))
theorem alg_h0l3r8_verified : alg_h0l3r8 = true := by decide

def alg_h0l3r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_h0l3r9_verified : alg_h0l3r9 = false := by decide

def alg_h0l4r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11) alg_w16) alg_w12) alg_w11) alg_w16)))
theorem alg_h0l4r0_verified : alg_h0l4r0 = true := by decide

def alg_h0l4r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l4r1_verified : alg_h0l4r1 = false := by decide

def alg_h0l4r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w11) alg_w12) alg_w16) alg_w11) alg_w14)))
theorem alg_h0l4r2_verified : alg_h0l4r2 = true := by decide

def alg_h0l4r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w11) alg_w16) alg_w16) alg_w11) alg_w14)))
theorem alg_h0l4r3_verified : alg_h0l4r3 = false := by decide

def alg_h0l4r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w12) alg_w16) alg_w11) alg_w12) alg_w16) alg_w11) alg_w11)))
theorem alg_h0l4r4_verified : alg_h0l4r4 = true := by decide

def alg_h0l4r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w12) alg_w12) alg_w16) alg_w16)))
theorem alg_h0l4r5_verified : alg_h0l4r5 = false := by decide

def alg_h0l4r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_h0l4r6_verified : alg_h0l4r6 = false := by decide

def alg_h0l4r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w16) alg_w11) alg_w11) alg_w16)))
theorem alg_h0l4r7_verified : alg_h0l4r7 = false := by decide

def alg_h0l4r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w12) alg_w11) alg_w16) alg_w12) alg_w11) alg_w16)))
theorem alg_h0l4r8_verified : alg_h0l4r8 = true := by decide

def alg_h0l4r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w12) alg_w16) alg_w16) alg_w12) alg_w14)))
theorem alg_h0l4r9_verified : alg_h0l4r9 = false := by decide

def alg_h1l0r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l0r0_verified : alg_h1l0r0 = false := by decide

def alg_h1l0r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160)))
theorem alg_h1l0r1_verified : alg_h1l0r1 = true := by decide

def alg_h1l0r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7157) alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l0r2_verified : alg_h1l0r2 = true := by decide

def alg_h1l0r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l0r3_verified : alg_h1l0r3 = true := by decide

def alg_h1l0r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157) alg_w7160) alg_w7160) alg_w7157) alg_w7157)))
theorem alg_h1l0r4_verified : alg_h1l0r4 = false := by decide

def alg_h1l0r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160)))
theorem alg_h1l0r5_verified : alg_h1l0r5 = true := by decide

def alg_h1l0r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7157) alg_w7157) alg_w7160) alg_w7160)))
theorem alg_h1l0r6_verified : alg_h1l0r6 = false := by decide

def alg_h1l0r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l0r7_verified : alg_h1l0r7 = false := by decide

def alg_h1l0r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7160) alg_w7162) alg_w7162) alg_w7160)))
theorem alg_h1l0r8_verified : alg_h1l0r8 = false := by decide

def alg_h1l0r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l0r9_verified : alg_h1l0r9 = false := by decide

def alg_h1l1r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7158) alg_w7160) alg_w7160)))
theorem alg_h1l1r0_verified : alg_h1l1r0 = false := by decide

def alg_h1l1r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7160) alg_w7162) alg_w7162) alg_w7160)))
theorem alg_h1l1r1_verified : alg_h1l1r1 = false := by decide

def alg_h1l1r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l1r2_verified : alg_h1l1r2 = true := by decide

def alg_h1l1r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l1r3_verified : alg_h1l1r3 = false := by decide

def alg_h1l1r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7157)))
theorem alg_h1l1r4_verified : alg_h1l1r4 = false := by decide

def alg_h1l1r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160)))
theorem alg_h1l1r5_verified : alg_h1l1r5 = true := by decide

def alg_h1l1r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l1r6_verified : alg_h1l1r6 = false := by decide

def alg_h1l1r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l1r7_verified : alg_h1l1r7 = false := by decide

def alg_h1l1r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160)))
theorem alg_h1l1r8_verified : alg_h1l1r8 = true := by decide

def alg_h1l1r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l1r9_verified : alg_h1l1r9 = true := by decide

def alg_h1l2r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7162) alg_w7157) alg_w7160)))
theorem alg_h1l2r0_verified : alg_h1l2r0 = true := by decide

def alg_h1l2r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160)))
theorem alg_h1l2r1_verified : alg_h1l2r1 = true := by decide

def alg_h1l2r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l2r2_verified : alg_h1l2r2 = false := by decide

def alg_h1l2r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l2r3_verified : alg_h1l2r3 = false := by decide

def alg_h1l2r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157) alg_w7160) alg_w7160) alg_w7157) alg_w7157)))
theorem alg_h1l2r4_verified : alg_h1l2r4 = false := by decide

def alg_h1l2r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160) alg_w7157) alg_w7162) alg_w7160)))
theorem alg_h1l2r5_verified : alg_h1l2r5 = true := by decide

def alg_h1l2r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160)))
theorem alg_h1l2r6_verified : alg_h1l2r6 = false := by decide

def alg_h1l2r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7162) alg_w7157) alg_w7160)))
theorem alg_h1l2r7_verified : alg_h1l2r7 = true := by decide

def alg_h1l2r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7160) alg_w7162) alg_w7162) alg_w7160)))
theorem alg_h1l2r8_verified : alg_h1l2r8 = false := by decide

def alg_h1l2r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162) alg_w7157) alg_w7157) alg_w7162) alg_w7162)))
theorem alg_h1l2r9_verified : alg_h1l2r9 = false := by decide

def alg_h1l3r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160)))
theorem alg_h1l3r0_verified : alg_h1l3r0 = false := by decide

def alg_h1l3r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7160) alg_w7162) alg_w7162) alg_w7160)))
theorem alg_h1l3r1_verified : alg_h1l3r1 = false := by decide

def alg_h1l3r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l3r2_verified : alg_h1l3r2 = false := by decide

def alg_h1l3r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162) alg_w7158) alg_w7158) alg_w7162) alg_w7162)))
theorem alg_h1l3r3_verified : alg_h1l3r3 = false := by decide

def alg_h1l3r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7157)))
theorem alg_h1l3r4_verified : alg_h1l3r4 = false := by decide

def alg_h1l3r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160)))
theorem alg_h1l3r5_verified : alg_h1l3r5 = true := by decide

def alg_h1l3r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160)))
theorem alg_h1l3r6_verified : alg_h1l3r6 = true := by decide

def alg_h1l3r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160)))
theorem alg_h1l3r7_verified : alg_h1l3r7 = true := by decide

def alg_h1l3r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7162) alg_w7160) alg_w7158) alg_w7162) alg_w7160)))
theorem alg_h1l3r8_verified : alg_h1l3r8 = true := by decide

def alg_h1l3r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162) alg_w7160) alg_w7160) alg_w7162) alg_w7162)))
theorem alg_h1l3r9_verified : alg_h1l3r9 = false := by decide

def alg_h1l4r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157) alg_w7160) alg_w7158) alg_w7157) alg_w7160)))
theorem alg_h1l4r0_verified : alg_h1l4r0 = true := by decide

def alg_h1l4r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l4r1_verified : alg_h1l4r1 = false := by decide

def alg_h1l4r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7157) alg_w7158) alg_w7160) alg_w7157) alg_w7162)))
theorem alg_h1l4r2_verified : alg_h1l4r2 = true := by decide

def alg_h1l4r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7162) alg_w7157) alg_w7160) alg_w7160) alg_w7157) alg_w7162)))
theorem alg_h1l4r3_verified : alg_h1l4r3 = false := by decide

def alg_h1l4r4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7157)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7160) alg_w7158) alg_w7158) alg_w7160) alg_w7157) alg_w7158) alg_w7160) alg_w7157) alg_w7157)))
theorem alg_h1l4r4_verified : alg_h1l4r4 = true := by decide

def alg_h1l4r5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7158) alg_w7158) alg_w7160) alg_w7160)))
theorem alg_h1l4r5_verified : alg_h1l4r5 = false := by decide

def alg_h1l4r6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7160) alg_w7160) alg_w7160)))
theorem alg_h1l4r6_verified : alg_h1l4r6 = false := by decide

def alg_h1l4r7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7162) alg_w7160) alg_w7160) alg_w7160) alg_w7157) alg_w7157) alg_w7160)))
theorem alg_h1l4r7_verified : alg_h1l4r7 = false := by decide

def alg_h1l4r8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7157) alg_w7160) alg_w7158) alg_w7157) alg_w7160)))
theorem alg_h1l4r8_verified : alg_h1l4r8 = true := by decide

def alg_h1l4r9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7162)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w7155 alg_w7157) alg_w7158) alg_w7160) alg_w7162) alg_w7158) alg_w7160) alg_w7160) alg_w7158) alg_w7162)))
theorem alg_h1l4r9_verified : alg_h1l4r9 = false := by decide

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 10) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 10) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 10) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 10) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 10) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 10) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 10) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 10) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def ccls_4 (i : Fin 10) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := [1, 1, 0, 0, 0, 1, 1, 1, 1, 0]
def cview_4 (i : Fin 10) : Nat := cview_4_list.getD i.1 0
def tr_cm_4 : List (List Nat) := [[1, 0, 2, 0], [0, 3, 1, 4], [2, 5, 0, 6], [3, 1, 7, 3], [4, 4, 8, 1], [7, 2, 5, 5], [8, 6, 6, 2], [5, 7, 3, 9], [6, 9, 4, 8], [9, 8, 9, 7]]
def en_cm_4 : List (List Bool) := [[true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true]]
def mach_cm_4 : Machine (Fin 10) (Fin 4) where
  enabled s a := (en_cm_4.getD s.1 []).getD a.1 false
  step s a := ⟨((tr_cm_4.getD s.1 []).getD a.1 0) % 10, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def rec_cm_4 (i : Fin 10) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0, 1, 2, 3]
def lab_cm_4 (i : Fin 4) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 10 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def rw_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def rw_5 (i : Fin 10) : Nat := rw_5_list.getD i.1 0
def rview_5_list : List Nat := [1, 1, 0, 0, 0, 1, 1, 1, 1, 0]
def rview_5 (i : Fin 10) : Nat := rview_5_list.getD i.1 0
def rtr_5 : List (List Nat) := [[1, 0, 2, 3, 4, 7, 8, 5, 6, 9], [0, 3, 5, 1, 4, 2, 6, 7, 9, 8], [2, 1, 0, 7, 8, 5, 6, 3, 4, 9], [0, 4, 6, 3, 1, 5, 2, 9, 8, 7]]
def rstep_5 (s : Fin 10) (a : Fin 4) : Fin 10 := ⟨((rtr_5.getD a.1 []).getD s.1 0) % 10, Nat.mod_lt _ (by decide)⟩
theorem j_5_reversible_proved : ObeliskUnified.Covers rw_5 (ObeliskUnified.futureView rstep_5 rview_5) ∧ (∀ act x y, ObeliskUnified.Covers rw_5 (fun h => rw_5 (rstep_5 h act)) ∧ (rw_5 (rstep_5 x act) = rw_5 (rstep_5 y act) → rw_5 x = rw_5 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_5 rview_5 rw_5).mpr (by unfold ObeliskUnified.Covers; decide)

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 10) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 10) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 10) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 10) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 10) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 10) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 10) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 10) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 10) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 10) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 10) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 10) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 10) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 10) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 10) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 10) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 10) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 10) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 10) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 10) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 10) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 10) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 10) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 10) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 10) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 10) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 10) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 10) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 10) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 10) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 10) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_21 (i : Fin 10) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 10) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_22 (i : Fin 10) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 10) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 10) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 10) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 10) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 10) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 10) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_26 (i : Fin 10) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_26 (i : Fin 10) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_27 (i : Fin 10) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_27 (i : Fin 10) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_28 (i : Fin 10) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_28 (i : Fin 10) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_29 (i : Fin 10) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_29 (i : Fin 10) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_30 (i : Fin 10) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_30 (i : Fin 10) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_31 (i : Fin 10) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_31 (i : Fin 10) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_32 (i : Fin 10) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 10) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_33 (i : Fin 10) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_33 (i : Fin 10) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_34 (i : Fin 10) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_34 (i : Fin 10) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_35 (i : Fin 10) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 10) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_36 (i : Fin 10) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 10) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_37 (i : Fin 10) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_37 (i : Fin 10) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_38 (i : Fin 10) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_38 (i : Fin 10) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 0 fq_38 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_39 (i : Fin 10) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_39 (i : Fin 10) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_40_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def ccls_40 (i : Fin 10) : Nat := ccls_40_list.getD i.1 0
def cview_40_list : List Nat := [1, 1, 0, 0, 0, 1, 1, 1, 1, 0]
def cview_40 (i : Fin 10) : Nat := cview_40_list.getD i.1 0
def tr_cm_40 : List (List Nat) := [[1, 0, 2, 0], [0, 3, 1, 4], [2, 5, 0, 6], [3, 1, 7, 3], [4, 4, 8, 1], [7, 2, 5, 5], [8, 6, 6, 2], [5, 7, 3, 9], [6, 9, 4, 8], [9, 8, 9, 7]]
def en_cm_40 : List (List Bool) := [[true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true], [true, true, true, true]]
def mach_cm_40 : Machine (Fin 10) (Fin 4) where
  enabled s a := (en_cm_40.getD s.1 []).getD a.1 false
  step s a := ⟨((tr_cm_40.getD s.1 []).getD a.1 0) % 10, Nat.mod_lt _ (by decide)⟩
def rec_cm_40_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def rec_cm_40 (i : Fin 10) : Nat := rec_cm_40_list.getD i.1 0
def lab_cm_40_list : List Nat := [0, 1, 2, 3]
def lab_cm_40 (i : Fin 4) : Nat := lab_cm_40_list.getD i.1 0
theorem j_40_compile_checked : ObeliskDictionary.countDistinctNat ccls_40_list = 10 ∧ ObeliskUnified.Covers ccls_40 cview_40 ∧ Reusable mach_cm_40 rec_cm_40 lab_cm_40 :=
  ⟨by decide, ⟨(fibre_iff ccls_40 cview_40).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def rw_41_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
def rw_41 (i : Fin 10) : Nat := rw_41_list.getD i.1 0
def rview_41_list : List Nat := [1, 1, 0, 0, 0, 1, 1, 1, 1, 0]
def rview_41 (i : Fin 10) : Nat := rview_41_list.getD i.1 0
def rtr_41 : List (List Nat) := [[1, 0, 2, 3, 4, 7, 8, 5, 6, 9], [0, 3, 5, 1, 4, 2, 6, 7, 9, 8], [2, 1, 0, 7, 8, 5, 6, 3, 4, 9], [0, 4, 6, 3, 1, 5, 2, 9, 8, 7]]
def rstep_41 (s : Fin 10) (a : Fin 4) : Fin 10 := ⟨((rtr_41.getD a.1 []).getD s.1 0) % 10, Nat.mod_lt _ (by decide)⟩
theorem j_41_reversible_proved : ObeliskUnified.Covers rw_41 (ObeliskUnified.futureView rstep_41 rview_41) ∧ (∀ act x y, ObeliskUnified.Covers rw_41 (fun h => rw_41 (rstep_41 h act)) ∧ (rw_41 (rstep_41 x act) = rw_41 (rstep_41 y act) → rw_41 x = rw_41 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_41 rview_41 rw_41).mpr (by unfold ObeliskUnified.Covers; decide)

def fw_42_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_42 (i : Fin 10) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_42 (i : Fin 10) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_43_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_43 (i : Fin 10) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_43 (i : Fin 10) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_44_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_44 (i : Fin 10) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_44 (i : Fin 10) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_45_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_45 (i : Fin 10) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_45 (i : Fin 10) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_46_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_46 (i : Fin 10) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_46 (i : Fin 10) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_47_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)], [(if alg_h0l1r0 then 1 else 0), (if alg_h0l1r1 then 1 else 0), (if alg_h0l1r2 then 1 else 0), (if alg_h0l1r3 then 1 else 0), (if alg_h0l1r4 then 1 else 0), (if alg_h0l1r5 then 1 else 0), (if alg_h0l1r6 then 1 else 0), (if alg_h0l1r7 then 1 else 0), (if alg_h0l1r8 then 1 else 0), (if alg_h0l1r9 then 1 else 0)], [(if alg_h0l2r0 then 1 else 0), (if alg_h0l2r1 then 1 else 0), (if alg_h0l2r2 then 1 else 0), (if alg_h0l2r3 then 1 else 0), (if alg_h0l2r4 then 1 else 0), (if alg_h0l2r5 then 1 else 0), (if alg_h0l2r6 then 1 else 0), (if alg_h0l2r7 then 1 else 0), (if alg_h0l2r8 then 1 else 0), (if alg_h0l2r9 then 1 else 0)], [(if alg_h0l3r0 then 1 else 0), (if alg_h0l3r1 then 1 else 0), (if alg_h0l3r2 then 1 else 0), (if alg_h0l3r3 then 1 else 0), (if alg_h0l3r4 then 1 else 0), (if alg_h0l3r5 then 1 else 0), (if alg_h0l3r6 then 1 else 0), (if alg_h0l3r7 then 1 else 0), (if alg_h0l3r8 then 1 else 0), (if alg_h0l3r9 then 1 else 0)]] 10)
def pr_47 (i : Fin 10) : Nat := pr_47_list.getD i.1 0
def pid_47 (i : Fin 10) : Nat := i.1
theorem j_47_perp_checked : ObeliskUnified.Covers pr_47 pid_47 := (fibre_iff pr_47 pid_47).mp (checkFibre_sound rfl)

def pr_48_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_h0l1r0 then 1 else 0), (if alg_h0l1r1 then 1 else 0), (if alg_h0l1r2 then 1 else 0), (if alg_h0l1r3 then 1 else 0), (if alg_h0l1r4 then 1 else 0), (if alg_h0l1r5 then 1 else 0), (if alg_h0l1r6 then 1 else 0), (if alg_h0l1r7 then 1 else 0), (if alg_h0l1r8 then 1 else 0), (if alg_h0l1r9 then 1 else 0)], [(if alg_h0l2r0 then 1 else 0), (if alg_h0l2r1 then 1 else 0), (if alg_h0l2r2 then 1 else 0), (if alg_h0l2r3 then 1 else 0), (if alg_h0l2r4 then 1 else 0), (if alg_h0l2r5 then 1 else 0), (if alg_h0l2r6 then 1 else 0), (if alg_h0l2r7 then 1 else 0), (if alg_h0l2r8 then 1 else 0), (if alg_h0l2r9 then 1 else 0)], [(if alg_h0l3r0 then 1 else 0), (if alg_h0l3r1 then 1 else 0), (if alg_h0l3r2 then 1 else 0), (if alg_h0l3r3 then 1 else 0), (if alg_h0l3r4 then 1 else 0), (if alg_h0l3r5 then 1 else 0), (if alg_h0l3r6 then 1 else 0), (if alg_h0l3r7 then 1 else 0), (if alg_h0l3r8 then 1 else 0), (if alg_h0l3r9 then 1 else 0)]] 10)
def pr_48 (i : Fin 10) : Nat := pr_48_list.getD i.1 0
def pid_48 (i : Fin 10) : Nat := i.1
theorem j_48_perp_checked : ¬ ObeliskUnified.Covers pr_48 pid_48 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨1, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff pr_48 pid_48).mpr h)

def pr_49_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)], [(if alg_h0l2r0 then 1 else 0), (if alg_h0l2r1 then 1 else 0), (if alg_h0l2r2 then 1 else 0), (if alg_h0l2r3 then 1 else 0), (if alg_h0l2r4 then 1 else 0), (if alg_h0l2r5 then 1 else 0), (if alg_h0l2r6 then 1 else 0), (if alg_h0l2r7 then 1 else 0), (if alg_h0l2r8 then 1 else 0), (if alg_h0l2r9 then 1 else 0)], [(if alg_h0l3r0 then 1 else 0), (if alg_h0l3r1 then 1 else 0), (if alg_h0l3r2 then 1 else 0), (if alg_h0l3r3 then 1 else 0), (if alg_h0l3r4 then 1 else 0), (if alg_h0l3r5 then 1 else 0), (if alg_h0l3r6 then 1 else 0), (if alg_h0l3r7 then 1 else 0), (if alg_h0l3r8 then 1 else 0), (if alg_h0l3r9 then 1 else 0)]] 10)
def pr_49 (i : Fin 10) : Nat := pr_49_list.getD i.1 0
def pid_49 (i : Fin 10) : Nat := i.1
theorem j_49_perp_checked : ¬ ObeliskUnified.Covers pr_49 pid_49 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 10)) (y := (⟨3, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff pr_49 pid_49).mpr h)

def pr_50_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)], [(if alg_h0l1r0 then 1 else 0), (if alg_h0l1r1 then 1 else 0), (if alg_h0l1r2 then 1 else 0), (if alg_h0l1r3 then 1 else 0), (if alg_h0l1r4 then 1 else 0), (if alg_h0l1r5 then 1 else 0), (if alg_h0l1r6 then 1 else 0), (if alg_h0l1r7 then 1 else 0), (if alg_h0l1r8 then 1 else 0), (if alg_h0l1r9 then 1 else 0)], [(if alg_h0l3r0 then 1 else 0), (if alg_h0l3r1 then 1 else 0), (if alg_h0l3r2 then 1 else 0), (if alg_h0l3r3 then 1 else 0), (if alg_h0l3r4 then 1 else 0), (if alg_h0l3r5 then 1 else 0), (if alg_h0l3r6 then 1 else 0), (if alg_h0l3r7 then 1 else 0), (if alg_h0l3r8 then 1 else 0), (if alg_h0l3r9 then 1 else 0)]] 10)
def pr_50 (i : Fin 10) : Nat := pr_50_list.getD i.1 0
def pid_50 (i : Fin 10) : Nat := i.1
theorem j_50_perp_checked : ¬ ObeliskUnified.Covers pr_50 pid_50 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨4, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff pr_50 pid_50).mpr h)

def pr_51_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)], [(if alg_h0l1r0 then 1 else 0), (if alg_h0l1r1 then 1 else 0), (if alg_h0l1r2 then 1 else 0), (if alg_h0l1r3 then 1 else 0), (if alg_h0l1r4 then 1 else 0), (if alg_h0l1r5 then 1 else 0), (if alg_h0l1r6 then 1 else 0), (if alg_h0l1r7 then 1 else 0), (if alg_h0l1r8 then 1 else 0), (if alg_h0l1r9 then 1 else 0)], [(if alg_h0l2r0 then 1 else 0), (if alg_h0l2r1 then 1 else 0), (if alg_h0l2r2 then 1 else 0), (if alg_h0l2r3 then 1 else 0), (if alg_h0l2r4 then 1 else 0), (if alg_h0l2r5 then 1 else 0), (if alg_h0l2r6 then 1 else 0), (if alg_h0l2r7 then 1 else 0), (if alg_h0l2r8 then 1 else 0), (if alg_h0l2r9 then 1 else 0)]] 10)
def pr_51 (i : Fin 10) : Nat := pr_51_list.getD i.1 0
def pid_51 (i : Fin 10) : Nat := i.1
theorem j_51_perp_checked : ¬ ObeliskUnified.Covers pr_51 pid_51 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨7, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff pr_51 pid_51).mpr h)

def dreads_cols_52 : List (List Nat) := [[(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)], [(if alg_h0l1r0 then 1 else 0), (if alg_h0l1r1 then 1 else 0), (if alg_h0l1r2 then 1 else 0), (if alg_h0l1r3 then 1 else 0), (if alg_h0l1r4 then 1 else 0), (if alg_h0l1r5 then 1 else 0), (if alg_h0l1r6 then 1 else 0), (if alg_h0l1r7 then 1 else 0), (if alg_h0l1r8 then 1 else 0), (if alg_h0l1r9 then 1 else 0)], [(if alg_h0l2r0 then 1 else 0), (if alg_h0l2r1 then 1 else 0), (if alg_h0l2r2 then 1 else 0), (if alg_h0l2r3 then 1 else 0), (if alg_h0l2r4 then 1 else 0), (if alg_h0l2r5 then 1 else 0), (if alg_h0l2r6 then 1 else 0), (if alg_h0l2r7 then 1 else 0), (if alg_h0l2r8 then 1 else 0), (if alg_h0l2r9 then 1 else 0)], [(if alg_h0l3r0 then 1 else 0), (if alg_h0l3r1 then 1 else 0), (if alg_h0l3r2 then 1 else 0), (if alg_h0l3r3 then 1 else 0), (if alg_h0l3r4 then 1 else 0), (if alg_h0l3r5 then 1 else 0), (if alg_h0l3r6 then 1 else 0), (if alg_h0l3r7 then 1 else 0), (if alg_h0l3r8 then 1 else 0), (if alg_h0l3r9 then 1 else 0)]]
def dreads_52 (x : Fin 10) (r : Fin 4) : Bool := ((dreads_cols_52.getD r.1 []).getD x.1 0) != 0
def dtgt_52_list : List Bool := [true, true, false, false, false, true, true, true, true, false]
def dtgt_52 (i : Fin 10) : Bool := dtgt_52_list.getD i.1 false
def dform_52 : ObeliskDictionary.Formula 4 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 4)))))))))))
theorem j_52_derive_proved : ∀ x : Fin 10, dform_52.eval (dreads_52 x) = dtgt_52 x := by decide

def r_53_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_53 (i : Fin 10) : Nat := r_53_list.getD i.1 0
def q_53_list : List Nat := [(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)]
def q_53 (i : Fin 10) : Nat := q_53_list.getD i.1 0
theorem j_53_covers_refuted : ¬ ObeliskUnified.Covers r_53 q_53 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨1, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff r_53 q_53).mpr h)

def fw_54_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_54 (i : Fin 10) : Nat := fw_54_list.getD i.1 0
def fq_54_nat_list : List Nat := [(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)]
def fq_54 (i : Fin 10) : Bool := (fq_54_nat_list.getD i.1 0) != 0
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def dreads_mat_55 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_55 (x : Fin 10) (r : Fin 1) : Bool := (dreads_mat_55.getD x.1 []).getD r.1 false
def dtgt_55_nat_list : List Nat := [(if alg_h0l0r0 then 1 else 0), (if alg_h0l0r1 then 1 else 0), (if alg_h0l0r2 then 1 else 0), (if alg_h0l0r3 then 1 else 0), (if alg_h0l0r4 then 1 else 0), (if alg_h0l0r5 then 1 else 0), (if alg_h0l0r6 then 1 else 0), (if alg_h0l0r7 then 1 else 0), (if alg_h0l0r8 then 1 else 0), (if alg_h0l0r9 then 1 else 0)]
def dtgt_55 (i : Fin 10) : Bool := (dtgt_55_nat_list.getD i.1 0) != 0
theorem j_55_derive_refuted : (∀ r : Fin 1, dreads_55 ⟨0, by decide⟩ r = dreads_55 ⟨1, by decide⟩ r) ∧ dtgt_55 ⟨0, by decide⟩ ≠ dtgt_55 ⟨1, by decide⟩ := by decide

#print axioms modelD_valid
#print axioms alg_minusI_verified
#print axioms alg_plusI_verified
#print axioms alg_w2_verified
#print axioms alg_w3_verified
#print axioms alg_w4_verified
#print axioms alg_w5_verified
#print axioms alg_w6_verified
#print axioms alg_w7_verified
#print axioms alg_w8_verified
#print axioms alg_w9_verified
#print axioms alg_unit_verified
#print axioms alg_w10_verified
#print axioms alg_w11_verified
#print axioms alg_w12_verified
#print axioms alg_w13_verified
#print axioms alg_w14_verified
#print axioms alg_w15_verified
#print axioms alg_w16_verified
#print axioms alg_g3166_verified
#print axioms alg_g3167_verified
#print axioms alg_g3168_verified
#print axioms alg_g3169_verified
#print axioms alg_w7148_verified
#print axioms alg_w7149_verified
#print axioms alg_w7150_verified
#print axioms alg_w7151_verified
#print axioms alg_w7152_verified
#print axioms alg_w7153_verified
#print axioms alg_w7154_verified
#print axioms alg_w7155_verified
#print axioms alg_g3174_verified
#print axioms alg_w7156_verified
#print axioms alg_w7157_verified
#print axioms alg_w7158_verified
#print axioms alg_w7159_verified
#print axioms alg_w7160_verified
#print axioms alg_g3179_verified
#print axioms alg_w7161_verified
#print axioms alg_w7162_verified
#print axioms alg_h0l0r0_verified
#print axioms alg_h0l0r1_verified
#print axioms alg_h0l0r2_verified
#print axioms alg_h0l0r3_verified
#print axioms alg_h0l0r4_verified
#print axioms alg_h0l0r5_verified
#print axioms alg_h0l0r6_verified
#print axioms alg_h0l0r7_verified
#print axioms alg_h0l0r8_verified
#print axioms alg_h0l0r9_verified
#print axioms alg_h0l1r0_verified
#print axioms alg_h0l1r1_verified
#print axioms alg_h0l1r2_verified
#print axioms alg_h0l1r3_verified
#print axioms alg_h0l1r4_verified
#print axioms alg_h0l1r5_verified
#print axioms alg_h0l1r6_verified
#print axioms alg_h0l1r7_verified
#print axioms alg_h0l1r8_verified
#print axioms alg_h0l1r9_verified
#print axioms alg_h0l2r0_verified
#print axioms alg_h0l2r1_verified
#print axioms alg_h0l2r2_verified
#print axioms alg_h0l2r3_verified
#print axioms alg_h0l2r4_verified
#print axioms alg_h0l2r5_verified
#print axioms alg_h0l2r6_verified
#print axioms alg_h0l2r7_verified
#print axioms alg_h0l2r8_verified
#print axioms alg_h0l2r9_verified
#print axioms alg_h0l3r0_verified
#print axioms alg_h0l3r1_verified
#print axioms alg_h0l3r2_verified
#print axioms alg_h0l3r3_verified
#print axioms alg_h0l3r4_verified
#print axioms alg_h0l3r5_verified
#print axioms alg_h0l3r6_verified
#print axioms alg_h0l3r7_verified
#print axioms alg_h0l3r8_verified
#print axioms alg_h0l3r9_verified
#print axioms alg_h0l4r0_verified
#print axioms alg_h0l4r1_verified
#print axioms alg_h0l4r2_verified
#print axioms alg_h0l4r3_verified
#print axioms alg_h0l4r4_verified
#print axioms alg_h0l4r5_verified
#print axioms alg_h0l4r6_verified
#print axioms alg_h0l4r7_verified
#print axioms alg_h0l4r8_verified
#print axioms alg_h0l4r9_verified
#print axioms alg_h1l0r0_verified
#print axioms alg_h1l0r1_verified
#print axioms alg_h1l0r2_verified
#print axioms alg_h1l0r3_verified
#print axioms alg_h1l0r4_verified
#print axioms alg_h1l0r5_verified
#print axioms alg_h1l0r6_verified
#print axioms alg_h1l0r7_verified
#print axioms alg_h1l0r8_verified
#print axioms alg_h1l0r9_verified
#print axioms alg_h1l1r0_verified
#print axioms alg_h1l1r1_verified
#print axioms alg_h1l1r2_verified
#print axioms alg_h1l1r3_verified
#print axioms alg_h1l1r4_verified
#print axioms alg_h1l1r5_verified
#print axioms alg_h1l1r6_verified
#print axioms alg_h1l1r7_verified
#print axioms alg_h1l1r8_verified
#print axioms alg_h1l1r9_verified
#print axioms alg_h1l2r0_verified
#print axioms alg_h1l2r1_verified
#print axioms alg_h1l2r2_verified
#print axioms alg_h1l2r3_verified
#print axioms alg_h1l2r4_verified
#print axioms alg_h1l2r5_verified
#print axioms alg_h1l2r6_verified
#print axioms alg_h1l2r7_verified
#print axioms alg_h1l2r8_verified
#print axioms alg_h1l2r9_verified
#print axioms alg_h1l3r0_verified
#print axioms alg_h1l3r1_verified
#print axioms alg_h1l3r2_verified
#print axioms alg_h1l3r3_verified
#print axioms alg_h1l3r4_verified
#print axioms alg_h1l3r5_verified
#print axioms alg_h1l3r6_verified
#print axioms alg_h1l3r7_verified
#print axioms alg_h1l3r8_verified
#print axioms alg_h1l3r9_verified
#print axioms alg_h1l4r0_verified
#print axioms alg_h1l4r1_verified
#print axioms alg_h1l4r2_verified
#print axioms alg_h1l4r3_verified
#print axioms alg_h1l4r4_verified
#print axioms alg_h1l4r5_verified
#print axioms alg_h1l4r6_verified
#print axioms alg_h1l4r7_verified
#print axioms alg_h1l4r8_verified
#print axioms alg_h1l4r9_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_compile_checked
#print axioms j_5_reversible_proved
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
#print axioms j_40_compile_checked
#print axioms j_41_reversible_proved
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_perp_checked
#print axioms j_48_perp_checked
#print axioms j_49_perp_checked
#print axioms j_50_perp_checked
#print axioms j_51_perp_checked
#print axioms j_52_derive_proved
#print axioms j_53_covers_refuted
#print axioms j_54_force_checked
#print axioms j_55_derive_refuted
end Cert_Return
