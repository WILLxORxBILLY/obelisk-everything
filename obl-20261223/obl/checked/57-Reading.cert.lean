import ForceDictionary
set_option autoImplicit false
namespace Cert_Reading
open ObeliskFundamental

def alg_pX0 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pX0_verified : ObeliskDictionary.SignedWord.eqWord alg_pX0 (⟨fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pZ0 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pZ0_verified : ObeliskDictionary.SignedWord.eqWord alg_pZ0 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pX1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pX1_verified : ObeliskDictionary.SignedWord.eqWord alg_pX1 (⟨fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pZ1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pZ1_verified : ObeliskDictionary.SignedWord.eqWord alg_pZ1 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pX2 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pX2_verified : ObeliskDictionary.SignedWord.eqWord alg_pX2 (⟨fun (i : Fin 5) => ([false, false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pZ2 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pZ2_verified : ObeliskDictionary.SignedWord.eqWord alg_pZ2 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pX3 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pX3_verified : ObeliskDictionary.SignedWord.eqWord alg_pX3 (⟨fun (i : Fin 5) => ([false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pZ3 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pZ3_verified : ObeliskDictionary.SignedWord.eqWord alg_pZ3 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pX4 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pX4_verified : ObeliskDictionary.SignedWord.eqWord alg_pX4 (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_pZ4 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pZ4_verified : ObeliskDictionary.SignedWord.eqWord alg_pZ4 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e0 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e0_verified : ObeliskDictionary.SignedWord.eqWord alg_e0 (⟨fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e1_verified : ObeliskDictionary.SignedWord.eqWord alg_e1 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e2 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e2_verified : ObeliskDictionary.SignedWord.eqWord alg_e2 (⟨fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e3 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e3_verified : ObeliskDictionary.SignedWord.eqWord alg_e3 (⟨fun (i : Fin 5) => ([true, false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e4 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e4_verified : ObeliskDictionary.SignedWord.eqWord alg_e4 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e5 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e5_verified : ObeliskDictionary.SignedWord.eqWord alg_e5 (⟨fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e6 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e6_verified : ObeliskDictionary.SignedWord.eqWord alg_e6 (⟨fun (i : Fin 5) => ([false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_e7 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_e7_verified : ObeliskDictionary.SignedWord.eqWord alg_e7 (⟨fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_g3 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1)
theorem alg_g3_verified : ObeliskDictionary.SignedWord.eqWord alg_g3 (⟨fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_g35 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1) alg_e5)
theorem alg_g35_verified : ObeliskDictionary.SignedWord.eqWord alg_g35 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_g39 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_e0 alg_e1) alg_e2) alg_e5)
theorem alg_g39_verified : ObeliskDictionary.SignedWord.eqWord alg_g39 (⟨fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_g103 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_g39 alg_e6)
theorem alg_g103_verified : ObeliskDictionary.SignedWord.eqWord alg_g103 (⟨fun (i : Fin 5) => ([false, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_t32 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))) alg_g35) alg_g3)
theorem alg_t32_verified : ObeliskDictionary.SignedWord.eqWord alg_t32 (⟨fun (i : Fin 5) => ([true, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_d32 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_t32 (ObeliskDictionary.SignedWord.inv alg_e5))
theorem alg_d32_verified : ObeliskDictionary.SignedWord.eqWord alg_d32 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_x : ObeliskDictionary.SignedWord 5 := alg_g35
theorem alg_x_verified : ObeliskDictionary.SignedWord.eqWord alg_x (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_z : ObeliskDictionary.SignedWord 5 := alg_g103
theorem alg_z_verified : ObeliskDictionary.SignedWord.eqWord alg_z (⟨fun (i : Fin 5) => ([false, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_xr : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_xr_verified : ObeliskDictionary.SignedWord.eqWord alg_xr (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_zr : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_zr_verified : ObeliskDictionary.SignedWord.eqWord alg_zr (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_i1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_i1_verified : ObeliskDictionary.SignedWord.eqWord alg_i1 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_mi1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 5) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_mi1_verified : ObeliskDictionary.SignedWord.eqWord alg_mi1 (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_zm_x : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_zr alg_x)
theorem alg_zm_x_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_x (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s0a : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_xr)
theorem alg_s0a_verified : ObeliskDictionary.SignedWord.eqWord alg_s0a (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s0b : ObeliskDictionary.SignedWord 5 := alg_s0a
theorem alg_s0b_verified : ObeliskDictionary.SignedWord.eqWord alg_s0b (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s0c : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s0b)
theorem alg_s0c_verified : ObeliskDictionary.SignedWord.eqWord alg_s0c (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s0e : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_xr alg_x)
theorem alg_s0e_verified : ObeliskDictionary.SignedWord.eqWord alg_s0e (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s0p : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_s0c (ObeliskDictionary.SignedWord.inv alg_s0e))
theorem alg_s0p_verified : ObeliskDictionary.SignedWord.eqWord alg_s0p (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s1 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z alg_s0c) (ObeliskDictionary.SignedWord.inv alg_z))
theorem alg_s1_verified : ObeliskDictionary.SignedWord.eqWord alg_s1 (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s2a : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_s1)
theorem alg_s2a_verified : ObeliskDictionary.SignedWord.eqWord alg_s2a (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s2b : ObeliskDictionary.SignedWord 5 := alg_s2a
theorem alg_s2b_verified : ObeliskDictionary.SignedWord.eqWord alg_s2b (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s2c : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s2b)
theorem alg_s2c_verified : ObeliskDictionary.SignedWord.eqWord alg_s2c (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s2e : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_s1 alg_x)
theorem alg_s2e_verified : ObeliskDictionary.SignedWord.eqWord alg_s2e (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s2p : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_s2c (ObeliskDictionary.SignedWord.inv alg_s2e))
theorem alg_s2p_verified : ObeliskDictionary.SignedWord.eqWord alg_s2p (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_s3 : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z alg_s2c) (ObeliskDictionary.SignedWord.inv alg_z))
theorem alg_s3_verified : ObeliskDictionary.SignedWord.eqWord alg_s3 (⟨fun (i : Fin 5) => ([false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

def alg_sd : ObeliskDictionary.SignedWord 5 := (ObeliskDictionary.SignedWord.mul alg_s3 (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_sd_verified : ObeliskDictionary.SignedWord.eqWord alg_sd (⟨fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 5) => ([false, false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 5) = true := by decide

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
def fq_29_list : List Bool := [false]
def fq_29 (i : Fin 1) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [0]
def fw_30 (i : Fin 1) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false]
def fq_30 (i : Fin 1) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [0]
def fw_31 (i : Fin 1) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false]
def fq_31 (i : Fin 1) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_39_list : List Bool := [true]
def fq_39 (i : Fin 1) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_45_list : List Bool := [false]
def fq_45 (i : Fin 1) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_46_list : List Nat := [0]
def fw_46 (i : Fin 1) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false]
def fq_46 (i : Fin 1) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_49_list : List Bool := [false]
def fq_49 (i : Fin 1) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 0 fq_49 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_50_list : List Nat := [0]
def fw_50 (i : Fin 1) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [true]
def fq_50 (i : Fin 1) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 0 fq_50 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_51_list : List Nat := [0]
def fw_51 (i : Fin 1) : Nat := fw_51_list.getD i.1 0
def fq_51_list : List Bool := [false]
def fq_51 (i : Fin 1) : Bool := fq_51_list.getD i.1 false
theorem j_51_force_checked : ObeliskDictionary.evalForce fw_51 0 fq_51 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_52_list : List Nat := [0]
def fw_52 (i : Fin 1) : Nat := fw_52_list.getD i.1 0
def fq_52_list : List Bool := [false]
def fq_52 (i : Fin 1) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 0 fq_52 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_53_list : List Nat := [0]
def fw_53 (i : Fin 1) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [false]
def fq_53 (i : Fin 1) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 0 fq_53 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_54_list : List Nat := [0]
def fw_54 (i : Fin 1) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [false]
def fq_54 (i : Fin 1) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_55_list : List Nat := [0]
def fw_55 (i : Fin 1) : Nat := fw_55_list.getD i.1 0
def fq_55_list : List Bool := [false]
def fq_55 (i : Fin 1) : Bool := fq_55_list.getD i.1 false
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_56_list : List Nat := [0]
def fw_56 (i : Fin 1) : Nat := fw_56_list.getD i.1 0
def fq_56_list : List Bool := [false]
def fq_56 (i : Fin 1) : Bool := fq_56_list.getD i.1 false
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 0 fq_56 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_57_list : List Nat := [0]
def fw_57 (i : Fin 1) : Nat := fw_57_list.getD i.1 0
def fq_57_list : List Bool := [false]
def fq_57 (i : Fin 1) : Bool := fq_57_list.getD i.1 false
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 0 fq_57 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_58_list : List Nat := [0]
def fw_58 (i : Fin 1) : Nat := fw_58_list.getD i.1 0
def fq_58_list : List Bool := [false]
def fq_58 (i : Fin 1) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_59_list : List Nat := [0]
def fw_59 (i : Fin 1) : Nat := fw_59_list.getD i.1 0
def fq_59_list : List Bool := [false]
def fq_59 (i : Fin 1) : Bool := fq_59_list.getD i.1 false
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 0 fq_59 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_60_list : List Nat := [0]
def fw_60 (i : Fin 1) : Nat := fw_60_list.getD i.1 0
def fq_60_list : List Bool := [false]
def fq_60 (i : Fin 1) : Bool := fq_60_list.getD i.1 false
theorem j_60_force_checked : ObeliskDictionary.evalForce fw_60 0 fq_60 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_61_list : List Nat := [0]
def fw_61 (i : Fin 1) : Nat := fw_61_list.getD i.1 0
def fq_61_list : List Bool := [false]
def fq_61 (i : Fin 1) : Bool := fq_61_list.getD i.1 false
theorem j_61_force_checked : ObeliskDictionary.evalForce fw_61 0 fq_61 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_62_list : List Nat := [0]
def fw_62 (i : Fin 1) : Nat := fw_62_list.getD i.1 0
def fq_62_list : List Bool := [false]
def fq_62 (i : Fin 1) : Bool := fq_62_list.getD i.1 false
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 0 fq_62 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_65_list : List Bool := [false]
def fq_65 (i : Fin 1) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 0 fq_65 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_66_list : List Nat := [0]
def fw_66 (i : Fin 1) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [true]
def fq_66 (i : Fin 1) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 0 fq_66 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_67_list : List Nat := [0]
def fw_67 (i : Fin 1) : Nat := fw_67_list.getD i.1 0
def fq_67_list : List Bool := [false]
def fq_67 (i : Fin 1) : Bool := fq_67_list.getD i.1 false
theorem j_67_force_checked : ObeliskDictionary.evalForce fw_67 0 fq_67 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_68_list : List Nat := [0]
def fw_68 (i : Fin 1) : Nat := fw_68_list.getD i.1 0
def fq_68_list : List Bool := [false]
def fq_68 (i : Fin 1) : Bool := fq_68_list.getD i.1 false
theorem j_68_force_checked : ObeliskDictionary.evalForce fw_68 0 fq_68 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_69_list : List Nat := [0]
def fw_69 (i : Fin 1) : Nat := fw_69_list.getD i.1 0
def fq_69_list : List Bool := [false]
def fq_69 (i : Fin 1) : Bool := fq_69_list.getD i.1 false
theorem j_69_force_checked : ObeliskDictionary.evalForce fw_69 0 fq_69 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_70_list : List Nat := [0]
def fw_70 (i : Fin 1) : Nat := fw_70_list.getD i.1 0
def fq_70_list : List Bool := [false]
def fq_70 (i : Fin 1) : Bool := fq_70_list.getD i.1 false
theorem j_70_force_checked : ObeliskDictionary.evalForce fw_70 0 fq_70 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_71_list : List Nat := [0]
def fw_71 (i : Fin 1) : Nat := fw_71_list.getD i.1 0
def fq_71_list : List Bool := [false]
def fq_71 (i : Fin 1) : Bool := fq_71_list.getD i.1 false
theorem j_71_force_checked : ObeliskDictionary.evalForce fw_71 0 fq_71 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_72_list : List Nat := [0]
def fw_72 (i : Fin 1) : Nat := fw_72_list.getD i.1 0
def fq_72_list : List Bool := [false]
def fq_72 (i : Fin 1) : Bool := fq_72_list.getD i.1 false
theorem j_72_force_checked : ObeliskDictionary.evalForce fw_72 0 fq_72 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_73_list : List Nat := [0]
def fw_73 (i : Fin 1) : Nat := fw_73_list.getD i.1 0
def fq_73_list : List Bool := [false]
def fq_73 (i : Fin 1) : Bool := fq_73_list.getD i.1 false
theorem j_73_force_checked : ObeliskDictionary.evalForce fw_73 0 fq_73 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_74_list : List Nat := [0]
def fw_74 (i : Fin 1) : Nat := fw_74_list.getD i.1 0
def fq_74_list : List Bool := [false]
def fq_74 (i : Fin 1) : Bool := fq_74_list.getD i.1 false
theorem j_74_force_checked : ObeliskDictionary.evalForce fw_74 0 fq_74 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_84_list : List Bool := [false]
def fq_84 (i : Fin 1) : Bool := fq_84_list.getD i.1 false
theorem j_84_force_checked : ObeliskDictionary.evalForce fw_84 0 fq_84 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_85_list : List Nat := [0]
def fw_85 (i : Fin 1) : Nat := fw_85_list.getD i.1 0
def fq_85_list : List Bool := [false]
def fq_85 (i : Fin 1) : Bool := fq_85_list.getD i.1 false
theorem j_85_force_checked : ObeliskDictionary.evalForce fw_85 0 fq_85 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_86_list : List Nat := [0]
def fw_86 (i : Fin 1) : Nat := fw_86_list.getD i.1 0
def fq_86_list : List Bool := [false]
def fq_86 (i : Fin 1) : Bool := fq_86_list.getD i.1 false
theorem j_86_force_checked : ObeliskDictionary.evalForce fw_86 0 fq_86 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_87_list : List Nat := [0]
def fw_87 (i : Fin 1) : Nat := fw_87_list.getD i.1 0
def fq_87_list : List Bool := [false]
def fq_87 (i : Fin 1) : Bool := fq_87_list.getD i.1 false
theorem j_87_force_checked : ObeliskDictionary.evalForce fw_87 0 fq_87 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_88_list : List Nat := [0]
def fw_88 (i : Fin 1) : Nat := fw_88_list.getD i.1 0
def fq_88_list : List Bool := [false]
def fq_88 (i : Fin 1) : Bool := fq_88_list.getD i.1 false
theorem j_88_force_checked : ObeliskDictionary.evalForce fw_88 0 fq_88 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_89_list : List Nat := [0]
def fw_89 (i : Fin 1) : Nat := fw_89_list.getD i.1 0
def fq_89_list : List Bool := [false]
def fq_89 (i : Fin 1) : Bool := fq_89_list.getD i.1 false
theorem j_89_force_checked : ObeliskDictionary.evalForce fw_89 0 fq_89 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_90_list : List Nat := [0]
def fw_90 (i : Fin 1) : Nat := fw_90_list.getD i.1 0
def fq_90_list : List Bool := [false]
def fq_90 (i : Fin 1) : Bool := fq_90_list.getD i.1 false
theorem j_90_force_checked : ObeliskDictionary.evalForce fw_90 0 fq_90 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_91_list : List Nat := [0]
def fw_91 (i : Fin 1) : Nat := fw_91_list.getD i.1 0
def fq_91_list : List Bool := [false]
def fq_91 (i : Fin 1) : Bool := fq_91_list.getD i.1 false
theorem j_91_force_checked : ObeliskDictionary.evalForce fw_91 0 fq_91 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_92_list : List Nat := [0]
def fw_92 (i : Fin 1) : Nat := fw_92_list.getD i.1 0
def fq_92_list : List Bool := [false]
def fq_92 (i : Fin 1) : Bool := fq_92_list.getD i.1 false
theorem j_92_force_checked : ObeliskDictionary.evalForce fw_92 0 fq_92 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_93_list : List Nat := [0]
def fw_93 (i : Fin 1) : Nat := fw_93_list.getD i.1 0
def fq_93_list : List Bool := [false]
def fq_93 (i : Fin 1) : Bool := fq_93_list.getD i.1 false
theorem j_93_force_checked : ObeliskDictionary.evalForce fw_93 0 fq_93 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_94_list : List Nat := [0]
def fw_94 (i : Fin 1) : Nat := fw_94_list.getD i.1 0
def fq_94_list : List Bool := [false]
def fq_94 (i : Fin 1) : Bool := fq_94_list.getD i.1 false
theorem j_94_force_checked : ObeliskDictionary.evalForce fw_94 0 fq_94 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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

#print axioms alg_pX0_verified
#print axioms alg_pZ0_verified
#print axioms alg_pX1_verified
#print axioms alg_pZ1_verified
#print axioms alg_pX2_verified
#print axioms alg_pZ2_verified
#print axioms alg_pX3_verified
#print axioms alg_pZ3_verified
#print axioms alg_pX4_verified
#print axioms alg_pZ4_verified
#print axioms alg_e0_verified
#print axioms alg_e1_verified
#print axioms alg_e2_verified
#print axioms alg_e3_verified
#print axioms alg_e4_verified
#print axioms alg_e5_verified
#print axioms alg_e6_verified
#print axioms alg_e7_verified
#print axioms alg_g3_verified
#print axioms alg_g35_verified
#print axioms alg_g39_verified
#print axioms alg_g103_verified
#print axioms alg_t32_verified
#print axioms alg_d32_verified
#print axioms alg_x_verified
#print axioms alg_z_verified
#print axioms alg_xr_verified
#print axioms alg_zr_verified
#print axioms alg_i1_verified
#print axioms alg_mi1_verified
#print axioms alg_zm_x_verified
#print axioms alg_s0a_verified
#print axioms alg_s0b_verified
#print axioms alg_s0c_verified
#print axioms alg_s0e_verified
#print axioms alg_s0p_verified
#print axioms alg_s1_verified
#print axioms alg_s2a_verified
#print axioms alg_s2b_verified
#print axioms alg_s2c_verified
#print axioms alg_s2e_verified
#print axioms alg_s2p_verified
#print axioms alg_s3_verified
#print axioms alg_sd_verified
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
end Cert_Reading
