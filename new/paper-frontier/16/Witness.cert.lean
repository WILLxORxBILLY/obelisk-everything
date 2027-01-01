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

def alg_uniformr0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w12) alg_w12) alg_w11) alg_w16)))
theorem alg_uniformr0_verified : alg_uniformr0 = true := by decide

def alg_uniformr1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w11) alg_w14) alg_w14) alg_w12) alg_w16) alg_w11) alg_w12) alg_w16)))
theorem alg_uniformr1_verified : alg_uniformr1 = true := by decide

def alg_uniformr2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w12) alg_w14) alg_w16) alg_w12) alg_w14)))
theorem alg_uniformr2_verified : alg_uniformr2 = true := by decide

def alg_uniformr3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14)))
theorem alg_uniformr3_verified : alg_uniformr3 = true := by decide

def alg_uniformr4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11) alg_w16) alg_w12) alg_w11) alg_w16) alg_w12) alg_w11)))
theorem alg_uniformr4_verified : alg_uniformr4 = true := by decide

def alg_uniformr5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w12) alg_w11) alg_w14) alg_w12) alg_w16) alg_w16)))
theorem alg_uniformr5_verified : alg_uniformr5 = true := by decide

def alg_uniformr6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w11) alg_w12) alg_w16) alg_w11) alg_w12) alg_w16)))
theorem alg_uniformr6_verified : alg_uniformr6 = true := by decide

def alg_uniformr7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w12) alg_w12) alg_w16)))
theorem alg_uniformr7_verified : alg_uniformr7 = true := by decide

def alg_uniformr8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w14) alg_w12) alg_w11) alg_w14) alg_w12) alg_w11) alg_w16)))
theorem alg_uniformr8_verified : alg_uniformr8 = true := by decide

def alg_uniformr9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w11) alg_w12) alg_w14) alg_w11) alg_w12) alg_w14)))
theorem alg_uniformr9_verified : alg_uniformr9 = true := by decide

def alg_shorterr0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16)))
theorem alg_shorterr0_verified : alg_shorterr0 = true := by decide

def alg_shorterr1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_shorterr1_verified : alg_shorterr1 = false := by decide

def alg_shorterr2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14)))
theorem alg_shorterr2_verified : alg_shorterr2 = true := by decide

def alg_shorterr3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w14) alg_w14) alg_w16) alg_w11) alg_w14) alg_w16) alg_w11) alg_w14)))
theorem alg_shorterr3_verified : alg_shorterr3 = true := by decide

def alg_shorterr4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w16) alg_w12) alg_w11) alg_w16) alg_w16) alg_w11) alg_w11)))
theorem alg_shorterr4_verified : alg_shorterr4 = false := by decide

def alg_shorterr5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w16) alg_w16) alg_w16)))
theorem alg_shorterr5_verified : alg_shorterr5 = false := by decide

def alg_shorterr6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w16) alg_w16)))
theorem alg_shorterr6_verified : alg_shorterr6 = false := by decide

def alg_shorterr7 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w14) alg_w16) alg_w16) alg_w14) alg_w11) alg_w16) alg_w14) alg_w11) alg_w16)))
theorem alg_shorterr7_verified : alg_shorterr7 = true := by decide

def alg_shorterr8 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w16) alg_w16) alg_w11) alg_w11) alg_w16)))
theorem alg_shorterr8_verified : alg_shorterr8 = false := by decide

def alg_shorterr9 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14)) (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w9 alg_w11) alg_w12) alg_w16) alg_w14) alg_w14) alg_w16) alg_w16) alg_w14) alg_w14)))
theorem alg_shorterr9_verified : alg_shorterr9 = false := by decide

def alg_a0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a0_verified : ObeliskDictionary.SignedWord.eqWord alg_a0 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a1_verified : ObeliskDictionary.SignedWord.eqWord alg_a1 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a2_verified : ObeliskDictionary.SignedWord.eqWord alg_a2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a3_verified : ObeliskDictionary.SignedWord.eqWord alg_a3 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a4_verified : ObeliskDictionary.SignedWord.eqWord alg_a4 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a5 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a5_verified : ObeliskDictionary.SignedWord.eqWord alg_a5 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_a6 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_a6_verified : ObeliskDictionary.SignedWord.eqWord alg_a6 (⟨fun (i : Fin 4) => ([true, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_trace0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a0) alg_a4) alg_a1) alg_a2) alg_a3) alg_a1) alg_a4) alg_a5) alg_a2) alg_a1) alg_a3) alg_a0) alg_a4) alg_a6) alg_a2) alg_a3) alg_a4) alg_a2) alg_a6) alg_a1) alg_a2) alg_a5) alg_a0) alg_a4) alg_a1) alg_a2) alg_a3) alg_a1) alg_a4) alg_a0))
theorem alg_trace0_verified : alg_trace0 = false := by decide

def alg_trace1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a2) alg_a1) alg_a1) alg_a2) alg_a2) alg_a3) alg_a5) alg_a3) alg_a1) alg_a4) alg_a2) alg_a1) alg_a3) alg_a6) alg_a2) alg_a0) alg_a4) alg_a2) alg_a6) alg_a4) alg_a3) alg_a1) alg_a2) alg_a5) alg_a0) alg_a4) alg_a1) alg_a2))
theorem alg_trace1_verified : alg_trace1 = false := by decide

def alg_trace2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a1) alg_a1) alg_a3) alg_a2) alg_a1) alg_a1) alg_a1) alg_a5) alg_a2) alg_a4) alg_a0) alg_a1) alg_a4) alg_a6) alg_a2) alg_a1) alg_a1) alg_a2) alg_a5) alg_a4) alg_a1) alg_a2) alg_a6) alg_a0) alg_a4) alg_a1) alg_a2) alg_a3) alg_a1) alg_a1))
theorem alg_trace2_verified : alg_trace2 = true := by decide

def alg_trace3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a0) alg_a0) alg_a4) alg_a1) alg_a2) alg_a3) alg_a1) alg_a4) alg_a6) alg_a2) alg_a1) alg_a3) alg_a5) alg_a2) alg_a1) alg_a0) alg_a1) alg_a2) alg_a6) alg_a0) alg_a3) alg_a1) alg_a2) alg_a5) alg_a4) alg_a1) alg_a3) alg_a2) alg_a1) alg_a4))
theorem alg_trace3_verified : alg_trace3 = true := by decide

def alg_trace4 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a1) alg_a1) alg_a1) alg_a1) alg_a2) alg_a4) alg_a1) alg_a1) alg_a4) alg_a4) alg_a6) alg_a1) alg_a3) alg_a5) alg_a5) alg_a0) alg_a4) alg_a1) alg_a6) alg_a1) alg_a4) alg_a0) alg_a3) alg_a1) alg_a2) alg_a4))
theorem alg_trace4_verified : alg_trace4 = false := by decide

def alg_trace5 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a1) alg_a1) alg_a1) alg_a1) alg_a2) alg_a4) alg_a1) alg_a5) alg_a2) alg_a3) alg_a0) alg_a1) alg_a1) alg_a3) alg_a4) alg_a2) alg_a6) alg_a4) alg_a1) alg_a2) alg_a0) alg_a4) alg_a1) alg_a5) alg_a1) alg_a4) alg_a6) alg_a4))
theorem alg_trace5_verified : alg_trace5 = true := by decide

def alg_trace6 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_plusI alg_a1) alg_a2) alg_a3) alg_a1) alg_a4) alg_a0) alg_a0) alg_a4) alg_a1) alg_a3) alg_a2) alg_a6) alg_a1) alg_a2) alg_a5) alg_a4) alg_a1) alg_a2) alg_a0) alg_a4) alg_a3) alg_a2) alg_a5) alg_a4) alg_a0) alg_a3) alg_a1) alg_a2) alg_a6) alg_a4))
theorem alg_trace6_verified : alg_trace6 = false := by decide

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 10) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_uniformr0 then 1 else 0), (if alg_uniformr1 then 1 else 0), (if alg_uniformr2 then 1 else 0), (if alg_uniformr3 then 1 else 0), (if alg_uniformr4 then 1 else 0), (if alg_uniformr5 then 1 else 0), (if alg_uniformr6 then 1 else 0), (if alg_uniformr7 then 1 else 0), (if alg_uniformr8 then 1 else 0), (if alg_uniformr9 then 1 else 0)]
def fq_0 (i : Fin 10) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_1 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_1 (x : Fin 10) (r : Fin 1) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_nat_list : List Nat := [(if alg_shorterr0 then 1 else 0), (if alg_shorterr1 then 1 else 0), (if alg_shorterr2 then 1 else 0), (if alg_shorterr3 then 1 else 0), (if alg_shorterr4 then 1 else 0), (if alg_shorterr5 then 1 else 0), (if alg_shorterr6 then 1 else 0), (if alg_shorterr7 then 1 else 0), (if alg_shorterr8 then 1 else 0), (if alg_shorterr9 then 1 else 0)]
def dtgt_1 (i : Fin 10) : Bool := (dtgt_1_nat_list.getD i.1 0) != 0
theorem j_1_derive_refuted : (∀ r : Fin 1, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨1, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨1, by decide⟩ := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 10) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_shorterr0 then 1 else 0), (if alg_shorterr1 then 1 else 0), (if alg_shorterr2 then 1 else 0), (if alg_shorterr3 then 1 else 0), (if alg_shorterr4 then 1 else 0), (if alg_shorterr5 then 1 else 0), (if alg_shorterr6 then 1 else 0), (if alg_shorterr7 then 1 else 0), (if alg_shorterr8 then 1 else 0), (if alg_shorterr9 then 1 else 0)]
def fq_2 (i : Fin 10) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 7) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false]
def fq_3 (i : Fin 7) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_4 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false]]
def dreads_4 (x : Fin 7) (r : Fin 1) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_nat_list : List Nat := [(if alg_trace0 then 1 else 0), (if alg_trace1 then 1 else 0), (if alg_trace2 then 1 else 0), (if alg_trace3 then 1 else 0), (if alg_trace4 then 1 else 0), (if alg_trace5 then 1 else 0), (if alg_trace6 then 1 else 0)]
def dtgt_4 (i : Fin 7) : Bool := (dtgt_4_nat_list.getD i.1 0) != 0
theorem j_4_derive_refuted : (∀ r : Fin 1, dreads_4 ⟨0, by decide⟩ r = dreads_4 ⟨2, by decide⟩ r) ∧ dtgt_4 ⟨0, by decide⟩ ≠ dtgt_4 ⟨2, by decide⟩ := by decide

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
#print axioms alg_uniformr0_verified
#print axioms alg_uniformr1_verified
#print axioms alg_uniformr2_verified
#print axioms alg_uniformr3_verified
#print axioms alg_uniformr4_verified
#print axioms alg_uniformr5_verified
#print axioms alg_uniformr6_verified
#print axioms alg_uniformr7_verified
#print axioms alg_uniformr8_verified
#print axioms alg_uniformr9_verified
#print axioms alg_shorterr0_verified
#print axioms alg_shorterr1_verified
#print axioms alg_shorterr2_verified
#print axioms alg_shorterr3_verified
#print axioms alg_shorterr4_verified
#print axioms alg_shorterr5_verified
#print axioms alg_shorterr6_verified
#print axioms alg_shorterr7_verified
#print axioms alg_shorterr8_verified
#print axioms alg_shorterr9_verified
#print axioms alg_a0_verified
#print axioms alg_a1_verified
#print axioms alg_a2_verified
#print axioms alg_a3_verified
#print axioms alg_a4_verified
#print axioms alg_a5_verified
#print axioms alg_a6_verified
#print axioms alg_trace0_verified
#print axioms alg_trace1_verified
#print axioms alg_trace2_verified
#print axioms alg_trace3_verified
#print axioms alg_trace4_verified
#print axioms alg_trace5_verified
#print axioms alg_trace6_verified
#print axioms j_0_force_checked
#print axioms j_1_derive_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_derive_refuted
end Cert_Return
