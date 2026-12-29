import ForceDictionary
set_option autoImplicit false
namespace Cert_WordCross
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_J : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_J_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_J) = [true, true] := by decide

def alg_yX : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_yX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yX) = [true, true] := by decide

def alg_yZ : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_yZ_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yZ) = [true, true] := by decide

def alg_yJ : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_yJ_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yJ) = [true, false] := by decide

def alg_aXp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_aXp_verified : ObeliskDictionary.SignedWord.eqWord alg_aXp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aXm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aXm_verified : ObeliskDictionary.SignedWord.eqWord alg_aXm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aXi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aXi_verified : ObeliskDictionary.SignedWord.eqWord alg_aXi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aXn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aXn_verified : ObeliskDictionary.SignedWord.eqWord alg_aXn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aZp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_aZp_verified : ObeliskDictionary.SignedWord.eqWord alg_aZp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aZm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aZm_verified : ObeliskDictionary.SignedWord.eqWord alg_aZm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aZi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aZi_verified : ObeliskDictionary.SignedWord.eqWord alg_aZi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aZn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aZn_verified : ObeliskDictionary.SignedWord.eqWord alg_aZn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aJp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_aJp_verified : ObeliskDictionary.SignedWord.eqWord alg_aJp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aJm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aJm_verified : ObeliskDictionary.SignedWord.eqWord alg_aJm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aJi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aJi_verified : ObeliskDictionary.SignedWord.eqWord alg_aJi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_aJn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_aJn_verified : ObeliskDictionary.SignedWord.eqWord alg_aJn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yXp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aXp)
theorem alg_yXp_verified : ObeliskDictionary.SignedWord.eqWord alg_yXp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lXp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_yXp)
theorem alg_lXp_verified : ObeliskDictionary.SignedWord.eqWord alg_lXp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rXp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXp (ObeliskDictionary.SignedWord.mul alg_yXp alg_aXp))
theorem alg_rXp_verified : ObeliskDictionary.SignedWord.eqWord alg_rXp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qXp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aXp)
theorem alg_qXp_verified : ObeliskDictionary.SignedWord.eqWord alg_qXp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yXm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aXm)
theorem alg_yXm_verified : ObeliskDictionary.SignedWord.eqWord alg_yXm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lXm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_yXm)
theorem alg_lXm_verified : ObeliskDictionary.SignedWord.eqWord alg_lXm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rXm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXm (ObeliskDictionary.SignedWord.mul alg_yXm alg_aXm))
theorem alg_rXm_verified : ObeliskDictionary.SignedWord.eqWord alg_rXm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qXm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXm alg_aXm)
theorem alg_qXm_verified : ObeliskDictionary.SignedWord.eqWord alg_qXm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yXi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aXi)
theorem alg_yXi_verified : ObeliskDictionary.SignedWord.eqWord alg_yXi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lXi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_yXi)
theorem alg_lXi_verified : ObeliskDictionary.SignedWord.eqWord alg_lXi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rXi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXi (ObeliskDictionary.SignedWord.mul alg_yXi alg_aXi))
theorem alg_rXi_verified : ObeliskDictionary.SignedWord.eqWord alg_rXi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qXi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXi alg_aXi)
theorem alg_qXi_verified : ObeliskDictionary.SignedWord.eqWord alg_qXi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yXn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aXn)
theorem alg_yXn_verified : ObeliskDictionary.SignedWord.eqWord alg_yXn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lXn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_yXn)
theorem alg_lXn_verified : ObeliskDictionary.SignedWord.eqWord alg_lXn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rXn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXn (ObeliskDictionary.SignedWord.mul alg_yXn alg_aXn))
theorem alg_rXn_verified : ObeliskDictionary.SignedWord.eqWord alg_rXn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qXn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXn alg_aXn)
theorem alg_qXn_verified : ObeliskDictionary.SignedWord.eqWord alg_qXn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yZp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aZp)
theorem alg_yZp_verified : ObeliskDictionary.SignedWord.eqWord alg_yZp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lZp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yZp)
theorem alg_lZp_verified : ObeliskDictionary.SignedWord.eqWord alg_lZp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rZp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yZp (ObeliskDictionary.SignedWord.mul alg_yZp alg_aZp))
theorem alg_rZp_verified : ObeliskDictionary.SignedWord.eqWord alg_rZp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aZp)
theorem alg_qZp_verified : ObeliskDictionary.SignedWord.eqWord alg_qZp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yZm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aZm)
theorem alg_yZm_verified : ObeliskDictionary.SignedWord.eqWord alg_yZm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lZm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yZm)
theorem alg_lZm_verified : ObeliskDictionary.SignedWord.eqWord alg_lZm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rZm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yZm (ObeliskDictionary.SignedWord.mul alg_yZm alg_aZm))
theorem alg_rZm_verified : ObeliskDictionary.SignedWord.eqWord alg_rZm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZm alg_aZm)
theorem alg_qZm_verified : ObeliskDictionary.SignedWord.eqWord alg_qZm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yZi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aZi)
theorem alg_yZi_verified : ObeliskDictionary.SignedWord.eqWord alg_yZi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lZi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yZi)
theorem alg_lZi_verified : ObeliskDictionary.SignedWord.eqWord alg_lZi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rZi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yZi (ObeliskDictionary.SignedWord.mul alg_yZi alg_aZi))
theorem alg_rZi_verified : ObeliskDictionary.SignedWord.eqWord alg_rZi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZi alg_aZi)
theorem alg_qZi_verified : ObeliskDictionary.SignedWord.eqWord alg_qZi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yZn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aZn)
theorem alg_yZn_verified : ObeliskDictionary.SignedWord.eqWord alg_yZn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lZn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yZn)
theorem alg_lZn_verified : ObeliskDictionary.SignedWord.eqWord alg_lZn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rZn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yZn (ObeliskDictionary.SignedWord.mul alg_yZn alg_aZn))
theorem alg_rZn_verified : ObeliskDictionary.SignedWord.eqWord alg_rZn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZn alg_aZn)
theorem alg_qZn_verified : ObeliskDictionary.SignedWord.eqWord alg_qZn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yJp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aJp)
theorem alg_yJp_verified : ObeliskDictionary.SignedWord.eqWord alg_yJp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lJp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yJp)
theorem alg_lJp_verified : ObeliskDictionary.SignedWord.eqWord alg_lJp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rJp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yJp (ObeliskDictionary.SignedWord.mul alg_yJp alg_aJp))
theorem alg_rJp_verified : ObeliskDictionary.SignedWord.eqWord alg_rJp (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qJp : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aJp alg_aJp)
theorem alg_qJp_verified : ObeliskDictionary.SignedWord.eqWord alg_qJp (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yJm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aJm)
theorem alg_yJm_verified : ObeliskDictionary.SignedWord.eqWord alg_yJm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lJm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yJm)
theorem alg_lJm_verified : ObeliskDictionary.SignedWord.eqWord alg_lJm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rJm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yJm (ObeliskDictionary.SignedWord.mul alg_yJm alg_aJm))
theorem alg_rJm_verified : ObeliskDictionary.SignedWord.eqWord alg_rJm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qJm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aJm alg_aJm)
theorem alg_qJm_verified : ObeliskDictionary.SignedWord.eqWord alg_qJm (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yJi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aJi)
theorem alg_yJi_verified : ObeliskDictionary.SignedWord.eqWord alg_yJi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lJi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yJi)
theorem alg_lJi_verified : ObeliskDictionary.SignedWord.eqWord alg_lJi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rJi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yJi (ObeliskDictionary.SignedWord.mul alg_yJi alg_aJi))
theorem alg_rJi_verified : ObeliskDictionary.SignedWord.eqWord alg_rJi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qJi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aJi alg_aJi)
theorem alg_qJi_verified : ObeliskDictionary.SignedWord.eqWord alg_qJi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yJn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_aJn)
theorem alg_yJn_verified : ObeliskDictionary.SignedWord.eqWord alg_yJn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_lJn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aXp alg_yJn)
theorem alg_lJn_verified : ObeliskDictionary.SignedWord.eqWord alg_lJn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rJn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yJn (ObeliskDictionary.SignedWord.mul alg_yJn alg_aJn))
theorem alg_rJn_verified : ObeliskDictionary.SignedWord.eqWord alg_rJn (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qJn : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aJn alg_aJn)
theorem alg_qJn_verified : ObeliskDictionary.SignedWord.eqWord alg_qJn (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_leftPlus : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_aZp alg_aJp)
theorem alg_leftPlus_verified : ObeliskDictionary.SignedWord.eqWord alg_leftPlus (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_rightPlus : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXp (ObeliskDictionary.SignedWord.mul alg_aJp alg_aXp))
theorem alg_rightPlus_verified : ObeliskDictionary.SignedWord.eqWord alg_rightPlus (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_fixedR : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXi (ObeliskDictionary.SignedWord.mul alg_yXp alg_aXi))
theorem alg_fixedR_verified : ObeliskDictionary.SignedWord.eqWord alg_fixedR (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_conjX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_aXp) alg_aZp) alg_aXp)
theorem alg_conjX_verified : ObeliskDictionary.SignedWord.eqWord alg_conjX (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_conjIX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_aXi) alg_aZp) alg_aXi)
theorem alg_conjIX_verified : ObeliskDictionary.SignedWord.eqWord alg_conjIX (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapLX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yXp alg_aZp)
theorem alg_swapLX_verified : ObeliskDictionary.SignedWord.eqWord alg_swapLX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapLZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yZp alg_aXp)
theorem alg_swapLZ_verified : ObeliskDictionary.SignedWord.eqWord alg_swapLZ (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapLJ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_yJp alg_aXp)
theorem alg_swapLJ_verified : ObeliskDictionary.SignedWord.eqWord alg_swapLJ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapRX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_yXp alg_aXp) alg_yXp)
theorem alg_swapRX_verified : ObeliskDictionary.SignedWord.eqWord alg_swapRX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapRZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_yZp alg_aZp) alg_yZp)
theorem alg_swapRZ_verified : ObeliskDictionary.SignedWord.eqWord alg_swapRZ (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_swapRJ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_yJp alg_aJp) alg_yJp)
theorem alg_swapRJ_verified : ObeliskDictionary.SignedWord.eqWord alg_swapRJ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def case_actors : List (ObeliskDictionary.SignedWord 1) := [alg_aXp, alg_aXm, alg_aXi, alg_aXn, alg_aZp, alg_aZm, alg_aZi, alg_aZn, alg_aJp, alg_aJm, alg_aJi, alg_aJn]

def case_prepared : List (ObeliskDictionary.SignedWord 1) := [alg_yXp, alg_yXm, alg_yXi, alg_yXn, alg_yZp, alg_yZm, alg_yZi, alg_yZn, alg_yJp, alg_yJm, alg_yJi, alg_yJn]

def case_left : List (ObeliskDictionary.SignedWord 1) := [alg_lXp, alg_lXm, alg_lXi, alg_lXn, alg_lZp, alg_lZm, alg_lZi, alg_lZn, alg_lJp, alg_lJm, alg_lJi, alg_lJn]

def case_right : List (ObeliskDictionary.SignedWord 1) := [alg_rXp, alg_rXm, alg_rXi, alg_rXn, alg_rZp, alg_rZm, alg_rZi, alg_rZn, alg_rJp, alg_rJm, alg_rJi, alg_rJn]

def case_squares : List (ObeliskDictionary.SignedWord 1) := [alg_qXp, alg_qXm, alg_qXi, alg_qXn, alg_qZp, alg_qZm, alg_qZi, alg_qZn, alg_qJp, alg_qJm, alg_qJi, alg_qJn]

def fw_0_list : List Nat := [0, 0, 0]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true]
def fq_0 (i : Fin 3) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0]
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false]
def fq_1 (i : Fin 3) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0]
def fw_2 (i : Fin 3) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true]
def fq_2 (i : Fin 3) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 0, 0]
def fw_3 (i : Fin 3) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true]
def fq_3 (i : Fin 3) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0]
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true, true]
def fq_4 (i : Fin 3) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 12) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 12) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 12) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 12) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0]
def fw_7 (i : Fin 12) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, false, false, true, true, false, false, false, false, true, true]
def fq_7 (i : Fin 12) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0]
def fw_8 (i : Fin 12) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, true, false, false, true, true, false, false, false, false, true, true]
def fq_8 (i : Fin 12) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_9_list : List Nat := [0, 1]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, true]
def fq_9 (i : Fin 2) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 1]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, true]
def fq_10 (i : Fin 2) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_11_list : List Nat := [0, 1]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true, false]
def fq_11 (i : Fin 2) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0, 1]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, false]
def fq_12 (i : Fin 2) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_13_list : List Nat := [0, 1, 0]
def fw_13 (i : Fin 3) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, false]
def fq_13 (i : Fin 3) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 1, 0]
def fw_14 (i : Fin 3) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, true, false]
def fq_14 (i : Fin 3) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_15_list : List Nat := [0, 0]
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true]
def fq_15 (i : Fin 2) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [0, 0, 0]
def fw_16 (i : Fin 3) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, true, true]
def fq_16 (i : Fin 3) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := [0, 0, 1]
def fw_17 (i : Fin 3) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, true]
def fq_17 (i : Fin 3) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 1]
def fw_18 (i : Fin 3) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, true]
def fq_18 (i : Fin 3) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

#print axioms modelD_valid
#print axioms alg_J_verified
#print axioms alg_yX_verified
#print axioms alg_yZ_verified
#print axioms alg_yJ_verified
#print axioms alg_aXp_verified
#print axioms alg_aXm_verified
#print axioms alg_aXi_verified
#print axioms alg_aXn_verified
#print axioms alg_aZp_verified
#print axioms alg_aZm_verified
#print axioms alg_aZi_verified
#print axioms alg_aZn_verified
#print axioms alg_aJp_verified
#print axioms alg_aJm_verified
#print axioms alg_aJi_verified
#print axioms alg_aJn_verified
#print axioms alg_yXp_verified
#print axioms alg_lXp_verified
#print axioms alg_rXp_verified
#print axioms alg_qXp_verified
#print axioms alg_yXm_verified
#print axioms alg_lXm_verified
#print axioms alg_rXm_verified
#print axioms alg_qXm_verified
#print axioms alg_yXi_verified
#print axioms alg_lXi_verified
#print axioms alg_rXi_verified
#print axioms alg_qXi_verified
#print axioms alg_yXn_verified
#print axioms alg_lXn_verified
#print axioms alg_rXn_verified
#print axioms alg_qXn_verified
#print axioms alg_yZp_verified
#print axioms alg_lZp_verified
#print axioms alg_rZp_verified
#print axioms alg_qZp_verified
#print axioms alg_yZm_verified
#print axioms alg_lZm_verified
#print axioms alg_rZm_verified
#print axioms alg_qZm_verified
#print axioms alg_yZi_verified
#print axioms alg_lZi_verified
#print axioms alg_rZi_verified
#print axioms alg_qZi_verified
#print axioms alg_yZn_verified
#print axioms alg_lZn_verified
#print axioms alg_rZn_verified
#print axioms alg_qZn_verified
#print axioms alg_yJp_verified
#print axioms alg_lJp_verified
#print axioms alg_rJp_verified
#print axioms alg_qJp_verified
#print axioms alg_yJm_verified
#print axioms alg_lJm_verified
#print axioms alg_rJm_verified
#print axioms alg_qJm_verified
#print axioms alg_yJi_verified
#print axioms alg_lJi_verified
#print axioms alg_rJi_verified
#print axioms alg_qJi_verified
#print axioms alg_yJn_verified
#print axioms alg_lJn_verified
#print axioms alg_rJn_verified
#print axioms alg_qJn_verified
#print axioms alg_leftPlus_verified
#print axioms alg_rightPlus_verified
#print axioms alg_fixedR_verified
#print axioms alg_conjX_verified
#print axioms alg_conjIX_verified
#print axioms alg_swapLX_verified
#print axioms alg_swapLZ_verified
#print axioms alg_swapLJ_verified
#print axioms alg_swapRX_verified
#print axioms alg_swapRZ_verified
#print axioms alg_swapRJ_verified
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
end Cert_WordCross
