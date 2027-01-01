import ForceDictionary
set_option autoImplicit false
namespace Cert_Contact
open ObeliskFundamental

def alg_px1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_px1_verified : ObeliskDictionary.SignedWord.eqWord alg_px1 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_pz1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pz1_verified : ObeliskDictionary.SignedWord.eqWord alg_pz1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_px2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_px2_verified : ObeliskDictionary.SignedWord.eqWord alg_px2 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_pz2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pz2_verified : ObeliskDictionary.SignedWord.eqWord alg_pz2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_px3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_px3_verified : ObeliskDictionary.SignedWord.eqWord alg_px3 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_pz3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pz3_verified : ObeliskDictionary.SignedWord.eqWord alg_pz3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_px4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_px4_verified : ObeliskDictionary.SignedWord.eqWord alg_px4 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_pz4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_pz4_verified : ObeliskDictionary.SignedWord.eqWord alg_pz4 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_i1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_i1_verified : ObeliskDictionary.SignedWord.eqWord alg_i1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x_verified : ObeliskDictionary.SignedWord.eqWord alg_x (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_y_verified : ObeliskDictionary.SignedWord.eqWord alg_y (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lx : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x alg_y)
theorem alg_lx_verified : ObeliskDictionary.SignedWord.eqWord alg_lx (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0000_verified : ObeliskDictionary.SignedWord.eqWord alg_z0000 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0000_verified : ObeliskDictionary.SignedWord.eqWord alg_w0000 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0000 alg_w0000)
theorem alg_lz0000_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0000 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xr : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_xr_verified : ObeliskDictionary.SignedWord.eqWord alg_xr (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zr : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_zr_verified : ObeliskDictionary.SignedWord.eqWord alg_zr (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_mi1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_mi1_verified : ObeliskDictionary.SignedWord.eqWord alg_mi1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zm_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_zr alg_x)
theorem alg_zm_x_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_x (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_0a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_xr)
theorem alg_r0000_0a_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_0a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_0b : ObeliskDictionary.SignedWord 4 := alg_r0000_0a
theorem alg_r0000_0b_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_0b (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_0c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r0000_0b)
theorem alg_r0000_0c_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_0c (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e0000_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_xr alg_x)
theorem alg_e0000_0_verified : ObeliskDictionary.SignedWord.eqWord alg_e0000_0 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p0000_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r0000_0c (ObeliskDictionary.SignedWord.inv alg_e0000_0))
theorem alg_p0000_0_verified : ObeliskDictionary.SignedWord.eqWord alg_p0000_0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zm_z0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_zr alg_z0000)
theorem alg_zm_z0000_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_z0000 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_1a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_z0000) alg_r0000_0c)
theorem alg_r0000_1a_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_1a (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_1b : ObeliskDictionary.SignedWord 4 := alg_r0000_1a
theorem alg_r0000_1b_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_1b (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_1c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r0000_1b)
theorem alg_r0000_1c_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_1c (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e0000_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_z0000) alg_x)
theorem alg_e0000_1_verified : ObeliskDictionary.SignedWord.eqWord alg_e0000_1 (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p0000_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r0000_1c (ObeliskDictionary.SignedWord.inv alg_e0000_1))
theorem alg_p0000_1_verified : ObeliskDictionary.SignedWord.eqWord alg_p0000_1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_2a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_r0000_1c)
theorem alg_r0000_2a_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_2a (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_2b : ObeliskDictionary.SignedWord 4 := alg_r0000_2a
theorem alg_r0000_2b_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_2b (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_2c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r0000_2b)
theorem alg_r0000_2c_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_2c (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e0000_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_x) alg_z0000) alg_x)
theorem alg_e0000_2_verified : ObeliskDictionary.SignedWord.eqWord alg_e0000_2 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p0000_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r0000_2c (ObeliskDictionary.SignedWord.inv alg_e0000_2))
theorem alg_p0000_2_verified : ObeliskDictionary.SignedWord.eqWord alg_p0000_2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_3a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_z0000) alg_r0000_2c)
theorem alg_r0000_3a_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_3a (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_3b : ObeliskDictionary.SignedWord 4 := alg_r0000_3a
theorem alg_r0000_3b_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_3b (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r0000_3c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r0000_3b)
theorem alg_r0000_3c_verified : ObeliskDictionary.SignedWord.eqWord alg_r0000_3c (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e0000_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_z0000) alg_x) alg_z0000) alg_x)
theorem alg_e0000_3_verified : ObeliskDictionary.SignedWord.eqWord alg_e0000_3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p0000_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r0000_3c (ObeliskDictionary.SignedWord.inv alg_e0000_3))
theorem alg_p0000_3_verified : ObeliskDictionary.SignedWord.eqWord alg_p0000_3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_rd0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r0000_3c (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_rd0000_verified : ObeliskDictionary.SignedWord.eqWord alg_rd0000 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0000 alg_r0000_0c) (ObeliskDictionary.SignedWord.inv alg_z0000))
theorem alg_s0000_1_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_1 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_2a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_s0000_1)
theorem alg_s0000_2a_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_2a (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_2b : ObeliskDictionary.SignedWord 4 := alg_s0000_2a
theorem alg_s0000_2b_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_2b (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_2c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s0000_2b)
theorem alg_s0000_2c_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_2c (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sp0000_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s0000_2c (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_s0000_1 alg_x)))
theorem alg_sp0000_2_verified : ObeliskDictionary.SignedWord.eqWord alg_sp0000_2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0000 alg_s0000_2c) (ObeliskDictionary.SignedWord.inv alg_z0000))
theorem alg_s0000_3_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sd0000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s0000_3 (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_sd0000_verified : ObeliskDictionary.SignedWord.eqWord alg_sd0000 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0001_verified : ObeliskDictionary.SignedWord.eqWord alg_z0001 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0001_verified : ObeliskDictionary.SignedWord.eqWord alg_w0001 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0001 alg_w0001)
theorem alg_lz0001_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0001 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0010_verified : ObeliskDictionary.SignedWord.eqWord alg_z0010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0010_verified : ObeliskDictionary.SignedWord.eqWord alg_w0010 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0010 alg_w0010)
theorem alg_lz0010_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0011_verified : ObeliskDictionary.SignedWord.eqWord alg_z0011 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0011_verified : ObeliskDictionary.SignedWord.eqWord alg_w0011 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0011 alg_w0011)
theorem alg_lz0011_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0011 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011t : ObeliskDictionary.SignedWord 4 := alg_x
theorem alg_x_V0011t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0011 alg_x_V0011t) (ObeliskDictionary.SignedWord.inv alg_z0011))
theorem alg_x_V0011_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0011 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0011 alg_z0011)))
theorem alg_x_V0011k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0011 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0011 alg_w0011)))
theorem alg_x_V0011k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011_U0011t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0011)
theorem alg_x_V0011_U0011t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_U0011t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011_U0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0011_U0011t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0011_U0011_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_U0011 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011_U0011k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0011_U0011 alg_y)))
theorem alg_x_V0011_U0011k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_U0011k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011_U0011k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0011_U0011 alg_x)))
theorem alg_x_V0011_U0011k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_U0011k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U0011t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U0011t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U0011_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011 alg_y)))
theorem alg_x_U0011k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011 alg_x)))
theorem alg_x_U0011k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0011t : ObeliskDictionary.SignedWord 4 := alg_x_U0011
theorem alg_x_U0011_V0011t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0011t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0011 alg_x_U0011_V0011t) (ObeliskDictionary.SignedWord.inv alg_z0011))
theorem alg_x_U0011_V0011_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0011 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0011k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0011 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0011 alg_z0011)))
theorem alg_x_U0011_V0011k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0011k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0011k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0011 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0011 alg_w0011)))
theorem alg_x_U0011_V0011k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0011k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0011_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0011_U0011 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V0011))
theorem alg_q0011_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q0011_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0100_verified : ObeliskDictionary.SignedWord.eqWord alg_z0100 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0100_verified : ObeliskDictionary.SignedWord.eqWord alg_w0100 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0100 alg_w0100)
theorem alg_lz0100_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0100 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0101_verified : ObeliskDictionary.SignedWord.eqWord alg_z0101 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0101_verified : ObeliskDictionary.SignedWord.eqWord alg_w0101 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0101 alg_w0101)
theorem alg_lz0101_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0101 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0101 alg_x)
theorem alg_x_V0101t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101t (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0101 alg_x_V0101t) (ObeliskDictionary.SignedWord.inv alg_z0101))
theorem alg_x_V0101_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0101 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0101 alg_w0101)))
theorem alg_x_V0101k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0101 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0101 alg_z0101)))
theorem alg_x_V0101k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101_U0101t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0101)
theorem alg_x_V0101_U0101t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_U0101t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101_U0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0101_U0101t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0101_U0101_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_U0101 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101_U0101k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0101) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0101_U0101 alg_y)))
theorem alg_x_V0101_U0101k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_U0101k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101_U0101k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V0101) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0101_U0101 alg_x)))
theorem alg_x_V0101_U0101k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_U0101k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0101t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0101 alg_x_U0011)
theorem alg_x_U0011_V0101t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0101t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0101 alg_x_U0011_V0101t) (ObeliskDictionary.SignedWord.inv alg_z0101))
theorem alg_x_U0011_V0101_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0101 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0101k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0101 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0101 alg_w0101)))
theorem alg_x_U0011_V0101k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0101k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0101k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0101 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0101 alg_z0101)))
theorem alg_x_U0011_V0101k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0101k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0101_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0101_U0101 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V0101))
theorem alg_q0101_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q0101_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110)
theorem alg_lz0110_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_d0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_lz0110)
theorem alg_d0110_verified : ObeliskDictionary.SignedWord.eqWord alg_d0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_o0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_x)
theorem alg_x_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_x_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_x_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0110 alg_w0110)))
theorem alg_x_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0110 alg_z0110)))
theorem alg_x_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0110)
theorem alg_x_V0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_U0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_U0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0110_U0110 alg_y)))
theorem alg_x_V0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V0110_U0110 alg_x)))
theorem alg_x_V0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_x_U0011)
theorem alg_x_U0011_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_x_U0011_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_x_U0011_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0110 alg_w0110)))
theorem alg_x_U0011_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V0110 alg_z0110)))
theorem alg_x_U0011_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0110_U0110 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V0110))
theorem alg_q0110_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_y)
theorem alg_y_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_y_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V0110 alg_w0110)))
theorem alg_y_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V0110 alg_z0110)))
theorem alg_y_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y_V0110)
theorem alg_y_V0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_U0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_V0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_U0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V0110_U0110 alg_y)))
theorem alg_y_V0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_y_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V0110_U0110 alg_x)))
theorem alg_y_V0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y)
theorem alg_y_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110 alg_y)))
theorem alg_y_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110 alg_x)))
theorem alg_y_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_y_U0110)
theorem alg_y_U0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y_U0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_y_U0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110_V0110 alg_w0110)))
theorem alg_y_U0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_y_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110_V0110 alg_z0110)))
theorem alg_y_U0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_y : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_y_V0110_U0110 (ObeliskDictionary.SignedWord.inv alg_y_U0110_V0110))
theorem alg_q0110_y_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_y (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_z0110)
theorem alg_z0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_z0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_V0110 alg_w0110)))
theorem alg_z0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_z0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_V0110 alg_z0110)))
theorem alg_z0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z0110_V0110)
theorem alg_z0110_V0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_U0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110_V0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z0110_V0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_U0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_V0110_U0110 alg_y)))
theorem alg_z0110_V0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_z0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_V0110_U0110 alg_x)))
theorem alg_z0110_V0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z0110)
theorem alg_z0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_U0110 alg_y)))
theorem alg_z0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_z0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_U0110 alg_x)))
theorem alg_z0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_z0110_U0110)
theorem alg_z0110_U0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_V0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110_U0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_z0110_U0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_V0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_U0110_V0110 alg_w0110)))
theorem alg_z0110_U0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_z0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z0110_U0110_V0110 alg_z0110)))
theorem alg_z0110_U0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_z0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0110_V0110_U0110 (ObeliskDictionary.SignedWord.inv alg_z0110_U0110_V0110))
theorem alg_q0110_z0110_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_z0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_w0110)
theorem alg_w0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_w0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_V0110 alg_w0110)))
theorem alg_w0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_w0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_V0110 alg_z0110)))
theorem alg_w0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w0110_V0110)
theorem alg_w0110_V0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_U0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110_V0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w0110_V0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_U0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_V0110_U0110 alg_y)))
theorem alg_w0110_V0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_w0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_V0110_U0110 alg_x)))
theorem alg_w0110_V0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w0110)
theorem alg_w0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_U0110 alg_y)))
theorem alg_w0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_w0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_U0110 alg_x)))
theorem alg_w0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_w0110_U0110)
theorem alg_w0110_U0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_V0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110_U0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_w0110_U0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_V0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_U0110_V0110 alg_w0110)))
theorem alg_w0110_U0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_w0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w0110_U0110_V0110 alg_z0110)))
theorem alg_w0110_U0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_w0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w0110_V0110_U0110 (ObeliskDictionary.SignedWord.inv alg_w0110_U0110_V0110))
theorem alg_q0110_w0110_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_w0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_o0110)
theorem alg_o0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_o0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_V0110 alg_w0110)))
theorem alg_o0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_o0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_V0110 alg_z0110)))
theorem alg_o0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_U0110t : ObeliskDictionary.SignedWord 4 := alg_o0110_V0110
theorem alg_o0110_V0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_U0110t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110_V0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o0110_V0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_U0110 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_V0110_U0110 alg_x)))
theorem alg_o0110_V0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_o0110_V0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_V0110_U0110 alg_y)))
theorem alg_o0110_V0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110t : ObeliskDictionary.SignedWord 4 := alg_o0110
theorem alg_o0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110t (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110 alg_x)))
theorem alg_o0110_U0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_o0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110 alg_y)))
theorem alg_o0110_U0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_o0110_U0110)
theorem alg_o0110_U0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V0110t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110_U0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_o0110_U0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V0110 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V0110k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110_V0110 alg_w0110)))
theorem alg_o0110_U0110_V0110k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V0110k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V0110k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0110 alg_o0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110_V0110 alg_z0110)))
theorem alg_o0110_U0110_V0110k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V0110k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_o0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_o0110_V0110_U0110 (ObeliskDictionary.SignedWord.inv alg_o0110_U0110_V0110))
theorem alg_q0110_o0110_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_o0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z0111_verified : ObeliskDictionary.SignedWord.eqWord alg_z0111 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w0111_verified : ObeliskDictionary.SignedWord.eqWord alg_w0111 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz0111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0111 alg_w0111)
theorem alg_lz0111_verified : ObeliskDictionary.SignedWord.eqWord alg_lz0111 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1000_verified : ObeliskDictionary.SignedWord.eqWord alg_z1000 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1000_verified : ObeliskDictionary.SignedWord.eqWord alg_w1000 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1000 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1000 alg_w1000)
theorem alg_lz1000_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1000 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001)
theorem alg_lz1001_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_d1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_lz1001)
theorem alg_d1001_verified : ObeliskDictionary.SignedWord.eqWord alg_d1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_o1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_x)
theorem alg_x_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_x_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_x_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1001 alg_w1001)))
theorem alg_x_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1001 alg_z1001)))
theorem alg_x_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1001)
theorem alg_x_V1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_U1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_U1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1001_U1001 alg_y)))
theorem alg_x_V1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1001_U1001 alg_x)))
theorem alg_x_V1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_x_U0011)
theorem alg_x_U0011_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_x_U0011_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_x_U0011_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1001 alg_w1001)))
theorem alg_x_U0011_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1001 alg_z1001)))
theorem alg_x_U0011_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1001_U1001 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V1001))
theorem alg_q1001_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_y)
theorem alg_y_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_y_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V1001 alg_w1001)))
theorem alg_y_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_y) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V1001 alg_z1001)))
theorem alg_y_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y_V1001)
theorem alg_y_V1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_U1001t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_V1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_U1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V1001_U1001 alg_y)))
theorem alg_y_V1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_y_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_V1001_U1001 alg_x)))
theorem alg_y_V1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_y_U0110)
theorem alg_y_U0110_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V1001t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y_U0110_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_y_U0110_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110_V1001 alg_w1001)))
theorem alg_y_U0110_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_y_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_y_U0110_V1001 alg_z1001)))
theorem alg_y_U0110_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_y : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_y_V1001_U1001 (ObeliskDictionary.SignedWord.inv alg_y_U0110_V1001))
theorem alg_q1001_y_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_y (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_z1001)
theorem alg_z1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_z1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_V1001 alg_w1001)))
theorem alg_z1001_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_z1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_V1001 alg_z1001)))
theorem alg_z1001_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z1001_V1001)
theorem alg_z1001_V1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_U1001t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001_V1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z1001_V1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_U1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_V1001_U1001 alg_y)))
theorem alg_z1001_V1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_z1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_V1001_U1001 alg_x)))
theorem alg_z1001_V1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z1001)
theorem alg_z1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_U1001 alg_y)))
theorem alg_z1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_z1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_U1001 alg_x)))
theorem alg_z1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_z1001_U1001)
theorem alg_z1001_U1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_V1001t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001_U1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_z1001_U1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_V1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001_U1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_U1001_V1001 alg_w1001)))
theorem alg_z1001_U1001_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_z1001_U1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_z1001_U1001_V1001 alg_z1001)))
theorem alg_z1001_U1001_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_z1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1001_V1001_U1001 (ObeliskDictionary.SignedWord.inv alg_z1001_U1001_V1001))
theorem alg_q1001_z1001_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_z1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_w1001)
theorem alg_w1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_w1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_V1001 alg_w1001)))
theorem alg_w1001_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_w1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_V1001 alg_z1001)))
theorem alg_w1001_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w1001_V1001)
theorem alg_w1001_V1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_U1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001_V1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w1001_V1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_U1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_V1001_U1001 alg_y)))
theorem alg_w1001_V1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_w1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_V1001_U1001 alg_x)))
theorem alg_w1001_V1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w1001)
theorem alg_w1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_U1001 alg_y)))
theorem alg_w1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_w1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_U1001 alg_x)))
theorem alg_w1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_w1001_U1001)
theorem alg_w1001_U1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_V1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001_U1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_w1001_U1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_V1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001_U1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_U1001_V1001 alg_w1001)))
theorem alg_w1001_U1001_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_w1001_U1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_w1001_U1001_V1001 alg_z1001)))
theorem alg_w1001_U1001_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_w1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w1001_V1001_U1001 (ObeliskDictionary.SignedWord.inv alg_w1001_U1001_V1001))
theorem alg_q1001_w1001_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_w1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_o1001)
theorem alg_o1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_o1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o1001_V1001 alg_w1001)))
theorem alg_o1001_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_o1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o1001_V1001 alg_z1001)))
theorem alg_o1001_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_U1001t : ObeliskDictionary.SignedWord 4 := alg_o1001_V1001
theorem alg_o1001_V1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_U1001t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o1001_V1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o1001_V1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_U1001 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_U1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o1001_V1001_U1001 alg_x)))
theorem alg_o1001_V1001_U1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_U1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_U1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_o1001_V1001) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o1001_V1001_U1001 alg_y)))
theorem alg_o1001_V1001_U1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_U1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_o0110_U0110)
theorem alg_o0110_U0110_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V1001t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o0110_U0110_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_o0110_U0110_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V1001 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V1001k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110_V1001 alg_w1001)))
theorem alg_o0110_U0110_V1001k0_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V1001k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V1001k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1001 alg_o0110_U0110) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_o0110_U0110_V1001 alg_z1001)))
theorem alg_o0110_U0110_V1001k1_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V1001k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_o1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_o1001_V1001_U1001 (ObeliskDictionary.SignedWord.inv alg_o0110_U0110_V1001))
theorem alg_q1001_o1001_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_o1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1010_verified : ObeliskDictionary.SignedWord.eqWord alg_z1010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1010_verified : ObeliskDictionary.SignedWord.eqWord alg_w1010 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1010 alg_w1010)
theorem alg_lz1010_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1010 alg_x)
theorem alg_x_V1010t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010t (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1010 alg_x_V1010t) (ObeliskDictionary.SignedWord.inv alg_z1010))
theorem alg_x_V1010_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1010 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1010 alg_w1010)))
theorem alg_x_V1010k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1010 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1010 alg_z1010)))
theorem alg_x_V1010k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010_U1010t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1010)
theorem alg_x_V1010_U1010t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_U1010t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010_U1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1010_U1010t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1010_U1010_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_U1010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010_U1010k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1010) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1010_U1010 alg_y)))
theorem alg_x_V1010_U1010k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_U1010k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010_U1010k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V1010) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1010_U1010 alg_x)))
theorem alg_x_V1010_U1010k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_U1010k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1010t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1010 alg_x_U0011)
theorem alg_x_U0011_V1010t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1010t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1010 alg_x_U0011_V1010t) (ObeliskDictionary.SignedWord.inv alg_z1010))
theorem alg_x_U0011_V1010_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1010 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1010k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1010 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1010 alg_w1010)))
theorem alg_x_U0011_V1010k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1010k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1010k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1010 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1010 alg_z1010)))
theorem alg_x_U0011_V1010k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1010k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1010_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1010_U1010 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V1010))
theorem alg_q1010_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q1010_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1011_verified : ObeliskDictionary.SignedWord.eqWord alg_z1011 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1011_verified : ObeliskDictionary.SignedWord.eqWord alg_w1011 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1011 alg_w1011)
theorem alg_lz1011_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1011 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1100_verified : ObeliskDictionary.SignedWord.eqWord alg_z1100 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1100_verified : ObeliskDictionary.SignedWord.eqWord alg_w1100 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1100 alg_w1100)
theorem alg_lz1100_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1100 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100t : ObeliskDictionary.SignedWord 4 := alg_x
theorem alg_x_V1100t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1100 alg_x_V1100t) (ObeliskDictionary.SignedWord.inv alg_z1100))
theorem alg_x_V1100_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1100 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1100 alg_z1100)))
theorem alg_x_V1100k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1100 alg_x) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1100 alg_w1100)))
theorem alg_x_V1100k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100_U1100t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1100)
theorem alg_x_V1100_U1100t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_U1100t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100_U1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1100_U1100t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1100_U1100_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_U1100 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100_U1100k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1100) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1100_U1100 alg_y)))
theorem alg_x_V1100_U1100k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_U1100k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100_U1100k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_y alg_x_V1100) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_V1100_U1100 alg_x)))
theorem alg_x_V1100_U1100k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_U1100k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1100t : ObeliskDictionary.SignedWord 4 := alg_x_U0011
theorem alg_x_U0011_V1100t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1100t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1100 alg_x_U0011_V1100t) (ObeliskDictionary.SignedWord.inv alg_z1100))
theorem alg_x_U0011_V1100_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1100 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1100k0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1100 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1100 alg_z1100)))
theorem alg_x_U0011_V1100k0_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1100k0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V1100k1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1100 alg_x_U0011) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_x_U0011_V1100 alg_w1100)))
theorem alg_x_U0011_V1100k1_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V1100k1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1100_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1100_U1100 (ObeliskDictionary.SignedWord.inv alg_x_U0011_V1100))
theorem alg_q1100_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q1100_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1101_verified : ObeliskDictionary.SignedWord.eqWord alg_z1101 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1101_verified : ObeliskDictionary.SignedWord.eqWord alg_w1101 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1101 alg_w1101)
theorem alg_lz1101_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1101 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1110_verified : ObeliskDictionary.SignedWord.eqWord alg_z1110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1110_verified : ObeliskDictionary.SignedWord.eqWord alg_w1110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1110 alg_w1110)
theorem alg_lz1110_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z1111_verified : ObeliskDictionary.SignedWord.eqWord alg_z1111 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w1111_verified : ObeliskDictionary.SignedWord.eqWord alg_w1111 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lz1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1111 alg_w1111)
theorem alg_lz1111_verified : ObeliskDictionary.SignedWord.eqWord alg_lz1111 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zm_z1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_zr alg_z1111)
theorem alg_zm_z1111_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_z1111 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_1a : ObeliskDictionary.SignedWord 4 := alg_r0000_0c
theorem alg_r1111_1a_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_1a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_1b : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_z1111) alg_r1111_1a)
theorem alg_r1111_1b_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_1b (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_1c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r1111_1b)
theorem alg_r1111_1c_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_1c (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e1111_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_z1111) alg_x) alg_zr)
theorem alg_e1111_1_verified : ObeliskDictionary.SignedWord.eqWord alg_e1111_1 (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p1111_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r1111_1c (ObeliskDictionary.SignedWord.inv alg_e1111_1))
theorem alg_p1111_1_verified : ObeliskDictionary.SignedWord.eqWord alg_p1111_1 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_2a : ObeliskDictionary.SignedWord 4 := alg_r1111_1c
theorem alg_r1111_2a_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_2a (⟨fun (i : Fin 4) => ([false, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_2b : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_x) alg_r1111_2a)
theorem alg_r1111_2b_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_2b (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_2c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r1111_2b)
theorem alg_r1111_2c_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_2c (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e1111_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_x) alg_z1111) alg_zr) alg_x) alg_zr)
theorem alg_e1111_2_verified : ObeliskDictionary.SignedWord.eqWord alg_e1111_2 (⟨fun (i : Fin 4) => ([true, true, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p1111_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r1111_2c (ObeliskDictionary.SignedWord.inv alg_e1111_2))
theorem alg_p1111_2_verified : ObeliskDictionary.SignedWord.eqWord alg_p1111_2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_3a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_z1111) alg_r1111_2c)
theorem alg_r1111_3a_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_3a (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_3b : ObeliskDictionary.SignedWord 4 := alg_r1111_3a
theorem alg_r1111_3b_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_3b (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_3c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r1111_3b)
theorem alg_r1111_3c_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_3c (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e1111_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_xr alg_z1111) alg_x) alg_zr) alg_z1111) alg_zr) alg_x) alg_zr) alg_zr)
theorem alg_e1111_3_verified : ObeliskDictionary.SignedWord.eqWord alg_e1111_3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p1111_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r1111_3c (ObeliskDictionary.SignedWord.inv alg_e1111_3))
theorem alg_p1111_3_verified : ObeliskDictionary.SignedWord.eqWord alg_p1111_3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_rd1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r1111_3c (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_rd1111_verified : ObeliskDictionary.SignedWord.eqWord alg_rd1111 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1111 alg_r0000_0c) (ObeliskDictionary.SignedWord.inv alg_z1111))
theorem alg_s1111_1_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_1 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_2a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_s1111_1)
theorem alg_s1111_2a_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_2a (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_2b : ObeliskDictionary.SignedWord 4 := alg_s1111_2a
theorem alg_s1111_2b_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_2b (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_2c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s1111_2b)
theorem alg_s1111_2c_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_2c (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sp1111_2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s1111_2c (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_s1111_1 alg_x)))
theorem alg_sp1111_2_verified : ObeliskDictionary.SignedWord.eqWord alg_sp1111_2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1111 alg_s1111_2c) (ObeliskDictionary.SignedWord.inv alg_z1111))
theorem alg_s1111_3_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sd1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s1111_3 (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_sd1111_verified : ObeliskDictionary.SignedWord.eqWord alg_sd1111 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xm : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_xm_verified : ObeliskDictionary.SignedWord.eqWord alg_xm (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zm_xm : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_zr alg_xm)
theorem alg_zm_xm_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_xm (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m0a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_xm) alg_xr)
theorem alg_m0a_verified : ObeliskDictionary.SignedWord.eqWord alg_m0a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m0b : ObeliskDictionary.SignedWord 4 := alg_m0a
theorem alg_m0b_verified : ObeliskDictionary.SignedWord.eqWord alg_m0b (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m0c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_m0b)
theorem alg_m0c_verified : ObeliskDictionary.SignedWord.eqWord alg_m0c (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_mp0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_m0c (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_xr alg_xm)))
theorem alg_mp0_verified : ObeliskDictionary.SignedWord.eqWord alg_mp0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1111 alg_m0c) (ObeliskDictionary.SignedWord.inv alg_z1111))
theorem alg_m1_verified : ObeliskDictionary.SignedWord.eqWord alg_m1 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m2a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_xm) alg_m1)
theorem alg_m2a_verified : ObeliskDictionary.SignedWord.eqWord alg_m2a (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m2b : ObeliskDictionary.SignedWord 4 := alg_m2a
theorem alg_m2b_verified : ObeliskDictionary.SignedWord.eqWord alg_m2b (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m2c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_m2b)
theorem alg_m2c_verified : ObeliskDictionary.SignedWord.eqWord alg_m2c (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_mp2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_m2c (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_m1 alg_xm)))
theorem alg_mp2_verified : ObeliskDictionary.SignedWord.eqWord alg_mp2 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_m3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1111 alg_m2c) (ObeliskDictionary.SignedWord.inv alg_z1111))
theorem alg_m3_verified : ObeliskDictionary.SignedWord.eqWord alg_m3 (⟨fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_md : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_m3 (ObeliskDictionary.SignedWord.inv alg_xr))
theorem alg_md_verified : ObeliskDictionary.SignedWord.eqWord alg_md (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_g1_verified : ObeliskDictionary.SignedWord.eqWord alg_g1 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_g2_verified : ObeliskDictionary.SignedWord.eqWord alg_g2 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_g3_verified : ObeliskDictionary.SignedWord.eqWord alg_g3 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g4 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_g4_verified : ObeliskDictionary.SignedWord.eqWord alg_g4 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l12 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_g1 alg_g2)
theorem alg_l12_verified : ObeliskDictionary.SignedWord.eqWord alg_l12 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l34 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_g3 alg_g4)
theorem alg_l34_verified : ObeliskDictionary.SignedWord.eqWord alg_l34 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g2r : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_g2 alg_g1)
theorem alg_g2r_verified : ObeliskDictionary.SignedWord.eqWord alg_g2r (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_g4r : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_g4 alg_g3)
theorem alg_g4r_verified : ObeliskDictionary.SignedWord.eqWord alg_g4r (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_b : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_b_verified : ObeliskDictionary.SignedWord.eqWord alg_b (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_xb : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_x) alg_b)
theorem alg_xb_verified : ObeliskDictionary.SignedWord.eqWord alg_xb (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_yb : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_y) alg_b)
theorem alg_yb_verified : ObeliskDictionary.SignedWord.eqWord alg_yb (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_lb : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_xb alg_yb)
theorem alg_lb_verified : ObeliskDictionary.SignedWord.eqWord alg_lb (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_b2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_b2_verified : ObeliskDictionary.SignedWord.eqWord alg_b2 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_x) alg_b2)
theorem alg_x2_verified : ObeliskDictionary.SignedWord.eqWord alg_x2 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_l2 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x2 alg_y)
theorem alg_l2_verified : ObeliskDictionary.SignedWord.eqWord alg_l2 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_b3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 4) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_b3_verified : ObeliskDictionary.SignedWord.eqWord alg_b3 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_x) alg_b3)
theorem alg_x3_verified : ObeliskDictionary.SignedWord.eqWord alg_x3 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_x3) alg_y)
theorem alg_y3_verified : ObeliskDictionary.SignedWord.eqWord alg_y3 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w3 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_z0000) alg_w0000)
theorem alg_w3_verified : ObeliskDictionary.SignedWord.eqWord alg_w3 (⟨fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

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
def fq_2_list : List Bool := [true]
def fq_2 (i : Fin 1) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false]
def fq_3 (i : Fin 1) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_8_list : List Bool := [false]
def fq_8 (i : Fin 1) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false]
def fq_9 (i : Fin 1) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false]
def fq_10 (i : Fin 1) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0]
def fw_11 (i : Fin 1) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true]
def fq_11 (i : Fin 1) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false]
def fq_12 (i : Fin 1) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false]
def fq_13 (i : Fin 1) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_16_list : List Bool := [false]
def fq_16 (i : Fin 1) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_19_list : List Bool := [true]
def fq_19 (i : Fin 1) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_22_list : List Bool := [false]
def fq_22 (i : Fin 1) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0]
def fw_23 (i : Fin 1) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false]
def fq_23 (i : Fin 1) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_26_list : List Bool := [false]
def fq_26 (i : Fin 1) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0]
def fw_27 (i : Fin 1) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false]
def fq_27 (i : Fin 1) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0]
def fw_28 (i : Fin 1) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false]
def fq_28 (i : Fin 1) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_32_list : List Bool := [true]
def fq_32 (i : Fin 1) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_33_list : List Nat := [0]
def fw_33 (i : Fin 1) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false]
def fq_33 (i : Fin 1) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0]
def fw_34 (i : Fin 1) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [true]
def fq_34 (i : Fin 1) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_45_list : List Bool := [true]
def fq_45 (i : Fin 1) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_48_list : List Bool := [false]
def fq_48 (i : Fin 1) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 0 fq_48 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_49_list : List Nat := [0]
def fw_49 (i : Fin 1) : Nat := fw_49_list.getD i.1 0
def fq_49_list : List Bool := [false]
def fq_49 (i : Fin 1) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 0 fq_49 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_50_list : List Nat := [0]
def fw_50 (i : Fin 1) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [false]
def fq_50 (i : Fin 1) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 0 fq_50 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_58_list : List Bool := [true]
def fq_58 (i : Fin 1) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_59_list : List Nat := [0]
def fw_59 (i : Fin 1) : Nat := fw_59_list.getD i.1 0
def fq_59_list : List Bool := [false]
def fq_59 (i : Fin 1) : Bool := fq_59_list.getD i.1 false
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 0 fq_59 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_60_list : List Nat := [0]
def fw_60 (i : Fin 1) : Nat := fw_60_list.getD i.1 0
def fq_60_list : List Bool := [true]
def fq_60 (i : Fin 1) : Bool := fq_60_list.getD i.1 false
theorem j_60_force_checked : ObeliskDictionary.evalForce fw_60 0 fq_60 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_63_list : List Bool := [false]
def fq_63 (i : Fin 1) : Bool := fq_63_list.getD i.1 false
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 0 fq_63 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_64_list : List Nat := [0]
def fw_64 (i : Fin 1) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [false]
def fq_64 (i : Fin 1) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 0 fq_64 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_65_list : List Nat := [0]
def fw_65 (i : Fin 1) : Nat := fw_65_list.getD i.1 0
def fq_65_list : List Bool := [false]
def fq_65 (i : Fin 1) : Bool := fq_65_list.getD i.1 false
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 0 fq_65 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_66_list : List Nat := [0]
def fw_66 (i : Fin 1) : Nat := fw_66_list.getD i.1 0
def fq_66_list : List Bool := [false]
def fq_66 (i : Fin 1) : Bool := fq_66_list.getD i.1 false
theorem j_66_force_checked : ObeliskDictionary.evalForce fw_66 0 fq_66 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_82_list : List Bool := [true]
def fq_82 (i : Fin 1) : Bool := fq_82_list.getD i.1 false
theorem j_82_force_checked : ObeliskDictionary.evalForce fw_82 0 fq_82 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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

def fw_97_list : List Nat := [0]
def fw_97 (i : Fin 1) : Nat := fw_97_list.getD i.1 0
def fq_97_list : List Bool := [false]
def fq_97 (i : Fin 1) : Bool := fq_97_list.getD i.1 false
theorem j_97_force_checked : ObeliskDictionary.evalForce fw_97 0 fq_97 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_98_list : List Nat := [0]
def fw_98 (i : Fin 1) : Nat := fw_98_list.getD i.1 0
def fq_98_list : List Bool := [false]
def fq_98 (i : Fin 1) : Bool := fq_98_list.getD i.1 false
theorem j_98_force_checked : ObeliskDictionary.evalForce fw_98 0 fq_98 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_99_list : List Nat := [0]
def fw_99 (i : Fin 1) : Nat := fw_99_list.getD i.1 0
def fq_99_list : List Bool := [false]
def fq_99 (i : Fin 1) : Bool := fq_99_list.getD i.1 false
theorem j_99_force_checked : ObeliskDictionary.evalForce fw_99 0 fq_99 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_100_list : List Nat := [0]
def fw_100 (i : Fin 1) : Nat := fw_100_list.getD i.1 0
def fq_100_list : List Bool := [false]
def fq_100 (i : Fin 1) : Bool := fq_100_list.getD i.1 false
theorem j_100_force_checked : ObeliskDictionary.evalForce fw_100 0 fq_100 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_101_list : List Nat := [0]
def fw_101 (i : Fin 1) : Nat := fw_101_list.getD i.1 0
def fq_101_list : List Bool := [false]
def fq_101 (i : Fin 1) : Bool := fq_101_list.getD i.1 false
theorem j_101_force_checked : ObeliskDictionary.evalForce fw_101 0 fq_101 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_105_list : List Bool := [true]
def fq_105 (i : Fin 1) : Bool := fq_105_list.getD i.1 false
theorem j_105_force_checked : ObeliskDictionary.evalForce fw_105 0 fq_105 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_108_list : List Bool := [false]
def fq_108 (i : Fin 1) : Bool := fq_108_list.getD i.1 false
theorem j_108_force_checked : ObeliskDictionary.evalForce fw_108 0 fq_108 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_109_list : List Nat := [0]
def fw_109 (i : Fin 1) : Nat := fw_109_list.getD i.1 0
def fq_109_list : List Bool := [false]
def fq_109 (i : Fin 1) : Bool := fq_109_list.getD i.1 false
theorem j_109_force_checked : ObeliskDictionary.evalForce fw_109 0 fq_109 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_110_list : List Nat := [0]
def fw_110 (i : Fin 1) : Nat := fw_110_list.getD i.1 0
def fq_110_list : List Bool := [false]
def fq_110 (i : Fin 1) : Bool := fq_110_list.getD i.1 false
theorem j_110_force_checked : ObeliskDictionary.evalForce fw_110 0 fq_110 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_111_list : List Nat := [0]
def fw_111 (i : Fin 1) : Nat := fw_111_list.getD i.1 0
def fq_111_list : List Bool := [true]
def fq_111 (i : Fin 1) : Bool := fq_111_list.getD i.1 false
theorem j_111_force_checked : ObeliskDictionary.evalForce fw_111 0 fq_111 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_112_list : List Nat := [0]
def fw_112 (i : Fin 1) : Nat := fw_112_list.getD i.1 0
def fq_112_list : List Bool := [false]
def fq_112 (i : Fin 1) : Bool := fq_112_list.getD i.1 false
theorem j_112_force_checked : ObeliskDictionary.evalForce fw_112 0 fq_112 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_113_list : List Nat := [0]
def fw_113 (i : Fin 1) : Nat := fw_113_list.getD i.1 0
def fq_113_list : List Bool := [true]
def fq_113 (i : Fin 1) : Bool := fq_113_list.getD i.1 false
theorem j_113_force_checked : ObeliskDictionary.evalForce fw_113 0 fq_113 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_114_list : List Nat := [0]
def fw_114 (i : Fin 1) : Nat := fw_114_list.getD i.1 0
def fq_114_list : List Bool := [false]
def fq_114 (i : Fin 1) : Bool := fq_114_list.getD i.1 false
theorem j_114_force_checked : ObeliskDictionary.evalForce fw_114 0 fq_114 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_115_list : List Nat := [0]
def fw_115 (i : Fin 1) : Nat := fw_115_list.getD i.1 0
def fq_115_list : List Bool := [true]
def fq_115 (i : Fin 1) : Bool := fq_115_list.getD i.1 false
theorem j_115_force_checked : ObeliskDictionary.evalForce fw_115 0 fq_115 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_116_list : List Nat := [0]
def fw_116 (i : Fin 1) : Nat := fw_116_list.getD i.1 0
def fq_116_list : List Bool := [false]
def fq_116 (i : Fin 1) : Bool := fq_116_list.getD i.1 false
theorem j_116_force_checked : ObeliskDictionary.evalForce fw_116 0 fq_116 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_119_list : List Bool := [false]
def fq_119 (i : Fin 1) : Bool := fq_119_list.getD i.1 false
theorem j_119_force_checked : ObeliskDictionary.evalForce fw_119 0 fq_119 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_120_list : List Nat := [0]
def fw_120 (i : Fin 1) : Nat := fw_120_list.getD i.1 0
def fq_120_list : List Bool := [true]
def fq_120 (i : Fin 1) : Bool := fq_120_list.getD i.1 false
theorem j_120_force_checked : ObeliskDictionary.evalForce fw_120 0 fq_120 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_121_list : List Nat := [0]
def fw_121 (i : Fin 1) : Nat := fw_121_list.getD i.1 0
def fq_121_list : List Bool := [false]
def fq_121 (i : Fin 1) : Bool := fq_121_list.getD i.1 false
theorem j_121_force_checked : ObeliskDictionary.evalForce fw_121 0 fq_121 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_122_list : List Nat := [0]
def fw_122 (i : Fin 1) : Nat := fw_122_list.getD i.1 0
def fq_122_list : List Bool := [true]
def fq_122 (i : Fin 1) : Bool := fq_122_list.getD i.1 false
theorem j_122_force_checked : ObeliskDictionary.evalForce fw_122 0 fq_122 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_123_list : List Nat := [0]
def fw_123 (i : Fin 1) : Nat := fw_123_list.getD i.1 0
def fq_123_list : List Bool := [false]
def fq_123 (i : Fin 1) : Bool := fq_123_list.getD i.1 false
theorem j_123_force_checked : ObeliskDictionary.evalForce fw_123 0 fq_123 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_124_list : List Nat := [0]
def fw_124 (i : Fin 1) : Nat := fw_124_list.getD i.1 0
def fq_124_list : List Bool := [true]
def fq_124 (i : Fin 1) : Bool := fq_124_list.getD i.1 false
theorem j_124_force_checked : ObeliskDictionary.evalForce fw_124 0 fq_124 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_125_list : List Nat := [0]
def fw_125 (i : Fin 1) : Nat := fw_125_list.getD i.1 0
def fq_125_list : List Bool := [false]
def fq_125 (i : Fin 1) : Bool := fq_125_list.getD i.1 false
theorem j_125_force_checked : ObeliskDictionary.evalForce fw_125 0 fq_125 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_129_list : List Bool := [false]
def fq_129 (i : Fin 1) : Bool := fq_129_list.getD i.1 false
theorem j_129_force_checked : ObeliskDictionary.evalForce fw_129 0 fq_129 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_130_list : List Nat := [0]
def fw_130 (i : Fin 1) : Nat := fw_130_list.getD i.1 0
def fq_130_list : List Bool := [false]
def fq_130 (i : Fin 1) : Bool := fq_130_list.getD i.1 false
theorem j_130_force_checked : ObeliskDictionary.evalForce fw_130 0 fq_130 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_131_list : List Nat := [0]
def fw_131 (i : Fin 1) : Nat := fw_131_list.getD i.1 0
def fq_131_list : List Bool := [false]
def fq_131 (i : Fin 1) : Bool := fq_131_list.getD i.1 false
theorem j_131_force_checked : ObeliskDictionary.evalForce fw_131 0 fq_131 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_132_list : List Nat := [0]
def fw_132 (i : Fin 1) : Nat := fw_132_list.getD i.1 0
def fq_132_list : List Bool := [false]
def fq_132 (i : Fin 1) : Bool := fq_132_list.getD i.1 false
theorem j_132_force_checked : ObeliskDictionary.evalForce fw_132 0 fq_132 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_133_list : List Nat := [0]
def fw_133 (i : Fin 1) : Nat := fw_133_list.getD i.1 0
def fq_133_list : List Bool := [false]
def fq_133 (i : Fin 1) : Bool := fq_133_list.getD i.1 false
theorem j_133_force_checked : ObeliskDictionary.evalForce fw_133 0 fq_133 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_134_list : List Nat := [0]
def fw_134 (i : Fin 1) : Nat := fw_134_list.getD i.1 0
def fq_134_list : List Bool := [false]
def fq_134 (i : Fin 1) : Bool := fq_134_list.getD i.1 false
theorem j_134_force_checked : ObeliskDictionary.evalForce fw_134 0 fq_134 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_135_list : List Nat := [0]
def fw_135 (i : Fin 1) : Nat := fw_135_list.getD i.1 0
def fq_135_list : List Bool := [false]
def fq_135 (i : Fin 1) : Bool := fq_135_list.getD i.1 false
theorem j_135_force_checked : ObeliskDictionary.evalForce fw_135 0 fq_135 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_136_list : List Nat := [0]
def fw_136 (i : Fin 1) : Nat := fw_136_list.getD i.1 0
def fq_136_list : List Bool := [false]
def fq_136 (i : Fin 1) : Bool := fq_136_list.getD i.1 false
theorem j_136_force_checked : ObeliskDictionary.evalForce fw_136 0 fq_136 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_137_list : List Nat := [0]
def fw_137 (i : Fin 1) : Nat := fw_137_list.getD i.1 0
def fq_137_list : List Bool := [false]
def fq_137 (i : Fin 1) : Bool := fq_137_list.getD i.1 false
theorem j_137_force_checked : ObeliskDictionary.evalForce fw_137 0 fq_137 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_138_list : List Nat := [0]
def fw_138 (i : Fin 1) : Nat := fw_138_list.getD i.1 0
def fq_138_list : List Bool := [false]
def fq_138 (i : Fin 1) : Bool := fq_138_list.getD i.1 false
theorem j_138_force_checked : ObeliskDictionary.evalForce fw_138 0 fq_138 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_139_list : List Nat := [0]
def fw_139 (i : Fin 1) : Nat := fw_139_list.getD i.1 0
def fq_139_list : List Bool := [false]
def fq_139 (i : Fin 1) : Bool := fq_139_list.getD i.1 false
theorem j_139_force_checked : ObeliskDictionary.evalForce fw_139 0 fq_139 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_140_list : List Nat := [0]
def fw_140 (i : Fin 1) : Nat := fw_140_list.getD i.1 0
def fq_140_list : List Bool := [false]
def fq_140 (i : Fin 1) : Bool := fq_140_list.getD i.1 false
theorem j_140_force_checked : ObeliskDictionary.evalForce fw_140 0 fq_140 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_143_list : List Bool := [false]
def fq_143 (i : Fin 1) : Bool := fq_143_list.getD i.1 false
theorem j_143_force_checked : ObeliskDictionary.evalForce fw_143 0 fq_143 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_144_list : List Nat := [0]
def fw_144 (i : Fin 1) : Nat := fw_144_list.getD i.1 0
def fq_144_list : List Bool := [false]
def fq_144 (i : Fin 1) : Bool := fq_144_list.getD i.1 false
theorem j_144_force_checked : ObeliskDictionary.evalForce fw_144 0 fq_144 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_147_list : List Bool := [false]
def fq_147 (i : Fin 1) : Bool := fq_147_list.getD i.1 false
theorem j_147_force_checked : ObeliskDictionary.evalForce fw_147 0 fq_147 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_157_list : List Bool := [false]
def fq_157 (i : Fin 1) : Bool := fq_157_list.getD i.1 false
theorem j_157_force_checked : ObeliskDictionary.evalForce fw_157 0 fq_157 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_158_list : List Nat := [0]
def fw_158 (i : Fin 1) : Nat := fw_158_list.getD i.1 0
def fq_158_list : List Bool := [false]
def fq_158 (i : Fin 1) : Bool := fq_158_list.getD i.1 false
theorem j_158_force_checked : ObeliskDictionary.evalForce fw_158 0 fq_158 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_159_list : List Nat := [0]
def fw_159 (i : Fin 1) : Nat := fw_159_list.getD i.1 0
def fq_159_list : List Bool := [false]
def fq_159 (i : Fin 1) : Bool := fq_159_list.getD i.1 false
theorem j_159_force_checked : ObeliskDictionary.evalForce fw_159 0 fq_159 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_160_list : List Nat := [0]
def fw_160 (i : Fin 1) : Nat := fw_160_list.getD i.1 0
def fq_160_list : List Bool := [false]
def fq_160 (i : Fin 1) : Bool := fq_160_list.getD i.1 false
theorem j_160_force_checked : ObeliskDictionary.evalForce fw_160 0 fq_160 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_161_list : List Nat := [0]
def fw_161 (i : Fin 1) : Nat := fw_161_list.getD i.1 0
def fq_161_list : List Bool := [false]
def fq_161 (i : Fin 1) : Bool := fq_161_list.getD i.1 false
theorem j_161_force_checked : ObeliskDictionary.evalForce fw_161 0 fq_161 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_166_list : List Bool := [false]
def fq_166 (i : Fin 1) : Bool := fq_166_list.getD i.1 false
theorem j_166_force_checked : ObeliskDictionary.evalForce fw_166 0 fq_166 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_167_list : List Nat := [0]
def fw_167 (i : Fin 1) : Nat := fw_167_list.getD i.1 0
def fq_167_list : List Bool := [false]
def fq_167 (i : Fin 1) : Bool := fq_167_list.getD i.1 false
theorem j_167_force_checked : ObeliskDictionary.evalForce fw_167 0 fq_167 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_168_list : List Nat := [0]
def fw_168 (i : Fin 1) : Nat := fw_168_list.getD i.1 0
def fq_168_list : List Bool := [false]
def fq_168 (i : Fin 1) : Bool := fq_168_list.getD i.1 false
theorem j_168_force_checked : ObeliskDictionary.evalForce fw_168 0 fq_168 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_171_list : List Bool := [false]
def fq_171 (i : Fin 1) : Bool := fq_171_list.getD i.1 false
theorem j_171_force_checked : ObeliskDictionary.evalForce fw_171 0 fq_171 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_172_list : List Nat := [0]
def fw_172 (i : Fin 1) : Nat := fw_172_list.getD i.1 0
def fq_172_list : List Bool := [false]
def fq_172 (i : Fin 1) : Bool := fq_172_list.getD i.1 false
theorem j_172_force_checked : ObeliskDictionary.evalForce fw_172 0 fq_172 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_173_list : List Nat := [0]
def fw_173 (i : Fin 1) : Nat := fw_173_list.getD i.1 0
def fq_173_list : List Bool := [true]
def fq_173 (i : Fin 1) : Bool := fq_173_list.getD i.1 false
theorem j_173_force_checked : ObeliskDictionary.evalForce fw_173 0 fq_173 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_174_list : List Nat := [0]
def fw_174 (i : Fin 1) : Nat := fw_174_list.getD i.1 0
def fq_174_list : List Bool := [false]
def fq_174 (i : Fin 1) : Bool := fq_174_list.getD i.1 false
theorem j_174_force_checked : ObeliskDictionary.evalForce fw_174 0 fq_174 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_179_list : List Bool := [false]
def fq_179 (i : Fin 1) : Bool := fq_179_list.getD i.1 false
theorem j_179_force_checked : ObeliskDictionary.evalForce fw_179 0 fq_179 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_180_list : List Nat := [0]
def fw_180 (i : Fin 1) : Nat := fw_180_list.getD i.1 0
def fq_180_list : List Bool := [false]
def fq_180 (i : Fin 1) : Bool := fq_180_list.getD i.1 false
theorem j_180_force_checked : ObeliskDictionary.evalForce fw_180 0 fq_180 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_181_list : List Nat := [0]
def fw_181 (i : Fin 1) : Nat := fw_181_list.getD i.1 0
def fq_181_list : List Bool := [false]
def fq_181 (i : Fin 1) : Bool := fq_181_list.getD i.1 false
theorem j_181_force_checked : ObeliskDictionary.evalForce fw_181 0 fq_181 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_184_list : List Bool := [false]
def fq_184 (i : Fin 1) : Bool := fq_184_list.getD i.1 false
theorem j_184_force_checked : ObeliskDictionary.evalForce fw_184 0 fq_184 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_185_list : List Nat := [0]
def fw_185 (i : Fin 1) : Nat := fw_185_list.getD i.1 0
def fq_185_list : List Bool := [false]
def fq_185 (i : Fin 1) : Bool := fq_185_list.getD i.1 false
theorem j_185_force_checked : ObeliskDictionary.evalForce fw_185 0 fq_185 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_186_list : List Nat := [0]
def fw_186 (i : Fin 1) : Nat := fw_186_list.getD i.1 0
def fq_186_list : List Bool := [false]
def fq_186 (i : Fin 1) : Bool := fq_186_list.getD i.1 false
theorem j_186_force_checked : ObeliskDictionary.evalForce fw_186 0 fq_186 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_187_list : List Nat := [0]
def fw_187 (i : Fin 1) : Nat := fw_187_list.getD i.1 0
def fq_187_list : List Bool := [false]
def fq_187 (i : Fin 1) : Bool := fq_187_list.getD i.1 false
theorem j_187_force_checked : ObeliskDictionary.evalForce fw_187 0 fq_187 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_188_list : List Nat := [0]
def fw_188 (i : Fin 1) : Nat := fw_188_list.getD i.1 0
def fq_188_list : List Bool := [false]
def fq_188 (i : Fin 1) : Bool := fq_188_list.getD i.1 false
theorem j_188_force_checked : ObeliskDictionary.evalForce fw_188 0 fq_188 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_189_list : List Nat := [0]
def fw_189 (i : Fin 1) : Nat := fw_189_list.getD i.1 0
def fq_189_list : List Bool := [false]
def fq_189 (i : Fin 1) : Bool := fq_189_list.getD i.1 false
theorem j_189_force_checked : ObeliskDictionary.evalForce fw_189 0 fq_189 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_190_list : List Nat := [0]
def fw_190 (i : Fin 1) : Nat := fw_190_list.getD i.1 0
def fq_190_list : List Bool := [false]
def fq_190 (i : Fin 1) : Bool := fq_190_list.getD i.1 false
theorem j_190_force_checked : ObeliskDictionary.evalForce fw_190 0 fq_190 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_191_list : List Nat := [0]
def fw_191 (i : Fin 1) : Nat := fw_191_list.getD i.1 0
def fq_191_list : List Bool := [false]
def fq_191 (i : Fin 1) : Bool := fq_191_list.getD i.1 false
theorem j_191_force_checked : ObeliskDictionary.evalForce fw_191 0 fq_191 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_192_list : List Nat := [0]
def fw_192 (i : Fin 1) : Nat := fw_192_list.getD i.1 0
def fq_192_list : List Bool := [false]
def fq_192 (i : Fin 1) : Bool := fq_192_list.getD i.1 false
theorem j_192_force_checked : ObeliskDictionary.evalForce fw_192 0 fq_192 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_193_list : List Nat := [0]
def fw_193 (i : Fin 1) : Nat := fw_193_list.getD i.1 0
def fq_193_list : List Bool := [false]
def fq_193 (i : Fin 1) : Bool := fq_193_list.getD i.1 false
theorem j_193_force_checked : ObeliskDictionary.evalForce fw_193 0 fq_193 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_194_list : List Nat := [0]
def fw_194 (i : Fin 1) : Nat := fw_194_list.getD i.1 0
def fq_194_list : List Bool := [false]
def fq_194 (i : Fin 1) : Bool := fq_194_list.getD i.1 false
theorem j_194_force_checked : ObeliskDictionary.evalForce fw_194 0 fq_194 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_195_list : List Nat := [0]
def fw_195 (i : Fin 1) : Nat := fw_195_list.getD i.1 0
def fq_195_list : List Bool := [false]
def fq_195 (i : Fin 1) : Bool := fq_195_list.getD i.1 false
theorem j_195_force_checked : ObeliskDictionary.evalForce fw_195 0 fq_195 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_196_list : List Nat := [0]
def fw_196 (i : Fin 1) : Nat := fw_196_list.getD i.1 0
def fq_196_list : List Bool := [false]
def fq_196 (i : Fin 1) : Bool := fq_196_list.getD i.1 false
theorem j_196_force_checked : ObeliskDictionary.evalForce fw_196 0 fq_196 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_197_list : List Nat := [0]
def fw_197 (i : Fin 1) : Nat := fw_197_list.getD i.1 0
def fq_197_list : List Bool := [false]
def fq_197 (i : Fin 1) : Bool := fq_197_list.getD i.1 false
theorem j_197_force_checked : ObeliskDictionary.evalForce fw_197 0 fq_197 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_198_list : List Nat := [0]
def fw_198 (i : Fin 1) : Nat := fw_198_list.getD i.1 0
def fq_198_list : List Bool := [false]
def fq_198 (i : Fin 1) : Bool := fq_198_list.getD i.1 false
theorem j_198_force_checked : ObeliskDictionary.evalForce fw_198 0 fq_198 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_199_list : List Nat := [0]
def fw_199 (i : Fin 1) : Nat := fw_199_list.getD i.1 0
def fq_199_list : List Bool := [false]
def fq_199 (i : Fin 1) : Bool := fq_199_list.getD i.1 false
theorem j_199_force_checked : ObeliskDictionary.evalForce fw_199 0 fq_199 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_200_list : List Nat := [0]
def fw_200 (i : Fin 1) : Nat := fw_200_list.getD i.1 0
def fq_200_list : List Bool := [false]
def fq_200 (i : Fin 1) : Bool := fq_200_list.getD i.1 false
theorem j_200_force_checked : ObeliskDictionary.evalForce fw_200 0 fq_200 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_205_list : List Bool := [false]
def fq_205 (i : Fin 1) : Bool := fq_205_list.getD i.1 false
theorem j_205_force_checked : ObeliskDictionary.evalForce fw_205 0 fq_205 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_206_list : List Nat := [0]
def fw_206 (i : Fin 1) : Nat := fw_206_list.getD i.1 0
def fq_206_list : List Bool := [false]
def fq_206 (i : Fin 1) : Bool := fq_206_list.getD i.1 false
theorem j_206_force_checked : ObeliskDictionary.evalForce fw_206 0 fq_206 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_207_list : List Nat := [0]
def fw_207 (i : Fin 1) : Nat := fw_207_list.getD i.1 0
def fq_207_list : List Bool := [false]
def fq_207 (i : Fin 1) : Bool := fq_207_list.getD i.1 false
theorem j_207_force_checked : ObeliskDictionary.evalForce fw_207 0 fq_207 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_208_list : List Nat := [0]
def fw_208 (i : Fin 1) : Nat := fw_208_list.getD i.1 0
def fq_208_list : List Bool := [false]
def fq_208 (i : Fin 1) : Bool := fq_208_list.getD i.1 false
theorem j_208_force_checked : ObeliskDictionary.evalForce fw_208 0 fq_208 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_209_list : List Nat := [0]
def fw_209 (i : Fin 1) : Nat := fw_209_list.getD i.1 0
def fq_209_list : List Bool := [false]
def fq_209 (i : Fin 1) : Bool := fq_209_list.getD i.1 false
theorem j_209_force_checked : ObeliskDictionary.evalForce fw_209 0 fq_209 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_210_list : List Nat := [0]
def fw_210 (i : Fin 1) : Nat := fw_210_list.getD i.1 0
def fq_210_list : List Bool := [false]
def fq_210 (i : Fin 1) : Bool := fq_210_list.getD i.1 false
theorem j_210_force_checked : ObeliskDictionary.evalForce fw_210 0 fq_210 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_211_list : List Nat := [0]
def fw_211 (i : Fin 1) : Nat := fw_211_list.getD i.1 0
def fq_211_list : List Bool := [false]
def fq_211 (i : Fin 1) : Bool := fq_211_list.getD i.1 false
theorem j_211_force_checked : ObeliskDictionary.evalForce fw_211 0 fq_211 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_212_list : List Nat := [0]
def fw_212 (i : Fin 1) : Nat := fw_212_list.getD i.1 0
def fq_212_list : List Bool := [false]
def fq_212 (i : Fin 1) : Bool := fq_212_list.getD i.1 false
theorem j_212_force_checked : ObeliskDictionary.evalForce fw_212 0 fq_212 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_213_list : List Nat := [0]
def fw_213 (i : Fin 1) : Nat := fw_213_list.getD i.1 0
def fq_213_list : List Bool := [false]
def fq_213 (i : Fin 1) : Bool := fq_213_list.getD i.1 false
theorem j_213_force_checked : ObeliskDictionary.evalForce fw_213 0 fq_213 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_214_list : List Nat := [0]
def fw_214 (i : Fin 1) : Nat := fw_214_list.getD i.1 0
def fq_214_list : List Bool := [false]
def fq_214 (i : Fin 1) : Bool := fq_214_list.getD i.1 false
theorem j_214_force_checked : ObeliskDictionary.evalForce fw_214 0 fq_214 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_215_list : List Nat := [0]
def fw_215 (i : Fin 1) : Nat := fw_215_list.getD i.1 0
def fq_215_list : List Bool := [true]
def fq_215 (i : Fin 1) : Bool := fq_215_list.getD i.1 false
theorem j_215_force_checked : ObeliskDictionary.evalForce fw_215 0 fq_215 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_216_list : List Nat := [0]
def fw_216 (i : Fin 1) : Nat := fw_216_list.getD i.1 0
def fq_216_list : List Bool := [false]
def fq_216 (i : Fin 1) : Bool := fq_216_list.getD i.1 false
theorem j_216_force_checked : ObeliskDictionary.evalForce fw_216 0 fq_216 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_217_list : List Nat := [0]
def fw_217 (i : Fin 1) : Nat := fw_217_list.getD i.1 0
def fq_217_list : List Bool := [false]
def fq_217 (i : Fin 1) : Bool := fq_217_list.getD i.1 false
theorem j_217_force_checked : ObeliskDictionary.evalForce fw_217 0 fq_217 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_218_list : List Nat := [0]
def fw_218 (i : Fin 1) : Nat := fw_218_list.getD i.1 0
def fq_218_list : List Bool := [false]
def fq_218 (i : Fin 1) : Bool := fq_218_list.getD i.1 false
theorem j_218_force_checked : ObeliskDictionary.evalForce fw_218 0 fq_218 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_219_list : List Nat := [0]
def fw_219 (i : Fin 1) : Nat := fw_219_list.getD i.1 0
def fq_219_list : List Bool := [false]
def fq_219 (i : Fin 1) : Bool := fq_219_list.getD i.1 false
theorem j_219_force_checked : ObeliskDictionary.evalForce fw_219 0 fq_219 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_220_list : List Nat := [0]
def fw_220 (i : Fin 1) : Nat := fw_220_list.getD i.1 0
def fq_220_list : List Bool := [false]
def fq_220 (i : Fin 1) : Bool := fq_220_list.getD i.1 false
theorem j_220_force_checked : ObeliskDictionary.evalForce fw_220 0 fq_220 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_221_list : List Nat := [0]
def fw_221 (i : Fin 1) : Nat := fw_221_list.getD i.1 0
def fq_221_list : List Bool := [false]
def fq_221 (i : Fin 1) : Bool := fq_221_list.getD i.1 false
theorem j_221_force_checked : ObeliskDictionary.evalForce fw_221 0 fq_221 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_222_list : List Nat := [0]
def fw_222 (i : Fin 1) : Nat := fw_222_list.getD i.1 0
def fq_222_list : List Bool := [false]
def fq_222 (i : Fin 1) : Bool := fq_222_list.getD i.1 false
theorem j_222_force_checked : ObeliskDictionary.evalForce fw_222 0 fq_222 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_223_list : List Nat := [0]
def fw_223 (i : Fin 1) : Nat := fw_223_list.getD i.1 0
def fq_223_list : List Bool := [false]
def fq_223 (i : Fin 1) : Bool := fq_223_list.getD i.1 false
theorem j_223_force_checked : ObeliskDictionary.evalForce fw_223 0 fq_223 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_224_list : List Nat := [0]
def fw_224 (i : Fin 1) : Nat := fw_224_list.getD i.1 0
def fq_224_list : List Bool := [false]
def fq_224 (i : Fin 1) : Bool := fq_224_list.getD i.1 false
theorem j_224_force_checked : ObeliskDictionary.evalForce fw_224 0 fq_224 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_225_list : List Nat := [0]
def fw_225 (i : Fin 1) : Nat := fw_225_list.getD i.1 0
def fq_225_list : List Bool := [false]
def fq_225 (i : Fin 1) : Bool := fq_225_list.getD i.1 false
theorem j_225_force_checked : ObeliskDictionary.evalForce fw_225 0 fq_225 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_226_list : List Nat := [0]
def fw_226 (i : Fin 1) : Nat := fw_226_list.getD i.1 0
def fq_226_list : List Bool := [true]
def fq_226 (i : Fin 1) : Bool := fq_226_list.getD i.1 false
theorem j_226_force_checked : ObeliskDictionary.evalForce fw_226 0 fq_226 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_227_list : List Nat := [0]
def fw_227 (i : Fin 1) : Nat := fw_227_list.getD i.1 0
def fq_227_list : List Bool := [true]
def fq_227 (i : Fin 1) : Bool := fq_227_list.getD i.1 false
theorem j_227_force_checked : ObeliskDictionary.evalForce fw_227 0 fq_227 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_228_list : List Nat := [0]
def fw_228 (i : Fin 1) : Nat := fw_228_list.getD i.1 0
def fq_228_list : List Bool := [false]
def fq_228 (i : Fin 1) : Bool := fq_228_list.getD i.1 false
theorem j_228_force_checked : ObeliskDictionary.evalForce fw_228 0 fq_228 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_229_list : List Nat := [0]
def fw_229 (i : Fin 1) : Nat := fw_229_list.getD i.1 0
def fq_229_list : List Bool := [false]
def fq_229 (i : Fin 1) : Bool := fq_229_list.getD i.1 false
theorem j_229_force_checked : ObeliskDictionary.evalForce fw_229 0 fq_229 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_230_list : List Nat := [0]
def fw_230 (i : Fin 1) : Nat := fw_230_list.getD i.1 0
def fq_230_list : List Bool := [true]
def fq_230 (i : Fin 1) : Bool := fq_230_list.getD i.1 false
theorem j_230_force_checked : ObeliskDictionary.evalForce fw_230 0 fq_230 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_231_list : List Nat := [0]
def fw_231 (i : Fin 1) : Nat := fw_231_list.getD i.1 0
def fq_231_list : List Bool := [true]
def fq_231 (i : Fin 1) : Bool := fq_231_list.getD i.1 false
theorem j_231_force_checked : ObeliskDictionary.evalForce fw_231 0 fq_231 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_232_list : List Nat := [0]
def fw_232 (i : Fin 1) : Nat := fw_232_list.getD i.1 0
def fq_232_list : List Bool := [false]
def fq_232 (i : Fin 1) : Bool := fq_232_list.getD i.1 false
theorem j_232_force_checked : ObeliskDictionary.evalForce fw_232 0 fq_232 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_233_list : List Nat := [0]
def fw_233 (i : Fin 1) : Nat := fw_233_list.getD i.1 0
def fq_233_list : List Bool := [true]
def fq_233 (i : Fin 1) : Bool := fq_233_list.getD i.1 false
theorem j_233_force_checked : ObeliskDictionary.evalForce fw_233 0 fq_233 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_234_list : List Nat := [0]
def fw_234 (i : Fin 1) : Nat := fw_234_list.getD i.1 0
def fq_234_list : List Bool := [false]
def fq_234 (i : Fin 1) : Bool := fq_234_list.getD i.1 false
theorem j_234_force_checked : ObeliskDictionary.evalForce fw_234 0 fq_234 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_235_list : List Nat := [0]
def fw_235 (i : Fin 1) : Nat := fw_235_list.getD i.1 0
def fq_235_list : List Bool := [true]
def fq_235 (i : Fin 1) : Bool := fq_235_list.getD i.1 false
theorem j_235_force_checked : ObeliskDictionary.evalForce fw_235 0 fq_235 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_236_list : List Nat := [0]
def fw_236 (i : Fin 1) : Nat := fw_236_list.getD i.1 0
def fq_236_list : List Bool := [true]
def fq_236 (i : Fin 1) : Bool := fq_236_list.getD i.1 false
theorem j_236_force_checked : ObeliskDictionary.evalForce fw_236 0 fq_236 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_237_list : List Nat := [0]
def fw_237 (i : Fin 1) : Nat := fw_237_list.getD i.1 0
def fq_237_list : List Bool := [true]
def fq_237 (i : Fin 1) : Bool := fq_237_list.getD i.1 false
theorem j_237_force_checked : ObeliskDictionary.evalForce fw_237 0 fq_237 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_238_list : List Nat := [0]
def fw_238 (i : Fin 1) : Nat := fw_238_list.getD i.1 0
def fq_238_list : List Bool := [false]
def fq_238 (i : Fin 1) : Bool := fq_238_list.getD i.1 false
theorem j_238_force_checked : ObeliskDictionary.evalForce fw_238 0 fq_238 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_239_list : List Nat := [0]
def fw_239 (i : Fin 1) : Nat := fw_239_list.getD i.1 0
def fq_239_list : List Bool := [false]
def fq_239 (i : Fin 1) : Bool := fq_239_list.getD i.1 false
theorem j_239_force_checked : ObeliskDictionary.evalForce fw_239 0 fq_239 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_240_list : List Nat := [0]
def fw_240 (i : Fin 1) : Nat := fw_240_list.getD i.1 0
def fq_240_list : List Bool := [true]
def fq_240 (i : Fin 1) : Bool := fq_240_list.getD i.1 false
theorem j_240_force_checked : ObeliskDictionary.evalForce fw_240 0 fq_240 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_241_list : List Nat := [0]
def fw_241 (i : Fin 1) : Nat := fw_241_list.getD i.1 0
def fq_241_list : List Bool := [true]
def fq_241 (i : Fin 1) : Bool := fq_241_list.getD i.1 false
theorem j_241_force_checked : ObeliskDictionary.evalForce fw_241 0 fq_241 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_242_list : List Nat := [0]
def fw_242 (i : Fin 1) : Nat := fw_242_list.getD i.1 0
def fq_242_list : List Bool := [false]
def fq_242 (i : Fin 1) : Bool := fq_242_list.getD i.1 false
theorem j_242_force_checked : ObeliskDictionary.evalForce fw_242 0 fq_242 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_243_list : List Nat := [0]
def fw_243 (i : Fin 1) : Nat := fw_243_list.getD i.1 0
def fq_243_list : List Bool := [false]
def fq_243 (i : Fin 1) : Bool := fq_243_list.getD i.1 false
theorem j_243_force_checked : ObeliskDictionary.evalForce fw_243 0 fq_243 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_244_list : List Nat := [0]
def fw_244 (i : Fin 1) : Nat := fw_244_list.getD i.1 0
def fq_244_list : List Bool := [false]
def fq_244 (i : Fin 1) : Bool := fq_244_list.getD i.1 false
theorem j_244_force_checked : ObeliskDictionary.evalForce fw_244 0 fq_244 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_245_list : List Nat := [0]
def fw_245 (i : Fin 1) : Nat := fw_245_list.getD i.1 0
def fq_245_list : List Bool := [false]
def fq_245 (i : Fin 1) : Bool := fq_245_list.getD i.1 false
theorem j_245_force_checked : ObeliskDictionary.evalForce fw_245 0 fq_245 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_246_list : List Nat := [0]
def fw_246 (i : Fin 1) : Nat := fw_246_list.getD i.1 0
def fq_246_list : List Bool := [false]
def fq_246 (i : Fin 1) : Bool := fq_246_list.getD i.1 false
theorem j_246_force_checked : ObeliskDictionary.evalForce fw_246 0 fq_246 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_247_list : List Nat := [0]
def fw_247 (i : Fin 1) : Nat := fw_247_list.getD i.1 0
def fq_247_list : List Bool := [false]
def fq_247 (i : Fin 1) : Bool := fq_247_list.getD i.1 false
theorem j_247_force_checked : ObeliskDictionary.evalForce fw_247 0 fq_247 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_248_list : List Nat := [0]
def fw_248 (i : Fin 1) : Nat := fw_248_list.getD i.1 0
def fq_248_list : List Bool := [false]
def fq_248 (i : Fin 1) : Bool := fq_248_list.getD i.1 false
theorem j_248_force_checked : ObeliskDictionary.evalForce fw_248 0 fq_248 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_249_list : List Nat := [0]
def fw_249 (i : Fin 1) : Nat := fw_249_list.getD i.1 0
def fq_249_list : List Bool := [false]
def fq_249 (i : Fin 1) : Bool := fq_249_list.getD i.1 false
theorem j_249_force_checked : ObeliskDictionary.evalForce fw_249 0 fq_249 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_250_list : List Nat := [0]
def fw_250 (i : Fin 1) : Nat := fw_250_list.getD i.1 0
def fq_250_list : List Bool := [false]
def fq_250 (i : Fin 1) : Bool := fq_250_list.getD i.1 false
theorem j_250_force_checked : ObeliskDictionary.evalForce fw_250 0 fq_250 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_251_list : List Nat := [0]
def fw_251 (i : Fin 1) : Nat := fw_251_list.getD i.1 0
def fq_251_list : List Bool := [false]
def fq_251 (i : Fin 1) : Bool := fq_251_list.getD i.1 false
theorem j_251_force_checked : ObeliskDictionary.evalForce fw_251 0 fq_251 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_252_list : List Nat := [0]
def fw_252 (i : Fin 1) : Nat := fw_252_list.getD i.1 0
def fq_252_list : List Bool := [false]
def fq_252 (i : Fin 1) : Bool := fq_252_list.getD i.1 false
theorem j_252_force_checked : ObeliskDictionary.evalForce fw_252 0 fq_252 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_253_list : List Nat := [0]
def fw_253 (i : Fin 1) : Nat := fw_253_list.getD i.1 0
def fq_253_list : List Bool := [false]
def fq_253 (i : Fin 1) : Bool := fq_253_list.getD i.1 false
theorem j_253_force_checked : ObeliskDictionary.evalForce fw_253 0 fq_253 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_254_list : List Nat := [0]
def fw_254 (i : Fin 1) : Nat := fw_254_list.getD i.1 0
def fq_254_list : List Bool := [false]
def fq_254 (i : Fin 1) : Bool := fq_254_list.getD i.1 false
theorem j_254_force_checked : ObeliskDictionary.evalForce fw_254 0 fq_254 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_255_list : List Nat := [0]
def fw_255 (i : Fin 1) : Nat := fw_255_list.getD i.1 0
def fq_255_list : List Bool := [false]
def fq_255 (i : Fin 1) : Bool := fq_255_list.getD i.1 false
theorem j_255_force_checked : ObeliskDictionary.evalForce fw_255 0 fq_255 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_256_list : List Nat := [0]
def fw_256 (i : Fin 1) : Nat := fw_256_list.getD i.1 0
def fq_256_list : List Bool := [false]
def fq_256 (i : Fin 1) : Bool := fq_256_list.getD i.1 false
theorem j_256_force_checked : ObeliskDictionary.evalForce fw_256 0 fq_256 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_257_list : List Nat := [0]
def fw_257 (i : Fin 1) : Nat := fw_257_list.getD i.1 0
def fq_257_list : List Bool := [false]
def fq_257 (i : Fin 1) : Bool := fq_257_list.getD i.1 false
theorem j_257_force_checked : ObeliskDictionary.evalForce fw_257 0 fq_257 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_258_list : List Nat := [0]
def fw_258 (i : Fin 1) : Nat := fw_258_list.getD i.1 0
def fq_258_list : List Bool := [false]
def fq_258 (i : Fin 1) : Bool := fq_258_list.getD i.1 false
theorem j_258_force_checked : ObeliskDictionary.evalForce fw_258 0 fq_258 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_259_list : List Nat := [0]
def fw_259 (i : Fin 1) : Nat := fw_259_list.getD i.1 0
def fq_259_list : List Bool := [false]
def fq_259 (i : Fin 1) : Bool := fq_259_list.getD i.1 false
theorem j_259_force_checked : ObeliskDictionary.evalForce fw_259 0 fq_259 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_260_list : List Nat := [0]
def fw_260 (i : Fin 1) : Nat := fw_260_list.getD i.1 0
def fq_260_list : List Bool := [false]
def fq_260 (i : Fin 1) : Bool := fq_260_list.getD i.1 false
theorem j_260_force_checked : ObeliskDictionary.evalForce fw_260 0 fq_260 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_261_list : List Nat := [0]
def fw_261 (i : Fin 1) : Nat := fw_261_list.getD i.1 0
def fq_261_list : List Bool := [false]
def fq_261 (i : Fin 1) : Bool := fq_261_list.getD i.1 false
theorem j_261_force_checked : ObeliskDictionary.evalForce fw_261 0 fq_261 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_262_list : List Nat := [0]
def fw_262 (i : Fin 1) : Nat := fw_262_list.getD i.1 0
def fq_262_list : List Bool := [false]
def fq_262 (i : Fin 1) : Bool := fq_262_list.getD i.1 false
theorem j_262_force_checked : ObeliskDictionary.evalForce fw_262 0 fq_262 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_263_list : List Nat := [0]
def fw_263 (i : Fin 1) : Nat := fw_263_list.getD i.1 0
def fq_263_list : List Bool := [true]
def fq_263 (i : Fin 1) : Bool := fq_263_list.getD i.1 false
theorem j_263_force_checked : ObeliskDictionary.evalForce fw_263 0 fq_263 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_264_list : List Nat := [0]
def fw_264 (i : Fin 1) : Nat := fw_264_list.getD i.1 0
def fq_264_list : List Bool := [false]
def fq_264 (i : Fin 1) : Bool := fq_264_list.getD i.1 false
theorem j_264_force_checked : ObeliskDictionary.evalForce fw_264 0 fq_264 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_265_list : List Nat := [0]
def fw_265 (i : Fin 1) : Nat := fw_265_list.getD i.1 0
def fq_265_list : List Bool := [false]
def fq_265 (i : Fin 1) : Bool := fq_265_list.getD i.1 false
theorem j_265_force_checked : ObeliskDictionary.evalForce fw_265 0 fq_265 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_266_list : List Nat := [0]
def fw_266 (i : Fin 1) : Nat := fw_266_list.getD i.1 0
def fq_266_list : List Bool := [false]
def fq_266 (i : Fin 1) : Bool := fq_266_list.getD i.1 false
theorem j_266_force_checked : ObeliskDictionary.evalForce fw_266 0 fq_266 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_267_list : List Nat := [0]
def fw_267 (i : Fin 1) : Nat := fw_267_list.getD i.1 0
def fq_267_list : List Bool := [false]
def fq_267 (i : Fin 1) : Bool := fq_267_list.getD i.1 false
theorem j_267_force_checked : ObeliskDictionary.evalForce fw_267 0 fq_267 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_268_list : List Nat := [0]
def fw_268 (i : Fin 1) : Nat := fw_268_list.getD i.1 0
def fq_268_list : List Bool := [false]
def fq_268 (i : Fin 1) : Bool := fq_268_list.getD i.1 false
theorem j_268_force_checked : ObeliskDictionary.evalForce fw_268 0 fq_268 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_269_list : List Nat := [0]
def fw_269 (i : Fin 1) : Nat := fw_269_list.getD i.1 0
def fq_269_list : List Bool := [false]
def fq_269 (i : Fin 1) : Bool := fq_269_list.getD i.1 false
theorem j_269_force_checked : ObeliskDictionary.evalForce fw_269 0 fq_269 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_270_list : List Nat := [0]
def fw_270 (i : Fin 1) : Nat := fw_270_list.getD i.1 0
def fq_270_list : List Bool := [false]
def fq_270 (i : Fin 1) : Bool := fq_270_list.getD i.1 false
theorem j_270_force_checked : ObeliskDictionary.evalForce fw_270 0 fq_270 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_271_list : List Nat := [0]
def fw_271 (i : Fin 1) : Nat := fw_271_list.getD i.1 0
def fq_271_list : List Bool := [false]
def fq_271 (i : Fin 1) : Bool := fq_271_list.getD i.1 false
theorem j_271_force_checked : ObeliskDictionary.evalForce fw_271 0 fq_271 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_272_list : List Nat := [0]
def fw_272 (i : Fin 1) : Nat := fw_272_list.getD i.1 0
def fq_272_list : List Bool := [false]
def fq_272 (i : Fin 1) : Bool := fq_272_list.getD i.1 false
theorem j_272_force_checked : ObeliskDictionary.evalForce fw_272 0 fq_272 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_273_list : List Nat := [0]
def fw_273 (i : Fin 1) : Nat := fw_273_list.getD i.1 0
def fq_273_list : List Bool := [false]
def fq_273 (i : Fin 1) : Bool := fq_273_list.getD i.1 false
theorem j_273_force_checked : ObeliskDictionary.evalForce fw_273 0 fq_273 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_274_list : List Nat := [0]
def fw_274 (i : Fin 1) : Nat := fw_274_list.getD i.1 0
def fq_274_list : List Bool := [false]
def fq_274 (i : Fin 1) : Bool := fq_274_list.getD i.1 false
theorem j_274_force_checked : ObeliskDictionary.evalForce fw_274 0 fq_274 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_275_list : List Nat := [0]
def fw_275 (i : Fin 1) : Nat := fw_275_list.getD i.1 0
def fq_275_list : List Bool := [false]
def fq_275 (i : Fin 1) : Bool := fq_275_list.getD i.1 false
theorem j_275_force_checked : ObeliskDictionary.evalForce fw_275 0 fq_275 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_276_list : List Nat := [0]
def fw_276 (i : Fin 1) : Nat := fw_276_list.getD i.1 0
def fq_276_list : List Bool := [false]
def fq_276 (i : Fin 1) : Bool := fq_276_list.getD i.1 false
theorem j_276_force_checked : ObeliskDictionary.evalForce fw_276 0 fq_276 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_277_list : List Nat := [0]
def fw_277 (i : Fin 1) : Nat := fw_277_list.getD i.1 0
def fq_277_list : List Bool := [false]
def fq_277 (i : Fin 1) : Bool := fq_277_list.getD i.1 false
theorem j_277_force_checked : ObeliskDictionary.evalForce fw_277 0 fq_277 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_278_list : List Nat := [0]
def fw_278 (i : Fin 1) : Nat := fw_278_list.getD i.1 0
def fq_278_list : List Bool := [false]
def fq_278 (i : Fin 1) : Bool := fq_278_list.getD i.1 false
theorem j_278_force_checked : ObeliskDictionary.evalForce fw_278 0 fq_278 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_279_list : List Nat := [0]
def fw_279 (i : Fin 1) : Nat := fw_279_list.getD i.1 0
def fq_279_list : List Bool := [false]
def fq_279 (i : Fin 1) : Bool := fq_279_list.getD i.1 false
theorem j_279_force_checked : ObeliskDictionary.evalForce fw_279 0 fq_279 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_280_list : List Nat := [0]
def fw_280 (i : Fin 1) : Nat := fw_280_list.getD i.1 0
def fq_280_list : List Bool := [false]
def fq_280 (i : Fin 1) : Bool := fq_280_list.getD i.1 false
theorem j_280_force_checked : ObeliskDictionary.evalForce fw_280 0 fq_280 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_281_list : List Nat := [0]
def fw_281 (i : Fin 1) : Nat := fw_281_list.getD i.1 0
def fq_281_list : List Bool := [false]
def fq_281 (i : Fin 1) : Bool := fq_281_list.getD i.1 false
theorem j_281_force_checked : ObeliskDictionary.evalForce fw_281 0 fq_281 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_282_list : List Nat := [0]
def fw_282 (i : Fin 1) : Nat := fw_282_list.getD i.1 0
def fq_282_list : List Bool := [false]
def fq_282 (i : Fin 1) : Bool := fq_282_list.getD i.1 false
theorem j_282_force_checked : ObeliskDictionary.evalForce fw_282 0 fq_282 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_283_list : List Nat := [0]
def fw_283 (i : Fin 1) : Nat := fw_283_list.getD i.1 0
def fq_283_list : List Bool := [false]
def fq_283 (i : Fin 1) : Bool := fq_283_list.getD i.1 false
theorem j_283_force_checked : ObeliskDictionary.evalForce fw_283 0 fq_283 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_284_list : List Nat := [0]
def fw_284 (i : Fin 1) : Nat := fw_284_list.getD i.1 0
def fq_284_list : List Bool := [true]
def fq_284 (i : Fin 1) : Bool := fq_284_list.getD i.1 false
theorem j_284_force_checked : ObeliskDictionary.evalForce fw_284 0 fq_284 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_285_list : List Nat := [0]
def fw_285 (i : Fin 1) : Nat := fw_285_list.getD i.1 0
def fq_285_list : List Bool := [false]
def fq_285 (i : Fin 1) : Bool := fq_285_list.getD i.1 false
theorem j_285_force_checked : ObeliskDictionary.evalForce fw_285 0 fq_285 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_286_list : List Nat := [0]
def fw_286 (i : Fin 1) : Nat := fw_286_list.getD i.1 0
def fq_286_list : List Bool := [false]
def fq_286 (i : Fin 1) : Bool := fq_286_list.getD i.1 false
theorem j_286_force_checked : ObeliskDictionary.evalForce fw_286 0 fq_286 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_287_list : List Nat := [0]
def fw_287 (i : Fin 1) : Nat := fw_287_list.getD i.1 0
def fq_287_list : List Bool := [false]
def fq_287 (i : Fin 1) : Bool := fq_287_list.getD i.1 false
theorem j_287_force_checked : ObeliskDictionary.evalForce fw_287 0 fq_287 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_288_list : List Nat := [0]
def fw_288 (i : Fin 1) : Nat := fw_288_list.getD i.1 0
def fq_288_list : List Bool := [false]
def fq_288 (i : Fin 1) : Bool := fq_288_list.getD i.1 false
theorem j_288_force_checked : ObeliskDictionary.evalForce fw_288 0 fq_288 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_289_list : List Nat := [0]
def fw_289 (i : Fin 1) : Nat := fw_289_list.getD i.1 0
def fq_289_list : List Bool := [false]
def fq_289 (i : Fin 1) : Bool := fq_289_list.getD i.1 false
theorem j_289_force_checked : ObeliskDictionary.evalForce fw_289 0 fq_289 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_290_list : List Nat := [0]
def fw_290 (i : Fin 1) : Nat := fw_290_list.getD i.1 0
def fq_290_list : List Bool := [false]
def fq_290 (i : Fin 1) : Bool := fq_290_list.getD i.1 false
theorem j_290_force_checked : ObeliskDictionary.evalForce fw_290 0 fq_290 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_291_list : List Nat := [0]
def fw_291 (i : Fin 1) : Nat := fw_291_list.getD i.1 0
def fq_291_list : List Bool := [false]
def fq_291 (i : Fin 1) : Bool := fq_291_list.getD i.1 false
theorem j_291_force_checked : ObeliskDictionary.evalForce fw_291 0 fq_291 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_292_list : List Nat := [0]
def fw_292 (i : Fin 1) : Nat := fw_292_list.getD i.1 0
def fq_292_list : List Bool := [false]
def fq_292 (i : Fin 1) : Bool := fq_292_list.getD i.1 false
theorem j_292_force_checked : ObeliskDictionary.evalForce fw_292 0 fq_292 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_293_list : List Nat := [0]
def fw_293 (i : Fin 1) : Nat := fw_293_list.getD i.1 0
def fq_293_list : List Bool := [false]
def fq_293 (i : Fin 1) : Bool := fq_293_list.getD i.1 false
theorem j_293_force_checked : ObeliskDictionary.evalForce fw_293 0 fq_293 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_294_list : List Nat := [0]
def fw_294 (i : Fin 1) : Nat := fw_294_list.getD i.1 0
def fq_294_list : List Bool := [false]
def fq_294 (i : Fin 1) : Bool := fq_294_list.getD i.1 false
theorem j_294_force_checked : ObeliskDictionary.evalForce fw_294 0 fq_294 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_295_list : List Nat := [0]
def fw_295 (i : Fin 1) : Nat := fw_295_list.getD i.1 0
def fq_295_list : List Bool := [false]
def fq_295 (i : Fin 1) : Bool := fq_295_list.getD i.1 false
theorem j_295_force_checked : ObeliskDictionary.evalForce fw_295 0 fq_295 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_296_list : List Nat := [0]
def fw_296 (i : Fin 1) : Nat := fw_296_list.getD i.1 0
def fq_296_list : List Bool := [false]
def fq_296 (i : Fin 1) : Bool := fq_296_list.getD i.1 false
theorem j_296_force_checked : ObeliskDictionary.evalForce fw_296 0 fq_296 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_297_list : List Nat := [0]
def fw_297 (i : Fin 1) : Nat := fw_297_list.getD i.1 0
def fq_297_list : List Bool := [false]
def fq_297 (i : Fin 1) : Bool := fq_297_list.getD i.1 false
theorem j_297_force_checked : ObeliskDictionary.evalForce fw_297 0 fq_297 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_298_list : List Nat := [0]
def fw_298 (i : Fin 1) : Nat := fw_298_list.getD i.1 0
def fq_298_list : List Bool := [false]
def fq_298 (i : Fin 1) : Bool := fq_298_list.getD i.1 false
theorem j_298_force_checked : ObeliskDictionary.evalForce fw_298 0 fq_298 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_299_list : List Nat := [0]
def fw_299 (i : Fin 1) : Nat := fw_299_list.getD i.1 0
def fq_299_list : List Bool := [false]
def fq_299 (i : Fin 1) : Bool := fq_299_list.getD i.1 false
theorem j_299_force_checked : ObeliskDictionary.evalForce fw_299 0 fq_299 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_300_list : List Nat := [0]
def fw_300 (i : Fin 1) : Nat := fw_300_list.getD i.1 0
def fq_300_list : List Bool := [false]
def fq_300 (i : Fin 1) : Bool := fq_300_list.getD i.1 false
theorem j_300_force_checked : ObeliskDictionary.evalForce fw_300 0 fq_300 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_301_list : List Nat := [0]
def fw_301 (i : Fin 1) : Nat := fw_301_list.getD i.1 0
def fq_301_list : List Bool := [false]
def fq_301 (i : Fin 1) : Bool := fq_301_list.getD i.1 false
theorem j_301_force_checked : ObeliskDictionary.evalForce fw_301 0 fq_301 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_302_list : List Nat := [0]
def fw_302 (i : Fin 1) : Nat := fw_302_list.getD i.1 0
def fq_302_list : List Bool := [false]
def fq_302 (i : Fin 1) : Bool := fq_302_list.getD i.1 false
theorem j_302_force_checked : ObeliskDictionary.evalForce fw_302 0 fq_302 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_303_list : List Nat := [0]
def fw_303 (i : Fin 1) : Nat := fw_303_list.getD i.1 0
def fq_303_list : List Bool := [false]
def fq_303 (i : Fin 1) : Bool := fq_303_list.getD i.1 false
theorem j_303_force_checked : ObeliskDictionary.evalForce fw_303 0 fq_303 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_304_list : List Nat := [0]
def fw_304 (i : Fin 1) : Nat := fw_304_list.getD i.1 0
def fq_304_list : List Bool := [false]
def fq_304 (i : Fin 1) : Bool := fq_304_list.getD i.1 false
theorem j_304_force_checked : ObeliskDictionary.evalForce fw_304 0 fq_304 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_305_list : List Nat := [0]
def fw_305 (i : Fin 1) : Nat := fw_305_list.getD i.1 0
def fq_305_list : List Bool := [true]
def fq_305 (i : Fin 1) : Bool := fq_305_list.getD i.1 false
theorem j_305_force_checked : ObeliskDictionary.evalForce fw_305 0 fq_305 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_306_list : List Nat := [0]
def fw_306 (i : Fin 1) : Nat := fw_306_list.getD i.1 0
def fq_306_list : List Bool := [false]
def fq_306 (i : Fin 1) : Bool := fq_306_list.getD i.1 false
theorem j_306_force_checked : ObeliskDictionary.evalForce fw_306 0 fq_306 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_307_list : List Nat := [0]
def fw_307 (i : Fin 1) : Nat := fw_307_list.getD i.1 0
def fq_307_list : List Bool := [false]
def fq_307 (i : Fin 1) : Bool := fq_307_list.getD i.1 false
theorem j_307_force_checked : ObeliskDictionary.evalForce fw_307 0 fq_307 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_308_list : List Nat := [0]
def fw_308 (i : Fin 1) : Nat := fw_308_list.getD i.1 0
def fq_308_list : List Bool := [false]
def fq_308 (i : Fin 1) : Bool := fq_308_list.getD i.1 false
theorem j_308_force_checked : ObeliskDictionary.evalForce fw_308 0 fq_308 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_309_list : List Nat := [0]
def fw_309 (i : Fin 1) : Nat := fw_309_list.getD i.1 0
def fq_309_list : List Bool := [false]
def fq_309 (i : Fin 1) : Bool := fq_309_list.getD i.1 false
theorem j_309_force_checked : ObeliskDictionary.evalForce fw_309 0 fq_309 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_310_list : List Nat := [0]
def fw_310 (i : Fin 1) : Nat := fw_310_list.getD i.1 0
def fq_310_list : List Bool := [false]
def fq_310 (i : Fin 1) : Bool := fq_310_list.getD i.1 false
theorem j_310_force_checked : ObeliskDictionary.evalForce fw_310 0 fq_310 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_311_list : List Nat := [0]
def fw_311 (i : Fin 1) : Nat := fw_311_list.getD i.1 0
def fq_311_list : List Bool := [false]
def fq_311 (i : Fin 1) : Bool := fq_311_list.getD i.1 false
theorem j_311_force_checked : ObeliskDictionary.evalForce fw_311 0 fq_311 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_312_list : List Nat := [0]
def fw_312 (i : Fin 1) : Nat := fw_312_list.getD i.1 0
def fq_312_list : List Bool := [false]
def fq_312 (i : Fin 1) : Bool := fq_312_list.getD i.1 false
theorem j_312_force_checked : ObeliskDictionary.evalForce fw_312 0 fq_312 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_313_list : List Nat := [0]
def fw_313 (i : Fin 1) : Nat := fw_313_list.getD i.1 0
def fq_313_list : List Bool := [false]
def fq_313 (i : Fin 1) : Bool := fq_313_list.getD i.1 false
theorem j_313_force_checked : ObeliskDictionary.evalForce fw_313 0 fq_313 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_314_list : List Nat := [0]
def fw_314 (i : Fin 1) : Nat := fw_314_list.getD i.1 0
def fq_314_list : List Bool := [false]
def fq_314 (i : Fin 1) : Bool := fq_314_list.getD i.1 false
theorem j_314_force_checked : ObeliskDictionary.evalForce fw_314 0 fq_314 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_315_list : List Nat := [0]
def fw_315 (i : Fin 1) : Nat := fw_315_list.getD i.1 0
def fq_315_list : List Bool := [false]
def fq_315 (i : Fin 1) : Bool := fq_315_list.getD i.1 false
theorem j_315_force_checked : ObeliskDictionary.evalForce fw_315 0 fq_315 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_316_list : List Nat := [0]
def fw_316 (i : Fin 1) : Nat := fw_316_list.getD i.1 0
def fq_316_list : List Bool := [false]
def fq_316 (i : Fin 1) : Bool := fq_316_list.getD i.1 false
theorem j_316_force_checked : ObeliskDictionary.evalForce fw_316 0 fq_316 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_317_list : List Nat := [0]
def fw_317 (i : Fin 1) : Nat := fw_317_list.getD i.1 0
def fq_317_list : List Bool := [true]
def fq_317 (i : Fin 1) : Bool := fq_317_list.getD i.1 false
theorem j_317_force_checked : ObeliskDictionary.evalForce fw_317 0 fq_317 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_318_list : List Nat := [0]
def fw_318 (i : Fin 1) : Nat := fw_318_list.getD i.1 0
def fq_318_list : List Bool := [false]
def fq_318 (i : Fin 1) : Bool := fq_318_list.getD i.1 false
theorem j_318_force_checked : ObeliskDictionary.evalForce fw_318 0 fq_318 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_319_list : List Nat := [0]
def fw_319 (i : Fin 1) : Nat := fw_319_list.getD i.1 0
def fq_319_list : List Bool := [true]
def fq_319 (i : Fin 1) : Bool := fq_319_list.getD i.1 false
theorem j_319_force_checked : ObeliskDictionary.evalForce fw_319 0 fq_319 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_320_list : List Nat := [0]
def fw_320 (i : Fin 1) : Nat := fw_320_list.getD i.1 0
def fq_320_list : List Bool := [true]
def fq_320 (i : Fin 1) : Bool := fq_320_list.getD i.1 false
theorem j_320_force_checked : ObeliskDictionary.evalForce fw_320 0 fq_320 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_321_list : List Nat := [0]
def fw_321 (i : Fin 1) : Nat := fw_321_list.getD i.1 0
def fq_321_list : List Bool := [false]
def fq_321 (i : Fin 1) : Bool := fq_321_list.getD i.1 false
theorem j_321_force_checked : ObeliskDictionary.evalForce fw_321 0 fq_321 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_322_list : List Nat := [0]
def fw_322 (i : Fin 1) : Nat := fw_322_list.getD i.1 0
def fq_322_list : List Bool := [true]
def fq_322 (i : Fin 1) : Bool := fq_322_list.getD i.1 false
theorem j_322_force_checked : ObeliskDictionary.evalForce fw_322 0 fq_322 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_323_list : List Nat := [0]
def fw_323 (i : Fin 1) : Nat := fw_323_list.getD i.1 0
def fq_323_list : List Bool := [false]
def fq_323 (i : Fin 1) : Bool := fq_323_list.getD i.1 false
theorem j_323_force_checked : ObeliskDictionary.evalForce fw_323 0 fq_323 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_324_list : List Nat := [0]
def fw_324 (i : Fin 1) : Nat := fw_324_list.getD i.1 0
def fq_324_list : List Bool := [false]
def fq_324 (i : Fin 1) : Bool := fq_324_list.getD i.1 false
theorem j_324_force_checked : ObeliskDictionary.evalForce fw_324 0 fq_324 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_325_list : List Nat := [0]
def fw_325 (i : Fin 1) : Nat := fw_325_list.getD i.1 0
def fq_325_list : List Bool := [true]
def fq_325 (i : Fin 1) : Bool := fq_325_list.getD i.1 false
theorem j_325_force_checked : ObeliskDictionary.evalForce fw_325 0 fq_325 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_326_list : List Nat := [0]
def fw_326 (i : Fin 1) : Nat := fw_326_list.getD i.1 0
def fq_326_list : List Bool := [true]
def fq_326 (i : Fin 1) : Bool := fq_326_list.getD i.1 false
theorem j_326_force_checked : ObeliskDictionary.evalForce fw_326 0 fq_326 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_327_list : List Nat := [0]
def fw_327 (i : Fin 1) : Nat := fw_327_list.getD i.1 0
def fq_327_list : List Bool := [true]
def fq_327 (i : Fin 1) : Bool := fq_327_list.getD i.1 false
theorem j_327_force_checked : ObeliskDictionary.evalForce fw_327 0 fq_327 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_328_list : List Nat := [0]
def fw_328 (i : Fin 1) : Nat := fw_328_list.getD i.1 0
def fq_328_list : List Bool := [true]
def fq_328 (i : Fin 1) : Bool := fq_328_list.getD i.1 false
theorem j_328_force_checked : ObeliskDictionary.evalForce fw_328 0 fq_328 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_329_list : List Nat := [0]
def fw_329 (i : Fin 1) : Nat := fw_329_list.getD i.1 0
def fq_329_list : List Bool := [true]
def fq_329 (i : Fin 1) : Bool := fq_329_list.getD i.1 false
theorem j_329_force_checked : ObeliskDictionary.evalForce fw_329 0 fq_329 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_330_list : List Nat := [0]
def fw_330 (i : Fin 1) : Nat := fw_330_list.getD i.1 0
def fq_330_list : List Bool := [false]
def fq_330 (i : Fin 1) : Bool := fq_330_list.getD i.1 false
theorem j_330_force_checked : ObeliskDictionary.evalForce fw_330 0 fq_330 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_331_list : List Nat := [0]
def fw_331 (i : Fin 1) : Nat := fw_331_list.getD i.1 0
def fq_331_list : List Bool := [false]
def fq_331 (i : Fin 1) : Bool := fq_331_list.getD i.1 false
theorem j_331_force_checked : ObeliskDictionary.evalForce fw_331 0 fq_331 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_332_list : List Nat := [0]
def fw_332 (i : Fin 1) : Nat := fw_332_list.getD i.1 0
def fq_332_list : List Bool := [false]
def fq_332 (i : Fin 1) : Bool := fq_332_list.getD i.1 false
theorem j_332_force_checked : ObeliskDictionary.evalForce fw_332 0 fq_332 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_333_list : List Nat := [0]
def fw_333 (i : Fin 1) : Nat := fw_333_list.getD i.1 0
def fq_333_list : List Bool := [false]
def fq_333 (i : Fin 1) : Bool := fq_333_list.getD i.1 false
theorem j_333_force_checked : ObeliskDictionary.evalForce fw_333 0 fq_333 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_334_list : List Nat := [0]
def fw_334 (i : Fin 1) : Nat := fw_334_list.getD i.1 0
def fq_334_list : List Bool := [false]
def fq_334 (i : Fin 1) : Bool := fq_334_list.getD i.1 false
theorem j_334_force_checked : ObeliskDictionary.evalForce fw_334 0 fq_334 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_335_list : List Nat := [0]
def fw_335 (i : Fin 1) : Nat := fw_335_list.getD i.1 0
def fq_335_list : List Bool := [true]
def fq_335 (i : Fin 1) : Bool := fq_335_list.getD i.1 false
theorem j_335_force_checked : ObeliskDictionary.evalForce fw_335 0 fq_335 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_336_list : List Nat := [0]
def fw_336 (i : Fin 1) : Nat := fw_336_list.getD i.1 0
def fq_336_list : List Bool := [false]
def fq_336 (i : Fin 1) : Bool := fq_336_list.getD i.1 false
theorem j_336_force_checked : ObeliskDictionary.evalForce fw_336 0 fq_336 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_337_list : List Nat := [0]
def fw_337 (i : Fin 1) : Nat := fw_337_list.getD i.1 0
def fq_337_list : List Bool := [false]
def fq_337 (i : Fin 1) : Bool := fq_337_list.getD i.1 false
theorem j_337_force_checked : ObeliskDictionary.evalForce fw_337 0 fq_337 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_338_list : List Nat := [0]
def fw_338 (i : Fin 1) : Nat := fw_338_list.getD i.1 0
def fq_338_list : List Bool := [false]
def fq_338 (i : Fin 1) : Bool := fq_338_list.getD i.1 false
theorem j_338_force_checked : ObeliskDictionary.evalForce fw_338 0 fq_338 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_339_list : List Nat := [0]
def fw_339 (i : Fin 1) : Nat := fw_339_list.getD i.1 0
def fq_339_list : List Bool := [false]
def fq_339 (i : Fin 1) : Bool := fq_339_list.getD i.1 false
theorem j_339_force_checked : ObeliskDictionary.evalForce fw_339 0 fq_339 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_340_list : List Nat := [0]
def fw_340 (i : Fin 1) : Nat := fw_340_list.getD i.1 0
def fq_340_list : List Bool := [false]
def fq_340 (i : Fin 1) : Bool := fq_340_list.getD i.1 false
theorem j_340_force_checked : ObeliskDictionary.evalForce fw_340 0 fq_340 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_341_list : List Nat := [0]
def fw_341 (i : Fin 1) : Nat := fw_341_list.getD i.1 0
def fq_341_list : List Bool := [false]
def fq_341 (i : Fin 1) : Bool := fq_341_list.getD i.1 false
theorem j_341_force_checked : ObeliskDictionary.evalForce fw_341 0 fq_341 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_342_list : List Nat := [0]
def fw_342 (i : Fin 1) : Nat := fw_342_list.getD i.1 0
def fq_342_list : List Bool := [false]
def fq_342 (i : Fin 1) : Bool := fq_342_list.getD i.1 false
theorem j_342_force_checked : ObeliskDictionary.evalForce fw_342 0 fq_342 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_343_list : List Nat := [0]
def fw_343 (i : Fin 1) : Nat := fw_343_list.getD i.1 0
def fq_343_list : List Bool := [false]
def fq_343 (i : Fin 1) : Bool := fq_343_list.getD i.1 false
theorem j_343_force_checked : ObeliskDictionary.evalForce fw_343 0 fq_343 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_344_list : List Nat := [0]
def fw_344 (i : Fin 1) : Nat := fw_344_list.getD i.1 0
def fq_344_list : List Bool := [false]
def fq_344 (i : Fin 1) : Bool := fq_344_list.getD i.1 false
theorem j_344_force_checked : ObeliskDictionary.evalForce fw_344 0 fq_344 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_345_list : List Nat := [0]
def fw_345 (i : Fin 1) : Nat := fw_345_list.getD i.1 0
def fq_345_list : List Bool := [false]
def fq_345 (i : Fin 1) : Bool := fq_345_list.getD i.1 false
theorem j_345_force_checked : ObeliskDictionary.evalForce fw_345 0 fq_345 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_346_list : List Nat := [0]
def fw_346 (i : Fin 1) : Nat := fw_346_list.getD i.1 0
def fq_346_list : List Bool := [false]
def fq_346 (i : Fin 1) : Bool := fq_346_list.getD i.1 false
theorem j_346_force_checked : ObeliskDictionary.evalForce fw_346 0 fq_346 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_347_list : List Nat := [0]
def fw_347 (i : Fin 1) : Nat := fw_347_list.getD i.1 0
def fq_347_list : List Bool := [false]
def fq_347 (i : Fin 1) : Bool := fq_347_list.getD i.1 false
theorem j_347_force_checked : ObeliskDictionary.evalForce fw_347 0 fq_347 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_348_list : List Nat := [0]
def fw_348 (i : Fin 1) : Nat := fw_348_list.getD i.1 0
def fq_348_list : List Bool := [false]
def fq_348 (i : Fin 1) : Bool := fq_348_list.getD i.1 false
theorem j_348_force_checked : ObeliskDictionary.evalForce fw_348 0 fq_348 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_349_list : List Nat := [0]
def fw_349 (i : Fin 1) : Nat := fw_349_list.getD i.1 0
def fq_349_list : List Bool := [false]
def fq_349 (i : Fin 1) : Bool := fq_349_list.getD i.1 false
theorem j_349_force_checked : ObeliskDictionary.evalForce fw_349 0 fq_349 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_350_list : List Nat := [0]
def fw_350 (i : Fin 1) : Nat := fw_350_list.getD i.1 0
def fq_350_list : List Bool := [false]
def fq_350 (i : Fin 1) : Bool := fq_350_list.getD i.1 false
theorem j_350_force_checked : ObeliskDictionary.evalForce fw_350 0 fq_350 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_351_list : List Nat := [0]
def fw_351 (i : Fin 1) : Nat := fw_351_list.getD i.1 0
def fq_351_list : List Bool := [false]
def fq_351 (i : Fin 1) : Bool := fq_351_list.getD i.1 false
theorem j_351_force_checked : ObeliskDictionary.evalForce fw_351 0 fq_351 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_352_list : List Nat := [0]
def fw_352 (i : Fin 1) : Nat := fw_352_list.getD i.1 0
def fq_352_list : List Bool := [false]
def fq_352 (i : Fin 1) : Bool := fq_352_list.getD i.1 false
theorem j_352_force_checked : ObeliskDictionary.evalForce fw_352 0 fq_352 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_353_list : List Nat := [0]
def fw_353 (i : Fin 1) : Nat := fw_353_list.getD i.1 0
def fq_353_list : List Bool := [false]
def fq_353 (i : Fin 1) : Bool := fq_353_list.getD i.1 false
theorem j_353_force_checked : ObeliskDictionary.evalForce fw_353 0 fq_353 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_354_list : List Nat := [0]
def fw_354 (i : Fin 1) : Nat := fw_354_list.getD i.1 0
def fq_354_list : List Bool := [false]
def fq_354 (i : Fin 1) : Bool := fq_354_list.getD i.1 false
theorem j_354_force_checked : ObeliskDictionary.evalForce fw_354 0 fq_354 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_355_list : List Nat := [0]
def fw_355 (i : Fin 1) : Nat := fw_355_list.getD i.1 0
def fq_355_list : List Bool := [false]
def fq_355 (i : Fin 1) : Bool := fq_355_list.getD i.1 false
theorem j_355_force_checked : ObeliskDictionary.evalForce fw_355 0 fq_355 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_356_list : List Nat := [0]
def fw_356 (i : Fin 1) : Nat := fw_356_list.getD i.1 0
def fq_356_list : List Bool := [true]
def fq_356 (i : Fin 1) : Bool := fq_356_list.getD i.1 false
theorem j_356_force_checked : ObeliskDictionary.evalForce fw_356 0 fq_356 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_357_list : List Nat := [0]
def fw_357 (i : Fin 1) : Nat := fw_357_list.getD i.1 0
def fq_357_list : List Bool := [false]
def fq_357 (i : Fin 1) : Bool := fq_357_list.getD i.1 false
theorem j_357_force_checked : ObeliskDictionary.evalForce fw_357 0 fq_357 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_358_list : List Nat := [0]
def fw_358 (i : Fin 1) : Nat := fw_358_list.getD i.1 0
def fq_358_list : List Bool := [false]
def fq_358 (i : Fin 1) : Bool := fq_358_list.getD i.1 false
theorem j_358_force_checked : ObeliskDictionary.evalForce fw_358 0 fq_358 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_359_list : List Nat := [0]
def fw_359 (i : Fin 1) : Nat := fw_359_list.getD i.1 0
def fq_359_list : List Bool := [false]
def fq_359 (i : Fin 1) : Bool := fq_359_list.getD i.1 false
theorem j_359_force_checked : ObeliskDictionary.evalForce fw_359 0 fq_359 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_360_list : List Nat := [0]
def fw_360 (i : Fin 1) : Nat := fw_360_list.getD i.1 0
def fq_360_list : List Bool := [false]
def fq_360 (i : Fin 1) : Bool := fq_360_list.getD i.1 false
theorem j_360_force_checked : ObeliskDictionary.evalForce fw_360 0 fq_360 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_361_list : List Nat := [0]
def fw_361 (i : Fin 1) : Nat := fw_361_list.getD i.1 0
def fq_361_list : List Bool := [false]
def fq_361 (i : Fin 1) : Bool := fq_361_list.getD i.1 false
theorem j_361_force_checked : ObeliskDictionary.evalForce fw_361 0 fq_361 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_362_list : List Nat := [0]
def fw_362 (i : Fin 1) : Nat := fw_362_list.getD i.1 0
def fq_362_list : List Bool := [false]
def fq_362 (i : Fin 1) : Bool := fq_362_list.getD i.1 false
theorem j_362_force_checked : ObeliskDictionary.evalForce fw_362 0 fq_362 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_363_list : List Nat := [0]
def fw_363 (i : Fin 1) : Nat := fw_363_list.getD i.1 0
def fq_363_list : List Bool := [false]
def fq_363 (i : Fin 1) : Bool := fq_363_list.getD i.1 false
theorem j_363_force_checked : ObeliskDictionary.evalForce fw_363 0 fq_363 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_364_list : List Nat := [0]
def fw_364 (i : Fin 1) : Nat := fw_364_list.getD i.1 0
def fq_364_list : List Bool := [false]
def fq_364 (i : Fin 1) : Bool := fq_364_list.getD i.1 false
theorem j_364_force_checked : ObeliskDictionary.evalForce fw_364 0 fq_364 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_365_list : List Nat := [0]
def fw_365 (i : Fin 1) : Nat := fw_365_list.getD i.1 0
def fq_365_list : List Bool := [false]
def fq_365 (i : Fin 1) : Bool := fq_365_list.getD i.1 false
theorem j_365_force_checked : ObeliskDictionary.evalForce fw_365 0 fq_365 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_366_list : List Nat := [0]
def fw_366 (i : Fin 1) : Nat := fw_366_list.getD i.1 0
def fq_366_list : List Bool := [false]
def fq_366 (i : Fin 1) : Bool := fq_366_list.getD i.1 false
theorem j_366_force_checked : ObeliskDictionary.evalForce fw_366 0 fq_366 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_367_list : List Nat := [0]
def fw_367 (i : Fin 1) : Nat := fw_367_list.getD i.1 0
def fq_367_list : List Bool := [false]
def fq_367 (i : Fin 1) : Bool := fq_367_list.getD i.1 false
theorem j_367_force_checked : ObeliskDictionary.evalForce fw_367 0 fq_367 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_368_list : List Nat := [0]
def fw_368 (i : Fin 1) : Nat := fw_368_list.getD i.1 0
def fq_368_list : List Bool := [false]
def fq_368 (i : Fin 1) : Bool := fq_368_list.getD i.1 false
theorem j_368_force_checked : ObeliskDictionary.evalForce fw_368 0 fq_368 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_369_list : List Nat := [0]
def fw_369 (i : Fin 1) : Nat := fw_369_list.getD i.1 0
def fq_369_list : List Bool := [false]
def fq_369 (i : Fin 1) : Bool := fq_369_list.getD i.1 false
theorem j_369_force_checked : ObeliskDictionary.evalForce fw_369 0 fq_369 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_370_list : List Nat := [0]
def fw_370 (i : Fin 1) : Nat := fw_370_list.getD i.1 0
def fq_370_list : List Bool := [false]
def fq_370 (i : Fin 1) : Bool := fq_370_list.getD i.1 false
theorem j_370_force_checked : ObeliskDictionary.evalForce fw_370 0 fq_370 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_371_list : List Nat := [0]
def fw_371 (i : Fin 1) : Nat := fw_371_list.getD i.1 0
def fq_371_list : List Bool := [false]
def fq_371 (i : Fin 1) : Bool := fq_371_list.getD i.1 false
theorem j_371_force_checked : ObeliskDictionary.evalForce fw_371 0 fq_371 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_372_list : List Nat := [0]
def fw_372 (i : Fin 1) : Nat := fw_372_list.getD i.1 0
def fq_372_list : List Bool := [false]
def fq_372 (i : Fin 1) : Bool := fq_372_list.getD i.1 false
theorem j_372_force_checked : ObeliskDictionary.evalForce fw_372 0 fq_372 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_373_list : List Nat := [0]
def fw_373 (i : Fin 1) : Nat := fw_373_list.getD i.1 0
def fq_373_list : List Bool := [false]
def fq_373 (i : Fin 1) : Bool := fq_373_list.getD i.1 false
theorem j_373_force_checked : ObeliskDictionary.evalForce fw_373 0 fq_373 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_374_list : List Nat := [0]
def fw_374 (i : Fin 1) : Nat := fw_374_list.getD i.1 0
def fq_374_list : List Bool := [false]
def fq_374 (i : Fin 1) : Bool := fq_374_list.getD i.1 false
theorem j_374_force_checked : ObeliskDictionary.evalForce fw_374 0 fq_374 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_375_list : List Nat := [0]
def fw_375 (i : Fin 1) : Nat := fw_375_list.getD i.1 0
def fq_375_list : List Bool := [false]
def fq_375 (i : Fin 1) : Bool := fq_375_list.getD i.1 false
theorem j_375_force_checked : ObeliskDictionary.evalForce fw_375 0 fq_375 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_376_list : List Nat := [0]
def fw_376 (i : Fin 1) : Nat := fw_376_list.getD i.1 0
def fq_376_list : List Bool := [false]
def fq_376 (i : Fin 1) : Bool := fq_376_list.getD i.1 false
theorem j_376_force_checked : ObeliskDictionary.evalForce fw_376 0 fq_376 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_377_list : List Nat := [0]
def fw_377 (i : Fin 1) : Nat := fw_377_list.getD i.1 0
def fq_377_list : List Bool := [true]
def fq_377 (i : Fin 1) : Bool := fq_377_list.getD i.1 false
theorem j_377_force_checked : ObeliskDictionary.evalForce fw_377 0 fq_377 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_378_list : List Nat := [0]
def fw_378 (i : Fin 1) : Nat := fw_378_list.getD i.1 0
def fq_378_list : List Bool := [false]
def fq_378 (i : Fin 1) : Bool := fq_378_list.getD i.1 false
theorem j_378_force_checked : ObeliskDictionary.evalForce fw_378 0 fq_378 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_379_list : List Nat := [0]
def fw_379 (i : Fin 1) : Nat := fw_379_list.getD i.1 0
def fq_379_list : List Bool := [false]
def fq_379 (i : Fin 1) : Bool := fq_379_list.getD i.1 false
theorem j_379_force_checked : ObeliskDictionary.evalForce fw_379 0 fq_379 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_380_list : List Nat := [0]
def fw_380 (i : Fin 1) : Nat := fw_380_list.getD i.1 0
def fq_380_list : List Bool := [false]
def fq_380 (i : Fin 1) : Bool := fq_380_list.getD i.1 false
theorem j_380_force_checked : ObeliskDictionary.evalForce fw_380 0 fq_380 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_381_list : List Nat := [0]
def fw_381 (i : Fin 1) : Nat := fw_381_list.getD i.1 0
def fq_381_list : List Bool := [false]
def fq_381 (i : Fin 1) : Bool := fq_381_list.getD i.1 false
theorem j_381_force_checked : ObeliskDictionary.evalForce fw_381 0 fq_381 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_382_list : List Nat := [0]
def fw_382 (i : Fin 1) : Nat := fw_382_list.getD i.1 0
def fq_382_list : List Bool := [false]
def fq_382 (i : Fin 1) : Bool := fq_382_list.getD i.1 false
theorem j_382_force_checked : ObeliskDictionary.evalForce fw_382 0 fq_382 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_383_list : List Nat := [0]
def fw_383 (i : Fin 1) : Nat := fw_383_list.getD i.1 0
def fq_383_list : List Bool := [false]
def fq_383 (i : Fin 1) : Bool := fq_383_list.getD i.1 false
theorem j_383_force_checked : ObeliskDictionary.evalForce fw_383 0 fq_383 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_384_list : List Nat := [0]
def fw_384 (i : Fin 1) : Nat := fw_384_list.getD i.1 0
def fq_384_list : List Bool := [false]
def fq_384 (i : Fin 1) : Bool := fq_384_list.getD i.1 false
theorem j_384_force_checked : ObeliskDictionary.evalForce fw_384 0 fq_384 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_385_list : List Nat := [0]
def fw_385 (i : Fin 1) : Nat := fw_385_list.getD i.1 0
def fq_385_list : List Bool := [false]
def fq_385 (i : Fin 1) : Bool := fq_385_list.getD i.1 false
theorem j_385_force_checked : ObeliskDictionary.evalForce fw_385 0 fq_385 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_386_list : List Nat := [0]
def fw_386 (i : Fin 1) : Nat := fw_386_list.getD i.1 0
def fq_386_list : List Bool := [false]
def fq_386 (i : Fin 1) : Bool := fq_386_list.getD i.1 false
theorem j_386_force_checked : ObeliskDictionary.evalForce fw_386 0 fq_386 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_387_list : List Nat := [0]
def fw_387 (i : Fin 1) : Nat := fw_387_list.getD i.1 0
def fq_387_list : List Bool := [false]
def fq_387 (i : Fin 1) : Bool := fq_387_list.getD i.1 false
theorem j_387_force_checked : ObeliskDictionary.evalForce fw_387 0 fq_387 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_388_list : List Nat := [0]
def fw_388 (i : Fin 1) : Nat := fw_388_list.getD i.1 0
def fq_388_list : List Bool := [false]
def fq_388 (i : Fin 1) : Bool := fq_388_list.getD i.1 false
theorem j_388_force_checked : ObeliskDictionary.evalForce fw_388 0 fq_388 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_389_list : List Nat := [0]
def fw_389 (i : Fin 1) : Nat := fw_389_list.getD i.1 0
def fq_389_list : List Bool := [false]
def fq_389 (i : Fin 1) : Bool := fq_389_list.getD i.1 false
theorem j_389_force_checked : ObeliskDictionary.evalForce fw_389 0 fq_389 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_390_list : List Nat := [0]
def fw_390 (i : Fin 1) : Nat := fw_390_list.getD i.1 0
def fq_390_list : List Bool := [false]
def fq_390 (i : Fin 1) : Bool := fq_390_list.getD i.1 false
theorem j_390_force_checked : ObeliskDictionary.evalForce fw_390 0 fq_390 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_391_list : List Nat := [0]
def fw_391 (i : Fin 1) : Nat := fw_391_list.getD i.1 0
def fq_391_list : List Bool := [false]
def fq_391 (i : Fin 1) : Bool := fq_391_list.getD i.1 false
theorem j_391_force_checked : ObeliskDictionary.evalForce fw_391 0 fq_391 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_392_list : List Nat := [0]
def fw_392 (i : Fin 1) : Nat := fw_392_list.getD i.1 0
def fq_392_list : List Bool := [false]
def fq_392 (i : Fin 1) : Bool := fq_392_list.getD i.1 false
theorem j_392_force_checked : ObeliskDictionary.evalForce fw_392 0 fq_392 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_393_list : List Nat := [0]
def fw_393 (i : Fin 1) : Nat := fw_393_list.getD i.1 0
def fq_393_list : List Bool := [false]
def fq_393 (i : Fin 1) : Bool := fq_393_list.getD i.1 false
theorem j_393_force_checked : ObeliskDictionary.evalForce fw_393 0 fq_393 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_394_list : List Nat := [0]
def fw_394 (i : Fin 1) : Nat := fw_394_list.getD i.1 0
def fq_394_list : List Bool := [false]
def fq_394 (i : Fin 1) : Bool := fq_394_list.getD i.1 false
theorem j_394_force_checked : ObeliskDictionary.evalForce fw_394 0 fq_394 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_395_list : List Nat := [0]
def fw_395 (i : Fin 1) : Nat := fw_395_list.getD i.1 0
def fq_395_list : List Bool := [false]
def fq_395 (i : Fin 1) : Bool := fq_395_list.getD i.1 false
theorem j_395_force_checked : ObeliskDictionary.evalForce fw_395 0 fq_395 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_396_list : List Nat := [0]
def fw_396 (i : Fin 1) : Nat := fw_396_list.getD i.1 0
def fq_396_list : List Bool := [false]
def fq_396 (i : Fin 1) : Bool := fq_396_list.getD i.1 false
theorem j_396_force_checked : ObeliskDictionary.evalForce fw_396 0 fq_396 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_397_list : List Nat := [0]
def fw_397 (i : Fin 1) : Nat := fw_397_list.getD i.1 0
def fq_397_list : List Bool := [false]
def fq_397 (i : Fin 1) : Bool := fq_397_list.getD i.1 false
theorem j_397_force_checked : ObeliskDictionary.evalForce fw_397 0 fq_397 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_398_list : List Nat := [0]
def fw_398 (i : Fin 1) : Nat := fw_398_list.getD i.1 0
def fq_398_list : List Bool := [false]
def fq_398 (i : Fin 1) : Bool := fq_398_list.getD i.1 false
theorem j_398_force_checked : ObeliskDictionary.evalForce fw_398 0 fq_398 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_399_list : List Nat := [0]
def fw_399 (i : Fin 1) : Nat := fw_399_list.getD i.1 0
def fq_399_list : List Bool := [false]
def fq_399 (i : Fin 1) : Bool := fq_399_list.getD i.1 false
theorem j_399_force_checked : ObeliskDictionary.evalForce fw_399 0 fq_399 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_400_list : List Nat := [0]
def fw_400 (i : Fin 1) : Nat := fw_400_list.getD i.1 0
def fq_400_list : List Bool := [false]
def fq_400 (i : Fin 1) : Bool := fq_400_list.getD i.1 false
theorem j_400_force_checked : ObeliskDictionary.evalForce fw_400 0 fq_400 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_401_list : List Nat := [0]
def fw_401 (i : Fin 1) : Nat := fw_401_list.getD i.1 0
def fq_401_list : List Bool := [false]
def fq_401 (i : Fin 1) : Bool := fq_401_list.getD i.1 false
theorem j_401_force_checked : ObeliskDictionary.evalForce fw_401 0 fq_401 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_402_list : List Nat := [0]
def fw_402 (i : Fin 1) : Nat := fw_402_list.getD i.1 0
def fq_402_list : List Bool := [false]
def fq_402 (i : Fin 1) : Bool := fq_402_list.getD i.1 false
theorem j_402_force_checked : ObeliskDictionary.evalForce fw_402 0 fq_402 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_403_list : List Nat := [0]
def fw_403 (i : Fin 1) : Nat := fw_403_list.getD i.1 0
def fq_403_list : List Bool := [false]
def fq_403 (i : Fin 1) : Bool := fq_403_list.getD i.1 false
theorem j_403_force_checked : ObeliskDictionary.evalForce fw_403 0 fq_403 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_404_list : List Nat := [0]
def fw_404 (i : Fin 1) : Nat := fw_404_list.getD i.1 0
def fq_404_list : List Bool := [false]
def fq_404 (i : Fin 1) : Bool := fq_404_list.getD i.1 false
theorem j_404_force_checked : ObeliskDictionary.evalForce fw_404 0 fq_404 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_405_list : List Nat := [0]
def fw_405 (i : Fin 1) : Nat := fw_405_list.getD i.1 0
def fq_405_list : List Bool := [false]
def fq_405 (i : Fin 1) : Bool := fq_405_list.getD i.1 false
theorem j_405_force_checked : ObeliskDictionary.evalForce fw_405 0 fq_405 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_406_list : List Nat := [0]
def fw_406 (i : Fin 1) : Nat := fw_406_list.getD i.1 0
def fq_406_list : List Bool := [false]
def fq_406 (i : Fin 1) : Bool := fq_406_list.getD i.1 false
theorem j_406_force_checked : ObeliskDictionary.evalForce fw_406 0 fq_406 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_407_list : List Nat := [0]
def fw_407 (i : Fin 1) : Nat := fw_407_list.getD i.1 0
def fq_407_list : List Bool := [false]
def fq_407 (i : Fin 1) : Bool := fq_407_list.getD i.1 false
theorem j_407_force_checked : ObeliskDictionary.evalForce fw_407 0 fq_407 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_408_list : List Nat := [0]
def fw_408 (i : Fin 1) : Nat := fw_408_list.getD i.1 0
def fq_408_list : List Bool := [false]
def fq_408 (i : Fin 1) : Bool := fq_408_list.getD i.1 false
theorem j_408_force_checked : ObeliskDictionary.evalForce fw_408 0 fq_408 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_409_list : List Nat := [0]
def fw_409 (i : Fin 1) : Nat := fw_409_list.getD i.1 0
def fq_409_list : List Bool := [false]
def fq_409 (i : Fin 1) : Bool := fq_409_list.getD i.1 false
theorem j_409_force_checked : ObeliskDictionary.evalForce fw_409 0 fq_409 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_410_list : List Nat := [0]
def fw_410 (i : Fin 1) : Nat := fw_410_list.getD i.1 0
def fq_410_list : List Bool := [false]
def fq_410 (i : Fin 1) : Bool := fq_410_list.getD i.1 false
theorem j_410_force_checked : ObeliskDictionary.evalForce fw_410 0 fq_410 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_411_list : List Nat := [0]
def fw_411 (i : Fin 1) : Nat := fw_411_list.getD i.1 0
def fq_411_list : List Bool := [false]
def fq_411 (i : Fin 1) : Bool := fq_411_list.getD i.1 false
theorem j_411_force_checked : ObeliskDictionary.evalForce fw_411 0 fq_411 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_412_list : List Nat := [0]
def fw_412 (i : Fin 1) : Nat := fw_412_list.getD i.1 0
def fq_412_list : List Bool := [false]
def fq_412 (i : Fin 1) : Bool := fq_412_list.getD i.1 false
theorem j_412_force_checked : ObeliskDictionary.evalForce fw_412 0 fq_412 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_413_list : List Nat := [0]
def fw_413 (i : Fin 1) : Nat := fw_413_list.getD i.1 0
def fq_413_list : List Bool := [false]
def fq_413 (i : Fin 1) : Bool := fq_413_list.getD i.1 false
theorem j_413_force_checked : ObeliskDictionary.evalForce fw_413 0 fq_413 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_414_list : List Nat := [0]
def fw_414 (i : Fin 1) : Nat := fw_414_list.getD i.1 0
def fq_414_list : List Bool := [false]
def fq_414 (i : Fin 1) : Bool := fq_414_list.getD i.1 false
theorem j_414_force_checked : ObeliskDictionary.evalForce fw_414 0 fq_414 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_415_list : List Nat := [0]
def fw_415 (i : Fin 1) : Nat := fw_415_list.getD i.1 0
def fq_415_list : List Bool := [false]
def fq_415 (i : Fin 1) : Bool := fq_415_list.getD i.1 false
theorem j_415_force_checked : ObeliskDictionary.evalForce fw_415 0 fq_415 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_416_list : List Nat := [0]
def fw_416 (i : Fin 1) : Nat := fw_416_list.getD i.1 0
def fq_416_list : List Bool := [false]
def fq_416 (i : Fin 1) : Bool := fq_416_list.getD i.1 false
theorem j_416_force_checked : ObeliskDictionary.evalForce fw_416 0 fq_416 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_417_list : List Nat := [0]
def fw_417 (i : Fin 1) : Nat := fw_417_list.getD i.1 0
def fq_417_list : List Bool := [false]
def fq_417 (i : Fin 1) : Bool := fq_417_list.getD i.1 false
theorem j_417_force_checked : ObeliskDictionary.evalForce fw_417 0 fq_417 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_418_list : List Nat := [0]
def fw_418 (i : Fin 1) : Nat := fw_418_list.getD i.1 0
def fq_418_list : List Bool := [false]
def fq_418 (i : Fin 1) : Bool := fq_418_list.getD i.1 false
theorem j_418_force_checked : ObeliskDictionary.evalForce fw_418 0 fq_418 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_419_list : List Nat := [0]
def fw_419 (i : Fin 1) : Nat := fw_419_list.getD i.1 0
def fq_419_list : List Bool := [false]
def fq_419 (i : Fin 1) : Bool := fq_419_list.getD i.1 false
theorem j_419_force_checked : ObeliskDictionary.evalForce fw_419 0 fq_419 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_420_list : List Nat := [0]
def fw_420 (i : Fin 1) : Nat := fw_420_list.getD i.1 0
def fq_420_list : List Bool := [false]
def fq_420 (i : Fin 1) : Bool := fq_420_list.getD i.1 false
theorem j_420_force_checked : ObeliskDictionary.evalForce fw_420 0 fq_420 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_421_list : List Nat := [0]
def fw_421 (i : Fin 1) : Nat := fw_421_list.getD i.1 0
def fq_421_list : List Bool := [false]
def fq_421 (i : Fin 1) : Bool := fq_421_list.getD i.1 false
theorem j_421_force_checked : ObeliskDictionary.evalForce fw_421 0 fq_421 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_422_list : List Nat := [0]
def fw_422 (i : Fin 1) : Nat := fw_422_list.getD i.1 0
def fq_422_list : List Bool := [false]
def fq_422 (i : Fin 1) : Bool := fq_422_list.getD i.1 false
theorem j_422_force_checked : ObeliskDictionary.evalForce fw_422 0 fq_422 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_423_list : List Nat := [0]
def fw_423 (i : Fin 1) : Nat := fw_423_list.getD i.1 0
def fq_423_list : List Bool := [false]
def fq_423 (i : Fin 1) : Bool := fq_423_list.getD i.1 false
theorem j_423_force_checked : ObeliskDictionary.evalForce fw_423 0 fq_423 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_424_list : List Nat := [0]
def fw_424 (i : Fin 1) : Nat := fw_424_list.getD i.1 0
def fq_424_list : List Bool := [false]
def fq_424 (i : Fin 1) : Bool := fq_424_list.getD i.1 false
theorem j_424_force_checked : ObeliskDictionary.evalForce fw_424 0 fq_424 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_425_list : List Nat := [0]
def fw_425 (i : Fin 1) : Nat := fw_425_list.getD i.1 0
def fq_425_list : List Bool := [false]
def fq_425 (i : Fin 1) : Bool := fq_425_list.getD i.1 false
theorem j_425_force_checked : ObeliskDictionary.evalForce fw_425 0 fq_425 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_426_list : List Nat := [0]
def fw_426 (i : Fin 1) : Nat := fw_426_list.getD i.1 0
def fq_426_list : List Bool := [false]
def fq_426 (i : Fin 1) : Bool := fq_426_list.getD i.1 false
theorem j_426_force_checked : ObeliskDictionary.evalForce fw_426 0 fq_426 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_427_list : List Nat := [0]
def fw_427 (i : Fin 1) : Nat := fw_427_list.getD i.1 0
def fq_427_list : List Bool := [false]
def fq_427 (i : Fin 1) : Bool := fq_427_list.getD i.1 false
theorem j_427_force_checked : ObeliskDictionary.evalForce fw_427 0 fq_427 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_428_list : List Nat := [0]
def fw_428 (i : Fin 1) : Nat := fw_428_list.getD i.1 0
def fq_428_list : List Bool := [true]
def fq_428 (i : Fin 1) : Bool := fq_428_list.getD i.1 false
theorem j_428_force_checked : ObeliskDictionary.evalForce fw_428 0 fq_428 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_429_list : List Nat := [0]
def fw_429 (i : Fin 1) : Nat := fw_429_list.getD i.1 0
def fq_429_list : List Bool := [false]
def fq_429 (i : Fin 1) : Bool := fq_429_list.getD i.1 false
theorem j_429_force_checked : ObeliskDictionary.evalForce fw_429 0 fq_429 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_430_list : List Nat := [0]
def fw_430 (i : Fin 1) : Nat := fw_430_list.getD i.1 0
def fq_430_list : List Bool := [false]
def fq_430 (i : Fin 1) : Bool := fq_430_list.getD i.1 false
theorem j_430_force_checked : ObeliskDictionary.evalForce fw_430 0 fq_430 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_431_list : List Nat := [0]
def fw_431 (i : Fin 1) : Nat := fw_431_list.getD i.1 0
def fq_431_list : List Bool := [false]
def fq_431 (i : Fin 1) : Bool := fq_431_list.getD i.1 false
theorem j_431_force_checked : ObeliskDictionary.evalForce fw_431 0 fq_431 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_432_list : List Nat := [0]
def fw_432 (i : Fin 1) : Nat := fw_432_list.getD i.1 0
def fq_432_list : List Bool := [false]
def fq_432 (i : Fin 1) : Bool := fq_432_list.getD i.1 false
theorem j_432_force_checked : ObeliskDictionary.evalForce fw_432 0 fq_432 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_433_list : List Nat := [0]
def fw_433 (i : Fin 1) : Nat := fw_433_list.getD i.1 0
def fq_433_list : List Bool := [false]
def fq_433 (i : Fin 1) : Bool := fq_433_list.getD i.1 false
theorem j_433_force_checked : ObeliskDictionary.evalForce fw_433 0 fq_433 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_434_list : List Nat := [0]
def fw_434 (i : Fin 1) : Nat := fw_434_list.getD i.1 0
def fq_434_list : List Bool := [false]
def fq_434 (i : Fin 1) : Bool := fq_434_list.getD i.1 false
theorem j_434_force_checked : ObeliskDictionary.evalForce fw_434 0 fq_434 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_435_list : List Nat := [0]
def fw_435 (i : Fin 1) : Nat := fw_435_list.getD i.1 0
def fq_435_list : List Bool := [false]
def fq_435 (i : Fin 1) : Bool := fq_435_list.getD i.1 false
theorem j_435_force_checked : ObeliskDictionary.evalForce fw_435 0 fq_435 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_436_list : List Nat := [0]
def fw_436 (i : Fin 1) : Nat := fw_436_list.getD i.1 0
def fq_436_list : List Bool := [false]
def fq_436 (i : Fin 1) : Bool := fq_436_list.getD i.1 false
theorem j_436_force_checked : ObeliskDictionary.evalForce fw_436 0 fq_436 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_437_list : List Nat := [0]
def fw_437 (i : Fin 1) : Nat := fw_437_list.getD i.1 0
def fq_437_list : List Bool := [false]
def fq_437 (i : Fin 1) : Bool := fq_437_list.getD i.1 false
theorem j_437_force_checked : ObeliskDictionary.evalForce fw_437 0 fq_437 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_438_list : List Nat := [0]
def fw_438 (i : Fin 1) : Nat := fw_438_list.getD i.1 0
def fq_438_list : List Bool := [false]
def fq_438 (i : Fin 1) : Bool := fq_438_list.getD i.1 false
theorem j_438_force_checked : ObeliskDictionary.evalForce fw_438 0 fq_438 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_439_list : List Nat := [0]
def fw_439 (i : Fin 1) : Nat := fw_439_list.getD i.1 0
def fq_439_list : List Bool := [false]
def fq_439 (i : Fin 1) : Bool := fq_439_list.getD i.1 false
theorem j_439_force_checked : ObeliskDictionary.evalForce fw_439 0 fq_439 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_440_list : List Nat := [0]
def fw_440 (i : Fin 1) : Nat := fw_440_list.getD i.1 0
def fq_440_list : List Bool := [false]
def fq_440 (i : Fin 1) : Bool := fq_440_list.getD i.1 false
theorem j_440_force_checked : ObeliskDictionary.evalForce fw_440 0 fq_440 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_441_list : List Nat := [0]
def fw_441 (i : Fin 1) : Nat := fw_441_list.getD i.1 0
def fq_441_list : List Bool := [false]
def fq_441 (i : Fin 1) : Bool := fq_441_list.getD i.1 false
theorem j_441_force_checked : ObeliskDictionary.evalForce fw_441 0 fq_441 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_442_list : List Nat := [0]
def fw_442 (i : Fin 1) : Nat := fw_442_list.getD i.1 0
def fq_442_list : List Bool := [false]
def fq_442 (i : Fin 1) : Bool := fq_442_list.getD i.1 false
theorem j_442_force_checked : ObeliskDictionary.evalForce fw_442 0 fq_442 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_443_list : List Nat := [0]
def fw_443 (i : Fin 1) : Nat := fw_443_list.getD i.1 0
def fq_443_list : List Bool := [false]
def fq_443 (i : Fin 1) : Bool := fq_443_list.getD i.1 false
theorem j_443_force_checked : ObeliskDictionary.evalForce fw_443 0 fq_443 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_444_list : List Nat := [0]
def fw_444 (i : Fin 1) : Nat := fw_444_list.getD i.1 0
def fq_444_list : List Bool := [false]
def fq_444 (i : Fin 1) : Bool := fq_444_list.getD i.1 false
theorem j_444_force_checked : ObeliskDictionary.evalForce fw_444 0 fq_444 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_445_list : List Nat := [0]
def fw_445 (i : Fin 1) : Nat := fw_445_list.getD i.1 0
def fq_445_list : List Bool := [false]
def fq_445 (i : Fin 1) : Bool := fq_445_list.getD i.1 false
theorem j_445_force_checked : ObeliskDictionary.evalForce fw_445 0 fq_445 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_446_list : List Nat := [0]
def fw_446 (i : Fin 1) : Nat := fw_446_list.getD i.1 0
def fq_446_list : List Bool := [false]
def fq_446 (i : Fin 1) : Bool := fq_446_list.getD i.1 false
theorem j_446_force_checked : ObeliskDictionary.evalForce fw_446 0 fq_446 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_447_list : List Nat := [0]
def fw_447 (i : Fin 1) : Nat := fw_447_list.getD i.1 0
def fq_447_list : List Bool := [false]
def fq_447 (i : Fin 1) : Bool := fq_447_list.getD i.1 false
theorem j_447_force_checked : ObeliskDictionary.evalForce fw_447 0 fq_447 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_448_list : List Nat := [0]
def fw_448 (i : Fin 1) : Nat := fw_448_list.getD i.1 0
def fq_448_list : List Bool := [false]
def fq_448 (i : Fin 1) : Bool := fq_448_list.getD i.1 false
theorem j_448_force_checked : ObeliskDictionary.evalForce fw_448 0 fq_448 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_449_list : List Nat := [0]
def fw_449 (i : Fin 1) : Nat := fw_449_list.getD i.1 0
def fq_449_list : List Bool := [true]
def fq_449 (i : Fin 1) : Bool := fq_449_list.getD i.1 false
theorem j_449_force_checked : ObeliskDictionary.evalForce fw_449 0 fq_449 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_450_list : List Nat := [0]
def fw_450 (i : Fin 1) : Nat := fw_450_list.getD i.1 0
def fq_450_list : List Bool := [false]
def fq_450 (i : Fin 1) : Bool := fq_450_list.getD i.1 false
theorem j_450_force_checked : ObeliskDictionary.evalForce fw_450 0 fq_450 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_451_list : List Nat := [0]
def fw_451 (i : Fin 1) : Nat := fw_451_list.getD i.1 0
def fq_451_list : List Bool := [false]
def fq_451 (i : Fin 1) : Bool := fq_451_list.getD i.1 false
theorem j_451_force_checked : ObeliskDictionary.evalForce fw_451 0 fq_451 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_452_list : List Nat := [0]
def fw_452 (i : Fin 1) : Nat := fw_452_list.getD i.1 0
def fq_452_list : List Bool := [false]
def fq_452 (i : Fin 1) : Bool := fq_452_list.getD i.1 false
theorem j_452_force_checked : ObeliskDictionary.evalForce fw_452 0 fq_452 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_453_list : List Nat := [0]
def fw_453 (i : Fin 1) : Nat := fw_453_list.getD i.1 0
def fq_453_list : List Bool := [false]
def fq_453 (i : Fin 1) : Bool := fq_453_list.getD i.1 false
theorem j_453_force_checked : ObeliskDictionary.evalForce fw_453 0 fq_453 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_454_list : List Nat := [0]
def fw_454 (i : Fin 1) : Nat := fw_454_list.getD i.1 0
def fq_454_list : List Bool := [false]
def fq_454 (i : Fin 1) : Bool := fq_454_list.getD i.1 false
theorem j_454_force_checked : ObeliskDictionary.evalForce fw_454 0 fq_454 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_455_list : List Nat := [0]
def fw_455 (i : Fin 1) : Nat := fw_455_list.getD i.1 0
def fq_455_list : List Bool := [false]
def fq_455 (i : Fin 1) : Bool := fq_455_list.getD i.1 false
theorem j_455_force_checked : ObeliskDictionary.evalForce fw_455 0 fq_455 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_456_list : List Nat := [0]
def fw_456 (i : Fin 1) : Nat := fw_456_list.getD i.1 0
def fq_456_list : List Bool := [false]
def fq_456 (i : Fin 1) : Bool := fq_456_list.getD i.1 false
theorem j_456_force_checked : ObeliskDictionary.evalForce fw_456 0 fq_456 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_457_list : List Nat := [0]
def fw_457 (i : Fin 1) : Nat := fw_457_list.getD i.1 0
def fq_457_list : List Bool := [false]
def fq_457 (i : Fin 1) : Bool := fq_457_list.getD i.1 false
theorem j_457_force_checked : ObeliskDictionary.evalForce fw_457 0 fq_457 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_458_list : List Nat := [0]
def fw_458 (i : Fin 1) : Nat := fw_458_list.getD i.1 0
def fq_458_list : List Bool := [false]
def fq_458 (i : Fin 1) : Bool := fq_458_list.getD i.1 false
theorem j_458_force_checked : ObeliskDictionary.evalForce fw_458 0 fq_458 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_459_list : List Nat := [0]
def fw_459 (i : Fin 1) : Nat := fw_459_list.getD i.1 0
def fq_459_list : List Bool := [false]
def fq_459 (i : Fin 1) : Bool := fq_459_list.getD i.1 false
theorem j_459_force_checked : ObeliskDictionary.evalForce fw_459 0 fq_459 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_460_list : List Nat := [0]
def fw_460 (i : Fin 1) : Nat := fw_460_list.getD i.1 0
def fq_460_list : List Bool := [false]
def fq_460 (i : Fin 1) : Bool := fq_460_list.getD i.1 false
theorem j_460_force_checked : ObeliskDictionary.evalForce fw_460 0 fq_460 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_461_list : List Nat := [0]
def fw_461 (i : Fin 1) : Nat := fw_461_list.getD i.1 0
def fq_461_list : List Bool := [false]
def fq_461 (i : Fin 1) : Bool := fq_461_list.getD i.1 false
theorem j_461_force_checked : ObeliskDictionary.evalForce fw_461 0 fq_461 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_462_list : List Nat := [0]
def fw_462 (i : Fin 1) : Nat := fw_462_list.getD i.1 0
def fq_462_list : List Bool := [false]
def fq_462 (i : Fin 1) : Bool := fq_462_list.getD i.1 false
theorem j_462_force_checked : ObeliskDictionary.evalForce fw_462 0 fq_462 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_463_list : List Nat := [0]
def fw_463 (i : Fin 1) : Nat := fw_463_list.getD i.1 0
def fq_463_list : List Bool := [false]
def fq_463 (i : Fin 1) : Bool := fq_463_list.getD i.1 false
theorem j_463_force_checked : ObeliskDictionary.evalForce fw_463 0 fq_463 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_464_list : List Nat := [0]
def fw_464 (i : Fin 1) : Nat := fw_464_list.getD i.1 0
def fq_464_list : List Bool := [false]
def fq_464 (i : Fin 1) : Bool := fq_464_list.getD i.1 false
theorem j_464_force_checked : ObeliskDictionary.evalForce fw_464 0 fq_464 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_465_list : List Nat := [0]
def fw_465 (i : Fin 1) : Nat := fw_465_list.getD i.1 0
def fq_465_list : List Bool := [false]
def fq_465 (i : Fin 1) : Bool := fq_465_list.getD i.1 false
theorem j_465_force_checked : ObeliskDictionary.evalForce fw_465 0 fq_465 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_466_list : List Nat := [0]
def fw_466 (i : Fin 1) : Nat := fw_466_list.getD i.1 0
def fq_466_list : List Bool := [false]
def fq_466 (i : Fin 1) : Bool := fq_466_list.getD i.1 false
theorem j_466_force_checked : ObeliskDictionary.evalForce fw_466 0 fq_466 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_467_list : List Nat := [0]
def fw_467 (i : Fin 1) : Nat := fw_467_list.getD i.1 0
def fq_467_list : List Bool := [false]
def fq_467 (i : Fin 1) : Bool := fq_467_list.getD i.1 false
theorem j_467_force_checked : ObeliskDictionary.evalForce fw_467 0 fq_467 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_468_list : List Nat := [0]
def fw_468 (i : Fin 1) : Nat := fw_468_list.getD i.1 0
def fq_468_list : List Bool := [false]
def fq_468 (i : Fin 1) : Bool := fq_468_list.getD i.1 false
theorem j_468_force_checked : ObeliskDictionary.evalForce fw_468 0 fq_468 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_469_list : List Nat := [0]
def fw_469 (i : Fin 1) : Nat := fw_469_list.getD i.1 0
def fq_469_list : List Bool := [false]
def fq_469 (i : Fin 1) : Bool := fq_469_list.getD i.1 false
theorem j_469_force_checked : ObeliskDictionary.evalForce fw_469 0 fq_469 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_470_list : List Nat := [0]
def fw_470 (i : Fin 1) : Nat := fw_470_list.getD i.1 0
def fq_470_list : List Bool := [true]
def fq_470 (i : Fin 1) : Bool := fq_470_list.getD i.1 false
theorem j_470_force_checked : ObeliskDictionary.evalForce fw_470 0 fq_470 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_471_list : List Nat := [0]
def fw_471 (i : Fin 1) : Nat := fw_471_list.getD i.1 0
def fq_471_list : List Bool := [false]
def fq_471 (i : Fin 1) : Bool := fq_471_list.getD i.1 false
theorem j_471_force_checked : ObeliskDictionary.evalForce fw_471 0 fq_471 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_472_list : List Nat := [0]
def fw_472 (i : Fin 1) : Nat := fw_472_list.getD i.1 0
def fq_472_list : List Bool := [false]
def fq_472 (i : Fin 1) : Bool := fq_472_list.getD i.1 false
theorem j_472_force_checked : ObeliskDictionary.evalForce fw_472 0 fq_472 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_473_list : List Nat := [0]
def fw_473 (i : Fin 1) : Nat := fw_473_list.getD i.1 0
def fq_473_list : List Bool := [false]
def fq_473 (i : Fin 1) : Bool := fq_473_list.getD i.1 false
theorem j_473_force_checked : ObeliskDictionary.evalForce fw_473 0 fq_473 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_474_list : List Nat := [0]
def fw_474 (i : Fin 1) : Nat := fw_474_list.getD i.1 0
def fq_474_list : List Bool := [false]
def fq_474 (i : Fin 1) : Bool := fq_474_list.getD i.1 false
theorem j_474_force_checked : ObeliskDictionary.evalForce fw_474 0 fq_474 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_475_list : List Nat := [0]
def fw_475 (i : Fin 1) : Nat := fw_475_list.getD i.1 0
def fq_475_list : List Bool := [false]
def fq_475 (i : Fin 1) : Bool := fq_475_list.getD i.1 false
theorem j_475_force_checked : ObeliskDictionary.evalForce fw_475 0 fq_475 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_476_list : List Nat := [0]
def fw_476 (i : Fin 1) : Nat := fw_476_list.getD i.1 0
def fq_476_list : List Bool := [false]
def fq_476 (i : Fin 1) : Bool := fq_476_list.getD i.1 false
theorem j_476_force_checked : ObeliskDictionary.evalForce fw_476 0 fq_476 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_477_list : List Nat := [0]
def fw_477 (i : Fin 1) : Nat := fw_477_list.getD i.1 0
def fq_477_list : List Bool := [false]
def fq_477 (i : Fin 1) : Bool := fq_477_list.getD i.1 false
theorem j_477_force_checked : ObeliskDictionary.evalForce fw_477 0 fq_477 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_478_list : List Nat := [0]
def fw_478 (i : Fin 1) : Nat := fw_478_list.getD i.1 0
def fq_478_list : List Bool := [false]
def fq_478 (i : Fin 1) : Bool := fq_478_list.getD i.1 false
theorem j_478_force_checked : ObeliskDictionary.evalForce fw_478 0 fq_478 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_479_list : List Nat := [0]
def fw_479 (i : Fin 1) : Nat := fw_479_list.getD i.1 0
def fq_479_list : List Bool := [false]
def fq_479 (i : Fin 1) : Bool := fq_479_list.getD i.1 false
theorem j_479_force_checked : ObeliskDictionary.evalForce fw_479 0 fq_479 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_480_list : List Nat := [0]
def fw_480 (i : Fin 1) : Nat := fw_480_list.getD i.1 0
def fq_480_list : List Bool := [false]
def fq_480 (i : Fin 1) : Bool := fq_480_list.getD i.1 false
theorem j_480_force_checked : ObeliskDictionary.evalForce fw_480 0 fq_480 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_481_list : List Nat := [0]
def fw_481 (i : Fin 1) : Nat := fw_481_list.getD i.1 0
def fq_481_list : List Bool := [false]
def fq_481 (i : Fin 1) : Bool := fq_481_list.getD i.1 false
theorem j_481_force_checked : ObeliskDictionary.evalForce fw_481 0 fq_481 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_482_list : List Nat := [0]
def fw_482 (i : Fin 1) : Nat := fw_482_list.getD i.1 0
def fq_482_list : List Bool := [false]
def fq_482 (i : Fin 1) : Bool := fq_482_list.getD i.1 false
theorem j_482_force_checked : ObeliskDictionary.evalForce fw_482 0 fq_482 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_483_list : List Nat := [0]
def fw_483 (i : Fin 1) : Nat := fw_483_list.getD i.1 0
def fq_483_list : List Bool := [false]
def fq_483 (i : Fin 1) : Bool := fq_483_list.getD i.1 false
theorem j_483_force_checked : ObeliskDictionary.evalForce fw_483 0 fq_483 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_484_list : List Nat := [0]
def fw_484 (i : Fin 1) : Nat := fw_484_list.getD i.1 0
def fq_484_list : List Bool := [false]
def fq_484 (i : Fin 1) : Bool := fq_484_list.getD i.1 false
theorem j_484_force_checked : ObeliskDictionary.evalForce fw_484 0 fq_484 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_485_list : List Nat := [0]
def fw_485 (i : Fin 1) : Nat := fw_485_list.getD i.1 0
def fq_485_list : List Bool := [false]
def fq_485 (i : Fin 1) : Bool := fq_485_list.getD i.1 false
theorem j_485_force_checked : ObeliskDictionary.evalForce fw_485 0 fq_485 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_486_list : List Nat := [0]
def fw_486 (i : Fin 1) : Nat := fw_486_list.getD i.1 0
def fq_486_list : List Bool := [false]
def fq_486 (i : Fin 1) : Bool := fq_486_list.getD i.1 false
theorem j_486_force_checked : ObeliskDictionary.evalForce fw_486 0 fq_486 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_487_list : List Nat := [0]
def fw_487 (i : Fin 1) : Nat := fw_487_list.getD i.1 0
def fq_487_list : List Bool := [false]
def fq_487 (i : Fin 1) : Bool := fq_487_list.getD i.1 false
theorem j_487_force_checked : ObeliskDictionary.evalForce fw_487 0 fq_487 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_488_list : List Nat := [0]
def fw_488 (i : Fin 1) : Nat := fw_488_list.getD i.1 0
def fq_488_list : List Bool := [false]
def fq_488 (i : Fin 1) : Bool := fq_488_list.getD i.1 false
theorem j_488_force_checked : ObeliskDictionary.evalForce fw_488 0 fq_488 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_489_list : List Nat := [0]
def fw_489 (i : Fin 1) : Nat := fw_489_list.getD i.1 0
def fq_489_list : List Bool := [false]
def fq_489 (i : Fin 1) : Bool := fq_489_list.getD i.1 false
theorem j_489_force_checked : ObeliskDictionary.evalForce fw_489 0 fq_489 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_490_list : List Nat := [0]
def fw_490 (i : Fin 1) : Nat := fw_490_list.getD i.1 0
def fq_490_list : List Bool := [false]
def fq_490 (i : Fin 1) : Bool := fq_490_list.getD i.1 false
theorem j_490_force_checked : ObeliskDictionary.evalForce fw_490 0 fq_490 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_491_list : List Nat := [0]
def fw_491 (i : Fin 1) : Nat := fw_491_list.getD i.1 0
def fq_491_list : List Bool := [false]
def fq_491 (i : Fin 1) : Bool := fq_491_list.getD i.1 false
theorem j_491_force_checked : ObeliskDictionary.evalForce fw_491 0 fq_491 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_492_list : List Nat := [0]
def fw_492 (i : Fin 1) : Nat := fw_492_list.getD i.1 0
def fq_492_list : List Bool := [false]
def fq_492 (i : Fin 1) : Bool := fq_492_list.getD i.1 false
theorem j_492_force_checked : ObeliskDictionary.evalForce fw_492 0 fq_492 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_493_list : List Nat := [0]
def fw_493 (i : Fin 1) : Nat := fw_493_list.getD i.1 0
def fq_493_list : List Bool := [false]
def fq_493 (i : Fin 1) : Bool := fq_493_list.getD i.1 false
theorem j_493_force_checked : ObeliskDictionary.evalForce fw_493 0 fq_493 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_494_list : List Nat := [0]
def fw_494 (i : Fin 1) : Nat := fw_494_list.getD i.1 0
def fq_494_list : List Bool := [false]
def fq_494 (i : Fin 1) : Bool := fq_494_list.getD i.1 false
theorem j_494_force_checked : ObeliskDictionary.evalForce fw_494 0 fq_494 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_495_list : List Nat := [0]
def fw_495 (i : Fin 1) : Nat := fw_495_list.getD i.1 0
def fq_495_list : List Bool := [false]
def fq_495 (i : Fin 1) : Bool := fq_495_list.getD i.1 false
theorem j_495_force_checked : ObeliskDictionary.evalForce fw_495 0 fq_495 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_496_list : List Nat := [0]
def fw_496 (i : Fin 1) : Nat := fw_496_list.getD i.1 0
def fq_496_list : List Bool := [false]
def fq_496 (i : Fin 1) : Bool := fq_496_list.getD i.1 false
theorem j_496_force_checked : ObeliskDictionary.evalForce fw_496 0 fq_496 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_497_list : List Nat := [0]
def fw_497 (i : Fin 1) : Nat := fw_497_list.getD i.1 0
def fq_497_list : List Bool := [false]
def fq_497 (i : Fin 1) : Bool := fq_497_list.getD i.1 false
theorem j_497_force_checked : ObeliskDictionary.evalForce fw_497 0 fq_497 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_498_list : List Nat := [0]
def fw_498 (i : Fin 1) : Nat := fw_498_list.getD i.1 0
def fq_498_list : List Bool := [false]
def fq_498 (i : Fin 1) : Bool := fq_498_list.getD i.1 false
theorem j_498_force_checked : ObeliskDictionary.evalForce fw_498 0 fq_498 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_499_list : List Nat := [0]
def fw_499 (i : Fin 1) : Nat := fw_499_list.getD i.1 0
def fq_499_list : List Bool := [false]
def fq_499 (i : Fin 1) : Bool := fq_499_list.getD i.1 false
theorem j_499_force_checked : ObeliskDictionary.evalForce fw_499 0 fq_499 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_500_list : List Nat := [0]
def fw_500 (i : Fin 1) : Nat := fw_500_list.getD i.1 0
def fq_500_list : List Bool := [false]
def fq_500 (i : Fin 1) : Bool := fq_500_list.getD i.1 false
theorem j_500_force_checked : ObeliskDictionary.evalForce fw_500 0 fq_500 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_501_list : List Nat := [0]
def fw_501 (i : Fin 1) : Nat := fw_501_list.getD i.1 0
def fq_501_list : List Bool := [true]
def fq_501 (i : Fin 1) : Bool := fq_501_list.getD i.1 false
theorem j_501_force_checked : ObeliskDictionary.evalForce fw_501 0 fq_501 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_502_list : List Nat := [0]
def fw_502 (i : Fin 1) : Nat := fw_502_list.getD i.1 0
def fq_502_list : List Bool := [false]
def fq_502 (i : Fin 1) : Bool := fq_502_list.getD i.1 false
theorem j_502_force_checked : ObeliskDictionary.evalForce fw_502 0 fq_502 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_503_list : List Nat := [0]
def fw_503 (i : Fin 1) : Nat := fw_503_list.getD i.1 0
def fq_503_list : List Bool := [false]
def fq_503 (i : Fin 1) : Bool := fq_503_list.getD i.1 false
theorem j_503_force_checked : ObeliskDictionary.evalForce fw_503 0 fq_503 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_504_list : List Nat := [0]
def fw_504 (i : Fin 1) : Nat := fw_504_list.getD i.1 0
def fq_504_list : List Bool := [false]
def fq_504 (i : Fin 1) : Bool := fq_504_list.getD i.1 false
theorem j_504_force_checked : ObeliskDictionary.evalForce fw_504 0 fq_504 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_505_list : List Nat := [0]
def fw_505 (i : Fin 1) : Nat := fw_505_list.getD i.1 0
def fq_505_list : List Bool := [false]
def fq_505 (i : Fin 1) : Bool := fq_505_list.getD i.1 false
theorem j_505_force_checked : ObeliskDictionary.evalForce fw_505 0 fq_505 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_506_list : List Nat := [0]
def fw_506 (i : Fin 1) : Nat := fw_506_list.getD i.1 0
def fq_506_list : List Bool := [false]
def fq_506 (i : Fin 1) : Bool := fq_506_list.getD i.1 false
theorem j_506_force_checked : ObeliskDictionary.evalForce fw_506 0 fq_506 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_507_list : List Nat := [0]
def fw_507 (i : Fin 1) : Nat := fw_507_list.getD i.1 0
def fq_507_list : List Bool := [false]
def fq_507 (i : Fin 1) : Bool := fq_507_list.getD i.1 false
theorem j_507_force_checked : ObeliskDictionary.evalForce fw_507 0 fq_507 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_508_list : List Nat := [0]
def fw_508 (i : Fin 1) : Nat := fw_508_list.getD i.1 0
def fq_508_list : List Bool := [false]
def fq_508 (i : Fin 1) : Bool := fq_508_list.getD i.1 false
theorem j_508_force_checked : ObeliskDictionary.evalForce fw_508 0 fq_508 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_509_list : List Nat := [0]
def fw_509 (i : Fin 1) : Nat := fw_509_list.getD i.1 0
def fq_509_list : List Bool := [false]
def fq_509 (i : Fin 1) : Bool := fq_509_list.getD i.1 false
theorem j_509_force_checked : ObeliskDictionary.evalForce fw_509 0 fq_509 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_510_list : List Nat := [0]
def fw_510 (i : Fin 1) : Nat := fw_510_list.getD i.1 0
def fq_510_list : List Bool := [false]
def fq_510 (i : Fin 1) : Bool := fq_510_list.getD i.1 false
theorem j_510_force_checked : ObeliskDictionary.evalForce fw_510 0 fq_510 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_511_list : List Nat := [0]
def fw_511 (i : Fin 1) : Nat := fw_511_list.getD i.1 0
def fq_511_list : List Bool := [false]
def fq_511 (i : Fin 1) : Bool := fq_511_list.getD i.1 false
theorem j_511_force_checked : ObeliskDictionary.evalForce fw_511 0 fq_511 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_512_list : List Nat := [0]
def fw_512 (i : Fin 1) : Nat := fw_512_list.getD i.1 0
def fq_512_list : List Bool := [false]
def fq_512 (i : Fin 1) : Bool := fq_512_list.getD i.1 false
theorem j_512_force_checked : ObeliskDictionary.evalForce fw_512 0 fq_512 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_513_list : List Nat := [0]
def fw_513 (i : Fin 1) : Nat := fw_513_list.getD i.1 0
def fq_513_list : List Bool := [false]
def fq_513 (i : Fin 1) : Bool := fq_513_list.getD i.1 false
theorem j_513_force_checked : ObeliskDictionary.evalForce fw_513 0 fq_513 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_514_list : List Nat := [0]
def fw_514 (i : Fin 1) : Nat := fw_514_list.getD i.1 0
def fq_514_list : List Bool := [false]
def fq_514 (i : Fin 1) : Bool := fq_514_list.getD i.1 false
theorem j_514_force_checked : ObeliskDictionary.evalForce fw_514 0 fq_514 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_515_list : List Nat := [0]
def fw_515 (i : Fin 1) : Nat := fw_515_list.getD i.1 0
def fq_515_list : List Bool := [false]
def fq_515 (i : Fin 1) : Bool := fq_515_list.getD i.1 false
theorem j_515_force_checked : ObeliskDictionary.evalForce fw_515 0 fq_515 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_516_list : List Nat := [0]
def fw_516 (i : Fin 1) : Nat := fw_516_list.getD i.1 0
def fq_516_list : List Bool := [false]
def fq_516 (i : Fin 1) : Bool := fq_516_list.getD i.1 false
theorem j_516_force_checked : ObeliskDictionary.evalForce fw_516 0 fq_516 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_517_list : List Nat := [0]
def fw_517 (i : Fin 1) : Nat := fw_517_list.getD i.1 0
def fq_517_list : List Bool := [false]
def fq_517 (i : Fin 1) : Bool := fq_517_list.getD i.1 false
theorem j_517_force_checked : ObeliskDictionary.evalForce fw_517 0 fq_517 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_518_list : List Nat := [0]
def fw_518 (i : Fin 1) : Nat := fw_518_list.getD i.1 0
def fq_518_list : List Bool := [false]
def fq_518 (i : Fin 1) : Bool := fq_518_list.getD i.1 false
theorem j_518_force_checked : ObeliskDictionary.evalForce fw_518 0 fq_518 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_519_list : List Nat := [0]
def fw_519 (i : Fin 1) : Nat := fw_519_list.getD i.1 0
def fq_519_list : List Bool := [false]
def fq_519 (i : Fin 1) : Bool := fq_519_list.getD i.1 false
theorem j_519_force_checked : ObeliskDictionary.evalForce fw_519 0 fq_519 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_520_list : List Nat := [0]
def fw_520 (i : Fin 1) : Nat := fw_520_list.getD i.1 0
def fq_520_list : List Bool := [false]
def fq_520 (i : Fin 1) : Bool := fq_520_list.getD i.1 false
theorem j_520_force_checked : ObeliskDictionary.evalForce fw_520 0 fq_520 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_521_list : List Nat := [0]
def fw_521 (i : Fin 1) : Nat := fw_521_list.getD i.1 0
def fq_521_list : List Bool := [false]
def fq_521 (i : Fin 1) : Bool := fq_521_list.getD i.1 false
theorem j_521_force_checked : ObeliskDictionary.evalForce fw_521 0 fq_521 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_522_list : List Nat := [0]
def fw_522 (i : Fin 1) : Nat := fw_522_list.getD i.1 0
def fq_522_list : List Bool := [true]
def fq_522 (i : Fin 1) : Bool := fq_522_list.getD i.1 false
theorem j_522_force_checked : ObeliskDictionary.evalForce fw_522 0 fq_522 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_523_list : List Nat := [0]
def fw_523 (i : Fin 1) : Nat := fw_523_list.getD i.1 0
def fq_523_list : List Bool := [false]
def fq_523 (i : Fin 1) : Bool := fq_523_list.getD i.1 false
theorem j_523_force_checked : ObeliskDictionary.evalForce fw_523 0 fq_523 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_524_list : List Nat := [0]
def fw_524 (i : Fin 1) : Nat := fw_524_list.getD i.1 0
def fq_524_list : List Bool := [false]
def fq_524 (i : Fin 1) : Bool := fq_524_list.getD i.1 false
theorem j_524_force_checked : ObeliskDictionary.evalForce fw_524 0 fq_524 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_525_list : List Nat := [0]
def fw_525 (i : Fin 1) : Nat := fw_525_list.getD i.1 0
def fq_525_list : List Bool := [false]
def fq_525 (i : Fin 1) : Bool := fq_525_list.getD i.1 false
theorem j_525_force_checked : ObeliskDictionary.evalForce fw_525 0 fq_525 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_526_list : List Nat := [0]
def fw_526 (i : Fin 1) : Nat := fw_526_list.getD i.1 0
def fq_526_list : List Bool := [false]
def fq_526 (i : Fin 1) : Bool := fq_526_list.getD i.1 false
theorem j_526_force_checked : ObeliskDictionary.evalForce fw_526 0 fq_526 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_527_list : List Nat := [0]
def fw_527 (i : Fin 1) : Nat := fw_527_list.getD i.1 0
def fq_527_list : List Bool := [false]
def fq_527 (i : Fin 1) : Bool := fq_527_list.getD i.1 false
theorem j_527_force_checked : ObeliskDictionary.evalForce fw_527 0 fq_527 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_528_list : List Nat := [0]
def fw_528 (i : Fin 1) : Nat := fw_528_list.getD i.1 0
def fq_528_list : List Bool := [false]
def fq_528 (i : Fin 1) : Bool := fq_528_list.getD i.1 false
theorem j_528_force_checked : ObeliskDictionary.evalForce fw_528 0 fq_528 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_529_list : List Nat := [0]
def fw_529 (i : Fin 1) : Nat := fw_529_list.getD i.1 0
def fq_529_list : List Bool := [false]
def fq_529 (i : Fin 1) : Bool := fq_529_list.getD i.1 false
theorem j_529_force_checked : ObeliskDictionary.evalForce fw_529 0 fq_529 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_530_list : List Nat := [0]
def fw_530 (i : Fin 1) : Nat := fw_530_list.getD i.1 0
def fq_530_list : List Bool := [false]
def fq_530 (i : Fin 1) : Bool := fq_530_list.getD i.1 false
theorem j_530_force_checked : ObeliskDictionary.evalForce fw_530 0 fq_530 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_531_list : List Nat := [0]
def fw_531 (i : Fin 1) : Nat := fw_531_list.getD i.1 0
def fq_531_list : List Bool := [false]
def fq_531 (i : Fin 1) : Bool := fq_531_list.getD i.1 false
theorem j_531_force_checked : ObeliskDictionary.evalForce fw_531 0 fq_531 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_532_list : List Nat := [0]
def fw_532 (i : Fin 1) : Nat := fw_532_list.getD i.1 0
def fq_532_list : List Bool := [false]
def fq_532 (i : Fin 1) : Bool := fq_532_list.getD i.1 false
theorem j_532_force_checked : ObeliskDictionary.evalForce fw_532 0 fq_532 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_533_list : List Nat := [0]
def fw_533 (i : Fin 1) : Nat := fw_533_list.getD i.1 0
def fq_533_list : List Bool := [false]
def fq_533 (i : Fin 1) : Bool := fq_533_list.getD i.1 false
theorem j_533_force_checked : ObeliskDictionary.evalForce fw_533 0 fq_533 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_534_list : List Nat := [0]
def fw_534 (i : Fin 1) : Nat := fw_534_list.getD i.1 0
def fq_534_list : List Bool := [false]
def fq_534 (i : Fin 1) : Bool := fq_534_list.getD i.1 false
theorem j_534_force_checked : ObeliskDictionary.evalForce fw_534 0 fq_534 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_535_list : List Nat := [0]
def fw_535 (i : Fin 1) : Nat := fw_535_list.getD i.1 0
def fq_535_list : List Bool := [false]
def fq_535 (i : Fin 1) : Bool := fq_535_list.getD i.1 false
theorem j_535_force_checked : ObeliskDictionary.evalForce fw_535 0 fq_535 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_536_list : List Nat := [0]
def fw_536 (i : Fin 1) : Nat := fw_536_list.getD i.1 0
def fq_536_list : List Bool := [false]
def fq_536 (i : Fin 1) : Bool := fq_536_list.getD i.1 false
theorem j_536_force_checked : ObeliskDictionary.evalForce fw_536 0 fq_536 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_537_list : List Nat := [0]
def fw_537 (i : Fin 1) : Nat := fw_537_list.getD i.1 0
def fq_537_list : List Bool := [false]
def fq_537 (i : Fin 1) : Bool := fq_537_list.getD i.1 false
theorem j_537_force_checked : ObeliskDictionary.evalForce fw_537 0 fq_537 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_538_list : List Nat := [0]
def fw_538 (i : Fin 1) : Nat := fw_538_list.getD i.1 0
def fq_538_list : List Bool := [false]
def fq_538 (i : Fin 1) : Bool := fq_538_list.getD i.1 false
theorem j_538_force_checked : ObeliskDictionary.evalForce fw_538 0 fq_538 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_539_list : List Nat := [0]
def fw_539 (i : Fin 1) : Nat := fw_539_list.getD i.1 0
def fq_539_list : List Bool := [false]
def fq_539 (i : Fin 1) : Bool := fq_539_list.getD i.1 false
theorem j_539_force_checked : ObeliskDictionary.evalForce fw_539 0 fq_539 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_540_list : List Nat := [0]
def fw_540 (i : Fin 1) : Nat := fw_540_list.getD i.1 0
def fq_540_list : List Bool := [false]
def fq_540 (i : Fin 1) : Bool := fq_540_list.getD i.1 false
theorem j_540_force_checked : ObeliskDictionary.evalForce fw_540 0 fq_540 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_541_list : List Nat := [0]
def fw_541 (i : Fin 1) : Nat := fw_541_list.getD i.1 0
def fq_541_list : List Bool := [false]
def fq_541 (i : Fin 1) : Bool := fq_541_list.getD i.1 false
theorem j_541_force_checked : ObeliskDictionary.evalForce fw_541 0 fq_541 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_542_list : List Nat := [0]
def fw_542 (i : Fin 1) : Nat := fw_542_list.getD i.1 0
def fq_542_list : List Bool := [false]
def fq_542 (i : Fin 1) : Bool := fq_542_list.getD i.1 false
theorem j_542_force_checked : ObeliskDictionary.evalForce fw_542 0 fq_542 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_543_list : List Nat := [0]
def fw_543 (i : Fin 1) : Nat := fw_543_list.getD i.1 0
def fq_543_list : List Bool := [false]
def fq_543 (i : Fin 1) : Bool := fq_543_list.getD i.1 false
theorem j_543_force_checked : ObeliskDictionary.evalForce fw_543 0 fq_543 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_544_list : List Nat := [0]
def fw_544 (i : Fin 1) : Nat := fw_544_list.getD i.1 0
def fq_544_list : List Bool := [false]
def fq_544 (i : Fin 1) : Bool := fq_544_list.getD i.1 false
theorem j_544_force_checked : ObeliskDictionary.evalForce fw_544 0 fq_544 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_545_list : List Nat := [0]
def fw_545 (i : Fin 1) : Nat := fw_545_list.getD i.1 0
def fq_545_list : List Bool := [false]
def fq_545 (i : Fin 1) : Bool := fq_545_list.getD i.1 false
theorem j_545_force_checked : ObeliskDictionary.evalForce fw_545 0 fq_545 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_546_list : List Nat := [0]
def fw_546 (i : Fin 1) : Nat := fw_546_list.getD i.1 0
def fq_546_list : List Bool := [false]
def fq_546 (i : Fin 1) : Bool := fq_546_list.getD i.1 false
theorem j_546_force_checked : ObeliskDictionary.evalForce fw_546 0 fq_546 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_547_list : List Nat := [0]
def fw_547 (i : Fin 1) : Nat := fw_547_list.getD i.1 0
def fq_547_list : List Bool := [false]
def fq_547 (i : Fin 1) : Bool := fq_547_list.getD i.1 false
theorem j_547_force_checked : ObeliskDictionary.evalForce fw_547 0 fq_547 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_548_list : List Nat := [0]
def fw_548 (i : Fin 1) : Nat := fw_548_list.getD i.1 0
def fq_548_list : List Bool := [false]
def fq_548 (i : Fin 1) : Bool := fq_548_list.getD i.1 false
theorem j_548_force_checked : ObeliskDictionary.evalForce fw_548 0 fq_548 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_549_list : List Nat := [0]
def fw_549 (i : Fin 1) : Nat := fw_549_list.getD i.1 0
def fq_549_list : List Bool := [false]
def fq_549 (i : Fin 1) : Bool := fq_549_list.getD i.1 false
theorem j_549_force_checked : ObeliskDictionary.evalForce fw_549 0 fq_549 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_550_list : List Nat := [0]
def fw_550 (i : Fin 1) : Nat := fw_550_list.getD i.1 0
def fq_550_list : List Bool := [false]
def fq_550 (i : Fin 1) : Bool := fq_550_list.getD i.1 false
theorem j_550_force_checked : ObeliskDictionary.evalForce fw_550 0 fq_550 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_551_list : List Nat := [0]
def fw_551 (i : Fin 1) : Nat := fw_551_list.getD i.1 0
def fq_551_list : List Bool := [false]
def fq_551 (i : Fin 1) : Bool := fq_551_list.getD i.1 false
theorem j_551_force_checked : ObeliskDictionary.evalForce fw_551 0 fq_551 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_552_list : List Nat := [0]
def fw_552 (i : Fin 1) : Nat := fw_552_list.getD i.1 0
def fq_552_list : List Bool := [false]
def fq_552 (i : Fin 1) : Bool := fq_552_list.getD i.1 false
theorem j_552_force_checked : ObeliskDictionary.evalForce fw_552 0 fq_552 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_553_list : List Nat := [0]
def fw_553 (i : Fin 1) : Nat := fw_553_list.getD i.1 0
def fq_553_list : List Bool := [false]
def fq_553 (i : Fin 1) : Bool := fq_553_list.getD i.1 false
theorem j_553_force_checked : ObeliskDictionary.evalForce fw_553 0 fq_553 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_554_list : List Nat := [0]
def fw_554 (i : Fin 1) : Nat := fw_554_list.getD i.1 0
def fq_554_list : List Bool := [false]
def fq_554 (i : Fin 1) : Bool := fq_554_list.getD i.1 false
theorem j_554_force_checked : ObeliskDictionary.evalForce fw_554 0 fq_554 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_555_list : List Nat := [0]
def fw_555 (i : Fin 1) : Nat := fw_555_list.getD i.1 0
def fq_555_list : List Bool := [false]
def fq_555 (i : Fin 1) : Bool := fq_555_list.getD i.1 false
theorem j_555_force_checked : ObeliskDictionary.evalForce fw_555 0 fq_555 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_556_list : List Nat := [0]
def fw_556 (i : Fin 1) : Nat := fw_556_list.getD i.1 0
def fq_556_list : List Bool := [false]
def fq_556 (i : Fin 1) : Bool := fq_556_list.getD i.1 false
theorem j_556_force_checked : ObeliskDictionary.evalForce fw_556 0 fq_556 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_557_list : List Nat := [0]
def fw_557 (i : Fin 1) : Nat := fw_557_list.getD i.1 0
def fq_557_list : List Bool := [false]
def fq_557 (i : Fin 1) : Bool := fq_557_list.getD i.1 false
theorem j_557_force_checked : ObeliskDictionary.evalForce fw_557 0 fq_557 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_558_list : List Nat := [0]
def fw_558 (i : Fin 1) : Nat := fw_558_list.getD i.1 0
def fq_558_list : List Bool := [false]
def fq_558 (i : Fin 1) : Bool := fq_558_list.getD i.1 false
theorem j_558_force_checked : ObeliskDictionary.evalForce fw_558 0 fq_558 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_559_list : List Nat := [0]
def fw_559 (i : Fin 1) : Nat := fw_559_list.getD i.1 0
def fq_559_list : List Bool := [false]
def fq_559 (i : Fin 1) : Bool := fq_559_list.getD i.1 false
theorem j_559_force_checked : ObeliskDictionary.evalForce fw_559 0 fq_559 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_560_list : List Nat := [0]
def fw_560 (i : Fin 1) : Nat := fw_560_list.getD i.1 0
def fq_560_list : List Bool := [false]
def fq_560 (i : Fin 1) : Bool := fq_560_list.getD i.1 false
theorem j_560_force_checked : ObeliskDictionary.evalForce fw_560 0 fq_560 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_561_list : List Nat := [0]
def fw_561 (i : Fin 1) : Nat := fw_561_list.getD i.1 0
def fq_561_list : List Bool := [false]
def fq_561 (i : Fin 1) : Bool := fq_561_list.getD i.1 false
theorem j_561_force_checked : ObeliskDictionary.evalForce fw_561 0 fq_561 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_562_list : List Nat := [0]
def fw_562 (i : Fin 1) : Nat := fw_562_list.getD i.1 0
def fq_562_list : List Bool := [false]
def fq_562 (i : Fin 1) : Bool := fq_562_list.getD i.1 false
theorem j_562_force_checked : ObeliskDictionary.evalForce fw_562 0 fq_562 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_563_list : List Nat := [0]
def fw_563 (i : Fin 1) : Nat := fw_563_list.getD i.1 0
def fq_563_list : List Bool := [true]
def fq_563 (i : Fin 1) : Bool := fq_563_list.getD i.1 false
theorem j_563_force_checked : ObeliskDictionary.evalForce fw_563 0 fq_563 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_564_list : List Nat := [0]
def fw_564 (i : Fin 1) : Nat := fw_564_list.getD i.1 0
def fq_564_list : List Bool := [false]
def fq_564 (i : Fin 1) : Bool := fq_564_list.getD i.1 false
theorem j_564_force_checked : ObeliskDictionary.evalForce fw_564 0 fq_564 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_565_list : List Nat := [0]
def fw_565 (i : Fin 1) : Nat := fw_565_list.getD i.1 0
def fq_565_list : List Bool := [false]
def fq_565 (i : Fin 1) : Bool := fq_565_list.getD i.1 false
theorem j_565_force_checked : ObeliskDictionary.evalForce fw_565 0 fq_565 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_566_list : List Nat := [0]
def fw_566 (i : Fin 1) : Nat := fw_566_list.getD i.1 0
def fq_566_list : List Bool := [false]
def fq_566 (i : Fin 1) : Bool := fq_566_list.getD i.1 false
theorem j_566_force_checked : ObeliskDictionary.evalForce fw_566 0 fq_566 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_567_list : List Nat := [0]
def fw_567 (i : Fin 1) : Nat := fw_567_list.getD i.1 0
def fq_567_list : List Bool := [false]
def fq_567 (i : Fin 1) : Bool := fq_567_list.getD i.1 false
theorem j_567_force_checked : ObeliskDictionary.evalForce fw_567 0 fq_567 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_568_list : List Nat := [0]
def fw_568 (i : Fin 1) : Nat := fw_568_list.getD i.1 0
def fq_568_list : List Bool := [false]
def fq_568 (i : Fin 1) : Bool := fq_568_list.getD i.1 false
theorem j_568_force_checked : ObeliskDictionary.evalForce fw_568 0 fq_568 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_569_list : List Nat := [0]
def fw_569 (i : Fin 1) : Nat := fw_569_list.getD i.1 0
def fq_569_list : List Bool := [false]
def fq_569 (i : Fin 1) : Bool := fq_569_list.getD i.1 false
theorem j_569_force_checked : ObeliskDictionary.evalForce fw_569 0 fq_569 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_570_list : List Nat := [0]
def fw_570 (i : Fin 1) : Nat := fw_570_list.getD i.1 0
def fq_570_list : List Bool := [false]
def fq_570 (i : Fin 1) : Bool := fq_570_list.getD i.1 false
theorem j_570_force_checked : ObeliskDictionary.evalForce fw_570 0 fq_570 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_571_list : List Nat := [0]
def fw_571 (i : Fin 1) : Nat := fw_571_list.getD i.1 0
def fq_571_list : List Bool := [false]
def fq_571 (i : Fin 1) : Bool := fq_571_list.getD i.1 false
theorem j_571_force_checked : ObeliskDictionary.evalForce fw_571 0 fq_571 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_572_list : List Nat := [0]
def fw_572 (i : Fin 1) : Nat := fw_572_list.getD i.1 0
def fq_572_list : List Bool := [false]
def fq_572 (i : Fin 1) : Bool := fq_572_list.getD i.1 false
theorem j_572_force_checked : ObeliskDictionary.evalForce fw_572 0 fq_572 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_573_list : List Nat := [0]
def fw_573 (i : Fin 1) : Nat := fw_573_list.getD i.1 0
def fq_573_list : List Bool := [false]
def fq_573 (i : Fin 1) : Bool := fq_573_list.getD i.1 false
theorem j_573_force_checked : ObeliskDictionary.evalForce fw_573 0 fq_573 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_574_list : List Nat := [0]
def fw_574 (i : Fin 1) : Nat := fw_574_list.getD i.1 0
def fq_574_list : List Bool := [false]
def fq_574 (i : Fin 1) : Bool := fq_574_list.getD i.1 false
theorem j_574_force_checked : ObeliskDictionary.evalForce fw_574 0 fq_574 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_575_list : List Nat := [0]
def fw_575 (i : Fin 1) : Nat := fw_575_list.getD i.1 0
def fq_575_list : List Bool := [false]
def fq_575 (i : Fin 1) : Bool := fq_575_list.getD i.1 false
theorem j_575_force_checked : ObeliskDictionary.evalForce fw_575 0 fq_575 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_576_list : List Nat := [0]
def fw_576 (i : Fin 1) : Nat := fw_576_list.getD i.1 0
def fq_576_list : List Bool := [false]
def fq_576 (i : Fin 1) : Bool := fq_576_list.getD i.1 false
theorem j_576_force_checked : ObeliskDictionary.evalForce fw_576 0 fq_576 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_577_list : List Nat := [0]
def fw_577 (i : Fin 1) : Nat := fw_577_list.getD i.1 0
def fq_577_list : List Bool := [false]
def fq_577 (i : Fin 1) : Bool := fq_577_list.getD i.1 false
theorem j_577_force_checked : ObeliskDictionary.evalForce fw_577 0 fq_577 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_578_list : List Nat := [0]
def fw_578 (i : Fin 1) : Nat := fw_578_list.getD i.1 0
def fq_578_list : List Bool := [false]
def fq_578 (i : Fin 1) : Bool := fq_578_list.getD i.1 false
theorem j_578_force_checked : ObeliskDictionary.evalForce fw_578 0 fq_578 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_579_list : List Nat := [0]
def fw_579 (i : Fin 1) : Nat := fw_579_list.getD i.1 0
def fq_579_list : List Bool := [false]
def fq_579 (i : Fin 1) : Bool := fq_579_list.getD i.1 false
theorem j_579_force_checked : ObeliskDictionary.evalForce fw_579 0 fq_579 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_580_list : List Nat := [0]
def fw_580 (i : Fin 1) : Nat := fw_580_list.getD i.1 0
def fq_580_list : List Bool := [false]
def fq_580 (i : Fin 1) : Bool := fq_580_list.getD i.1 false
theorem j_580_force_checked : ObeliskDictionary.evalForce fw_580 0 fq_580 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_581_list : List Nat := [0]
def fw_581 (i : Fin 1) : Nat := fw_581_list.getD i.1 0
def fq_581_list : List Bool := [false]
def fq_581 (i : Fin 1) : Bool := fq_581_list.getD i.1 false
theorem j_581_force_checked : ObeliskDictionary.evalForce fw_581 0 fq_581 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_582_list : List Nat := [0]
def fw_582 (i : Fin 1) : Nat := fw_582_list.getD i.1 0
def fq_582_list : List Bool := [false]
def fq_582 (i : Fin 1) : Bool := fq_582_list.getD i.1 false
theorem j_582_force_checked : ObeliskDictionary.evalForce fw_582 0 fq_582 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_583_list : List Nat := [0]
def fw_583 (i : Fin 1) : Nat := fw_583_list.getD i.1 0
def fq_583_list : List Bool := [false]
def fq_583 (i : Fin 1) : Bool := fq_583_list.getD i.1 false
theorem j_583_force_checked : ObeliskDictionary.evalForce fw_583 0 fq_583 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_584_list : List Nat := [0]
def fw_584 (i : Fin 1) : Nat := fw_584_list.getD i.1 0
def fq_584_list : List Bool := [false]
def fq_584 (i : Fin 1) : Bool := fq_584_list.getD i.1 false
theorem j_584_force_checked : ObeliskDictionary.evalForce fw_584 0 fq_584 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_585_list : List Nat := [0]
def fw_585 (i : Fin 1) : Nat := fw_585_list.getD i.1 0
def fq_585_list : List Bool := [false]
def fq_585 (i : Fin 1) : Bool := fq_585_list.getD i.1 false
theorem j_585_force_checked : ObeliskDictionary.evalForce fw_585 0 fq_585 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_586_list : List Nat := [0]
def fw_586 (i : Fin 1) : Nat := fw_586_list.getD i.1 0
def fq_586_list : List Bool := [false]
def fq_586 (i : Fin 1) : Bool := fq_586_list.getD i.1 false
theorem j_586_force_checked : ObeliskDictionary.evalForce fw_586 0 fq_586 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_587_list : List Nat := [0]
def fw_587 (i : Fin 1) : Nat := fw_587_list.getD i.1 0
def fq_587_list : List Bool := [false]
def fq_587 (i : Fin 1) : Bool := fq_587_list.getD i.1 false
theorem j_587_force_checked : ObeliskDictionary.evalForce fw_587 0 fq_587 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_588_list : List Nat := [0]
def fw_588 (i : Fin 1) : Nat := fw_588_list.getD i.1 0
def fq_588_list : List Bool := [false]
def fq_588 (i : Fin 1) : Bool := fq_588_list.getD i.1 false
theorem j_588_force_checked : ObeliskDictionary.evalForce fw_588 0 fq_588 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_589_list : List Nat := [0]
def fw_589 (i : Fin 1) : Nat := fw_589_list.getD i.1 0
def fq_589_list : List Bool := [false]
def fq_589 (i : Fin 1) : Bool := fq_589_list.getD i.1 false
theorem j_589_force_checked : ObeliskDictionary.evalForce fw_589 0 fq_589 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_590_list : List Nat := [0]
def fw_590 (i : Fin 1) : Nat := fw_590_list.getD i.1 0
def fq_590_list : List Bool := [false]
def fq_590 (i : Fin 1) : Bool := fq_590_list.getD i.1 false
theorem j_590_force_checked : ObeliskDictionary.evalForce fw_590 0 fq_590 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_591_list : List Nat := [0]
def fw_591 (i : Fin 1) : Nat := fw_591_list.getD i.1 0
def fq_591_list : List Bool := [false]
def fq_591 (i : Fin 1) : Bool := fq_591_list.getD i.1 false
theorem j_591_force_checked : ObeliskDictionary.evalForce fw_591 0 fq_591 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_592_list : List Nat := [0]
def fw_592 (i : Fin 1) : Nat := fw_592_list.getD i.1 0
def fq_592_list : List Bool := [false]
def fq_592 (i : Fin 1) : Bool := fq_592_list.getD i.1 false
theorem j_592_force_checked : ObeliskDictionary.evalForce fw_592 0 fq_592 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_593_list : List Nat := [0]
def fw_593 (i : Fin 1) : Nat := fw_593_list.getD i.1 0
def fq_593_list : List Bool := [false]
def fq_593 (i : Fin 1) : Bool := fq_593_list.getD i.1 false
theorem j_593_force_checked : ObeliskDictionary.evalForce fw_593 0 fq_593 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_594_list : List Nat := [0]
def fw_594 (i : Fin 1) : Nat := fw_594_list.getD i.1 0
def fq_594_list : List Bool := [true]
def fq_594 (i : Fin 1) : Bool := fq_594_list.getD i.1 false
theorem j_594_force_checked : ObeliskDictionary.evalForce fw_594 0 fq_594 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_595_list : List Nat := [0]
def fw_595 (i : Fin 1) : Nat := fw_595_list.getD i.1 0
def fq_595_list : List Bool := [false]
def fq_595 (i : Fin 1) : Bool := fq_595_list.getD i.1 false
theorem j_595_force_checked : ObeliskDictionary.evalForce fw_595 0 fq_595 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_596_list : List Nat := [0]
def fw_596 (i : Fin 1) : Nat := fw_596_list.getD i.1 0
def fq_596_list : List Bool := [false]
def fq_596 (i : Fin 1) : Bool := fq_596_list.getD i.1 false
theorem j_596_force_checked : ObeliskDictionary.evalForce fw_596 0 fq_596 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_597_list : List Nat := [0]
def fw_597 (i : Fin 1) : Nat := fw_597_list.getD i.1 0
def fq_597_list : List Bool := [false]
def fq_597 (i : Fin 1) : Bool := fq_597_list.getD i.1 false
theorem j_597_force_checked : ObeliskDictionary.evalForce fw_597 0 fq_597 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_598_list : List Nat := [0]
def fw_598 (i : Fin 1) : Nat := fw_598_list.getD i.1 0
def fq_598_list : List Bool := [false]
def fq_598 (i : Fin 1) : Bool := fq_598_list.getD i.1 false
theorem j_598_force_checked : ObeliskDictionary.evalForce fw_598 0 fq_598 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_599_list : List Nat := [0]
def fw_599 (i : Fin 1) : Nat := fw_599_list.getD i.1 0
def fq_599_list : List Bool := [false]
def fq_599 (i : Fin 1) : Bool := fq_599_list.getD i.1 false
theorem j_599_force_checked : ObeliskDictionary.evalForce fw_599 0 fq_599 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_600_list : List Nat := [0]
def fw_600 (i : Fin 1) : Nat := fw_600_list.getD i.1 0
def fq_600_list : List Bool := [false]
def fq_600 (i : Fin 1) : Bool := fq_600_list.getD i.1 false
theorem j_600_force_checked : ObeliskDictionary.evalForce fw_600 0 fq_600 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_601_list : List Nat := [0]
def fw_601 (i : Fin 1) : Nat := fw_601_list.getD i.1 0
def fq_601_list : List Bool := [false]
def fq_601 (i : Fin 1) : Bool := fq_601_list.getD i.1 false
theorem j_601_force_checked : ObeliskDictionary.evalForce fw_601 0 fq_601 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_602_list : List Nat := [0]
def fw_602 (i : Fin 1) : Nat := fw_602_list.getD i.1 0
def fq_602_list : List Bool := [false]
def fq_602 (i : Fin 1) : Bool := fq_602_list.getD i.1 false
theorem j_602_force_checked : ObeliskDictionary.evalForce fw_602 0 fq_602 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_603_list : List Nat := [0]
def fw_603 (i : Fin 1) : Nat := fw_603_list.getD i.1 0
def fq_603_list : List Bool := [false]
def fq_603 (i : Fin 1) : Bool := fq_603_list.getD i.1 false
theorem j_603_force_checked : ObeliskDictionary.evalForce fw_603 0 fq_603 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_604_list : List Nat := [0]
def fw_604 (i : Fin 1) : Nat := fw_604_list.getD i.1 0
def fq_604_list : List Bool := [false]
def fq_604 (i : Fin 1) : Bool := fq_604_list.getD i.1 false
theorem j_604_force_checked : ObeliskDictionary.evalForce fw_604 0 fq_604 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_605_list : List Nat := [0]
def fw_605 (i : Fin 1) : Nat := fw_605_list.getD i.1 0
def fq_605_list : List Bool := [false]
def fq_605 (i : Fin 1) : Bool := fq_605_list.getD i.1 false
theorem j_605_force_checked : ObeliskDictionary.evalForce fw_605 0 fq_605 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_606_list : List Nat := [0]
def fw_606 (i : Fin 1) : Nat := fw_606_list.getD i.1 0
def fq_606_list : List Bool := [false]
def fq_606 (i : Fin 1) : Bool := fq_606_list.getD i.1 false
theorem j_606_force_checked : ObeliskDictionary.evalForce fw_606 0 fq_606 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_607_list : List Nat := [0]
def fw_607 (i : Fin 1) : Nat := fw_607_list.getD i.1 0
def fq_607_list : List Bool := [false]
def fq_607 (i : Fin 1) : Bool := fq_607_list.getD i.1 false
theorem j_607_force_checked : ObeliskDictionary.evalForce fw_607 0 fq_607 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_608_list : List Nat := [0]
def fw_608 (i : Fin 1) : Nat := fw_608_list.getD i.1 0
def fq_608_list : List Bool := [false]
def fq_608 (i : Fin 1) : Bool := fq_608_list.getD i.1 false
theorem j_608_force_checked : ObeliskDictionary.evalForce fw_608 0 fq_608 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_609_list : List Nat := [0]
def fw_609 (i : Fin 1) : Nat := fw_609_list.getD i.1 0
def fq_609_list : List Bool := [false]
def fq_609 (i : Fin 1) : Bool := fq_609_list.getD i.1 false
theorem j_609_force_checked : ObeliskDictionary.evalForce fw_609 0 fq_609 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_610_list : List Nat := [0]
def fw_610 (i : Fin 1) : Nat := fw_610_list.getD i.1 0
def fq_610_list : List Bool := [false]
def fq_610 (i : Fin 1) : Bool := fq_610_list.getD i.1 false
theorem j_610_force_checked : ObeliskDictionary.evalForce fw_610 0 fq_610 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_611_list : List Nat := [0]
def fw_611 (i : Fin 1) : Nat := fw_611_list.getD i.1 0
def fq_611_list : List Bool := [false]
def fq_611 (i : Fin 1) : Bool := fq_611_list.getD i.1 false
theorem j_611_force_checked : ObeliskDictionary.evalForce fw_611 0 fq_611 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_612_list : List Nat := [0]
def fw_612 (i : Fin 1) : Nat := fw_612_list.getD i.1 0
def fq_612_list : List Bool := [false]
def fq_612 (i : Fin 1) : Bool := fq_612_list.getD i.1 false
theorem j_612_force_checked : ObeliskDictionary.evalForce fw_612 0 fq_612 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_613_list : List Nat := [0]
def fw_613 (i : Fin 1) : Nat := fw_613_list.getD i.1 0
def fq_613_list : List Bool := [false]
def fq_613 (i : Fin 1) : Bool := fq_613_list.getD i.1 false
theorem j_613_force_checked : ObeliskDictionary.evalForce fw_613 0 fq_613 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_614_list : List Nat := [0]
def fw_614 (i : Fin 1) : Nat := fw_614_list.getD i.1 0
def fq_614_list : List Bool := [false]
def fq_614 (i : Fin 1) : Bool := fq_614_list.getD i.1 false
theorem j_614_force_checked : ObeliskDictionary.evalForce fw_614 0 fq_614 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_615_list : List Nat := [0]
def fw_615 (i : Fin 1) : Nat := fw_615_list.getD i.1 0
def fq_615_list : List Bool := [true]
def fq_615 (i : Fin 1) : Bool := fq_615_list.getD i.1 false
theorem j_615_force_checked : ObeliskDictionary.evalForce fw_615 0 fq_615 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_616_list : List Nat := [0]
def fw_616 (i : Fin 1) : Nat := fw_616_list.getD i.1 0
def fq_616_list : List Bool := [false]
def fq_616 (i : Fin 1) : Bool := fq_616_list.getD i.1 false
theorem j_616_force_checked : ObeliskDictionary.evalForce fw_616 0 fq_616 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_617_list : List Nat := [0]
def fw_617 (i : Fin 1) : Nat := fw_617_list.getD i.1 0
def fq_617_list : List Bool := [false]
def fq_617 (i : Fin 1) : Bool := fq_617_list.getD i.1 false
theorem j_617_force_checked : ObeliskDictionary.evalForce fw_617 0 fq_617 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_618_list : List Nat := [0]
def fw_618 (i : Fin 1) : Nat := fw_618_list.getD i.1 0
def fq_618_list : List Bool := [false]
def fq_618 (i : Fin 1) : Bool := fq_618_list.getD i.1 false
theorem j_618_force_checked : ObeliskDictionary.evalForce fw_618 0 fq_618 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_619_list : List Nat := [0]
def fw_619 (i : Fin 1) : Nat := fw_619_list.getD i.1 0
def fq_619_list : List Bool := [false]
def fq_619 (i : Fin 1) : Bool := fq_619_list.getD i.1 false
theorem j_619_force_checked : ObeliskDictionary.evalForce fw_619 0 fq_619 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_620_list : List Nat := [0]
def fw_620 (i : Fin 1) : Nat := fw_620_list.getD i.1 0
def fq_620_list : List Bool := [false]
def fq_620 (i : Fin 1) : Bool := fq_620_list.getD i.1 false
theorem j_620_force_checked : ObeliskDictionary.evalForce fw_620 0 fq_620 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_621_list : List Nat := [0]
def fw_621 (i : Fin 1) : Nat := fw_621_list.getD i.1 0
def fq_621_list : List Bool := [false]
def fq_621 (i : Fin 1) : Bool := fq_621_list.getD i.1 false
theorem j_621_force_checked : ObeliskDictionary.evalForce fw_621 0 fq_621 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_622_list : List Nat := [0]
def fw_622 (i : Fin 1) : Nat := fw_622_list.getD i.1 0
def fq_622_list : List Bool := [false]
def fq_622 (i : Fin 1) : Bool := fq_622_list.getD i.1 false
theorem j_622_force_checked : ObeliskDictionary.evalForce fw_622 0 fq_622 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_623_list : List Nat := [0]
def fw_623 (i : Fin 1) : Nat := fw_623_list.getD i.1 0
def fq_623_list : List Bool := [false]
def fq_623 (i : Fin 1) : Bool := fq_623_list.getD i.1 false
theorem j_623_force_checked : ObeliskDictionary.evalForce fw_623 0 fq_623 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_624_list : List Nat := [0]
def fw_624 (i : Fin 1) : Nat := fw_624_list.getD i.1 0
def fq_624_list : List Bool := [false]
def fq_624 (i : Fin 1) : Bool := fq_624_list.getD i.1 false
theorem j_624_force_checked : ObeliskDictionary.evalForce fw_624 0 fq_624 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_625_list : List Nat := [0]
def fw_625 (i : Fin 1) : Nat := fw_625_list.getD i.1 0
def fq_625_list : List Bool := [false]
def fq_625 (i : Fin 1) : Bool := fq_625_list.getD i.1 false
theorem j_625_force_checked : ObeliskDictionary.evalForce fw_625 0 fq_625 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_626_list : List Nat := [0]
def fw_626 (i : Fin 1) : Nat := fw_626_list.getD i.1 0
def fq_626_list : List Bool := [false]
def fq_626 (i : Fin 1) : Bool := fq_626_list.getD i.1 false
theorem j_626_force_checked : ObeliskDictionary.evalForce fw_626 0 fq_626 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_627_list : List Nat := [0]
def fw_627 (i : Fin 1) : Nat := fw_627_list.getD i.1 0
def fq_627_list : List Bool := [false]
def fq_627 (i : Fin 1) : Bool := fq_627_list.getD i.1 false
theorem j_627_force_checked : ObeliskDictionary.evalForce fw_627 0 fq_627 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_628_list : List Nat := [0]
def fw_628 (i : Fin 1) : Nat := fw_628_list.getD i.1 0
def fq_628_list : List Bool := [false]
def fq_628 (i : Fin 1) : Bool := fq_628_list.getD i.1 false
theorem j_628_force_checked : ObeliskDictionary.evalForce fw_628 0 fq_628 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_629_list : List Nat := [0]
def fw_629 (i : Fin 1) : Nat := fw_629_list.getD i.1 0
def fq_629_list : List Bool := [false]
def fq_629 (i : Fin 1) : Bool := fq_629_list.getD i.1 false
theorem j_629_force_checked : ObeliskDictionary.evalForce fw_629 0 fq_629 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_630_list : List Nat := [0]
def fw_630 (i : Fin 1) : Nat := fw_630_list.getD i.1 0
def fq_630_list : List Bool := [false]
def fq_630 (i : Fin 1) : Bool := fq_630_list.getD i.1 false
theorem j_630_force_checked : ObeliskDictionary.evalForce fw_630 0 fq_630 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_631_list : List Nat := [0]
def fw_631 (i : Fin 1) : Nat := fw_631_list.getD i.1 0
def fq_631_list : List Bool := [false]
def fq_631 (i : Fin 1) : Bool := fq_631_list.getD i.1 false
theorem j_631_force_checked : ObeliskDictionary.evalForce fw_631 0 fq_631 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_632_list : List Nat := [0]
def fw_632 (i : Fin 1) : Nat := fw_632_list.getD i.1 0
def fq_632_list : List Bool := [false]
def fq_632 (i : Fin 1) : Bool := fq_632_list.getD i.1 false
theorem j_632_force_checked : ObeliskDictionary.evalForce fw_632 0 fq_632 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_633_list : List Nat := [0]
def fw_633 (i : Fin 1) : Nat := fw_633_list.getD i.1 0
def fq_633_list : List Bool := [false]
def fq_633 (i : Fin 1) : Bool := fq_633_list.getD i.1 false
theorem j_633_force_checked : ObeliskDictionary.evalForce fw_633 0 fq_633 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_634_list : List Nat := [0]
def fw_634 (i : Fin 1) : Nat := fw_634_list.getD i.1 0
def fq_634_list : List Bool := [false]
def fq_634 (i : Fin 1) : Bool := fq_634_list.getD i.1 false
theorem j_634_force_checked : ObeliskDictionary.evalForce fw_634 0 fq_634 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_635_list : List Nat := [0]
def fw_635 (i : Fin 1) : Nat := fw_635_list.getD i.1 0
def fq_635_list : List Bool := [false]
def fq_635 (i : Fin 1) : Bool := fq_635_list.getD i.1 false
theorem j_635_force_checked : ObeliskDictionary.evalForce fw_635 0 fq_635 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_636_list : List Nat := [0]
def fw_636 (i : Fin 1) : Nat := fw_636_list.getD i.1 0
def fq_636_list : List Bool := [false]
def fq_636 (i : Fin 1) : Bool := fq_636_list.getD i.1 false
theorem j_636_force_checked : ObeliskDictionary.evalForce fw_636 0 fq_636 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_637_list : List Nat := [0]
def fw_637 (i : Fin 1) : Nat := fw_637_list.getD i.1 0
def fq_637_list : List Bool := [false]
def fq_637 (i : Fin 1) : Bool := fq_637_list.getD i.1 false
theorem j_637_force_checked : ObeliskDictionary.evalForce fw_637 0 fq_637 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_638_list : List Nat := [0]
def fw_638 (i : Fin 1) : Nat := fw_638_list.getD i.1 0
def fq_638_list : List Bool := [false]
def fq_638 (i : Fin 1) : Bool := fq_638_list.getD i.1 false
theorem j_638_force_checked : ObeliskDictionary.evalForce fw_638 0 fq_638 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_639_list : List Nat := [0]
def fw_639 (i : Fin 1) : Nat := fw_639_list.getD i.1 0
def fq_639_list : List Bool := [false]
def fq_639 (i : Fin 1) : Bool := fq_639_list.getD i.1 false
theorem j_639_force_checked : ObeliskDictionary.evalForce fw_639 0 fq_639 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_640_list : List Nat := [0]
def fw_640 (i : Fin 1) : Nat := fw_640_list.getD i.1 0
def fq_640_list : List Bool := [false]
def fq_640 (i : Fin 1) : Bool := fq_640_list.getD i.1 false
theorem j_640_force_checked : ObeliskDictionary.evalForce fw_640 0 fq_640 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_641_list : List Nat := [0]
def fw_641 (i : Fin 1) : Nat := fw_641_list.getD i.1 0
def fq_641_list : List Bool := [false]
def fq_641 (i : Fin 1) : Bool := fq_641_list.getD i.1 false
theorem j_641_force_checked : ObeliskDictionary.evalForce fw_641 0 fq_641 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_642_list : List Nat := [0]
def fw_642 (i : Fin 1) : Nat := fw_642_list.getD i.1 0
def fq_642_list : List Bool := [false]
def fq_642 (i : Fin 1) : Bool := fq_642_list.getD i.1 false
theorem j_642_force_checked : ObeliskDictionary.evalForce fw_642 0 fq_642 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_643_list : List Nat := [0]
def fw_643 (i : Fin 1) : Nat := fw_643_list.getD i.1 0
def fq_643_list : List Bool := [false]
def fq_643 (i : Fin 1) : Bool := fq_643_list.getD i.1 false
theorem j_643_force_checked : ObeliskDictionary.evalForce fw_643 0 fq_643 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_644_list : List Nat := [0]
def fw_644 (i : Fin 1) : Nat := fw_644_list.getD i.1 0
def fq_644_list : List Bool := [false]
def fq_644 (i : Fin 1) : Bool := fq_644_list.getD i.1 false
theorem j_644_force_checked : ObeliskDictionary.evalForce fw_644 0 fq_644 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_645_list : List Nat := [0]
def fw_645 (i : Fin 1) : Nat := fw_645_list.getD i.1 0
def fq_645_list : List Bool := [false]
def fq_645 (i : Fin 1) : Bool := fq_645_list.getD i.1 false
theorem j_645_force_checked : ObeliskDictionary.evalForce fw_645 0 fq_645 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_646_list : List Nat := [0]
def fw_646 (i : Fin 1) : Nat := fw_646_list.getD i.1 0
def fq_646_list : List Bool := [false]
def fq_646 (i : Fin 1) : Bool := fq_646_list.getD i.1 false
theorem j_646_force_checked : ObeliskDictionary.evalForce fw_646 0 fq_646 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_647_list : List Nat := [0]
def fw_647 (i : Fin 1) : Nat := fw_647_list.getD i.1 0
def fq_647_list : List Bool := [false]
def fq_647 (i : Fin 1) : Bool := fq_647_list.getD i.1 false
theorem j_647_force_checked : ObeliskDictionary.evalForce fw_647 0 fq_647 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_648_list : List Nat := [0]
def fw_648 (i : Fin 1) : Nat := fw_648_list.getD i.1 0
def fq_648_list : List Bool := [false]
def fq_648 (i : Fin 1) : Bool := fq_648_list.getD i.1 false
theorem j_648_force_checked : ObeliskDictionary.evalForce fw_648 0 fq_648 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_649_list : List Nat := [0]
def fw_649 (i : Fin 1) : Nat := fw_649_list.getD i.1 0
def fq_649_list : List Bool := [false]
def fq_649 (i : Fin 1) : Bool := fq_649_list.getD i.1 false
theorem j_649_force_checked : ObeliskDictionary.evalForce fw_649 0 fq_649 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_650_list : List Nat := [0]
def fw_650 (i : Fin 1) : Nat := fw_650_list.getD i.1 0
def fq_650_list : List Bool := [false]
def fq_650 (i : Fin 1) : Bool := fq_650_list.getD i.1 false
theorem j_650_force_checked : ObeliskDictionary.evalForce fw_650 0 fq_650 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_651_list : List Nat := [0]
def fw_651 (i : Fin 1) : Nat := fw_651_list.getD i.1 0
def fq_651_list : List Bool := [false]
def fq_651 (i : Fin 1) : Bool := fq_651_list.getD i.1 false
theorem j_651_force_checked : ObeliskDictionary.evalForce fw_651 0 fq_651 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_652_list : List Nat := [0]
def fw_652 (i : Fin 1) : Nat := fw_652_list.getD i.1 0
def fq_652_list : List Bool := [false]
def fq_652 (i : Fin 1) : Bool := fq_652_list.getD i.1 false
theorem j_652_force_checked : ObeliskDictionary.evalForce fw_652 0 fq_652 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_653_list : List Nat := [0]
def fw_653 (i : Fin 1) : Nat := fw_653_list.getD i.1 0
def fq_653_list : List Bool := [false]
def fq_653 (i : Fin 1) : Bool := fq_653_list.getD i.1 false
theorem j_653_force_checked : ObeliskDictionary.evalForce fw_653 0 fq_653 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_654_list : List Nat := [0]
def fw_654 (i : Fin 1) : Nat := fw_654_list.getD i.1 0
def fq_654_list : List Bool := [false]
def fq_654 (i : Fin 1) : Bool := fq_654_list.getD i.1 false
theorem j_654_force_checked : ObeliskDictionary.evalForce fw_654 0 fq_654 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_655_list : List Nat := [0]
def fw_655 (i : Fin 1) : Nat := fw_655_list.getD i.1 0
def fq_655_list : List Bool := [false]
def fq_655 (i : Fin 1) : Bool := fq_655_list.getD i.1 false
theorem j_655_force_checked : ObeliskDictionary.evalForce fw_655 0 fq_655 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_656_list : List Nat := [0]
def fw_656 (i : Fin 1) : Nat := fw_656_list.getD i.1 0
def fq_656_list : List Bool := [true]
def fq_656 (i : Fin 1) : Bool := fq_656_list.getD i.1 false
theorem j_656_force_checked : ObeliskDictionary.evalForce fw_656 0 fq_656 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_657_list : List Nat := [0]
def fw_657 (i : Fin 1) : Nat := fw_657_list.getD i.1 0
def fq_657_list : List Bool := [false]
def fq_657 (i : Fin 1) : Bool := fq_657_list.getD i.1 false
theorem j_657_force_checked : ObeliskDictionary.evalForce fw_657 0 fq_657 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_658_list : List Nat := [0]
def fw_658 (i : Fin 1) : Nat := fw_658_list.getD i.1 0
def fq_658_list : List Bool := [false]
def fq_658 (i : Fin 1) : Bool := fq_658_list.getD i.1 false
theorem j_658_force_checked : ObeliskDictionary.evalForce fw_658 0 fq_658 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_659_list : List Nat := [0]
def fw_659 (i : Fin 1) : Nat := fw_659_list.getD i.1 0
def fq_659_list : List Bool := [false]
def fq_659 (i : Fin 1) : Bool := fq_659_list.getD i.1 false
theorem j_659_force_checked : ObeliskDictionary.evalForce fw_659 0 fq_659 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_660_list : List Nat := [0]
def fw_660 (i : Fin 1) : Nat := fw_660_list.getD i.1 0
def fq_660_list : List Bool := [false]
def fq_660 (i : Fin 1) : Bool := fq_660_list.getD i.1 false
theorem j_660_force_checked : ObeliskDictionary.evalForce fw_660 0 fq_660 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_661_list : List Nat := [0]
def fw_661 (i : Fin 1) : Nat := fw_661_list.getD i.1 0
def fq_661_list : List Bool := [false]
def fq_661 (i : Fin 1) : Bool := fq_661_list.getD i.1 false
theorem j_661_force_checked : ObeliskDictionary.evalForce fw_661 0 fq_661 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_662_list : List Nat := [0]
def fw_662 (i : Fin 1) : Nat := fw_662_list.getD i.1 0
def fq_662_list : List Bool := [false]
def fq_662 (i : Fin 1) : Bool := fq_662_list.getD i.1 false
theorem j_662_force_checked : ObeliskDictionary.evalForce fw_662 0 fq_662 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_663_list : List Nat := [0]
def fw_663 (i : Fin 1) : Nat := fw_663_list.getD i.1 0
def fq_663_list : List Bool := [false]
def fq_663 (i : Fin 1) : Bool := fq_663_list.getD i.1 false
theorem j_663_force_checked : ObeliskDictionary.evalForce fw_663 0 fq_663 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_664_list : List Nat := [0]
def fw_664 (i : Fin 1) : Nat := fw_664_list.getD i.1 0
def fq_664_list : List Bool := [false]
def fq_664 (i : Fin 1) : Bool := fq_664_list.getD i.1 false
theorem j_664_force_checked : ObeliskDictionary.evalForce fw_664 0 fq_664 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_665_list : List Nat := [0]
def fw_665 (i : Fin 1) : Nat := fw_665_list.getD i.1 0
def fq_665_list : List Bool := [false]
def fq_665 (i : Fin 1) : Bool := fq_665_list.getD i.1 false
theorem j_665_force_checked : ObeliskDictionary.evalForce fw_665 0 fq_665 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_666_list : List Nat := [0]
def fw_666 (i : Fin 1) : Nat := fw_666_list.getD i.1 0
def fq_666_list : List Bool := [false]
def fq_666 (i : Fin 1) : Bool := fq_666_list.getD i.1 false
theorem j_666_force_checked : ObeliskDictionary.evalForce fw_666 0 fq_666 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_667_list : List Nat := [0]
def fw_667 (i : Fin 1) : Nat := fw_667_list.getD i.1 0
def fq_667_list : List Bool := [false]
def fq_667 (i : Fin 1) : Bool := fq_667_list.getD i.1 false
theorem j_667_force_checked : ObeliskDictionary.evalForce fw_667 0 fq_667 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_668_list : List Nat := [0]
def fw_668 (i : Fin 1) : Nat := fw_668_list.getD i.1 0
def fq_668_list : List Bool := [false]
def fq_668 (i : Fin 1) : Bool := fq_668_list.getD i.1 false
theorem j_668_force_checked : ObeliskDictionary.evalForce fw_668 0 fq_668 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_669_list : List Nat := [0]
def fw_669 (i : Fin 1) : Nat := fw_669_list.getD i.1 0
def fq_669_list : List Bool := [false]
def fq_669 (i : Fin 1) : Bool := fq_669_list.getD i.1 false
theorem j_669_force_checked : ObeliskDictionary.evalForce fw_669 0 fq_669 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_670_list : List Nat := [0]
def fw_670 (i : Fin 1) : Nat := fw_670_list.getD i.1 0
def fq_670_list : List Bool := [false]
def fq_670 (i : Fin 1) : Bool := fq_670_list.getD i.1 false
theorem j_670_force_checked : ObeliskDictionary.evalForce fw_670 0 fq_670 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_671_list : List Nat := [0]
def fw_671 (i : Fin 1) : Nat := fw_671_list.getD i.1 0
def fq_671_list : List Bool := [false]
def fq_671 (i : Fin 1) : Bool := fq_671_list.getD i.1 false
theorem j_671_force_checked : ObeliskDictionary.evalForce fw_671 0 fq_671 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_672_list : List Nat := [0]
def fw_672 (i : Fin 1) : Nat := fw_672_list.getD i.1 0
def fq_672_list : List Bool := [false]
def fq_672 (i : Fin 1) : Bool := fq_672_list.getD i.1 false
theorem j_672_force_checked : ObeliskDictionary.evalForce fw_672 0 fq_672 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_673_list : List Nat := [0]
def fw_673 (i : Fin 1) : Nat := fw_673_list.getD i.1 0
def fq_673_list : List Bool := [false]
def fq_673 (i : Fin 1) : Bool := fq_673_list.getD i.1 false
theorem j_673_force_checked : ObeliskDictionary.evalForce fw_673 0 fq_673 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_674_list : List Nat := [0]
def fw_674 (i : Fin 1) : Nat := fw_674_list.getD i.1 0
def fq_674_list : List Bool := [false]
def fq_674 (i : Fin 1) : Bool := fq_674_list.getD i.1 false
theorem j_674_force_checked : ObeliskDictionary.evalForce fw_674 0 fq_674 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_675_list : List Nat := [0]
def fw_675 (i : Fin 1) : Nat := fw_675_list.getD i.1 0
def fq_675_list : List Bool := [false]
def fq_675 (i : Fin 1) : Bool := fq_675_list.getD i.1 false
theorem j_675_force_checked : ObeliskDictionary.evalForce fw_675 0 fq_675 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_676_list : List Nat := [0]
def fw_676 (i : Fin 1) : Nat := fw_676_list.getD i.1 0
def fq_676_list : List Bool := [false]
def fq_676 (i : Fin 1) : Bool := fq_676_list.getD i.1 false
theorem j_676_force_checked : ObeliskDictionary.evalForce fw_676 0 fq_676 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_677_list : List Nat := [0]
def fw_677 (i : Fin 1) : Nat := fw_677_list.getD i.1 0
def fq_677_list : List Bool := [false]
def fq_677 (i : Fin 1) : Bool := fq_677_list.getD i.1 false
theorem j_677_force_checked : ObeliskDictionary.evalForce fw_677 0 fq_677 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_678_list : List Nat := [0]
def fw_678 (i : Fin 1) : Nat := fw_678_list.getD i.1 0
def fq_678_list : List Bool := [false]
def fq_678 (i : Fin 1) : Bool := fq_678_list.getD i.1 false
theorem j_678_force_checked : ObeliskDictionary.evalForce fw_678 0 fq_678 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_679_list : List Nat := [0]
def fw_679 (i : Fin 1) : Nat := fw_679_list.getD i.1 0
def fq_679_list : List Bool := [false]
def fq_679 (i : Fin 1) : Bool := fq_679_list.getD i.1 false
theorem j_679_force_checked : ObeliskDictionary.evalForce fw_679 0 fq_679 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_680_list : List Nat := [0]
def fw_680 (i : Fin 1) : Nat := fw_680_list.getD i.1 0
def fq_680_list : List Bool := [false]
def fq_680 (i : Fin 1) : Bool := fq_680_list.getD i.1 false
theorem j_680_force_checked : ObeliskDictionary.evalForce fw_680 0 fq_680 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_681_list : List Nat := [0]
def fw_681 (i : Fin 1) : Nat := fw_681_list.getD i.1 0
def fq_681_list : List Bool := [false]
def fq_681 (i : Fin 1) : Bool := fq_681_list.getD i.1 false
theorem j_681_force_checked : ObeliskDictionary.evalForce fw_681 0 fq_681 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_682_list : List Nat := [0]
def fw_682 (i : Fin 1) : Nat := fw_682_list.getD i.1 0
def fq_682_list : List Bool := [false]
def fq_682 (i : Fin 1) : Bool := fq_682_list.getD i.1 false
theorem j_682_force_checked : ObeliskDictionary.evalForce fw_682 0 fq_682 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_683_list : List Nat := [0]
def fw_683 (i : Fin 1) : Nat := fw_683_list.getD i.1 0
def fq_683_list : List Bool := [false]
def fq_683 (i : Fin 1) : Bool := fq_683_list.getD i.1 false
theorem j_683_force_checked : ObeliskDictionary.evalForce fw_683 0 fq_683 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_684_list : List Nat := [0]
def fw_684 (i : Fin 1) : Nat := fw_684_list.getD i.1 0
def fq_684_list : List Bool := [false]
def fq_684 (i : Fin 1) : Bool := fq_684_list.getD i.1 false
theorem j_684_force_checked : ObeliskDictionary.evalForce fw_684 0 fq_684 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_685_list : List Nat := [0]
def fw_685 (i : Fin 1) : Nat := fw_685_list.getD i.1 0
def fq_685_list : List Bool := [false]
def fq_685 (i : Fin 1) : Bool := fq_685_list.getD i.1 false
theorem j_685_force_checked : ObeliskDictionary.evalForce fw_685 0 fq_685 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_686_list : List Nat := [0]
def fw_686 (i : Fin 1) : Nat := fw_686_list.getD i.1 0
def fq_686_list : List Bool := [false]
def fq_686 (i : Fin 1) : Bool := fq_686_list.getD i.1 false
theorem j_686_force_checked : ObeliskDictionary.evalForce fw_686 0 fq_686 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_687_list : List Nat := [0]
def fw_687 (i : Fin 1) : Nat := fw_687_list.getD i.1 0
def fq_687_list : List Bool := [true]
def fq_687 (i : Fin 1) : Bool := fq_687_list.getD i.1 false
theorem j_687_force_checked : ObeliskDictionary.evalForce fw_687 0 fq_687 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_688_list : List Nat := [0]
def fw_688 (i : Fin 1) : Nat := fw_688_list.getD i.1 0
def fq_688_list : List Bool := [false]
def fq_688 (i : Fin 1) : Bool := fq_688_list.getD i.1 false
theorem j_688_force_checked : ObeliskDictionary.evalForce fw_688 0 fq_688 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_689_list : List Nat := [0]
def fw_689 (i : Fin 1) : Nat := fw_689_list.getD i.1 0
def fq_689_list : List Bool := [false]
def fq_689 (i : Fin 1) : Bool := fq_689_list.getD i.1 false
theorem j_689_force_checked : ObeliskDictionary.evalForce fw_689 0 fq_689 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_690_list : List Nat := [0]
def fw_690 (i : Fin 1) : Nat := fw_690_list.getD i.1 0
def fq_690_list : List Bool := [false]
def fq_690 (i : Fin 1) : Bool := fq_690_list.getD i.1 false
theorem j_690_force_checked : ObeliskDictionary.evalForce fw_690 0 fq_690 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_691_list : List Nat := [0]
def fw_691 (i : Fin 1) : Nat := fw_691_list.getD i.1 0
def fq_691_list : List Bool := [false]
def fq_691 (i : Fin 1) : Bool := fq_691_list.getD i.1 false
theorem j_691_force_checked : ObeliskDictionary.evalForce fw_691 0 fq_691 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_692_list : List Nat := [0]
def fw_692 (i : Fin 1) : Nat := fw_692_list.getD i.1 0
def fq_692_list : List Bool := [false]
def fq_692 (i : Fin 1) : Bool := fq_692_list.getD i.1 false
theorem j_692_force_checked : ObeliskDictionary.evalForce fw_692 0 fq_692 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_693_list : List Nat := [0]
def fw_693 (i : Fin 1) : Nat := fw_693_list.getD i.1 0
def fq_693_list : List Bool := [false]
def fq_693 (i : Fin 1) : Bool := fq_693_list.getD i.1 false
theorem j_693_force_checked : ObeliskDictionary.evalForce fw_693 0 fq_693 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_694_list : List Nat := [0]
def fw_694 (i : Fin 1) : Nat := fw_694_list.getD i.1 0
def fq_694_list : List Bool := [false]
def fq_694 (i : Fin 1) : Bool := fq_694_list.getD i.1 false
theorem j_694_force_checked : ObeliskDictionary.evalForce fw_694 0 fq_694 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_695_list : List Nat := [0]
def fw_695 (i : Fin 1) : Nat := fw_695_list.getD i.1 0
def fq_695_list : List Bool := [false]
def fq_695 (i : Fin 1) : Bool := fq_695_list.getD i.1 false
theorem j_695_force_checked : ObeliskDictionary.evalForce fw_695 0 fq_695 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_696_list : List Nat := [0]
def fw_696 (i : Fin 1) : Nat := fw_696_list.getD i.1 0
def fq_696_list : List Bool := [false]
def fq_696 (i : Fin 1) : Bool := fq_696_list.getD i.1 false
theorem j_696_force_checked : ObeliskDictionary.evalForce fw_696 0 fq_696 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_697_list : List Nat := [0]
def fw_697 (i : Fin 1) : Nat := fw_697_list.getD i.1 0
def fq_697_list : List Bool := [false]
def fq_697 (i : Fin 1) : Bool := fq_697_list.getD i.1 false
theorem j_697_force_checked : ObeliskDictionary.evalForce fw_697 0 fq_697 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_698_list : List Nat := [0]
def fw_698 (i : Fin 1) : Nat := fw_698_list.getD i.1 0
def fq_698_list : List Bool := [false]
def fq_698 (i : Fin 1) : Bool := fq_698_list.getD i.1 false
theorem j_698_force_checked : ObeliskDictionary.evalForce fw_698 0 fq_698 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_699_list : List Nat := [0]
def fw_699 (i : Fin 1) : Nat := fw_699_list.getD i.1 0
def fq_699_list : List Bool := [false]
def fq_699 (i : Fin 1) : Bool := fq_699_list.getD i.1 false
theorem j_699_force_checked : ObeliskDictionary.evalForce fw_699 0 fq_699 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_700_list : List Nat := [0]
def fw_700 (i : Fin 1) : Nat := fw_700_list.getD i.1 0
def fq_700_list : List Bool := [false]
def fq_700 (i : Fin 1) : Bool := fq_700_list.getD i.1 false
theorem j_700_force_checked : ObeliskDictionary.evalForce fw_700 0 fq_700 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_701_list : List Nat := [0]
def fw_701 (i : Fin 1) : Nat := fw_701_list.getD i.1 0
def fq_701_list : List Bool := [false]
def fq_701 (i : Fin 1) : Bool := fq_701_list.getD i.1 false
theorem j_701_force_checked : ObeliskDictionary.evalForce fw_701 0 fq_701 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_702_list : List Nat := [0]
def fw_702 (i : Fin 1) : Nat := fw_702_list.getD i.1 0
def fq_702_list : List Bool := [false]
def fq_702 (i : Fin 1) : Bool := fq_702_list.getD i.1 false
theorem j_702_force_checked : ObeliskDictionary.evalForce fw_702 0 fq_702 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_703_list : List Nat := [0]
def fw_703 (i : Fin 1) : Nat := fw_703_list.getD i.1 0
def fq_703_list : List Bool := [false]
def fq_703 (i : Fin 1) : Bool := fq_703_list.getD i.1 false
theorem j_703_force_checked : ObeliskDictionary.evalForce fw_703 0 fq_703 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_704_list : List Nat := [0]
def fw_704 (i : Fin 1) : Nat := fw_704_list.getD i.1 0
def fq_704_list : List Bool := [false]
def fq_704 (i : Fin 1) : Bool := fq_704_list.getD i.1 false
theorem j_704_force_checked : ObeliskDictionary.evalForce fw_704 0 fq_704 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_705_list : List Nat := [0]
def fw_705 (i : Fin 1) : Nat := fw_705_list.getD i.1 0
def fq_705_list : List Bool := [false]
def fq_705 (i : Fin 1) : Bool := fq_705_list.getD i.1 false
theorem j_705_force_checked : ObeliskDictionary.evalForce fw_705 0 fq_705 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_706_list : List Nat := [0]
def fw_706 (i : Fin 1) : Nat := fw_706_list.getD i.1 0
def fq_706_list : List Bool := [false]
def fq_706 (i : Fin 1) : Bool := fq_706_list.getD i.1 false
theorem j_706_force_checked : ObeliskDictionary.evalForce fw_706 0 fq_706 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_707_list : List Nat := [0]
def fw_707 (i : Fin 1) : Nat := fw_707_list.getD i.1 0
def fq_707_list : List Bool := [false]
def fq_707 (i : Fin 1) : Bool := fq_707_list.getD i.1 false
theorem j_707_force_checked : ObeliskDictionary.evalForce fw_707 0 fq_707 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_708_list : List Nat := [0]
def fw_708 (i : Fin 1) : Nat := fw_708_list.getD i.1 0
def fq_708_list : List Bool := [false]
def fq_708 (i : Fin 1) : Bool := fq_708_list.getD i.1 false
theorem j_708_force_checked : ObeliskDictionary.evalForce fw_708 0 fq_708 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_709_list : List Nat := [0]
def fw_709 (i : Fin 1) : Nat := fw_709_list.getD i.1 0
def fq_709_list : List Bool := [false]
def fq_709 (i : Fin 1) : Bool := fq_709_list.getD i.1 false
theorem j_709_force_checked : ObeliskDictionary.evalForce fw_709 0 fq_709 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_710_list : List Nat := [0]
def fw_710 (i : Fin 1) : Nat := fw_710_list.getD i.1 0
def fq_710_list : List Bool := [false]
def fq_710 (i : Fin 1) : Bool := fq_710_list.getD i.1 false
theorem j_710_force_checked : ObeliskDictionary.evalForce fw_710 0 fq_710 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_711_list : List Nat := [0]
def fw_711 (i : Fin 1) : Nat := fw_711_list.getD i.1 0
def fq_711_list : List Bool := [false]
def fq_711 (i : Fin 1) : Bool := fq_711_list.getD i.1 false
theorem j_711_force_checked : ObeliskDictionary.evalForce fw_711 0 fq_711 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_712_list : List Nat := [0]
def fw_712 (i : Fin 1) : Nat := fw_712_list.getD i.1 0
def fq_712_list : List Bool := [false]
def fq_712 (i : Fin 1) : Bool := fq_712_list.getD i.1 false
theorem j_712_force_checked : ObeliskDictionary.evalForce fw_712 0 fq_712 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_713_list : List Nat := [0]
def fw_713 (i : Fin 1) : Nat := fw_713_list.getD i.1 0
def fq_713_list : List Bool := [false]
def fq_713 (i : Fin 1) : Bool := fq_713_list.getD i.1 false
theorem j_713_force_checked : ObeliskDictionary.evalForce fw_713 0 fq_713 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_714_list : List Nat := [0]
def fw_714 (i : Fin 1) : Nat := fw_714_list.getD i.1 0
def fq_714_list : List Bool := [false]
def fq_714 (i : Fin 1) : Bool := fq_714_list.getD i.1 false
theorem j_714_force_checked : ObeliskDictionary.evalForce fw_714 0 fq_714 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_715_list : List Nat := [0]
def fw_715 (i : Fin 1) : Nat := fw_715_list.getD i.1 0
def fq_715_list : List Bool := [false]
def fq_715 (i : Fin 1) : Bool := fq_715_list.getD i.1 false
theorem j_715_force_checked : ObeliskDictionary.evalForce fw_715 0 fq_715 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_716_list : List Nat := [0]
def fw_716 (i : Fin 1) : Nat := fw_716_list.getD i.1 0
def fq_716_list : List Bool := [false]
def fq_716 (i : Fin 1) : Bool := fq_716_list.getD i.1 false
theorem j_716_force_checked : ObeliskDictionary.evalForce fw_716 0 fq_716 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_717_list : List Nat := [0]
def fw_717 (i : Fin 1) : Nat := fw_717_list.getD i.1 0
def fq_717_list : List Bool := [false]
def fq_717 (i : Fin 1) : Bool := fq_717_list.getD i.1 false
theorem j_717_force_checked : ObeliskDictionary.evalForce fw_717 0 fq_717 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_718_list : List Nat := [0]
def fw_718 (i : Fin 1) : Nat := fw_718_list.getD i.1 0
def fq_718_list : List Bool := [false]
def fq_718 (i : Fin 1) : Bool := fq_718_list.getD i.1 false
theorem j_718_force_checked : ObeliskDictionary.evalForce fw_718 0 fq_718 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_719_list : List Nat := [0]
def fw_719 (i : Fin 1) : Nat := fw_719_list.getD i.1 0
def fq_719_list : List Bool := [false]
def fq_719 (i : Fin 1) : Bool := fq_719_list.getD i.1 false
theorem j_719_force_checked : ObeliskDictionary.evalForce fw_719 0 fq_719 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_720_list : List Nat := [0]
def fw_720 (i : Fin 1) : Nat := fw_720_list.getD i.1 0
def fq_720_list : List Bool := [false]
def fq_720 (i : Fin 1) : Bool := fq_720_list.getD i.1 false
theorem j_720_force_checked : ObeliskDictionary.evalForce fw_720 0 fq_720 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_721_list : List Nat := [0]
def fw_721 (i : Fin 1) : Nat := fw_721_list.getD i.1 0
def fq_721_list : List Bool := [false]
def fq_721 (i : Fin 1) : Bool := fq_721_list.getD i.1 false
theorem j_721_force_checked : ObeliskDictionary.evalForce fw_721 0 fq_721 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_722_list : List Nat := [0]
def fw_722 (i : Fin 1) : Nat := fw_722_list.getD i.1 0
def fq_722_list : List Bool := [false]
def fq_722 (i : Fin 1) : Bool := fq_722_list.getD i.1 false
theorem j_722_force_checked : ObeliskDictionary.evalForce fw_722 0 fq_722 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_723_list : List Nat := [0]
def fw_723 (i : Fin 1) : Nat := fw_723_list.getD i.1 0
def fq_723_list : List Bool := [false]
def fq_723 (i : Fin 1) : Bool := fq_723_list.getD i.1 false
theorem j_723_force_checked : ObeliskDictionary.evalForce fw_723 0 fq_723 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_724_list : List Nat := [0]
def fw_724 (i : Fin 1) : Nat := fw_724_list.getD i.1 0
def fq_724_list : List Bool := [false]
def fq_724 (i : Fin 1) : Bool := fq_724_list.getD i.1 false
theorem j_724_force_checked : ObeliskDictionary.evalForce fw_724 0 fq_724 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_725_list : List Nat := [0]
def fw_725 (i : Fin 1) : Nat := fw_725_list.getD i.1 0
def fq_725_list : List Bool := [false]
def fq_725 (i : Fin 1) : Bool := fq_725_list.getD i.1 false
theorem j_725_force_checked : ObeliskDictionary.evalForce fw_725 0 fq_725 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_726_list : List Nat := [0]
def fw_726 (i : Fin 1) : Nat := fw_726_list.getD i.1 0
def fq_726_list : List Bool := [false]
def fq_726 (i : Fin 1) : Bool := fq_726_list.getD i.1 false
theorem j_726_force_checked : ObeliskDictionary.evalForce fw_726 0 fq_726 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_727_list : List Nat := [0]
def fw_727 (i : Fin 1) : Nat := fw_727_list.getD i.1 0
def fq_727_list : List Bool := [false]
def fq_727 (i : Fin 1) : Bool := fq_727_list.getD i.1 false
theorem j_727_force_checked : ObeliskDictionary.evalForce fw_727 0 fq_727 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_728_list : List Nat := [0]
def fw_728 (i : Fin 1) : Nat := fw_728_list.getD i.1 0
def fq_728_list : List Bool := [false]
def fq_728 (i : Fin 1) : Bool := fq_728_list.getD i.1 false
theorem j_728_force_checked : ObeliskDictionary.evalForce fw_728 0 fq_728 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_729_list : List Nat := [0]
def fw_729 (i : Fin 1) : Nat := fw_729_list.getD i.1 0
def fq_729_list : List Bool := [false]
def fq_729 (i : Fin 1) : Bool := fq_729_list.getD i.1 false
theorem j_729_force_checked : ObeliskDictionary.evalForce fw_729 0 fq_729 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_730_list : List Nat := [0]
def fw_730 (i : Fin 1) : Nat := fw_730_list.getD i.1 0
def fq_730_list : List Bool := [false]
def fq_730 (i : Fin 1) : Bool := fq_730_list.getD i.1 false
theorem j_730_force_checked : ObeliskDictionary.evalForce fw_730 0 fq_730 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_731_list : List Nat := [0]
def fw_731 (i : Fin 1) : Nat := fw_731_list.getD i.1 0
def fq_731_list : List Bool := [false]
def fq_731 (i : Fin 1) : Bool := fq_731_list.getD i.1 false
theorem j_731_force_checked : ObeliskDictionary.evalForce fw_731 0 fq_731 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_732_list : List Nat := [0]
def fw_732 (i : Fin 1) : Nat := fw_732_list.getD i.1 0
def fq_732_list : List Bool := [false]
def fq_732 (i : Fin 1) : Bool := fq_732_list.getD i.1 false
theorem j_732_force_checked : ObeliskDictionary.evalForce fw_732 0 fq_732 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_733_list : List Nat := [0]
def fw_733 (i : Fin 1) : Nat := fw_733_list.getD i.1 0
def fq_733_list : List Bool := [false]
def fq_733 (i : Fin 1) : Bool := fq_733_list.getD i.1 false
theorem j_733_force_checked : ObeliskDictionary.evalForce fw_733 0 fq_733 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_734_list : List Nat := [0]
def fw_734 (i : Fin 1) : Nat := fw_734_list.getD i.1 0
def fq_734_list : List Bool := [false]
def fq_734 (i : Fin 1) : Bool := fq_734_list.getD i.1 false
theorem j_734_force_checked : ObeliskDictionary.evalForce fw_734 0 fq_734 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_735_list : List Nat := [0]
def fw_735 (i : Fin 1) : Nat := fw_735_list.getD i.1 0
def fq_735_list : List Bool := [false]
def fq_735 (i : Fin 1) : Bool := fq_735_list.getD i.1 false
theorem j_735_force_checked : ObeliskDictionary.evalForce fw_735 0 fq_735 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_736_list : List Nat := [0]
def fw_736 (i : Fin 1) : Nat := fw_736_list.getD i.1 0
def fq_736_list : List Bool := [false]
def fq_736 (i : Fin 1) : Bool := fq_736_list.getD i.1 false
theorem j_736_force_checked : ObeliskDictionary.evalForce fw_736 0 fq_736 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_737_list : List Nat := [0]
def fw_737 (i : Fin 1) : Nat := fw_737_list.getD i.1 0
def fq_737_list : List Bool := [false]
def fq_737 (i : Fin 1) : Bool := fq_737_list.getD i.1 false
theorem j_737_force_checked : ObeliskDictionary.evalForce fw_737 0 fq_737 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_738_list : List Nat := [0]
def fw_738 (i : Fin 1) : Nat := fw_738_list.getD i.1 0
def fq_738_list : List Bool := [false]
def fq_738 (i : Fin 1) : Bool := fq_738_list.getD i.1 false
theorem j_738_force_checked : ObeliskDictionary.evalForce fw_738 0 fq_738 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_739_list : List Nat := [0]
def fw_739 (i : Fin 1) : Nat := fw_739_list.getD i.1 0
def fq_739_list : List Bool := [false]
def fq_739 (i : Fin 1) : Bool := fq_739_list.getD i.1 false
theorem j_739_force_checked : ObeliskDictionary.evalForce fw_739 0 fq_739 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_740_list : List Nat := [0]
def fw_740 (i : Fin 1) : Nat := fw_740_list.getD i.1 0
def fq_740_list : List Bool := [false]
def fq_740 (i : Fin 1) : Bool := fq_740_list.getD i.1 false
theorem j_740_force_checked : ObeliskDictionary.evalForce fw_740 0 fq_740 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_741_list : List Nat := [0]
def fw_741 (i : Fin 1) : Nat := fw_741_list.getD i.1 0
def fq_741_list : List Bool := [false]
def fq_741 (i : Fin 1) : Bool := fq_741_list.getD i.1 false
theorem j_741_force_checked : ObeliskDictionary.evalForce fw_741 0 fq_741 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_742_list : List Nat := [0]
def fw_742 (i : Fin 1) : Nat := fw_742_list.getD i.1 0
def fq_742_list : List Bool := [false]
def fq_742 (i : Fin 1) : Bool := fq_742_list.getD i.1 false
theorem j_742_force_checked : ObeliskDictionary.evalForce fw_742 0 fq_742 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_743_list : List Nat := [0]
def fw_743 (i : Fin 1) : Nat := fw_743_list.getD i.1 0
def fq_743_list : List Bool := [false]
def fq_743 (i : Fin 1) : Bool := fq_743_list.getD i.1 false
theorem j_743_force_checked : ObeliskDictionary.evalForce fw_743 0 fq_743 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_744_list : List Nat := [0]
def fw_744 (i : Fin 1) : Nat := fw_744_list.getD i.1 0
def fq_744_list : List Bool := [false]
def fq_744 (i : Fin 1) : Bool := fq_744_list.getD i.1 false
theorem j_744_force_checked : ObeliskDictionary.evalForce fw_744 0 fq_744 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_745_list : List Nat := [0]
def fw_745 (i : Fin 1) : Nat := fw_745_list.getD i.1 0
def fq_745_list : List Bool := [false]
def fq_745 (i : Fin 1) : Bool := fq_745_list.getD i.1 false
theorem j_745_force_checked : ObeliskDictionary.evalForce fw_745 0 fq_745 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_746_list : List Nat := [0]
def fw_746 (i : Fin 1) : Nat := fw_746_list.getD i.1 0
def fq_746_list : List Bool := [false]
def fq_746 (i : Fin 1) : Bool := fq_746_list.getD i.1 false
theorem j_746_force_checked : ObeliskDictionary.evalForce fw_746 0 fq_746 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_747_list : List Nat := [0]
def fw_747 (i : Fin 1) : Nat := fw_747_list.getD i.1 0
def fq_747_list : List Bool := [false]
def fq_747 (i : Fin 1) : Bool := fq_747_list.getD i.1 false
theorem j_747_force_checked : ObeliskDictionary.evalForce fw_747 0 fq_747 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_748_list : List Nat := [0]
def fw_748 (i : Fin 1) : Nat := fw_748_list.getD i.1 0
def fq_748_list : List Bool := [false]
def fq_748 (i : Fin 1) : Bool := fq_748_list.getD i.1 false
theorem j_748_force_checked : ObeliskDictionary.evalForce fw_748 0 fq_748 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_749_list : List Nat := [0]
def fw_749 (i : Fin 1) : Nat := fw_749_list.getD i.1 0
def fq_749_list : List Bool := [false]
def fq_749 (i : Fin 1) : Bool := fq_749_list.getD i.1 false
theorem j_749_force_checked : ObeliskDictionary.evalForce fw_749 0 fq_749 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_750_list : List Nat := [0]
def fw_750 (i : Fin 1) : Nat := fw_750_list.getD i.1 0
def fq_750_list : List Bool := [true]
def fq_750 (i : Fin 1) : Bool := fq_750_list.getD i.1 false
theorem j_750_force_checked : ObeliskDictionary.evalForce fw_750 0 fq_750 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_751_list : List Nat := [0]
def fw_751 (i : Fin 1) : Nat := fw_751_list.getD i.1 0
def fq_751_list : List Bool := [false]
def fq_751 (i : Fin 1) : Bool := fq_751_list.getD i.1 false
theorem j_751_force_checked : ObeliskDictionary.evalForce fw_751 0 fq_751 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_752_list : List Nat := [0]
def fw_752 (i : Fin 1) : Nat := fw_752_list.getD i.1 0
def fq_752_list : List Bool := [false]
def fq_752 (i : Fin 1) : Bool := fq_752_list.getD i.1 false
theorem j_752_force_checked : ObeliskDictionary.evalForce fw_752 0 fq_752 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_753_list : List Nat := [0]
def fw_753 (i : Fin 1) : Nat := fw_753_list.getD i.1 0
def fq_753_list : List Bool := [false]
def fq_753 (i : Fin 1) : Bool := fq_753_list.getD i.1 false
theorem j_753_force_checked : ObeliskDictionary.evalForce fw_753 0 fq_753 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_754_list : List Nat := [0]
def fw_754 (i : Fin 1) : Nat := fw_754_list.getD i.1 0
def fq_754_list : List Bool := [false]
def fq_754 (i : Fin 1) : Bool := fq_754_list.getD i.1 false
theorem j_754_force_checked : ObeliskDictionary.evalForce fw_754 0 fq_754 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_755_list : List Nat := [0]
def fw_755 (i : Fin 1) : Nat := fw_755_list.getD i.1 0
def fq_755_list : List Bool := [false]
def fq_755 (i : Fin 1) : Bool := fq_755_list.getD i.1 false
theorem j_755_force_checked : ObeliskDictionary.evalForce fw_755 0 fq_755 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_756_list : List Nat := [0]
def fw_756 (i : Fin 1) : Nat := fw_756_list.getD i.1 0
def fq_756_list : List Bool := [false]
def fq_756 (i : Fin 1) : Bool := fq_756_list.getD i.1 false
theorem j_756_force_checked : ObeliskDictionary.evalForce fw_756 0 fq_756 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_757_list : List Nat := [0]
def fw_757 (i : Fin 1) : Nat := fw_757_list.getD i.1 0
def fq_757_list : List Bool := [false]
def fq_757 (i : Fin 1) : Bool := fq_757_list.getD i.1 false
theorem j_757_force_checked : ObeliskDictionary.evalForce fw_757 0 fq_757 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_758_list : List Nat := [0]
def fw_758 (i : Fin 1) : Nat := fw_758_list.getD i.1 0
def fq_758_list : List Bool := [false]
def fq_758 (i : Fin 1) : Bool := fq_758_list.getD i.1 false
theorem j_758_force_checked : ObeliskDictionary.evalForce fw_758 0 fq_758 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_759_list : List Nat := [0]
def fw_759 (i : Fin 1) : Nat := fw_759_list.getD i.1 0
def fq_759_list : List Bool := [false]
def fq_759 (i : Fin 1) : Bool := fq_759_list.getD i.1 false
theorem j_759_force_checked : ObeliskDictionary.evalForce fw_759 0 fq_759 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_760_list : List Nat := [0]
def fw_760 (i : Fin 1) : Nat := fw_760_list.getD i.1 0
def fq_760_list : List Bool := [false]
def fq_760 (i : Fin 1) : Bool := fq_760_list.getD i.1 false
theorem j_760_force_checked : ObeliskDictionary.evalForce fw_760 0 fq_760 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_761_list : List Nat := [0]
def fw_761 (i : Fin 1) : Nat := fw_761_list.getD i.1 0
def fq_761_list : List Bool := [false]
def fq_761 (i : Fin 1) : Bool := fq_761_list.getD i.1 false
theorem j_761_force_checked : ObeliskDictionary.evalForce fw_761 0 fq_761 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_762_list : List Nat := [0]
def fw_762 (i : Fin 1) : Nat := fw_762_list.getD i.1 0
def fq_762_list : List Bool := [false]
def fq_762 (i : Fin 1) : Bool := fq_762_list.getD i.1 false
theorem j_762_force_checked : ObeliskDictionary.evalForce fw_762 0 fq_762 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_763_list : List Nat := [0]
def fw_763 (i : Fin 1) : Nat := fw_763_list.getD i.1 0
def fq_763_list : List Bool := [false]
def fq_763 (i : Fin 1) : Bool := fq_763_list.getD i.1 false
theorem j_763_force_checked : ObeliskDictionary.evalForce fw_763 0 fq_763 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_764_list : List Nat := [0]
def fw_764 (i : Fin 1) : Nat := fw_764_list.getD i.1 0
def fq_764_list : List Bool := [false]
def fq_764 (i : Fin 1) : Bool := fq_764_list.getD i.1 false
theorem j_764_force_checked : ObeliskDictionary.evalForce fw_764 0 fq_764 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_765_list : List Nat := [0]
def fw_765 (i : Fin 1) : Nat := fw_765_list.getD i.1 0
def fq_765_list : List Bool := [false]
def fq_765 (i : Fin 1) : Bool := fq_765_list.getD i.1 false
theorem j_765_force_checked : ObeliskDictionary.evalForce fw_765 0 fq_765 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_766_list : List Nat := [0]
def fw_766 (i : Fin 1) : Nat := fw_766_list.getD i.1 0
def fq_766_list : List Bool := [false]
def fq_766 (i : Fin 1) : Bool := fq_766_list.getD i.1 false
theorem j_766_force_checked : ObeliskDictionary.evalForce fw_766 0 fq_766 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_767_list : List Nat := [0]
def fw_767 (i : Fin 1) : Nat := fw_767_list.getD i.1 0
def fq_767_list : List Bool := [false]
def fq_767 (i : Fin 1) : Bool := fq_767_list.getD i.1 false
theorem j_767_force_checked : ObeliskDictionary.evalForce fw_767 0 fq_767 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_768_list : List Nat := [0]
def fw_768 (i : Fin 1) : Nat := fw_768_list.getD i.1 0
def fq_768_list : List Bool := [false]
def fq_768 (i : Fin 1) : Bool := fq_768_list.getD i.1 false
theorem j_768_force_checked : ObeliskDictionary.evalForce fw_768 0 fq_768 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_769_list : List Nat := [0]
def fw_769 (i : Fin 1) : Nat := fw_769_list.getD i.1 0
def fq_769_list : List Bool := [false]
def fq_769 (i : Fin 1) : Bool := fq_769_list.getD i.1 false
theorem j_769_force_checked : ObeliskDictionary.evalForce fw_769 0 fq_769 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_770_list : List Nat := [0]
def fw_770 (i : Fin 1) : Nat := fw_770_list.getD i.1 0
def fq_770_list : List Bool := [false]
def fq_770 (i : Fin 1) : Bool := fq_770_list.getD i.1 false
theorem j_770_force_checked : ObeliskDictionary.evalForce fw_770 0 fq_770 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_771_list : List Nat := [0]
def fw_771 (i : Fin 1) : Nat := fw_771_list.getD i.1 0
def fq_771_list : List Bool := [true]
def fq_771 (i : Fin 1) : Bool := fq_771_list.getD i.1 false
theorem j_771_force_checked : ObeliskDictionary.evalForce fw_771 0 fq_771 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_772_list : List Nat := [0]
def fw_772 (i : Fin 1) : Nat := fw_772_list.getD i.1 0
def fq_772_list : List Bool := [false]
def fq_772 (i : Fin 1) : Bool := fq_772_list.getD i.1 false
theorem j_772_force_checked : ObeliskDictionary.evalForce fw_772 0 fq_772 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_773_list : List Nat := [0]
def fw_773 (i : Fin 1) : Nat := fw_773_list.getD i.1 0
def fq_773_list : List Bool := [false]
def fq_773 (i : Fin 1) : Bool := fq_773_list.getD i.1 false
theorem j_773_force_checked : ObeliskDictionary.evalForce fw_773 0 fq_773 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_774_list : List Nat := [0]
def fw_774 (i : Fin 1) : Nat := fw_774_list.getD i.1 0
def fq_774_list : List Bool := [false]
def fq_774 (i : Fin 1) : Bool := fq_774_list.getD i.1 false
theorem j_774_force_checked : ObeliskDictionary.evalForce fw_774 0 fq_774 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_775_list : List Nat := [0]
def fw_775 (i : Fin 1) : Nat := fw_775_list.getD i.1 0
def fq_775_list : List Bool := [false]
def fq_775 (i : Fin 1) : Bool := fq_775_list.getD i.1 false
theorem j_775_force_checked : ObeliskDictionary.evalForce fw_775 0 fq_775 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_776_list : List Nat := [0]
def fw_776 (i : Fin 1) : Nat := fw_776_list.getD i.1 0
def fq_776_list : List Bool := [false]
def fq_776 (i : Fin 1) : Bool := fq_776_list.getD i.1 false
theorem j_776_force_checked : ObeliskDictionary.evalForce fw_776 0 fq_776 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_777_list : List Nat := [0]
def fw_777 (i : Fin 1) : Nat := fw_777_list.getD i.1 0
def fq_777_list : List Bool := [false]
def fq_777 (i : Fin 1) : Bool := fq_777_list.getD i.1 false
theorem j_777_force_checked : ObeliskDictionary.evalForce fw_777 0 fq_777 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_778_list : List Nat := [0]
def fw_778 (i : Fin 1) : Nat := fw_778_list.getD i.1 0
def fq_778_list : List Bool := [false]
def fq_778 (i : Fin 1) : Bool := fq_778_list.getD i.1 false
theorem j_778_force_checked : ObeliskDictionary.evalForce fw_778 0 fq_778 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_779_list : List Nat := [0]
def fw_779 (i : Fin 1) : Nat := fw_779_list.getD i.1 0
def fq_779_list : List Bool := [false]
def fq_779 (i : Fin 1) : Bool := fq_779_list.getD i.1 false
theorem j_779_force_checked : ObeliskDictionary.evalForce fw_779 0 fq_779 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_780_list : List Nat := [0]
def fw_780 (i : Fin 1) : Nat := fw_780_list.getD i.1 0
def fq_780_list : List Bool := [false]
def fq_780 (i : Fin 1) : Bool := fq_780_list.getD i.1 false
theorem j_780_force_checked : ObeliskDictionary.evalForce fw_780 0 fq_780 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_781_list : List Nat := [0]
def fw_781 (i : Fin 1) : Nat := fw_781_list.getD i.1 0
def fq_781_list : List Bool := [false]
def fq_781 (i : Fin 1) : Bool := fq_781_list.getD i.1 false
theorem j_781_force_checked : ObeliskDictionary.evalForce fw_781 0 fq_781 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_782_list : List Nat := [0]
def fw_782 (i : Fin 1) : Nat := fw_782_list.getD i.1 0
def fq_782_list : List Bool := [true]
def fq_782 (i : Fin 1) : Bool := fq_782_list.getD i.1 false
theorem j_782_force_checked : ObeliskDictionary.evalForce fw_782 0 fq_782 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_783_list : List Nat := [0]
def fw_783 (i : Fin 1) : Nat := fw_783_list.getD i.1 0
def fq_783_list : List Bool := [true]
def fq_783 (i : Fin 1) : Bool := fq_783_list.getD i.1 false
theorem j_783_force_checked : ObeliskDictionary.evalForce fw_783 0 fq_783 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_784_list : List Nat := [0]
def fw_784 (i : Fin 1) : Nat := fw_784_list.getD i.1 0
def fq_784_list : List Bool := [true]
def fq_784 (i : Fin 1) : Bool := fq_784_list.getD i.1 false
theorem j_784_force_checked : ObeliskDictionary.evalForce fw_784 0 fq_784 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_785_list : List Nat := [0]
def fw_785 (i : Fin 1) : Nat := fw_785_list.getD i.1 0
def fq_785_list : List Bool := [false]
def fq_785 (i : Fin 1) : Bool := fq_785_list.getD i.1 false
theorem j_785_force_checked : ObeliskDictionary.evalForce fw_785 0 fq_785 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_786_list : List Nat := [0]
def fw_786 (i : Fin 1) : Nat := fw_786_list.getD i.1 0
def fq_786_list : List Bool := [true]
def fq_786 (i : Fin 1) : Bool := fq_786_list.getD i.1 false
theorem j_786_force_checked : ObeliskDictionary.evalForce fw_786 0 fq_786 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_787_list : List Nat := [0]
def fw_787 (i : Fin 1) : Nat := fw_787_list.getD i.1 0
def fq_787_list : List Bool := [false]
def fq_787 (i : Fin 1) : Bool := fq_787_list.getD i.1 false
theorem j_787_force_checked : ObeliskDictionary.evalForce fw_787 0 fq_787 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_788_list : List Nat := [0]
def fw_788 (i : Fin 1) : Nat := fw_788_list.getD i.1 0
def fq_788_list : List Bool := [true]
def fq_788 (i : Fin 1) : Bool := fq_788_list.getD i.1 false
theorem j_788_force_checked : ObeliskDictionary.evalForce fw_788 0 fq_788 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_789_list : List Nat := [0]
def fw_789 (i : Fin 1) : Nat := fw_789_list.getD i.1 0
def fq_789_list : List Bool := [false]
def fq_789 (i : Fin 1) : Bool := fq_789_list.getD i.1 false
theorem j_789_force_checked : ObeliskDictionary.evalForce fw_789 0 fq_789 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_790_list : List Nat := [0]
def fw_790 (i : Fin 1) : Nat := fw_790_list.getD i.1 0
def fq_790_list : List Bool := [true]
def fq_790 (i : Fin 1) : Bool := fq_790_list.getD i.1 false
theorem j_790_force_checked : ObeliskDictionary.evalForce fw_790 0 fq_790 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_791_list : List Nat := [0]
def fw_791 (i : Fin 1) : Nat := fw_791_list.getD i.1 0
def fq_791_list : List Bool := [false]
def fq_791 (i : Fin 1) : Bool := fq_791_list.getD i.1 false
theorem j_791_force_checked : ObeliskDictionary.evalForce fw_791 0 fq_791 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_792_list : List Nat := [0]
def fw_792 (i : Fin 1) : Nat := fw_792_list.getD i.1 0
def fq_792_list : List Bool := [true]
def fq_792 (i : Fin 1) : Bool := fq_792_list.getD i.1 false
theorem j_792_force_checked : ObeliskDictionary.evalForce fw_792 0 fq_792 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_793_list : List Nat := [0]
def fw_793 (i : Fin 1) : Nat := fw_793_list.getD i.1 0
def fq_793_list : List Bool := [true]
def fq_793 (i : Fin 1) : Bool := fq_793_list.getD i.1 false
theorem j_793_force_checked : ObeliskDictionary.evalForce fw_793 0 fq_793 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_794_list : List Nat := [0]
def fw_794 (i : Fin 1) : Nat := fw_794_list.getD i.1 0
def fq_794_list : List Bool := [false]
def fq_794 (i : Fin 1) : Bool := fq_794_list.getD i.1 false
theorem j_794_force_checked : ObeliskDictionary.evalForce fw_794 0 fq_794 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_795_list : List Nat := [0]
def fw_795 (i : Fin 1) : Nat := fw_795_list.getD i.1 0
def fq_795_list : List Bool := [false]
def fq_795 (i : Fin 1) : Bool := fq_795_list.getD i.1 false
theorem j_795_force_checked : ObeliskDictionary.evalForce fw_795 0 fq_795 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_796_list : List Nat := [0]
def fw_796 (i : Fin 1) : Nat := fw_796_list.getD i.1 0
def fq_796_list : List Bool := [true]
def fq_796 (i : Fin 1) : Bool := fq_796_list.getD i.1 false
theorem j_796_force_checked : ObeliskDictionary.evalForce fw_796 0 fq_796 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_797_list : List Nat := [0]
def fw_797 (i : Fin 1) : Nat := fw_797_list.getD i.1 0
def fq_797_list : List Bool := [true]
def fq_797 (i : Fin 1) : Bool := fq_797_list.getD i.1 false
theorem j_797_force_checked : ObeliskDictionary.evalForce fw_797 0 fq_797 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_798_list : List Nat := [0]
def fw_798 (i : Fin 1) : Nat := fw_798_list.getD i.1 0
def fq_798_list : List Bool := [false]
def fq_798 (i : Fin 1) : Bool := fq_798_list.getD i.1 false
theorem j_798_force_checked : ObeliskDictionary.evalForce fw_798 0 fq_798 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_799_list : List Nat := [0]
def fw_799 (i : Fin 1) : Nat := fw_799_list.getD i.1 0
def fq_799_list : List Bool := [true]
def fq_799 (i : Fin 1) : Bool := fq_799_list.getD i.1 false
theorem j_799_force_checked : ObeliskDictionary.evalForce fw_799 0 fq_799 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_800_list : List Nat := [0]
def fw_800 (i : Fin 1) : Nat := fw_800_list.getD i.1 0
def fq_800_list : List Bool := [false]
def fq_800 (i : Fin 1) : Bool := fq_800_list.getD i.1 false
theorem j_800_force_checked : ObeliskDictionary.evalForce fw_800 0 fq_800 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_801_list : List Nat := [0]
def fw_801 (i : Fin 1) : Nat := fw_801_list.getD i.1 0
def fq_801_list : List Bool := [false]
def fq_801 (i : Fin 1) : Bool := fq_801_list.getD i.1 false
theorem j_801_force_checked : ObeliskDictionary.evalForce fw_801 0 fq_801 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_802_list : List Nat := [0]
def fw_802 (i : Fin 1) : Nat := fw_802_list.getD i.1 0
def fq_802_list : List Bool := [true]
def fq_802 (i : Fin 1) : Bool := fq_802_list.getD i.1 false
theorem j_802_force_checked : ObeliskDictionary.evalForce fw_802 0 fq_802 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_803_list : List Nat := [0]
def fw_803 (i : Fin 1) : Nat := fw_803_list.getD i.1 0
def fq_803_list : List Bool := [true]
def fq_803 (i : Fin 1) : Bool := fq_803_list.getD i.1 false
theorem j_803_force_checked : ObeliskDictionary.evalForce fw_803 0 fq_803 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_804_list : List Nat := [0]
def fw_804 (i : Fin 1) : Nat := fw_804_list.getD i.1 0
def fq_804_list : List Bool := [false]
def fq_804 (i : Fin 1) : Bool := fq_804_list.getD i.1 false
theorem j_804_force_checked : ObeliskDictionary.evalForce fw_804 0 fq_804 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_805_list : List Nat := [0]
def fw_805 (i : Fin 1) : Nat := fw_805_list.getD i.1 0
def fq_805_list : List Bool := [false]
def fq_805 (i : Fin 1) : Bool := fq_805_list.getD i.1 false
theorem j_805_force_checked : ObeliskDictionary.evalForce fw_805 0 fq_805 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_806_list : List Nat := [0]
def fw_806 (i : Fin 1) : Nat := fw_806_list.getD i.1 0
def fq_806_list : List Bool := [true]
def fq_806 (i : Fin 1) : Bool := fq_806_list.getD i.1 false
theorem j_806_force_checked : ObeliskDictionary.evalForce fw_806 0 fq_806 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_807_list : List Nat := [0]
def fw_807 (i : Fin 1) : Nat := fw_807_list.getD i.1 0
def fq_807_list : List Bool := [true]
def fq_807 (i : Fin 1) : Bool := fq_807_list.getD i.1 false
theorem j_807_force_checked : ObeliskDictionary.evalForce fw_807 0 fq_807 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_808_list : List Nat := [0]
def fw_808 (i : Fin 1) : Nat := fw_808_list.getD i.1 0
def fq_808_list : List Bool := [false]
def fq_808 (i : Fin 1) : Bool := fq_808_list.getD i.1 false
theorem j_808_force_checked : ObeliskDictionary.evalForce fw_808 0 fq_808 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_809_list : List Nat := [0]
def fw_809 (i : Fin 1) : Nat := fw_809_list.getD i.1 0
def fq_809_list : List Bool := [false]
def fq_809 (i : Fin 1) : Bool := fq_809_list.getD i.1 false
theorem j_809_force_checked : ObeliskDictionary.evalForce fw_809 0 fq_809 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_810_list : List Nat := [0]
def fw_810 (i : Fin 1) : Nat := fw_810_list.getD i.1 0
def fq_810_list : List Bool := [true]
def fq_810 (i : Fin 1) : Bool := fq_810_list.getD i.1 false
theorem j_810_force_checked : ObeliskDictionary.evalForce fw_810 0 fq_810 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_811_list : List Nat := [0]
def fw_811 (i : Fin 1) : Nat := fw_811_list.getD i.1 0
def fq_811_list : List Bool := [true]
def fq_811 (i : Fin 1) : Bool := fq_811_list.getD i.1 false
theorem j_811_force_checked : ObeliskDictionary.evalForce fw_811 0 fq_811 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_812_list : List Nat := [0]
def fw_812 (i : Fin 1) : Nat := fw_812_list.getD i.1 0
def fq_812_list : List Bool := [true]
def fq_812 (i : Fin 1) : Bool := fq_812_list.getD i.1 false
theorem j_812_force_checked : ObeliskDictionary.evalForce fw_812 0 fq_812 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_813_list : List Nat := [0]
def fw_813 (i : Fin 1) : Nat := fw_813_list.getD i.1 0
def fq_813_list : List Bool := [true]
def fq_813 (i : Fin 1) : Bool := fq_813_list.getD i.1 false
theorem j_813_force_checked : ObeliskDictionary.evalForce fw_813 0 fq_813 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_814_list : List Nat := [0]
def fw_814 (i : Fin 1) : Nat := fw_814_list.getD i.1 0
def fq_814_list : List Bool := [true]
def fq_814 (i : Fin 1) : Bool := fq_814_list.getD i.1 false
theorem j_814_force_checked : ObeliskDictionary.evalForce fw_814 0 fq_814 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_815_list : List Nat := [0]
def fw_815 (i : Fin 1) : Nat := fw_815_list.getD i.1 0
def fq_815_list : List Bool := [false]
def fq_815 (i : Fin 1) : Bool := fq_815_list.getD i.1 false
theorem j_815_force_checked : ObeliskDictionary.evalForce fw_815 0 fq_815 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_816_list : List Nat := [0]
def fw_816 (i : Fin 1) : Nat := fw_816_list.getD i.1 0
def fq_816_list : List Bool := [false]
def fq_816 (i : Fin 1) : Bool := fq_816_list.getD i.1 false
theorem j_816_force_checked : ObeliskDictionary.evalForce fw_816 0 fq_816 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_817_list : List Nat := [0]
def fw_817 (i : Fin 1) : Nat := fw_817_list.getD i.1 0
def fq_817_list : List Bool := [false]
def fq_817 (i : Fin 1) : Bool := fq_817_list.getD i.1 false
theorem j_817_force_checked : ObeliskDictionary.evalForce fw_817 0 fq_817 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_818_list : List Nat := [0]
def fw_818 (i : Fin 1) : Nat := fw_818_list.getD i.1 0
def fq_818_list : List Bool := [false]
def fq_818 (i : Fin 1) : Bool := fq_818_list.getD i.1 false
theorem j_818_force_checked : ObeliskDictionary.evalForce fw_818 0 fq_818 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_819_list : List Nat := [0]
def fw_819 (i : Fin 1) : Nat := fw_819_list.getD i.1 0
def fq_819_list : List Bool := [false]
def fq_819 (i : Fin 1) : Bool := fq_819_list.getD i.1 false
theorem j_819_force_checked : ObeliskDictionary.evalForce fw_819 0 fq_819 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_820_list : List Nat := [0]
def fw_820 (i : Fin 1) : Nat := fw_820_list.getD i.1 0
def fq_820_list : List Bool := [true]
def fq_820 (i : Fin 1) : Bool := fq_820_list.getD i.1 false
theorem j_820_force_checked : ObeliskDictionary.evalForce fw_820 0 fq_820 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_821_list : List Nat := [0]
def fw_821 (i : Fin 1) : Nat := fw_821_list.getD i.1 0
def fq_821_list : List Bool := [false]
def fq_821 (i : Fin 1) : Bool := fq_821_list.getD i.1 false
theorem j_821_force_checked : ObeliskDictionary.evalForce fw_821 0 fq_821 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_822_list : List Nat := [0]
def fw_822 (i : Fin 1) : Nat := fw_822_list.getD i.1 0
def fq_822_list : List Bool := [false]
def fq_822 (i : Fin 1) : Bool := fq_822_list.getD i.1 false
theorem j_822_force_checked : ObeliskDictionary.evalForce fw_822 0 fq_822 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_823_list : List Nat := [0]
def fw_823 (i : Fin 1) : Nat := fw_823_list.getD i.1 0
def fq_823_list : List Bool := [false]
def fq_823 (i : Fin 1) : Bool := fq_823_list.getD i.1 false
theorem j_823_force_checked : ObeliskDictionary.evalForce fw_823 0 fq_823 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_824_list : List Nat := [0]
def fw_824 (i : Fin 1) : Nat := fw_824_list.getD i.1 0
def fq_824_list : List Bool := [false]
def fq_824 (i : Fin 1) : Bool := fq_824_list.getD i.1 false
theorem j_824_force_checked : ObeliskDictionary.evalForce fw_824 0 fq_824 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_825_list : List Nat := [0]
def fw_825 (i : Fin 1) : Nat := fw_825_list.getD i.1 0
def fq_825_list : List Bool := [false]
def fq_825 (i : Fin 1) : Bool := fq_825_list.getD i.1 false
theorem j_825_force_checked : ObeliskDictionary.evalForce fw_825 0 fq_825 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_826_list : List Nat := [0]
def fw_826 (i : Fin 1) : Nat := fw_826_list.getD i.1 0
def fq_826_list : List Bool := [false]
def fq_826 (i : Fin 1) : Bool := fq_826_list.getD i.1 false
theorem j_826_force_checked : ObeliskDictionary.evalForce fw_826 0 fq_826 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_827_list : List Nat := [0]
def fw_827 (i : Fin 1) : Nat := fw_827_list.getD i.1 0
def fq_827_list : List Bool := [false]
def fq_827 (i : Fin 1) : Bool := fq_827_list.getD i.1 false
theorem j_827_force_checked : ObeliskDictionary.evalForce fw_827 0 fq_827 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_828_list : List Nat := [0]
def fw_828 (i : Fin 1) : Nat := fw_828_list.getD i.1 0
def fq_828_list : List Bool := [false]
def fq_828 (i : Fin 1) : Bool := fq_828_list.getD i.1 false
theorem j_828_force_checked : ObeliskDictionary.evalForce fw_828 0 fq_828 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_829_list : List Nat := [0]
def fw_829 (i : Fin 1) : Nat := fw_829_list.getD i.1 0
def fq_829_list : List Bool := [false]
def fq_829 (i : Fin 1) : Bool := fq_829_list.getD i.1 false
theorem j_829_force_checked : ObeliskDictionary.evalForce fw_829 0 fq_829 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_830_list : List Nat := [0]
def fw_830 (i : Fin 1) : Nat := fw_830_list.getD i.1 0
def fq_830_list : List Bool := [false]
def fq_830 (i : Fin 1) : Bool := fq_830_list.getD i.1 false
theorem j_830_force_checked : ObeliskDictionary.evalForce fw_830 0 fq_830 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_831_list : List Nat := [0]
def fw_831 (i : Fin 1) : Nat := fw_831_list.getD i.1 0
def fq_831_list : List Bool := [false]
def fq_831 (i : Fin 1) : Bool := fq_831_list.getD i.1 false
theorem j_831_force_checked : ObeliskDictionary.evalForce fw_831 0 fq_831 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_832_list : List Nat := [0]
def fw_832 (i : Fin 1) : Nat := fw_832_list.getD i.1 0
def fq_832_list : List Bool := [false]
def fq_832 (i : Fin 1) : Bool := fq_832_list.getD i.1 false
theorem j_832_force_checked : ObeliskDictionary.evalForce fw_832 0 fq_832 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_833_list : List Nat := [0]
def fw_833 (i : Fin 1) : Nat := fw_833_list.getD i.1 0
def fq_833_list : List Bool := [false]
def fq_833 (i : Fin 1) : Bool := fq_833_list.getD i.1 false
theorem j_833_force_checked : ObeliskDictionary.evalForce fw_833 0 fq_833 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_834_list : List Nat := [0]
def fw_834 (i : Fin 1) : Nat := fw_834_list.getD i.1 0
def fq_834_list : List Bool := [false]
def fq_834 (i : Fin 1) : Bool := fq_834_list.getD i.1 false
theorem j_834_force_checked : ObeliskDictionary.evalForce fw_834 0 fq_834 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_835_list : List Nat := [0]
def fw_835 (i : Fin 1) : Nat := fw_835_list.getD i.1 0
def fq_835_list : List Bool := [false]
def fq_835 (i : Fin 1) : Bool := fq_835_list.getD i.1 false
theorem j_835_force_checked : ObeliskDictionary.evalForce fw_835 0 fq_835 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_836_list : List Nat := [0]
def fw_836 (i : Fin 1) : Nat := fw_836_list.getD i.1 0
def fq_836_list : List Bool := [false]
def fq_836 (i : Fin 1) : Bool := fq_836_list.getD i.1 false
theorem j_836_force_checked : ObeliskDictionary.evalForce fw_836 0 fq_836 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_837_list : List Nat := [0]
def fw_837 (i : Fin 1) : Nat := fw_837_list.getD i.1 0
def fq_837_list : List Bool := [false]
def fq_837 (i : Fin 1) : Bool := fq_837_list.getD i.1 false
theorem j_837_force_checked : ObeliskDictionary.evalForce fw_837 0 fq_837 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_838_list : List Nat := [0]
def fw_838 (i : Fin 1) : Nat := fw_838_list.getD i.1 0
def fq_838_list : List Bool := [false]
def fq_838 (i : Fin 1) : Bool := fq_838_list.getD i.1 false
theorem j_838_force_checked : ObeliskDictionary.evalForce fw_838 0 fq_838 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_839_list : List Nat := [0]
def fw_839 (i : Fin 1) : Nat := fw_839_list.getD i.1 0
def fq_839_list : List Bool := [false]
def fq_839 (i : Fin 1) : Bool := fq_839_list.getD i.1 false
theorem j_839_force_checked : ObeliskDictionary.evalForce fw_839 0 fq_839 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_840_list : List Nat := [0]
def fw_840 (i : Fin 1) : Nat := fw_840_list.getD i.1 0
def fq_840_list : List Bool := [false]
def fq_840 (i : Fin 1) : Bool := fq_840_list.getD i.1 false
theorem j_840_force_checked : ObeliskDictionary.evalForce fw_840 0 fq_840 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_841_list : List Nat := [0]
def fw_841 (i : Fin 1) : Nat := fw_841_list.getD i.1 0
def fq_841_list : List Bool := [true]
def fq_841 (i : Fin 1) : Bool := fq_841_list.getD i.1 false
theorem j_841_force_checked : ObeliskDictionary.evalForce fw_841 0 fq_841 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_842_list : List Nat := [0]
def fw_842 (i : Fin 1) : Nat := fw_842_list.getD i.1 0
def fq_842_list : List Bool := [false]
def fq_842 (i : Fin 1) : Bool := fq_842_list.getD i.1 false
theorem j_842_force_checked : ObeliskDictionary.evalForce fw_842 0 fq_842 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_843_list : List Nat := [0]
def fw_843 (i : Fin 1) : Nat := fw_843_list.getD i.1 0
def fq_843_list : List Bool := [false]
def fq_843 (i : Fin 1) : Bool := fq_843_list.getD i.1 false
theorem j_843_force_checked : ObeliskDictionary.evalForce fw_843 0 fq_843 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_844_list : List Nat := [0]
def fw_844 (i : Fin 1) : Nat := fw_844_list.getD i.1 0
def fq_844_list : List Bool := [false]
def fq_844 (i : Fin 1) : Bool := fq_844_list.getD i.1 false
theorem j_844_force_checked : ObeliskDictionary.evalForce fw_844 0 fq_844 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_845_list : List Nat := [0]
def fw_845 (i : Fin 1) : Nat := fw_845_list.getD i.1 0
def fq_845_list : List Bool := [false]
def fq_845 (i : Fin 1) : Bool := fq_845_list.getD i.1 false
theorem j_845_force_checked : ObeliskDictionary.evalForce fw_845 0 fq_845 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_846_list : List Nat := [0]
def fw_846 (i : Fin 1) : Nat := fw_846_list.getD i.1 0
def fq_846_list : List Bool := [false]
def fq_846 (i : Fin 1) : Bool := fq_846_list.getD i.1 false
theorem j_846_force_checked : ObeliskDictionary.evalForce fw_846 0 fq_846 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_847_list : List Nat := [0]
def fw_847 (i : Fin 1) : Nat := fw_847_list.getD i.1 0
def fq_847_list : List Bool := [false]
def fq_847 (i : Fin 1) : Bool := fq_847_list.getD i.1 false
theorem j_847_force_checked : ObeliskDictionary.evalForce fw_847 0 fq_847 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_848_list : List Nat := [0]
def fw_848 (i : Fin 1) : Nat := fw_848_list.getD i.1 0
def fq_848_list : List Bool := [false]
def fq_848 (i : Fin 1) : Bool := fq_848_list.getD i.1 false
theorem j_848_force_checked : ObeliskDictionary.evalForce fw_848 0 fq_848 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_849_list : List Nat := [0]
def fw_849 (i : Fin 1) : Nat := fw_849_list.getD i.1 0
def fq_849_list : List Bool := [false]
def fq_849 (i : Fin 1) : Bool := fq_849_list.getD i.1 false
theorem j_849_force_checked : ObeliskDictionary.evalForce fw_849 0 fq_849 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_850_list : List Nat := [0]
def fw_850 (i : Fin 1) : Nat := fw_850_list.getD i.1 0
def fq_850_list : List Bool := [false]
def fq_850 (i : Fin 1) : Bool := fq_850_list.getD i.1 false
theorem j_850_force_checked : ObeliskDictionary.evalForce fw_850 0 fq_850 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_851_list : List Nat := [0]
def fw_851 (i : Fin 1) : Nat := fw_851_list.getD i.1 0
def fq_851_list : List Bool := [false]
def fq_851 (i : Fin 1) : Bool := fq_851_list.getD i.1 false
theorem j_851_force_checked : ObeliskDictionary.evalForce fw_851 0 fq_851 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_852_list : List Nat := [0]
def fw_852 (i : Fin 1) : Nat := fw_852_list.getD i.1 0
def fq_852_list : List Bool := [false]
def fq_852 (i : Fin 1) : Bool := fq_852_list.getD i.1 false
theorem j_852_force_checked : ObeliskDictionary.evalForce fw_852 0 fq_852 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_853_list : List Nat := [0]
def fw_853 (i : Fin 1) : Nat := fw_853_list.getD i.1 0
def fq_853_list : List Bool := [false]
def fq_853 (i : Fin 1) : Bool := fq_853_list.getD i.1 false
theorem j_853_force_checked : ObeliskDictionary.evalForce fw_853 0 fq_853 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_854_list : List Nat := [0]
def fw_854 (i : Fin 1) : Nat := fw_854_list.getD i.1 0
def fq_854_list : List Bool := [false]
def fq_854 (i : Fin 1) : Bool := fq_854_list.getD i.1 false
theorem j_854_force_checked : ObeliskDictionary.evalForce fw_854 0 fq_854 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_855_list : List Nat := [0]
def fw_855 (i : Fin 1) : Nat := fw_855_list.getD i.1 0
def fq_855_list : List Bool := [false]
def fq_855 (i : Fin 1) : Bool := fq_855_list.getD i.1 false
theorem j_855_force_checked : ObeliskDictionary.evalForce fw_855 0 fq_855 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_856_list : List Nat := [0]
def fw_856 (i : Fin 1) : Nat := fw_856_list.getD i.1 0
def fq_856_list : List Bool := [false]
def fq_856 (i : Fin 1) : Bool := fq_856_list.getD i.1 false
theorem j_856_force_checked : ObeliskDictionary.evalForce fw_856 0 fq_856 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_857_list : List Nat := [0]
def fw_857 (i : Fin 1) : Nat := fw_857_list.getD i.1 0
def fq_857_list : List Bool := [false]
def fq_857 (i : Fin 1) : Bool := fq_857_list.getD i.1 false
theorem j_857_force_checked : ObeliskDictionary.evalForce fw_857 0 fq_857 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_858_list : List Nat := [0]
def fw_858 (i : Fin 1) : Nat := fw_858_list.getD i.1 0
def fq_858_list : List Bool := [false]
def fq_858 (i : Fin 1) : Bool := fq_858_list.getD i.1 false
theorem j_858_force_checked : ObeliskDictionary.evalForce fw_858 0 fq_858 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_859_list : List Nat := [0]
def fw_859 (i : Fin 1) : Nat := fw_859_list.getD i.1 0
def fq_859_list : List Bool := [false]
def fq_859 (i : Fin 1) : Bool := fq_859_list.getD i.1 false
theorem j_859_force_checked : ObeliskDictionary.evalForce fw_859 0 fq_859 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_860_list : List Nat := [0]
def fw_860 (i : Fin 1) : Nat := fw_860_list.getD i.1 0
def fq_860_list : List Bool := [false]
def fq_860 (i : Fin 1) : Bool := fq_860_list.getD i.1 false
theorem j_860_force_checked : ObeliskDictionary.evalForce fw_860 0 fq_860 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_861_list : List Nat := [0]
def fw_861 (i : Fin 1) : Nat := fw_861_list.getD i.1 0
def fq_861_list : List Bool := [false]
def fq_861 (i : Fin 1) : Bool := fq_861_list.getD i.1 false
theorem j_861_force_checked : ObeliskDictionary.evalForce fw_861 0 fq_861 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_862_list : List Nat := [0]
def fw_862 (i : Fin 1) : Nat := fw_862_list.getD i.1 0
def fq_862_list : List Bool := [true]
def fq_862 (i : Fin 1) : Bool := fq_862_list.getD i.1 false
theorem j_862_force_checked : ObeliskDictionary.evalForce fw_862 0 fq_862 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_863_list : List Nat := [0]
def fw_863 (i : Fin 1) : Nat := fw_863_list.getD i.1 0
def fq_863_list : List Bool := [false]
def fq_863 (i : Fin 1) : Bool := fq_863_list.getD i.1 false
theorem j_863_force_checked : ObeliskDictionary.evalForce fw_863 0 fq_863 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_864_list : List Nat := [0]
def fw_864 (i : Fin 1) : Nat := fw_864_list.getD i.1 0
def fq_864_list : List Bool := [false]
def fq_864 (i : Fin 1) : Bool := fq_864_list.getD i.1 false
theorem j_864_force_checked : ObeliskDictionary.evalForce fw_864 0 fq_864 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_865_list : List Nat := [0]
def fw_865 (i : Fin 1) : Nat := fw_865_list.getD i.1 0
def fq_865_list : List Bool := [false]
def fq_865 (i : Fin 1) : Bool := fq_865_list.getD i.1 false
theorem j_865_force_checked : ObeliskDictionary.evalForce fw_865 0 fq_865 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_866_list : List Nat := [0]
def fw_866 (i : Fin 1) : Nat := fw_866_list.getD i.1 0
def fq_866_list : List Bool := [false]
def fq_866 (i : Fin 1) : Bool := fq_866_list.getD i.1 false
theorem j_866_force_checked : ObeliskDictionary.evalForce fw_866 0 fq_866 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_867_list : List Nat := [0]
def fw_867 (i : Fin 1) : Nat := fw_867_list.getD i.1 0
def fq_867_list : List Bool := [false]
def fq_867 (i : Fin 1) : Bool := fq_867_list.getD i.1 false
theorem j_867_force_checked : ObeliskDictionary.evalForce fw_867 0 fq_867 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_868_list : List Nat := [0]
def fw_868 (i : Fin 1) : Nat := fw_868_list.getD i.1 0
def fq_868_list : List Bool := [false]
def fq_868 (i : Fin 1) : Bool := fq_868_list.getD i.1 false
theorem j_868_force_checked : ObeliskDictionary.evalForce fw_868 0 fq_868 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_869_list : List Nat := [0]
def fw_869 (i : Fin 1) : Nat := fw_869_list.getD i.1 0
def fq_869_list : List Bool := [false]
def fq_869 (i : Fin 1) : Bool := fq_869_list.getD i.1 false
theorem j_869_force_checked : ObeliskDictionary.evalForce fw_869 0 fq_869 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_870_list : List Nat := [0]
def fw_870 (i : Fin 1) : Nat := fw_870_list.getD i.1 0
def fq_870_list : List Bool := [false]
def fq_870 (i : Fin 1) : Bool := fq_870_list.getD i.1 false
theorem j_870_force_checked : ObeliskDictionary.evalForce fw_870 0 fq_870 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_871_list : List Nat := [0]
def fw_871 (i : Fin 1) : Nat := fw_871_list.getD i.1 0
def fq_871_list : List Bool := [false]
def fq_871 (i : Fin 1) : Bool := fq_871_list.getD i.1 false
theorem j_871_force_checked : ObeliskDictionary.evalForce fw_871 0 fq_871 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_872_list : List Nat := [0]
def fw_872 (i : Fin 1) : Nat := fw_872_list.getD i.1 0
def fq_872_list : List Bool := [false]
def fq_872 (i : Fin 1) : Bool := fq_872_list.getD i.1 false
theorem j_872_force_checked : ObeliskDictionary.evalForce fw_872 0 fq_872 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_873_list : List Nat := [0]
def fw_873 (i : Fin 1) : Nat := fw_873_list.getD i.1 0
def fq_873_list : List Bool := [false]
def fq_873 (i : Fin 1) : Bool := fq_873_list.getD i.1 false
theorem j_873_force_checked : ObeliskDictionary.evalForce fw_873 0 fq_873 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_874_list : List Nat := [0]
def fw_874 (i : Fin 1) : Nat := fw_874_list.getD i.1 0
def fq_874_list : List Bool := [false]
def fq_874 (i : Fin 1) : Bool := fq_874_list.getD i.1 false
theorem j_874_force_checked : ObeliskDictionary.evalForce fw_874 0 fq_874 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_875_list : List Nat := [0]
def fw_875 (i : Fin 1) : Nat := fw_875_list.getD i.1 0
def fq_875_list : List Bool := [false]
def fq_875 (i : Fin 1) : Bool := fq_875_list.getD i.1 false
theorem j_875_force_checked : ObeliskDictionary.evalForce fw_875 0 fq_875 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_876_list : List Nat := [0]
def fw_876 (i : Fin 1) : Nat := fw_876_list.getD i.1 0
def fq_876_list : List Bool := [false]
def fq_876 (i : Fin 1) : Bool := fq_876_list.getD i.1 false
theorem j_876_force_checked : ObeliskDictionary.evalForce fw_876 0 fq_876 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_877_list : List Nat := [0]
def fw_877 (i : Fin 1) : Nat := fw_877_list.getD i.1 0
def fq_877_list : List Bool := [false]
def fq_877 (i : Fin 1) : Bool := fq_877_list.getD i.1 false
theorem j_877_force_checked : ObeliskDictionary.evalForce fw_877 0 fq_877 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_878_list : List Nat := [0]
def fw_878 (i : Fin 1) : Nat := fw_878_list.getD i.1 0
def fq_878_list : List Bool := [false]
def fq_878 (i : Fin 1) : Bool := fq_878_list.getD i.1 false
theorem j_878_force_checked : ObeliskDictionary.evalForce fw_878 0 fq_878 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_879_list : List Nat := [0]
def fw_879 (i : Fin 1) : Nat := fw_879_list.getD i.1 0
def fq_879_list : List Bool := [false]
def fq_879 (i : Fin 1) : Bool := fq_879_list.getD i.1 false
theorem j_879_force_checked : ObeliskDictionary.evalForce fw_879 0 fq_879 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_880_list : List Nat := [0]
def fw_880 (i : Fin 1) : Nat := fw_880_list.getD i.1 0
def fq_880_list : List Bool := [false]
def fq_880 (i : Fin 1) : Bool := fq_880_list.getD i.1 false
theorem j_880_force_checked : ObeliskDictionary.evalForce fw_880 0 fq_880 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_881_list : List Nat := [0]
def fw_881 (i : Fin 1) : Nat := fw_881_list.getD i.1 0
def fq_881_list : List Bool := [false]
def fq_881 (i : Fin 1) : Bool := fq_881_list.getD i.1 false
theorem j_881_force_checked : ObeliskDictionary.evalForce fw_881 0 fq_881 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_882_list : List Nat := [0]
def fw_882 (i : Fin 1) : Nat := fw_882_list.getD i.1 0
def fq_882_list : List Bool := [false]
def fq_882 (i : Fin 1) : Bool := fq_882_list.getD i.1 false
theorem j_882_force_checked : ObeliskDictionary.evalForce fw_882 0 fq_882 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_883_list : List Nat := [0]
def fw_883 (i : Fin 1) : Nat := fw_883_list.getD i.1 0
def fq_883_list : List Bool := [false]
def fq_883 (i : Fin 1) : Bool := fq_883_list.getD i.1 false
theorem j_883_force_checked : ObeliskDictionary.evalForce fw_883 0 fq_883 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_884_list : List Nat := [0]
def fw_884 (i : Fin 1) : Nat := fw_884_list.getD i.1 0
def fq_884_list : List Bool := [false]
def fq_884 (i : Fin 1) : Bool := fq_884_list.getD i.1 false
theorem j_884_force_checked : ObeliskDictionary.evalForce fw_884 0 fq_884 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_885_list : List Nat := [0]
def fw_885 (i : Fin 1) : Nat := fw_885_list.getD i.1 0
def fq_885_list : List Bool := [false]
def fq_885 (i : Fin 1) : Bool := fq_885_list.getD i.1 false
theorem j_885_force_checked : ObeliskDictionary.evalForce fw_885 0 fq_885 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_886_list : List Nat := [0]
def fw_886 (i : Fin 1) : Nat := fw_886_list.getD i.1 0
def fq_886_list : List Bool := [false]
def fq_886 (i : Fin 1) : Bool := fq_886_list.getD i.1 false
theorem j_886_force_checked : ObeliskDictionary.evalForce fw_886 0 fq_886 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_887_list : List Nat := [0]
def fw_887 (i : Fin 1) : Nat := fw_887_list.getD i.1 0
def fq_887_list : List Bool := [false]
def fq_887 (i : Fin 1) : Bool := fq_887_list.getD i.1 false
theorem j_887_force_checked : ObeliskDictionary.evalForce fw_887 0 fq_887 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_888_list : List Nat := [0]
def fw_888 (i : Fin 1) : Nat := fw_888_list.getD i.1 0
def fq_888_list : List Bool := [false]
def fq_888 (i : Fin 1) : Bool := fq_888_list.getD i.1 false
theorem j_888_force_checked : ObeliskDictionary.evalForce fw_888 0 fq_888 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_889_list : List Nat := [0]
def fw_889 (i : Fin 1) : Nat := fw_889_list.getD i.1 0
def fq_889_list : List Bool := [false]
def fq_889 (i : Fin 1) : Bool := fq_889_list.getD i.1 false
theorem j_889_force_checked : ObeliskDictionary.evalForce fw_889 0 fq_889 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_890_list : List Nat := [0]
def fw_890 (i : Fin 1) : Nat := fw_890_list.getD i.1 0
def fq_890_list : List Bool := [false]
def fq_890 (i : Fin 1) : Bool := fq_890_list.getD i.1 false
theorem j_890_force_checked : ObeliskDictionary.evalForce fw_890 0 fq_890 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_891_list : List Nat := [0]
def fw_891 (i : Fin 1) : Nat := fw_891_list.getD i.1 0
def fq_891_list : List Bool := [false]
def fq_891 (i : Fin 1) : Bool := fq_891_list.getD i.1 false
theorem j_891_force_checked : ObeliskDictionary.evalForce fw_891 0 fq_891 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_892_list : List Nat := [0]
def fw_892 (i : Fin 1) : Nat := fw_892_list.getD i.1 0
def fq_892_list : List Bool := [false]
def fq_892 (i : Fin 1) : Bool := fq_892_list.getD i.1 false
theorem j_892_force_checked : ObeliskDictionary.evalForce fw_892 0 fq_892 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_893_list : List Nat := [0]
def fw_893 (i : Fin 1) : Nat := fw_893_list.getD i.1 0
def fq_893_list : List Bool := [false]
def fq_893 (i : Fin 1) : Bool := fq_893_list.getD i.1 false
theorem j_893_force_checked : ObeliskDictionary.evalForce fw_893 0 fq_893 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_894_list : List Nat := [0]
def fw_894 (i : Fin 1) : Nat := fw_894_list.getD i.1 0
def fq_894_list : List Bool := [false]
def fq_894 (i : Fin 1) : Bool := fq_894_list.getD i.1 false
theorem j_894_force_checked : ObeliskDictionary.evalForce fw_894 0 fq_894 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_895_list : List Nat := [0]
def fw_895 (i : Fin 1) : Nat := fw_895_list.getD i.1 0
def fq_895_list : List Bool := [false]
def fq_895 (i : Fin 1) : Bool := fq_895_list.getD i.1 false
theorem j_895_force_checked : ObeliskDictionary.evalForce fw_895 0 fq_895 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_896_list : List Nat := [0]
def fw_896 (i : Fin 1) : Nat := fw_896_list.getD i.1 0
def fq_896_list : List Bool := [false]
def fq_896 (i : Fin 1) : Bool := fq_896_list.getD i.1 false
theorem j_896_force_checked : ObeliskDictionary.evalForce fw_896 0 fq_896 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_897_list : List Nat := [0]
def fw_897 (i : Fin 1) : Nat := fw_897_list.getD i.1 0
def fq_897_list : List Bool := [false]
def fq_897 (i : Fin 1) : Bool := fq_897_list.getD i.1 false
theorem j_897_force_checked : ObeliskDictionary.evalForce fw_897 0 fq_897 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_898_list : List Nat := [0]
def fw_898 (i : Fin 1) : Nat := fw_898_list.getD i.1 0
def fq_898_list : List Bool := [false]
def fq_898 (i : Fin 1) : Bool := fq_898_list.getD i.1 false
theorem j_898_force_checked : ObeliskDictionary.evalForce fw_898 0 fq_898 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_899_list : List Nat := [0]
def fw_899 (i : Fin 1) : Nat := fw_899_list.getD i.1 0
def fq_899_list : List Bool := [false]
def fq_899 (i : Fin 1) : Bool := fq_899_list.getD i.1 false
theorem j_899_force_checked : ObeliskDictionary.evalForce fw_899 0 fq_899 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_900_list : List Nat := [0]
def fw_900 (i : Fin 1) : Nat := fw_900_list.getD i.1 0
def fq_900_list : List Bool := [false]
def fq_900 (i : Fin 1) : Bool := fq_900_list.getD i.1 false
theorem j_900_force_checked : ObeliskDictionary.evalForce fw_900 0 fq_900 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_901_list : List Nat := [0]
def fw_901 (i : Fin 1) : Nat := fw_901_list.getD i.1 0
def fq_901_list : List Bool := [false]
def fq_901 (i : Fin 1) : Bool := fq_901_list.getD i.1 false
theorem j_901_force_checked : ObeliskDictionary.evalForce fw_901 0 fq_901 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_902_list : List Nat := [0]
def fw_902 (i : Fin 1) : Nat := fw_902_list.getD i.1 0
def fq_902_list : List Bool := [false]
def fq_902 (i : Fin 1) : Bool := fq_902_list.getD i.1 false
theorem j_902_force_checked : ObeliskDictionary.evalForce fw_902 0 fq_902 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_903_list : List Nat := [0]
def fw_903 (i : Fin 1) : Nat := fw_903_list.getD i.1 0
def fq_903_list : List Bool := [false]
def fq_903 (i : Fin 1) : Bool := fq_903_list.getD i.1 false
theorem j_903_force_checked : ObeliskDictionary.evalForce fw_903 0 fq_903 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_904_list : List Nat := [0]
def fw_904 (i : Fin 1) : Nat := fw_904_list.getD i.1 0
def fq_904_list : List Bool := [false]
def fq_904 (i : Fin 1) : Bool := fq_904_list.getD i.1 false
theorem j_904_force_checked : ObeliskDictionary.evalForce fw_904 0 fq_904 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_905_list : List Nat := [0]
def fw_905 (i : Fin 1) : Nat := fw_905_list.getD i.1 0
def fq_905_list : List Bool := [false]
def fq_905 (i : Fin 1) : Bool := fq_905_list.getD i.1 false
theorem j_905_force_checked : ObeliskDictionary.evalForce fw_905 0 fq_905 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_906_list : List Nat := [0]
def fw_906 (i : Fin 1) : Nat := fw_906_list.getD i.1 0
def fq_906_list : List Bool := [false]
def fq_906 (i : Fin 1) : Bool := fq_906_list.getD i.1 false
theorem j_906_force_checked : ObeliskDictionary.evalForce fw_906 0 fq_906 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_907_list : List Nat := [0]
def fw_907 (i : Fin 1) : Nat := fw_907_list.getD i.1 0
def fq_907_list : List Bool := [false]
def fq_907 (i : Fin 1) : Bool := fq_907_list.getD i.1 false
theorem j_907_force_checked : ObeliskDictionary.evalForce fw_907 0 fq_907 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_908_list : List Nat := [0]
def fw_908 (i : Fin 1) : Nat := fw_908_list.getD i.1 0
def fq_908_list : List Bool := [false]
def fq_908 (i : Fin 1) : Bool := fq_908_list.getD i.1 false
theorem j_908_force_checked : ObeliskDictionary.evalForce fw_908 0 fq_908 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_909_list : List Nat := [0]
def fw_909 (i : Fin 1) : Nat := fw_909_list.getD i.1 0
def fq_909_list : List Bool := [false]
def fq_909 (i : Fin 1) : Bool := fq_909_list.getD i.1 false
theorem j_909_force_checked : ObeliskDictionary.evalForce fw_909 0 fq_909 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_910_list : List Nat := [0]
def fw_910 (i : Fin 1) : Nat := fw_910_list.getD i.1 0
def fq_910_list : List Bool := [false]
def fq_910 (i : Fin 1) : Bool := fq_910_list.getD i.1 false
theorem j_910_force_checked : ObeliskDictionary.evalForce fw_910 0 fq_910 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_911_list : List Nat := [0]
def fw_911 (i : Fin 1) : Nat := fw_911_list.getD i.1 0
def fq_911_list : List Bool := [false]
def fq_911 (i : Fin 1) : Bool := fq_911_list.getD i.1 false
theorem j_911_force_checked : ObeliskDictionary.evalForce fw_911 0 fq_911 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_912_list : List Nat := [0]
def fw_912 (i : Fin 1) : Nat := fw_912_list.getD i.1 0
def fq_912_list : List Bool := [false]
def fq_912 (i : Fin 1) : Bool := fq_912_list.getD i.1 false
theorem j_912_force_checked : ObeliskDictionary.evalForce fw_912 0 fq_912 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_913_list : List Nat := [0]
def fw_913 (i : Fin 1) : Nat := fw_913_list.getD i.1 0
def fq_913_list : List Bool := [true]
def fq_913 (i : Fin 1) : Bool := fq_913_list.getD i.1 false
theorem j_913_force_checked : ObeliskDictionary.evalForce fw_913 0 fq_913 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_914_list : List Nat := [0]
def fw_914 (i : Fin 1) : Nat := fw_914_list.getD i.1 0
def fq_914_list : List Bool := [false]
def fq_914 (i : Fin 1) : Bool := fq_914_list.getD i.1 false
theorem j_914_force_checked : ObeliskDictionary.evalForce fw_914 0 fq_914 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_915_list : List Nat := [0]
def fw_915 (i : Fin 1) : Nat := fw_915_list.getD i.1 0
def fq_915_list : List Bool := [false]
def fq_915 (i : Fin 1) : Bool := fq_915_list.getD i.1 false
theorem j_915_force_checked : ObeliskDictionary.evalForce fw_915 0 fq_915 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_916_list : List Nat := [0]
def fw_916 (i : Fin 1) : Nat := fw_916_list.getD i.1 0
def fq_916_list : List Bool := [false]
def fq_916 (i : Fin 1) : Bool := fq_916_list.getD i.1 false
theorem j_916_force_checked : ObeliskDictionary.evalForce fw_916 0 fq_916 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_917_list : List Nat := [0]
def fw_917 (i : Fin 1) : Nat := fw_917_list.getD i.1 0
def fq_917_list : List Bool := [false]
def fq_917 (i : Fin 1) : Bool := fq_917_list.getD i.1 false
theorem j_917_force_checked : ObeliskDictionary.evalForce fw_917 0 fq_917 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_918_list : List Nat := [0]
def fw_918 (i : Fin 1) : Nat := fw_918_list.getD i.1 0
def fq_918_list : List Bool := [false]
def fq_918 (i : Fin 1) : Bool := fq_918_list.getD i.1 false
theorem j_918_force_checked : ObeliskDictionary.evalForce fw_918 0 fq_918 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_919_list : List Nat := [0]
def fw_919 (i : Fin 1) : Nat := fw_919_list.getD i.1 0
def fq_919_list : List Bool := [false]
def fq_919 (i : Fin 1) : Bool := fq_919_list.getD i.1 false
theorem j_919_force_checked : ObeliskDictionary.evalForce fw_919 0 fq_919 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_920_list : List Nat := [0]
def fw_920 (i : Fin 1) : Nat := fw_920_list.getD i.1 0
def fq_920_list : List Bool := [false]
def fq_920 (i : Fin 1) : Bool := fq_920_list.getD i.1 false
theorem j_920_force_checked : ObeliskDictionary.evalForce fw_920 0 fq_920 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_921_list : List Nat := [0]
def fw_921 (i : Fin 1) : Nat := fw_921_list.getD i.1 0
def fq_921_list : List Bool := [false]
def fq_921 (i : Fin 1) : Bool := fq_921_list.getD i.1 false
theorem j_921_force_checked : ObeliskDictionary.evalForce fw_921 0 fq_921 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_922_list : List Nat := [0]
def fw_922 (i : Fin 1) : Nat := fw_922_list.getD i.1 0
def fq_922_list : List Bool := [false]
def fq_922 (i : Fin 1) : Bool := fq_922_list.getD i.1 false
theorem j_922_force_checked : ObeliskDictionary.evalForce fw_922 0 fq_922 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_923_list : List Nat := [0]
def fw_923 (i : Fin 1) : Nat := fw_923_list.getD i.1 0
def fq_923_list : List Bool := [false]
def fq_923 (i : Fin 1) : Bool := fq_923_list.getD i.1 false
theorem j_923_force_checked : ObeliskDictionary.evalForce fw_923 0 fq_923 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_924_list : List Nat := [0]
def fw_924 (i : Fin 1) : Nat := fw_924_list.getD i.1 0
def fq_924_list : List Bool := [false]
def fq_924 (i : Fin 1) : Bool := fq_924_list.getD i.1 false
theorem j_924_force_checked : ObeliskDictionary.evalForce fw_924 0 fq_924 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_925_list : List Nat := [0]
def fw_925 (i : Fin 1) : Nat := fw_925_list.getD i.1 0
def fq_925_list : List Bool := [false]
def fq_925 (i : Fin 1) : Bool := fq_925_list.getD i.1 false
theorem j_925_force_checked : ObeliskDictionary.evalForce fw_925 0 fq_925 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_926_list : List Nat := [0]
def fw_926 (i : Fin 1) : Nat := fw_926_list.getD i.1 0
def fq_926_list : List Bool := [false]
def fq_926 (i : Fin 1) : Bool := fq_926_list.getD i.1 false
theorem j_926_force_checked : ObeliskDictionary.evalForce fw_926 0 fq_926 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_927_list : List Nat := [0]
def fw_927 (i : Fin 1) : Nat := fw_927_list.getD i.1 0
def fq_927_list : List Bool := [false]
def fq_927 (i : Fin 1) : Bool := fq_927_list.getD i.1 false
theorem j_927_force_checked : ObeliskDictionary.evalForce fw_927 0 fq_927 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_928_list : List Nat := [0]
def fw_928 (i : Fin 1) : Nat := fw_928_list.getD i.1 0
def fq_928_list : List Bool := [false]
def fq_928 (i : Fin 1) : Bool := fq_928_list.getD i.1 false
theorem j_928_force_checked : ObeliskDictionary.evalForce fw_928 0 fq_928 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_929_list : List Nat := [0]
def fw_929 (i : Fin 1) : Nat := fw_929_list.getD i.1 0
def fq_929_list : List Bool := [false]
def fq_929 (i : Fin 1) : Bool := fq_929_list.getD i.1 false
theorem j_929_force_checked : ObeliskDictionary.evalForce fw_929 0 fq_929 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_930_list : List Nat := [0]
def fw_930 (i : Fin 1) : Nat := fw_930_list.getD i.1 0
def fq_930_list : List Bool := [false]
def fq_930 (i : Fin 1) : Bool := fq_930_list.getD i.1 false
theorem j_930_force_checked : ObeliskDictionary.evalForce fw_930 0 fq_930 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_931_list : List Nat := [0]
def fw_931 (i : Fin 1) : Nat := fw_931_list.getD i.1 0
def fq_931_list : List Bool := [false]
def fq_931 (i : Fin 1) : Bool := fq_931_list.getD i.1 false
theorem j_931_force_checked : ObeliskDictionary.evalForce fw_931 0 fq_931 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_932_list : List Nat := [0]
def fw_932 (i : Fin 1) : Nat := fw_932_list.getD i.1 0
def fq_932_list : List Bool := [false]
def fq_932 (i : Fin 1) : Bool := fq_932_list.getD i.1 false
theorem j_932_force_checked : ObeliskDictionary.evalForce fw_932 0 fq_932 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_933_list : List Nat := [0]
def fw_933 (i : Fin 1) : Nat := fw_933_list.getD i.1 0
def fq_933_list : List Bool := [false]
def fq_933 (i : Fin 1) : Bool := fq_933_list.getD i.1 false
theorem j_933_force_checked : ObeliskDictionary.evalForce fw_933 0 fq_933 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_934_list : List Nat := [0]
def fw_934 (i : Fin 1) : Nat := fw_934_list.getD i.1 0
def fq_934_list : List Bool := [true]
def fq_934 (i : Fin 1) : Bool := fq_934_list.getD i.1 false
theorem j_934_force_checked : ObeliskDictionary.evalForce fw_934 0 fq_934 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_935_list : List Nat := [0]
def fw_935 (i : Fin 1) : Nat := fw_935_list.getD i.1 0
def fq_935_list : List Bool := [false]
def fq_935 (i : Fin 1) : Bool := fq_935_list.getD i.1 false
theorem j_935_force_checked : ObeliskDictionary.evalForce fw_935 0 fq_935 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_936_list : List Nat := [0]
def fw_936 (i : Fin 1) : Nat := fw_936_list.getD i.1 0
def fq_936_list : List Bool := [false]
def fq_936 (i : Fin 1) : Bool := fq_936_list.getD i.1 false
theorem j_936_force_checked : ObeliskDictionary.evalForce fw_936 0 fq_936 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_937_list : List Nat := [0]
def fw_937 (i : Fin 1) : Nat := fw_937_list.getD i.1 0
def fq_937_list : List Bool := [false]
def fq_937 (i : Fin 1) : Bool := fq_937_list.getD i.1 false
theorem j_937_force_checked : ObeliskDictionary.evalForce fw_937 0 fq_937 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_938_list : List Nat := [0]
def fw_938 (i : Fin 1) : Nat := fw_938_list.getD i.1 0
def fq_938_list : List Bool := [false]
def fq_938 (i : Fin 1) : Bool := fq_938_list.getD i.1 false
theorem j_938_force_checked : ObeliskDictionary.evalForce fw_938 0 fq_938 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_939_list : List Nat := [0]
def fw_939 (i : Fin 1) : Nat := fw_939_list.getD i.1 0
def fq_939_list : List Bool := [false]
def fq_939 (i : Fin 1) : Bool := fq_939_list.getD i.1 false
theorem j_939_force_checked : ObeliskDictionary.evalForce fw_939 0 fq_939 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_940_list : List Nat := [0]
def fw_940 (i : Fin 1) : Nat := fw_940_list.getD i.1 0
def fq_940_list : List Bool := [false]
def fq_940 (i : Fin 1) : Bool := fq_940_list.getD i.1 false
theorem j_940_force_checked : ObeliskDictionary.evalForce fw_940 0 fq_940 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_941_list : List Nat := [0]
def fw_941 (i : Fin 1) : Nat := fw_941_list.getD i.1 0
def fq_941_list : List Bool := [false]
def fq_941 (i : Fin 1) : Bool := fq_941_list.getD i.1 false
theorem j_941_force_checked : ObeliskDictionary.evalForce fw_941 0 fq_941 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_942_list : List Nat := [0]
def fw_942 (i : Fin 1) : Nat := fw_942_list.getD i.1 0
def fq_942_list : List Bool := [false]
def fq_942 (i : Fin 1) : Bool := fq_942_list.getD i.1 false
theorem j_942_force_checked : ObeliskDictionary.evalForce fw_942 0 fq_942 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_943_list : List Nat := [0]
def fw_943 (i : Fin 1) : Nat := fw_943_list.getD i.1 0
def fq_943_list : List Bool := [false]
def fq_943 (i : Fin 1) : Bool := fq_943_list.getD i.1 false
theorem j_943_force_checked : ObeliskDictionary.evalForce fw_943 0 fq_943 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_944_list : List Nat := [0]
def fw_944 (i : Fin 1) : Nat := fw_944_list.getD i.1 0
def fq_944_list : List Bool := [false]
def fq_944 (i : Fin 1) : Bool := fq_944_list.getD i.1 false
theorem j_944_force_checked : ObeliskDictionary.evalForce fw_944 0 fq_944 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_945_list : List Nat := [0]
def fw_945 (i : Fin 1) : Nat := fw_945_list.getD i.1 0
def fq_945_list : List Bool := [false]
def fq_945 (i : Fin 1) : Bool := fq_945_list.getD i.1 false
theorem j_945_force_checked : ObeliskDictionary.evalForce fw_945 0 fq_945 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_946_list : List Nat := [0]
def fw_946 (i : Fin 1) : Nat := fw_946_list.getD i.1 0
def fq_946_list : List Bool := [false]
def fq_946 (i : Fin 1) : Bool := fq_946_list.getD i.1 false
theorem j_946_force_checked : ObeliskDictionary.evalForce fw_946 0 fq_946 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_947_list : List Nat := [0]
def fw_947 (i : Fin 1) : Nat := fw_947_list.getD i.1 0
def fq_947_list : List Bool := [false]
def fq_947 (i : Fin 1) : Bool := fq_947_list.getD i.1 false
theorem j_947_force_checked : ObeliskDictionary.evalForce fw_947 0 fq_947 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_948_list : List Nat := [0]
def fw_948 (i : Fin 1) : Nat := fw_948_list.getD i.1 0
def fq_948_list : List Bool := [false]
def fq_948 (i : Fin 1) : Bool := fq_948_list.getD i.1 false
theorem j_948_force_checked : ObeliskDictionary.evalForce fw_948 0 fq_948 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_949_list : List Nat := [0]
def fw_949 (i : Fin 1) : Nat := fw_949_list.getD i.1 0
def fq_949_list : List Bool := [false]
def fq_949 (i : Fin 1) : Bool := fq_949_list.getD i.1 false
theorem j_949_force_checked : ObeliskDictionary.evalForce fw_949 0 fq_949 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_950_list : List Nat := [0]
def fw_950 (i : Fin 1) : Nat := fw_950_list.getD i.1 0
def fq_950_list : List Bool := [false]
def fq_950 (i : Fin 1) : Bool := fq_950_list.getD i.1 false
theorem j_950_force_checked : ObeliskDictionary.evalForce fw_950 0 fq_950 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_951_list : List Nat := [0]
def fw_951 (i : Fin 1) : Nat := fw_951_list.getD i.1 0
def fq_951_list : List Bool := [false]
def fq_951 (i : Fin 1) : Bool := fq_951_list.getD i.1 false
theorem j_951_force_checked : ObeliskDictionary.evalForce fw_951 0 fq_951 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_952_list : List Nat := [0]
def fw_952 (i : Fin 1) : Nat := fw_952_list.getD i.1 0
def fq_952_list : List Bool := [false]
def fq_952 (i : Fin 1) : Bool := fq_952_list.getD i.1 false
theorem j_952_force_checked : ObeliskDictionary.evalForce fw_952 0 fq_952 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_953_list : List Nat := [0]
def fw_953 (i : Fin 1) : Nat := fw_953_list.getD i.1 0
def fq_953_list : List Bool := [false]
def fq_953 (i : Fin 1) : Bool := fq_953_list.getD i.1 false
theorem j_953_force_checked : ObeliskDictionary.evalForce fw_953 0 fq_953 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_954_list : List Nat := [0]
def fw_954 (i : Fin 1) : Nat := fw_954_list.getD i.1 0
def fq_954_list : List Bool := [false]
def fq_954 (i : Fin 1) : Bool := fq_954_list.getD i.1 false
theorem j_954_force_checked : ObeliskDictionary.evalForce fw_954 0 fq_954 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_955_list : List Nat := [0]
def fw_955 (i : Fin 1) : Nat := fw_955_list.getD i.1 0
def fq_955_list : List Bool := [false]
def fq_955 (i : Fin 1) : Bool := fq_955_list.getD i.1 false
theorem j_955_force_checked : ObeliskDictionary.evalForce fw_955 0 fq_955 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_956_list : List Nat := [0]
def fw_956 (i : Fin 1) : Nat := fw_956_list.getD i.1 0
def fq_956_list : List Bool := [false]
def fq_956 (i : Fin 1) : Bool := fq_956_list.getD i.1 false
theorem j_956_force_checked : ObeliskDictionary.evalForce fw_956 0 fq_956 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_957_list : List Nat := [0]
def fw_957 (i : Fin 1) : Nat := fw_957_list.getD i.1 0
def fq_957_list : List Bool := [false]
def fq_957 (i : Fin 1) : Bool := fq_957_list.getD i.1 false
theorem j_957_force_checked : ObeliskDictionary.evalForce fw_957 0 fq_957 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_958_list : List Nat := [0]
def fw_958 (i : Fin 1) : Nat := fw_958_list.getD i.1 0
def fq_958_list : List Bool := [false]
def fq_958 (i : Fin 1) : Bool := fq_958_list.getD i.1 false
theorem j_958_force_checked : ObeliskDictionary.evalForce fw_958 0 fq_958 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_959_list : List Nat := [0]
def fw_959 (i : Fin 1) : Nat := fw_959_list.getD i.1 0
def fq_959_list : List Bool := [false]
def fq_959 (i : Fin 1) : Bool := fq_959_list.getD i.1 false
theorem j_959_force_checked : ObeliskDictionary.evalForce fw_959 0 fq_959 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_960_list : List Nat := [0]
def fw_960 (i : Fin 1) : Nat := fw_960_list.getD i.1 0
def fq_960_list : List Bool := [false]
def fq_960 (i : Fin 1) : Bool := fq_960_list.getD i.1 false
theorem j_960_force_checked : ObeliskDictionary.evalForce fw_960 0 fq_960 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_961_list : List Nat := [0]
def fw_961 (i : Fin 1) : Nat := fw_961_list.getD i.1 0
def fq_961_list : List Bool := [false]
def fq_961 (i : Fin 1) : Bool := fq_961_list.getD i.1 false
theorem j_961_force_checked : ObeliskDictionary.evalForce fw_961 0 fq_961 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_962_list : List Nat := [0]
def fw_962 (i : Fin 1) : Nat := fw_962_list.getD i.1 0
def fq_962_list : List Bool := [false]
def fq_962 (i : Fin 1) : Bool := fq_962_list.getD i.1 false
theorem j_962_force_checked : ObeliskDictionary.evalForce fw_962 0 fq_962 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_963_list : List Nat := [0]
def fw_963 (i : Fin 1) : Nat := fw_963_list.getD i.1 0
def fq_963_list : List Bool := [false]
def fq_963 (i : Fin 1) : Bool := fq_963_list.getD i.1 false
theorem j_963_force_checked : ObeliskDictionary.evalForce fw_963 0 fq_963 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_964_list : List Nat := [0]
def fw_964 (i : Fin 1) : Nat := fw_964_list.getD i.1 0
def fq_964_list : List Bool := [false]
def fq_964 (i : Fin 1) : Bool := fq_964_list.getD i.1 false
theorem j_964_force_checked : ObeliskDictionary.evalForce fw_964 0 fq_964 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_965_list : List Nat := [0]
def fw_965 (i : Fin 1) : Nat := fw_965_list.getD i.1 0
def fq_965_list : List Bool := [true]
def fq_965 (i : Fin 1) : Bool := fq_965_list.getD i.1 false
theorem j_965_force_checked : ObeliskDictionary.evalForce fw_965 0 fq_965 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_966_list : List Nat := [0]
def fw_966 (i : Fin 1) : Nat := fw_966_list.getD i.1 0
def fq_966_list : List Bool := [false]
def fq_966 (i : Fin 1) : Bool := fq_966_list.getD i.1 false
theorem j_966_force_checked : ObeliskDictionary.evalForce fw_966 0 fq_966 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_967_list : List Nat := [0]
def fw_967 (i : Fin 1) : Nat := fw_967_list.getD i.1 0
def fq_967_list : List Bool := [false]
def fq_967 (i : Fin 1) : Bool := fq_967_list.getD i.1 false
theorem j_967_force_checked : ObeliskDictionary.evalForce fw_967 0 fq_967 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_968_list : List Nat := [0]
def fw_968 (i : Fin 1) : Nat := fw_968_list.getD i.1 0
def fq_968_list : List Bool := [false]
def fq_968 (i : Fin 1) : Bool := fq_968_list.getD i.1 false
theorem j_968_force_checked : ObeliskDictionary.evalForce fw_968 0 fq_968 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_969_list : List Nat := [0]
def fw_969 (i : Fin 1) : Nat := fw_969_list.getD i.1 0
def fq_969_list : List Bool := [false]
def fq_969 (i : Fin 1) : Bool := fq_969_list.getD i.1 false
theorem j_969_force_checked : ObeliskDictionary.evalForce fw_969 0 fq_969 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_970_list : List Nat := [0]
def fw_970 (i : Fin 1) : Nat := fw_970_list.getD i.1 0
def fq_970_list : List Bool := [false]
def fq_970 (i : Fin 1) : Bool := fq_970_list.getD i.1 false
theorem j_970_force_checked : ObeliskDictionary.evalForce fw_970 0 fq_970 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_971_list : List Nat := [0]
def fw_971 (i : Fin 1) : Nat := fw_971_list.getD i.1 0
def fq_971_list : List Bool := [false]
def fq_971 (i : Fin 1) : Bool := fq_971_list.getD i.1 false
theorem j_971_force_checked : ObeliskDictionary.evalForce fw_971 0 fq_971 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_972_list : List Nat := [0]
def fw_972 (i : Fin 1) : Nat := fw_972_list.getD i.1 0
def fq_972_list : List Bool := [false]
def fq_972 (i : Fin 1) : Bool := fq_972_list.getD i.1 false
theorem j_972_force_checked : ObeliskDictionary.evalForce fw_972 0 fq_972 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_973_list : List Nat := [0]
def fw_973 (i : Fin 1) : Nat := fw_973_list.getD i.1 0
def fq_973_list : List Bool := [false]
def fq_973 (i : Fin 1) : Bool := fq_973_list.getD i.1 false
theorem j_973_force_checked : ObeliskDictionary.evalForce fw_973 0 fq_973 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_974_list : List Nat := [0]
def fw_974 (i : Fin 1) : Nat := fw_974_list.getD i.1 0
def fq_974_list : List Bool := [false]
def fq_974 (i : Fin 1) : Bool := fq_974_list.getD i.1 false
theorem j_974_force_checked : ObeliskDictionary.evalForce fw_974 0 fq_974 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_975_list : List Nat := [0]
def fw_975 (i : Fin 1) : Nat := fw_975_list.getD i.1 0
def fq_975_list : List Bool := [false]
def fq_975 (i : Fin 1) : Bool := fq_975_list.getD i.1 false
theorem j_975_force_checked : ObeliskDictionary.evalForce fw_975 0 fq_975 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_976_list : List Nat := [0]
def fw_976 (i : Fin 1) : Nat := fw_976_list.getD i.1 0
def fq_976_list : List Bool := [false]
def fq_976 (i : Fin 1) : Bool := fq_976_list.getD i.1 false
theorem j_976_force_checked : ObeliskDictionary.evalForce fw_976 0 fq_976 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_977_list : List Nat := [0]
def fw_977 (i : Fin 1) : Nat := fw_977_list.getD i.1 0
def fq_977_list : List Bool := [false]
def fq_977 (i : Fin 1) : Bool := fq_977_list.getD i.1 false
theorem j_977_force_checked : ObeliskDictionary.evalForce fw_977 0 fq_977 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_978_list : List Nat := [0]
def fw_978 (i : Fin 1) : Nat := fw_978_list.getD i.1 0
def fq_978_list : List Bool := [false]
def fq_978 (i : Fin 1) : Bool := fq_978_list.getD i.1 false
theorem j_978_force_checked : ObeliskDictionary.evalForce fw_978 0 fq_978 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_979_list : List Nat := [0]
def fw_979 (i : Fin 1) : Nat := fw_979_list.getD i.1 0
def fq_979_list : List Bool := [false]
def fq_979 (i : Fin 1) : Bool := fq_979_list.getD i.1 false
theorem j_979_force_checked : ObeliskDictionary.evalForce fw_979 0 fq_979 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_980_list : List Nat := [0]
def fw_980 (i : Fin 1) : Nat := fw_980_list.getD i.1 0
def fq_980_list : List Bool := [false]
def fq_980 (i : Fin 1) : Bool := fq_980_list.getD i.1 false
theorem j_980_force_checked : ObeliskDictionary.evalForce fw_980 0 fq_980 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_981_list : List Nat := [0]
def fw_981 (i : Fin 1) : Nat := fw_981_list.getD i.1 0
def fq_981_list : List Bool := [false]
def fq_981 (i : Fin 1) : Bool := fq_981_list.getD i.1 false
theorem j_981_force_checked : ObeliskDictionary.evalForce fw_981 0 fq_981 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_982_list : List Nat := [0]
def fw_982 (i : Fin 1) : Nat := fw_982_list.getD i.1 0
def fq_982_list : List Bool := [false]
def fq_982 (i : Fin 1) : Bool := fq_982_list.getD i.1 false
theorem j_982_force_checked : ObeliskDictionary.evalForce fw_982 0 fq_982 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_983_list : List Nat := [0]
def fw_983 (i : Fin 1) : Nat := fw_983_list.getD i.1 0
def fq_983_list : List Bool := [false]
def fq_983 (i : Fin 1) : Bool := fq_983_list.getD i.1 false
theorem j_983_force_checked : ObeliskDictionary.evalForce fw_983 0 fq_983 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_984_list : List Nat := [0]
def fw_984 (i : Fin 1) : Nat := fw_984_list.getD i.1 0
def fq_984_list : List Bool := [false]
def fq_984 (i : Fin 1) : Bool := fq_984_list.getD i.1 false
theorem j_984_force_checked : ObeliskDictionary.evalForce fw_984 0 fq_984 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_985_list : List Nat := [0]
def fw_985 (i : Fin 1) : Nat := fw_985_list.getD i.1 0
def fq_985_list : List Bool := [false]
def fq_985 (i : Fin 1) : Bool := fq_985_list.getD i.1 false
theorem j_985_force_checked : ObeliskDictionary.evalForce fw_985 0 fq_985 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_986_list : List Nat := [0]
def fw_986 (i : Fin 1) : Nat := fw_986_list.getD i.1 0
def fq_986_list : List Bool := [true]
def fq_986 (i : Fin 1) : Bool := fq_986_list.getD i.1 false
theorem j_986_force_checked : ObeliskDictionary.evalForce fw_986 0 fq_986 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_987_list : List Nat := [0]
def fw_987 (i : Fin 1) : Nat := fw_987_list.getD i.1 0
def fq_987_list : List Bool := [false]
def fq_987 (i : Fin 1) : Bool := fq_987_list.getD i.1 false
theorem j_987_force_checked : ObeliskDictionary.evalForce fw_987 0 fq_987 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_988_list : List Nat := [0]
def fw_988 (i : Fin 1) : Nat := fw_988_list.getD i.1 0
def fq_988_list : List Bool := [false]
def fq_988 (i : Fin 1) : Bool := fq_988_list.getD i.1 false
theorem j_988_force_checked : ObeliskDictionary.evalForce fw_988 0 fq_988 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_989_list : List Nat := [0]
def fw_989 (i : Fin 1) : Nat := fw_989_list.getD i.1 0
def fq_989_list : List Bool := [false]
def fq_989 (i : Fin 1) : Bool := fq_989_list.getD i.1 false
theorem j_989_force_checked : ObeliskDictionary.evalForce fw_989 0 fq_989 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_990_list : List Nat := [0]
def fw_990 (i : Fin 1) : Nat := fw_990_list.getD i.1 0
def fq_990_list : List Bool := [false]
def fq_990 (i : Fin 1) : Bool := fq_990_list.getD i.1 false
theorem j_990_force_checked : ObeliskDictionary.evalForce fw_990 0 fq_990 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_991_list : List Nat := [0]
def fw_991 (i : Fin 1) : Nat := fw_991_list.getD i.1 0
def fq_991_list : List Bool := [false]
def fq_991 (i : Fin 1) : Bool := fq_991_list.getD i.1 false
theorem j_991_force_checked : ObeliskDictionary.evalForce fw_991 0 fq_991 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_992_list : List Nat := [0]
def fw_992 (i : Fin 1) : Nat := fw_992_list.getD i.1 0
def fq_992_list : List Bool := [false]
def fq_992 (i : Fin 1) : Bool := fq_992_list.getD i.1 false
theorem j_992_force_checked : ObeliskDictionary.evalForce fw_992 0 fq_992 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_993_list : List Nat := [0]
def fw_993 (i : Fin 1) : Nat := fw_993_list.getD i.1 0
def fq_993_list : List Bool := [false]
def fq_993 (i : Fin 1) : Bool := fq_993_list.getD i.1 false
theorem j_993_force_checked : ObeliskDictionary.evalForce fw_993 0 fq_993 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_994_list : List Nat := [0]
def fw_994 (i : Fin 1) : Nat := fw_994_list.getD i.1 0
def fq_994_list : List Bool := [false]
def fq_994 (i : Fin 1) : Bool := fq_994_list.getD i.1 false
theorem j_994_force_checked : ObeliskDictionary.evalForce fw_994 0 fq_994 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_995_list : List Nat := [0]
def fw_995 (i : Fin 1) : Nat := fw_995_list.getD i.1 0
def fq_995_list : List Bool := [false]
def fq_995 (i : Fin 1) : Bool := fq_995_list.getD i.1 false
theorem j_995_force_checked : ObeliskDictionary.evalForce fw_995 0 fq_995 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_996_list : List Nat := [0]
def fw_996 (i : Fin 1) : Nat := fw_996_list.getD i.1 0
def fq_996_list : List Bool := [false]
def fq_996 (i : Fin 1) : Bool := fq_996_list.getD i.1 false
theorem j_996_force_checked : ObeliskDictionary.evalForce fw_996 0 fq_996 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_997_list : List Nat := [0]
def fw_997 (i : Fin 1) : Nat := fw_997_list.getD i.1 0
def fq_997_list : List Bool := [false]
def fq_997 (i : Fin 1) : Bool := fq_997_list.getD i.1 false
theorem j_997_force_checked : ObeliskDictionary.evalForce fw_997 0 fq_997 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_998_list : List Nat := [0]
def fw_998 (i : Fin 1) : Nat := fw_998_list.getD i.1 0
def fq_998_list : List Bool := [false]
def fq_998 (i : Fin 1) : Bool := fq_998_list.getD i.1 false
theorem j_998_force_checked : ObeliskDictionary.evalForce fw_998 0 fq_998 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_999_list : List Nat := [0]
def fw_999 (i : Fin 1) : Nat := fw_999_list.getD i.1 0
def fq_999_list : List Bool := [false]
def fq_999 (i : Fin 1) : Bool := fq_999_list.getD i.1 false
theorem j_999_force_checked : ObeliskDictionary.evalForce fw_999 0 fq_999 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1000_list : List Nat := [0]
def fw_1000 (i : Fin 1) : Nat := fw_1000_list.getD i.1 0
def fq_1000_list : List Bool := [false]
def fq_1000 (i : Fin 1) : Bool := fq_1000_list.getD i.1 false
theorem j_1000_force_checked : ObeliskDictionary.evalForce fw_1000 0 fq_1000 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1001_list : List Nat := [0]
def fw_1001 (i : Fin 1) : Nat := fw_1001_list.getD i.1 0
def fq_1001_list : List Bool := [false]
def fq_1001 (i : Fin 1) : Bool := fq_1001_list.getD i.1 false
theorem j_1001_force_checked : ObeliskDictionary.evalForce fw_1001 0 fq_1001 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1002_list : List Nat := [0]
def fw_1002 (i : Fin 1) : Nat := fw_1002_list.getD i.1 0
def fq_1002_list : List Bool := [false]
def fq_1002 (i : Fin 1) : Bool := fq_1002_list.getD i.1 false
theorem j_1002_force_checked : ObeliskDictionary.evalForce fw_1002 0 fq_1002 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1003_list : List Nat := [0]
def fw_1003 (i : Fin 1) : Nat := fw_1003_list.getD i.1 0
def fq_1003_list : List Bool := [false]
def fq_1003 (i : Fin 1) : Bool := fq_1003_list.getD i.1 false
theorem j_1003_force_checked : ObeliskDictionary.evalForce fw_1003 0 fq_1003 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1004_list : List Nat := [0]
def fw_1004 (i : Fin 1) : Nat := fw_1004_list.getD i.1 0
def fq_1004_list : List Bool := [false]
def fq_1004 (i : Fin 1) : Bool := fq_1004_list.getD i.1 false
theorem j_1004_force_checked : ObeliskDictionary.evalForce fw_1004 0 fq_1004 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1005_list : List Nat := [0]
def fw_1005 (i : Fin 1) : Nat := fw_1005_list.getD i.1 0
def fq_1005_list : List Bool := [false]
def fq_1005 (i : Fin 1) : Bool := fq_1005_list.getD i.1 false
theorem j_1005_force_checked : ObeliskDictionary.evalForce fw_1005 0 fq_1005 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1006_list : List Nat := [0]
def fw_1006 (i : Fin 1) : Nat := fw_1006_list.getD i.1 0
def fq_1006_list : List Bool := [false]
def fq_1006 (i : Fin 1) : Bool := fq_1006_list.getD i.1 false
theorem j_1006_force_checked : ObeliskDictionary.evalForce fw_1006 0 fq_1006 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1007_list : List Nat := [0]
def fw_1007 (i : Fin 1) : Nat := fw_1007_list.getD i.1 0
def fq_1007_list : List Bool := [false]
def fq_1007 (i : Fin 1) : Bool := fq_1007_list.getD i.1 false
theorem j_1007_force_checked : ObeliskDictionary.evalForce fw_1007 0 fq_1007 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1008_list : List Nat := [0]
def fw_1008 (i : Fin 1) : Nat := fw_1008_list.getD i.1 0
def fq_1008_list : List Bool := [false]
def fq_1008 (i : Fin 1) : Bool := fq_1008_list.getD i.1 false
theorem j_1008_force_checked : ObeliskDictionary.evalForce fw_1008 0 fq_1008 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1009_list : List Nat := [0]
def fw_1009 (i : Fin 1) : Nat := fw_1009_list.getD i.1 0
def fq_1009_list : List Bool := [false]
def fq_1009 (i : Fin 1) : Bool := fq_1009_list.getD i.1 false
theorem j_1009_force_checked : ObeliskDictionary.evalForce fw_1009 0 fq_1009 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1010_list : List Nat := [0]
def fw_1010 (i : Fin 1) : Nat := fw_1010_list.getD i.1 0
def fq_1010_list : List Bool := [false]
def fq_1010 (i : Fin 1) : Bool := fq_1010_list.getD i.1 false
theorem j_1010_force_checked : ObeliskDictionary.evalForce fw_1010 0 fq_1010 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1011_list : List Nat := [0]
def fw_1011 (i : Fin 1) : Nat := fw_1011_list.getD i.1 0
def fq_1011_list : List Bool := [false]
def fq_1011 (i : Fin 1) : Bool := fq_1011_list.getD i.1 false
theorem j_1011_force_checked : ObeliskDictionary.evalForce fw_1011 0 fq_1011 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1012_list : List Nat := [0]
def fw_1012 (i : Fin 1) : Nat := fw_1012_list.getD i.1 0
def fq_1012_list : List Bool := [false]
def fq_1012 (i : Fin 1) : Bool := fq_1012_list.getD i.1 false
theorem j_1012_force_checked : ObeliskDictionary.evalForce fw_1012 0 fq_1012 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1013_list : List Nat := [0]
def fw_1013 (i : Fin 1) : Nat := fw_1013_list.getD i.1 0
def fq_1013_list : List Bool := [false]
def fq_1013 (i : Fin 1) : Bool := fq_1013_list.getD i.1 false
theorem j_1013_force_checked : ObeliskDictionary.evalForce fw_1013 0 fq_1013 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1014_list : List Nat := [0]
def fw_1014 (i : Fin 1) : Nat := fw_1014_list.getD i.1 0
def fq_1014_list : List Bool := [false]
def fq_1014 (i : Fin 1) : Bool := fq_1014_list.getD i.1 false
theorem j_1014_force_checked : ObeliskDictionary.evalForce fw_1014 0 fq_1014 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1015_list : List Nat := [0]
def fw_1015 (i : Fin 1) : Nat := fw_1015_list.getD i.1 0
def fq_1015_list : List Bool := [false]
def fq_1015 (i : Fin 1) : Bool := fq_1015_list.getD i.1 false
theorem j_1015_force_checked : ObeliskDictionary.evalForce fw_1015 0 fq_1015 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1016_list : List Nat := [0]
def fw_1016 (i : Fin 1) : Nat := fw_1016_list.getD i.1 0
def fq_1016_list : List Bool := [false]
def fq_1016 (i : Fin 1) : Bool := fq_1016_list.getD i.1 false
theorem j_1016_force_checked : ObeliskDictionary.evalForce fw_1016 0 fq_1016 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1017_list : List Nat := [0]
def fw_1017 (i : Fin 1) : Nat := fw_1017_list.getD i.1 0
def fq_1017_list : List Bool := [false]
def fq_1017 (i : Fin 1) : Bool := fq_1017_list.getD i.1 false
theorem j_1017_force_checked : ObeliskDictionary.evalForce fw_1017 0 fq_1017 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1018_list : List Nat := [0]
def fw_1018 (i : Fin 1) : Nat := fw_1018_list.getD i.1 0
def fq_1018_list : List Bool := [false]
def fq_1018 (i : Fin 1) : Bool := fq_1018_list.getD i.1 false
theorem j_1018_force_checked : ObeliskDictionary.evalForce fw_1018 0 fq_1018 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1019_list : List Nat := [0]
def fw_1019 (i : Fin 1) : Nat := fw_1019_list.getD i.1 0
def fq_1019_list : List Bool := [false]
def fq_1019 (i : Fin 1) : Bool := fq_1019_list.getD i.1 false
theorem j_1019_force_checked : ObeliskDictionary.evalForce fw_1019 0 fq_1019 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1020_list : List Nat := [0]
def fw_1020 (i : Fin 1) : Nat := fw_1020_list.getD i.1 0
def fq_1020_list : List Bool := [false]
def fq_1020 (i : Fin 1) : Bool := fq_1020_list.getD i.1 false
theorem j_1020_force_checked : ObeliskDictionary.evalForce fw_1020 0 fq_1020 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1021_list : List Nat := [0]
def fw_1021 (i : Fin 1) : Nat := fw_1021_list.getD i.1 0
def fq_1021_list : List Bool := [false]
def fq_1021 (i : Fin 1) : Bool := fq_1021_list.getD i.1 false
theorem j_1021_force_checked : ObeliskDictionary.evalForce fw_1021 0 fq_1021 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1022_list : List Nat := [0]
def fw_1022 (i : Fin 1) : Nat := fw_1022_list.getD i.1 0
def fq_1022_list : List Bool := [false]
def fq_1022 (i : Fin 1) : Bool := fq_1022_list.getD i.1 false
theorem j_1022_force_checked : ObeliskDictionary.evalForce fw_1022 0 fq_1022 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1023_list : List Nat := [0]
def fw_1023 (i : Fin 1) : Nat := fw_1023_list.getD i.1 0
def fq_1023_list : List Bool := [false]
def fq_1023 (i : Fin 1) : Bool := fq_1023_list.getD i.1 false
theorem j_1023_force_checked : ObeliskDictionary.evalForce fw_1023 0 fq_1023 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1024_list : List Nat := [0]
def fw_1024 (i : Fin 1) : Nat := fw_1024_list.getD i.1 0
def fq_1024_list : List Bool := [false]
def fq_1024 (i : Fin 1) : Bool := fq_1024_list.getD i.1 false
theorem j_1024_force_checked : ObeliskDictionary.evalForce fw_1024 0 fq_1024 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1025_list : List Nat := [0]
def fw_1025 (i : Fin 1) : Nat := fw_1025_list.getD i.1 0
def fq_1025_list : List Bool := [false]
def fq_1025 (i : Fin 1) : Bool := fq_1025_list.getD i.1 false
theorem j_1025_force_checked : ObeliskDictionary.evalForce fw_1025 0 fq_1025 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1026_list : List Nat := [0]
def fw_1026 (i : Fin 1) : Nat := fw_1026_list.getD i.1 0
def fq_1026_list : List Bool := [false]
def fq_1026 (i : Fin 1) : Bool := fq_1026_list.getD i.1 false
theorem j_1026_force_checked : ObeliskDictionary.evalForce fw_1026 0 fq_1026 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1027_list : List Nat := [0]
def fw_1027 (i : Fin 1) : Nat := fw_1027_list.getD i.1 0
def fq_1027_list : List Bool := [true]
def fq_1027 (i : Fin 1) : Bool := fq_1027_list.getD i.1 false
theorem j_1027_force_checked : ObeliskDictionary.evalForce fw_1027 0 fq_1027 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1028_list : List Nat := [0]
def fw_1028 (i : Fin 1) : Nat := fw_1028_list.getD i.1 0
def fq_1028_list : List Bool := [false]
def fq_1028 (i : Fin 1) : Bool := fq_1028_list.getD i.1 false
theorem j_1028_force_checked : ObeliskDictionary.evalForce fw_1028 0 fq_1028 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1029_list : List Nat := [0]
def fw_1029 (i : Fin 1) : Nat := fw_1029_list.getD i.1 0
def fq_1029_list : List Bool := [false]
def fq_1029 (i : Fin 1) : Bool := fq_1029_list.getD i.1 false
theorem j_1029_force_checked : ObeliskDictionary.evalForce fw_1029 0 fq_1029 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1030_list : List Nat := [0]
def fw_1030 (i : Fin 1) : Nat := fw_1030_list.getD i.1 0
def fq_1030_list : List Bool := [false]
def fq_1030 (i : Fin 1) : Bool := fq_1030_list.getD i.1 false
theorem j_1030_force_checked : ObeliskDictionary.evalForce fw_1030 0 fq_1030 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1031_list : List Nat := [0]
def fw_1031 (i : Fin 1) : Nat := fw_1031_list.getD i.1 0
def fq_1031_list : List Bool := [false]
def fq_1031 (i : Fin 1) : Bool := fq_1031_list.getD i.1 false
theorem j_1031_force_checked : ObeliskDictionary.evalForce fw_1031 0 fq_1031 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1032_list : List Nat := [0]
def fw_1032 (i : Fin 1) : Nat := fw_1032_list.getD i.1 0
def fq_1032_list : List Bool := [false]
def fq_1032 (i : Fin 1) : Bool := fq_1032_list.getD i.1 false
theorem j_1032_force_checked : ObeliskDictionary.evalForce fw_1032 0 fq_1032 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1033_list : List Nat := [0]
def fw_1033 (i : Fin 1) : Nat := fw_1033_list.getD i.1 0
def fq_1033_list : List Bool := [false]
def fq_1033 (i : Fin 1) : Bool := fq_1033_list.getD i.1 false
theorem j_1033_force_checked : ObeliskDictionary.evalForce fw_1033 0 fq_1033 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1034_list : List Nat := [0]
def fw_1034 (i : Fin 1) : Nat := fw_1034_list.getD i.1 0
def fq_1034_list : List Bool := [false]
def fq_1034 (i : Fin 1) : Bool := fq_1034_list.getD i.1 false
theorem j_1034_force_checked : ObeliskDictionary.evalForce fw_1034 0 fq_1034 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1035_list : List Nat := [0]
def fw_1035 (i : Fin 1) : Nat := fw_1035_list.getD i.1 0
def fq_1035_list : List Bool := [false]
def fq_1035 (i : Fin 1) : Bool := fq_1035_list.getD i.1 false
theorem j_1035_force_checked : ObeliskDictionary.evalForce fw_1035 0 fq_1035 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1036_list : List Nat := [0]
def fw_1036 (i : Fin 1) : Nat := fw_1036_list.getD i.1 0
def fq_1036_list : List Bool := [false]
def fq_1036 (i : Fin 1) : Bool := fq_1036_list.getD i.1 false
theorem j_1036_force_checked : ObeliskDictionary.evalForce fw_1036 0 fq_1036 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1037_list : List Nat := [0]
def fw_1037 (i : Fin 1) : Nat := fw_1037_list.getD i.1 0
def fq_1037_list : List Bool := [false]
def fq_1037 (i : Fin 1) : Bool := fq_1037_list.getD i.1 false
theorem j_1037_force_checked : ObeliskDictionary.evalForce fw_1037 0 fq_1037 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1038_list : List Nat := [0]
def fw_1038 (i : Fin 1) : Nat := fw_1038_list.getD i.1 0
def fq_1038_list : List Bool := [false]
def fq_1038 (i : Fin 1) : Bool := fq_1038_list.getD i.1 false
theorem j_1038_force_checked : ObeliskDictionary.evalForce fw_1038 0 fq_1038 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1039_list : List Nat := [0]
def fw_1039 (i : Fin 1) : Nat := fw_1039_list.getD i.1 0
def fq_1039_list : List Bool := [false]
def fq_1039 (i : Fin 1) : Bool := fq_1039_list.getD i.1 false
theorem j_1039_force_checked : ObeliskDictionary.evalForce fw_1039 0 fq_1039 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1040_list : List Nat := [0]
def fw_1040 (i : Fin 1) : Nat := fw_1040_list.getD i.1 0
def fq_1040_list : List Bool := [false]
def fq_1040 (i : Fin 1) : Bool := fq_1040_list.getD i.1 false
theorem j_1040_force_checked : ObeliskDictionary.evalForce fw_1040 0 fq_1040 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1041_list : List Nat := [0]
def fw_1041 (i : Fin 1) : Nat := fw_1041_list.getD i.1 0
def fq_1041_list : List Bool := [false]
def fq_1041 (i : Fin 1) : Bool := fq_1041_list.getD i.1 false
theorem j_1041_force_checked : ObeliskDictionary.evalForce fw_1041 0 fq_1041 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1042_list : List Nat := [0]
def fw_1042 (i : Fin 1) : Nat := fw_1042_list.getD i.1 0
def fq_1042_list : List Bool := [false]
def fq_1042 (i : Fin 1) : Bool := fq_1042_list.getD i.1 false
theorem j_1042_force_checked : ObeliskDictionary.evalForce fw_1042 0 fq_1042 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1043_list : List Nat := [0]
def fw_1043 (i : Fin 1) : Nat := fw_1043_list.getD i.1 0
def fq_1043_list : List Bool := [false]
def fq_1043 (i : Fin 1) : Bool := fq_1043_list.getD i.1 false
theorem j_1043_force_checked : ObeliskDictionary.evalForce fw_1043 0 fq_1043 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1044_list : List Nat := [0]
def fw_1044 (i : Fin 1) : Nat := fw_1044_list.getD i.1 0
def fq_1044_list : List Bool := [false]
def fq_1044 (i : Fin 1) : Bool := fq_1044_list.getD i.1 false
theorem j_1044_force_checked : ObeliskDictionary.evalForce fw_1044 0 fq_1044 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1045_list : List Nat := [0]
def fw_1045 (i : Fin 1) : Nat := fw_1045_list.getD i.1 0
def fq_1045_list : List Bool := [false]
def fq_1045 (i : Fin 1) : Bool := fq_1045_list.getD i.1 false
theorem j_1045_force_checked : ObeliskDictionary.evalForce fw_1045 0 fq_1045 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1046_list : List Nat := [0]
def fw_1046 (i : Fin 1) : Nat := fw_1046_list.getD i.1 0
def fq_1046_list : List Bool := [false]
def fq_1046 (i : Fin 1) : Bool := fq_1046_list.getD i.1 false
theorem j_1046_force_checked : ObeliskDictionary.evalForce fw_1046 0 fq_1046 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1047_list : List Nat := [0]
def fw_1047 (i : Fin 1) : Nat := fw_1047_list.getD i.1 0
def fq_1047_list : List Bool := [false]
def fq_1047 (i : Fin 1) : Bool := fq_1047_list.getD i.1 false
theorem j_1047_force_checked : ObeliskDictionary.evalForce fw_1047 0 fq_1047 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1048_list : List Nat := [0]
def fw_1048 (i : Fin 1) : Nat := fw_1048_list.getD i.1 0
def fq_1048_list : List Bool := [false]
def fq_1048 (i : Fin 1) : Bool := fq_1048_list.getD i.1 false
theorem j_1048_force_checked : ObeliskDictionary.evalForce fw_1048 0 fq_1048 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1049_list : List Nat := [0]
def fw_1049 (i : Fin 1) : Nat := fw_1049_list.getD i.1 0
def fq_1049_list : List Bool := [false]
def fq_1049 (i : Fin 1) : Bool := fq_1049_list.getD i.1 false
theorem j_1049_force_checked : ObeliskDictionary.evalForce fw_1049 0 fq_1049 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1050_list : List Nat := [0]
def fw_1050 (i : Fin 1) : Nat := fw_1050_list.getD i.1 0
def fq_1050_list : List Bool := [false]
def fq_1050 (i : Fin 1) : Bool := fq_1050_list.getD i.1 false
theorem j_1050_force_checked : ObeliskDictionary.evalForce fw_1050 0 fq_1050 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1051_list : List Nat := [0]
def fw_1051 (i : Fin 1) : Nat := fw_1051_list.getD i.1 0
def fq_1051_list : List Bool := [false]
def fq_1051 (i : Fin 1) : Bool := fq_1051_list.getD i.1 false
theorem j_1051_force_checked : ObeliskDictionary.evalForce fw_1051 0 fq_1051 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1052_list : List Nat := [0]
def fw_1052 (i : Fin 1) : Nat := fw_1052_list.getD i.1 0
def fq_1052_list : List Bool := [false]
def fq_1052 (i : Fin 1) : Bool := fq_1052_list.getD i.1 false
theorem j_1052_force_checked : ObeliskDictionary.evalForce fw_1052 0 fq_1052 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1053_list : List Nat := [0]
def fw_1053 (i : Fin 1) : Nat := fw_1053_list.getD i.1 0
def fq_1053_list : List Bool := [false]
def fq_1053 (i : Fin 1) : Bool := fq_1053_list.getD i.1 false
theorem j_1053_force_checked : ObeliskDictionary.evalForce fw_1053 0 fq_1053 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1054_list : List Nat := [0]
def fw_1054 (i : Fin 1) : Nat := fw_1054_list.getD i.1 0
def fq_1054_list : List Bool := [false]
def fq_1054 (i : Fin 1) : Bool := fq_1054_list.getD i.1 false
theorem j_1054_force_checked : ObeliskDictionary.evalForce fw_1054 0 fq_1054 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1055_list : List Nat := [0]
def fw_1055 (i : Fin 1) : Nat := fw_1055_list.getD i.1 0
def fq_1055_list : List Bool := [false]
def fq_1055 (i : Fin 1) : Bool := fq_1055_list.getD i.1 false
theorem j_1055_force_checked : ObeliskDictionary.evalForce fw_1055 0 fq_1055 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1056_list : List Nat := [0]
def fw_1056 (i : Fin 1) : Nat := fw_1056_list.getD i.1 0
def fq_1056_list : List Bool := [false]
def fq_1056 (i : Fin 1) : Bool := fq_1056_list.getD i.1 false
theorem j_1056_force_checked : ObeliskDictionary.evalForce fw_1056 0 fq_1056 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1057_list : List Nat := [0]
def fw_1057 (i : Fin 1) : Nat := fw_1057_list.getD i.1 0
def fq_1057_list : List Bool := [false]
def fq_1057 (i : Fin 1) : Bool := fq_1057_list.getD i.1 false
theorem j_1057_force_checked : ObeliskDictionary.evalForce fw_1057 0 fq_1057 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1058_list : List Nat := [0]
def fw_1058 (i : Fin 1) : Nat := fw_1058_list.getD i.1 0
def fq_1058_list : List Bool := [true]
def fq_1058 (i : Fin 1) : Bool := fq_1058_list.getD i.1 false
theorem j_1058_force_checked : ObeliskDictionary.evalForce fw_1058 0 fq_1058 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1059_list : List Nat := [0]
def fw_1059 (i : Fin 1) : Nat := fw_1059_list.getD i.1 0
def fq_1059_list : List Bool := [false]
def fq_1059 (i : Fin 1) : Bool := fq_1059_list.getD i.1 false
theorem j_1059_force_checked : ObeliskDictionary.evalForce fw_1059 0 fq_1059 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1060_list : List Nat := [0]
def fw_1060 (i : Fin 1) : Nat := fw_1060_list.getD i.1 0
def fq_1060_list : List Bool := [false]
def fq_1060 (i : Fin 1) : Bool := fq_1060_list.getD i.1 false
theorem j_1060_force_checked : ObeliskDictionary.evalForce fw_1060 0 fq_1060 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1061_list : List Nat := [0]
def fw_1061 (i : Fin 1) : Nat := fw_1061_list.getD i.1 0
def fq_1061_list : List Bool := [false]
def fq_1061 (i : Fin 1) : Bool := fq_1061_list.getD i.1 false
theorem j_1061_force_checked : ObeliskDictionary.evalForce fw_1061 0 fq_1061 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1062_list : List Nat := [0]
def fw_1062 (i : Fin 1) : Nat := fw_1062_list.getD i.1 0
def fq_1062_list : List Bool := [false]
def fq_1062 (i : Fin 1) : Bool := fq_1062_list.getD i.1 false
theorem j_1062_force_checked : ObeliskDictionary.evalForce fw_1062 0 fq_1062 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1063_list : List Nat := [0]
def fw_1063 (i : Fin 1) : Nat := fw_1063_list.getD i.1 0
def fq_1063_list : List Bool := [false]
def fq_1063 (i : Fin 1) : Bool := fq_1063_list.getD i.1 false
theorem j_1063_force_checked : ObeliskDictionary.evalForce fw_1063 0 fq_1063 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1064_list : List Nat := [0]
def fw_1064 (i : Fin 1) : Nat := fw_1064_list.getD i.1 0
def fq_1064_list : List Bool := [false]
def fq_1064 (i : Fin 1) : Bool := fq_1064_list.getD i.1 false
theorem j_1064_force_checked : ObeliskDictionary.evalForce fw_1064 0 fq_1064 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1065_list : List Nat := [0]
def fw_1065 (i : Fin 1) : Nat := fw_1065_list.getD i.1 0
def fq_1065_list : List Bool := [false]
def fq_1065 (i : Fin 1) : Bool := fq_1065_list.getD i.1 false
theorem j_1065_force_checked : ObeliskDictionary.evalForce fw_1065 0 fq_1065 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1066_list : List Nat := [0]
def fw_1066 (i : Fin 1) : Nat := fw_1066_list.getD i.1 0
def fq_1066_list : List Bool := [false]
def fq_1066 (i : Fin 1) : Bool := fq_1066_list.getD i.1 false
theorem j_1066_force_checked : ObeliskDictionary.evalForce fw_1066 0 fq_1066 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1067_list : List Nat := [0]
def fw_1067 (i : Fin 1) : Nat := fw_1067_list.getD i.1 0
def fq_1067_list : List Bool := [false]
def fq_1067 (i : Fin 1) : Bool := fq_1067_list.getD i.1 false
theorem j_1067_force_checked : ObeliskDictionary.evalForce fw_1067 0 fq_1067 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1068_list : List Nat := [0]
def fw_1068 (i : Fin 1) : Nat := fw_1068_list.getD i.1 0
def fq_1068_list : List Bool := [false]
def fq_1068 (i : Fin 1) : Bool := fq_1068_list.getD i.1 false
theorem j_1068_force_checked : ObeliskDictionary.evalForce fw_1068 0 fq_1068 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1069_list : List Nat := [0]
def fw_1069 (i : Fin 1) : Nat := fw_1069_list.getD i.1 0
def fq_1069_list : List Bool := [false]
def fq_1069 (i : Fin 1) : Bool := fq_1069_list.getD i.1 false
theorem j_1069_force_checked : ObeliskDictionary.evalForce fw_1069 0 fq_1069 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1070_list : List Nat := [0]
def fw_1070 (i : Fin 1) : Nat := fw_1070_list.getD i.1 0
def fq_1070_list : List Bool := [false]
def fq_1070 (i : Fin 1) : Bool := fq_1070_list.getD i.1 false
theorem j_1070_force_checked : ObeliskDictionary.evalForce fw_1070 0 fq_1070 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1071_list : List Nat := [0]
def fw_1071 (i : Fin 1) : Nat := fw_1071_list.getD i.1 0
def fq_1071_list : List Bool := [false]
def fq_1071 (i : Fin 1) : Bool := fq_1071_list.getD i.1 false
theorem j_1071_force_checked : ObeliskDictionary.evalForce fw_1071 0 fq_1071 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1072_list : List Nat := [0]
def fw_1072 (i : Fin 1) : Nat := fw_1072_list.getD i.1 0
def fq_1072_list : List Bool := [false]
def fq_1072 (i : Fin 1) : Bool := fq_1072_list.getD i.1 false
theorem j_1072_force_checked : ObeliskDictionary.evalForce fw_1072 0 fq_1072 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1073_list : List Nat := [0]
def fw_1073 (i : Fin 1) : Nat := fw_1073_list.getD i.1 0
def fq_1073_list : List Bool := [false]
def fq_1073 (i : Fin 1) : Bool := fq_1073_list.getD i.1 false
theorem j_1073_force_checked : ObeliskDictionary.evalForce fw_1073 0 fq_1073 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1074_list : List Nat := [0]
def fw_1074 (i : Fin 1) : Nat := fw_1074_list.getD i.1 0
def fq_1074_list : List Bool := [false]
def fq_1074 (i : Fin 1) : Bool := fq_1074_list.getD i.1 false
theorem j_1074_force_checked : ObeliskDictionary.evalForce fw_1074 0 fq_1074 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1075_list : List Nat := [0]
def fw_1075 (i : Fin 1) : Nat := fw_1075_list.getD i.1 0
def fq_1075_list : List Bool := [false]
def fq_1075 (i : Fin 1) : Bool := fq_1075_list.getD i.1 false
theorem j_1075_force_checked : ObeliskDictionary.evalForce fw_1075 0 fq_1075 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1076_list : List Nat := [0]
def fw_1076 (i : Fin 1) : Nat := fw_1076_list.getD i.1 0
def fq_1076_list : List Bool := [false]
def fq_1076 (i : Fin 1) : Bool := fq_1076_list.getD i.1 false
theorem j_1076_force_checked : ObeliskDictionary.evalForce fw_1076 0 fq_1076 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1077_list : List Nat := [0]
def fw_1077 (i : Fin 1) : Nat := fw_1077_list.getD i.1 0
def fq_1077_list : List Bool := [false]
def fq_1077 (i : Fin 1) : Bool := fq_1077_list.getD i.1 false
theorem j_1077_force_checked : ObeliskDictionary.evalForce fw_1077 0 fq_1077 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1078_list : List Nat := [0]
def fw_1078 (i : Fin 1) : Nat := fw_1078_list.getD i.1 0
def fq_1078_list : List Bool := [false]
def fq_1078 (i : Fin 1) : Bool := fq_1078_list.getD i.1 false
theorem j_1078_force_checked : ObeliskDictionary.evalForce fw_1078 0 fq_1078 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1079_list : List Nat := [0]
def fw_1079 (i : Fin 1) : Nat := fw_1079_list.getD i.1 0
def fq_1079_list : List Bool := [true]
def fq_1079 (i : Fin 1) : Bool := fq_1079_list.getD i.1 false
theorem j_1079_force_checked : ObeliskDictionary.evalForce fw_1079 0 fq_1079 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1080_list : List Nat := [0]
def fw_1080 (i : Fin 1) : Nat := fw_1080_list.getD i.1 0
def fq_1080_list : List Bool := [false]
def fq_1080 (i : Fin 1) : Bool := fq_1080_list.getD i.1 false
theorem j_1080_force_checked : ObeliskDictionary.evalForce fw_1080 0 fq_1080 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1081_list : List Nat := [0]
def fw_1081 (i : Fin 1) : Nat := fw_1081_list.getD i.1 0
def fq_1081_list : List Bool := [false]
def fq_1081 (i : Fin 1) : Bool := fq_1081_list.getD i.1 false
theorem j_1081_force_checked : ObeliskDictionary.evalForce fw_1081 0 fq_1081 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1082_list : List Nat := [0]
def fw_1082 (i : Fin 1) : Nat := fw_1082_list.getD i.1 0
def fq_1082_list : List Bool := [false]
def fq_1082 (i : Fin 1) : Bool := fq_1082_list.getD i.1 false
theorem j_1082_force_checked : ObeliskDictionary.evalForce fw_1082 0 fq_1082 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1083_list : List Nat := [0]
def fw_1083 (i : Fin 1) : Nat := fw_1083_list.getD i.1 0
def fq_1083_list : List Bool := [false]
def fq_1083 (i : Fin 1) : Bool := fq_1083_list.getD i.1 false
theorem j_1083_force_checked : ObeliskDictionary.evalForce fw_1083 0 fq_1083 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1084_list : List Nat := [0]
def fw_1084 (i : Fin 1) : Nat := fw_1084_list.getD i.1 0
def fq_1084_list : List Bool := [false]
def fq_1084 (i : Fin 1) : Bool := fq_1084_list.getD i.1 false
theorem j_1084_force_checked : ObeliskDictionary.evalForce fw_1084 0 fq_1084 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1085_list : List Nat := [0]
def fw_1085 (i : Fin 1) : Nat := fw_1085_list.getD i.1 0
def fq_1085_list : List Bool := [false]
def fq_1085 (i : Fin 1) : Bool := fq_1085_list.getD i.1 false
theorem j_1085_force_checked : ObeliskDictionary.evalForce fw_1085 0 fq_1085 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1086_list : List Nat := [0]
def fw_1086 (i : Fin 1) : Nat := fw_1086_list.getD i.1 0
def fq_1086_list : List Bool := [false]
def fq_1086 (i : Fin 1) : Bool := fq_1086_list.getD i.1 false
theorem j_1086_force_checked : ObeliskDictionary.evalForce fw_1086 0 fq_1086 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1087_list : List Nat := [0]
def fw_1087 (i : Fin 1) : Nat := fw_1087_list.getD i.1 0
def fq_1087_list : List Bool := [false]
def fq_1087 (i : Fin 1) : Bool := fq_1087_list.getD i.1 false
theorem j_1087_force_checked : ObeliskDictionary.evalForce fw_1087 0 fq_1087 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1088_list : List Nat := [0]
def fw_1088 (i : Fin 1) : Nat := fw_1088_list.getD i.1 0
def fq_1088_list : List Bool := [false]
def fq_1088 (i : Fin 1) : Bool := fq_1088_list.getD i.1 false
theorem j_1088_force_checked : ObeliskDictionary.evalForce fw_1088 0 fq_1088 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1089_list : List Nat := [0]
def fw_1089 (i : Fin 1) : Nat := fw_1089_list.getD i.1 0
def fq_1089_list : List Bool := [false]
def fq_1089 (i : Fin 1) : Bool := fq_1089_list.getD i.1 false
theorem j_1089_force_checked : ObeliskDictionary.evalForce fw_1089 0 fq_1089 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1090_list : List Nat := [0]
def fw_1090 (i : Fin 1) : Nat := fw_1090_list.getD i.1 0
def fq_1090_list : List Bool := [false]
def fq_1090 (i : Fin 1) : Bool := fq_1090_list.getD i.1 false
theorem j_1090_force_checked : ObeliskDictionary.evalForce fw_1090 0 fq_1090 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1091_list : List Nat := [0]
def fw_1091 (i : Fin 1) : Nat := fw_1091_list.getD i.1 0
def fq_1091_list : List Bool := [false]
def fq_1091 (i : Fin 1) : Bool := fq_1091_list.getD i.1 false
theorem j_1091_force_checked : ObeliskDictionary.evalForce fw_1091 0 fq_1091 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1092_list : List Nat := [0]
def fw_1092 (i : Fin 1) : Nat := fw_1092_list.getD i.1 0
def fq_1092_list : List Bool := [false]
def fq_1092 (i : Fin 1) : Bool := fq_1092_list.getD i.1 false
theorem j_1092_force_checked : ObeliskDictionary.evalForce fw_1092 0 fq_1092 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1093_list : List Nat := [0]
def fw_1093 (i : Fin 1) : Nat := fw_1093_list.getD i.1 0
def fq_1093_list : List Bool := [false]
def fq_1093 (i : Fin 1) : Bool := fq_1093_list.getD i.1 false
theorem j_1093_force_checked : ObeliskDictionary.evalForce fw_1093 0 fq_1093 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1094_list : List Nat := [0]
def fw_1094 (i : Fin 1) : Nat := fw_1094_list.getD i.1 0
def fq_1094_list : List Bool := [false]
def fq_1094 (i : Fin 1) : Bool := fq_1094_list.getD i.1 false
theorem j_1094_force_checked : ObeliskDictionary.evalForce fw_1094 0 fq_1094 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1095_list : List Nat := [0]
def fw_1095 (i : Fin 1) : Nat := fw_1095_list.getD i.1 0
def fq_1095_list : List Bool := [false]
def fq_1095 (i : Fin 1) : Bool := fq_1095_list.getD i.1 false
theorem j_1095_force_checked : ObeliskDictionary.evalForce fw_1095 0 fq_1095 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1096_list : List Nat := [0]
def fw_1096 (i : Fin 1) : Nat := fw_1096_list.getD i.1 0
def fq_1096_list : List Bool := [false]
def fq_1096 (i : Fin 1) : Bool := fq_1096_list.getD i.1 false
theorem j_1096_force_checked : ObeliskDictionary.evalForce fw_1096 0 fq_1096 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1097_list : List Nat := [0]
def fw_1097 (i : Fin 1) : Nat := fw_1097_list.getD i.1 0
def fq_1097_list : List Bool := [false]
def fq_1097 (i : Fin 1) : Bool := fq_1097_list.getD i.1 false
theorem j_1097_force_checked : ObeliskDictionary.evalForce fw_1097 0 fq_1097 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1098_list : List Nat := [0]
def fw_1098 (i : Fin 1) : Nat := fw_1098_list.getD i.1 0
def fq_1098_list : List Bool := [false]
def fq_1098 (i : Fin 1) : Bool := fq_1098_list.getD i.1 false
theorem j_1098_force_checked : ObeliskDictionary.evalForce fw_1098 0 fq_1098 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1099_list : List Nat := [0]
def fw_1099 (i : Fin 1) : Nat := fw_1099_list.getD i.1 0
def fq_1099_list : List Bool := [false]
def fq_1099 (i : Fin 1) : Bool := fq_1099_list.getD i.1 false
theorem j_1099_force_checked : ObeliskDictionary.evalForce fw_1099 0 fq_1099 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1100_list : List Nat := [0]
def fw_1100 (i : Fin 1) : Nat := fw_1100_list.getD i.1 0
def fq_1100_list : List Bool := [false]
def fq_1100 (i : Fin 1) : Bool := fq_1100_list.getD i.1 false
theorem j_1100_force_checked : ObeliskDictionary.evalForce fw_1100 0 fq_1100 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1101_list : List Nat := [0]
def fw_1101 (i : Fin 1) : Nat := fw_1101_list.getD i.1 0
def fq_1101_list : List Bool := [false]
def fq_1101 (i : Fin 1) : Bool := fq_1101_list.getD i.1 false
theorem j_1101_force_checked : ObeliskDictionary.evalForce fw_1101 0 fq_1101 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1102_list : List Nat := [0]
def fw_1102 (i : Fin 1) : Nat := fw_1102_list.getD i.1 0
def fq_1102_list : List Bool := [false]
def fq_1102 (i : Fin 1) : Bool := fq_1102_list.getD i.1 false
theorem j_1102_force_checked : ObeliskDictionary.evalForce fw_1102 0 fq_1102 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1103_list : List Nat := [0]
def fw_1103 (i : Fin 1) : Nat := fw_1103_list.getD i.1 0
def fq_1103_list : List Bool := [false]
def fq_1103 (i : Fin 1) : Bool := fq_1103_list.getD i.1 false
theorem j_1103_force_checked : ObeliskDictionary.evalForce fw_1103 0 fq_1103 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1104_list : List Nat := [0]
def fw_1104 (i : Fin 1) : Nat := fw_1104_list.getD i.1 0
def fq_1104_list : List Bool := [false]
def fq_1104 (i : Fin 1) : Bool := fq_1104_list.getD i.1 false
theorem j_1104_force_checked : ObeliskDictionary.evalForce fw_1104 0 fq_1104 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1105_list : List Nat := [0]
def fw_1105 (i : Fin 1) : Nat := fw_1105_list.getD i.1 0
def fq_1105_list : List Bool := [false]
def fq_1105 (i : Fin 1) : Bool := fq_1105_list.getD i.1 false
theorem j_1105_force_checked : ObeliskDictionary.evalForce fw_1105 0 fq_1105 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1106_list : List Nat := [0]
def fw_1106 (i : Fin 1) : Nat := fw_1106_list.getD i.1 0
def fq_1106_list : List Bool := [false]
def fq_1106 (i : Fin 1) : Bool := fq_1106_list.getD i.1 false
theorem j_1106_force_checked : ObeliskDictionary.evalForce fw_1106 0 fq_1106 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1107_list : List Nat := [0]
def fw_1107 (i : Fin 1) : Nat := fw_1107_list.getD i.1 0
def fq_1107_list : List Bool := [false]
def fq_1107 (i : Fin 1) : Bool := fq_1107_list.getD i.1 false
theorem j_1107_force_checked : ObeliskDictionary.evalForce fw_1107 0 fq_1107 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1108_list : List Nat := [0]
def fw_1108 (i : Fin 1) : Nat := fw_1108_list.getD i.1 0
def fq_1108_list : List Bool := [false]
def fq_1108 (i : Fin 1) : Bool := fq_1108_list.getD i.1 false
theorem j_1108_force_checked : ObeliskDictionary.evalForce fw_1108 0 fq_1108 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1109_list : List Nat := [0]
def fw_1109 (i : Fin 1) : Nat := fw_1109_list.getD i.1 0
def fq_1109_list : List Bool := [false]
def fq_1109 (i : Fin 1) : Bool := fq_1109_list.getD i.1 false
theorem j_1109_force_checked : ObeliskDictionary.evalForce fw_1109 0 fq_1109 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1110_list : List Nat := [0]
def fw_1110 (i : Fin 1) : Nat := fw_1110_list.getD i.1 0
def fq_1110_list : List Bool := [false]
def fq_1110 (i : Fin 1) : Bool := fq_1110_list.getD i.1 false
theorem j_1110_force_checked : ObeliskDictionary.evalForce fw_1110 0 fq_1110 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1111_list : List Nat := [0]
def fw_1111 (i : Fin 1) : Nat := fw_1111_list.getD i.1 0
def fq_1111_list : List Bool := [false]
def fq_1111 (i : Fin 1) : Bool := fq_1111_list.getD i.1 false
theorem j_1111_force_checked : ObeliskDictionary.evalForce fw_1111 0 fq_1111 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1112_list : List Nat := [0]
def fw_1112 (i : Fin 1) : Nat := fw_1112_list.getD i.1 0
def fq_1112_list : List Bool := [false]
def fq_1112 (i : Fin 1) : Bool := fq_1112_list.getD i.1 false
theorem j_1112_force_checked : ObeliskDictionary.evalForce fw_1112 0 fq_1112 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1113_list : List Nat := [0]
def fw_1113 (i : Fin 1) : Nat := fw_1113_list.getD i.1 0
def fq_1113_list : List Bool := [false]
def fq_1113 (i : Fin 1) : Bool := fq_1113_list.getD i.1 false
theorem j_1113_force_checked : ObeliskDictionary.evalForce fw_1113 0 fq_1113 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1114_list : List Nat := [0]
def fw_1114 (i : Fin 1) : Nat := fw_1114_list.getD i.1 0
def fq_1114_list : List Bool := [false]
def fq_1114 (i : Fin 1) : Bool := fq_1114_list.getD i.1 false
theorem j_1114_force_checked : ObeliskDictionary.evalForce fw_1114 0 fq_1114 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1115_list : List Nat := [0]
def fw_1115 (i : Fin 1) : Nat := fw_1115_list.getD i.1 0
def fq_1115_list : List Bool := [false]
def fq_1115 (i : Fin 1) : Bool := fq_1115_list.getD i.1 false
theorem j_1115_force_checked : ObeliskDictionary.evalForce fw_1115 0 fq_1115 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1116_list : List Nat := [0]
def fw_1116 (i : Fin 1) : Nat := fw_1116_list.getD i.1 0
def fq_1116_list : List Bool := [false]
def fq_1116 (i : Fin 1) : Bool := fq_1116_list.getD i.1 false
theorem j_1116_force_checked : ObeliskDictionary.evalForce fw_1116 0 fq_1116 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1117_list : List Nat := [0]
def fw_1117 (i : Fin 1) : Nat := fw_1117_list.getD i.1 0
def fq_1117_list : List Bool := [false]
def fq_1117 (i : Fin 1) : Bool := fq_1117_list.getD i.1 false
theorem j_1117_force_checked : ObeliskDictionary.evalForce fw_1117 0 fq_1117 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1118_list : List Nat := [0]
def fw_1118 (i : Fin 1) : Nat := fw_1118_list.getD i.1 0
def fq_1118_list : List Bool := [false]
def fq_1118 (i : Fin 1) : Bool := fq_1118_list.getD i.1 false
theorem j_1118_force_checked : ObeliskDictionary.evalForce fw_1118 0 fq_1118 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1119_list : List Nat := [0]
def fw_1119 (i : Fin 1) : Nat := fw_1119_list.getD i.1 0
def fq_1119_list : List Bool := [false]
def fq_1119 (i : Fin 1) : Bool := fq_1119_list.getD i.1 false
theorem j_1119_force_checked : ObeliskDictionary.evalForce fw_1119 0 fq_1119 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1120_list : List Nat := [0]
def fw_1120 (i : Fin 1) : Nat := fw_1120_list.getD i.1 0
def fq_1120_list : List Bool := [true]
def fq_1120 (i : Fin 1) : Bool := fq_1120_list.getD i.1 false
theorem j_1120_force_checked : ObeliskDictionary.evalForce fw_1120 0 fq_1120 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1121_list : List Nat := [0]
def fw_1121 (i : Fin 1) : Nat := fw_1121_list.getD i.1 0
def fq_1121_list : List Bool := [false]
def fq_1121 (i : Fin 1) : Bool := fq_1121_list.getD i.1 false
theorem j_1121_force_checked : ObeliskDictionary.evalForce fw_1121 0 fq_1121 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1122_list : List Nat := [0]
def fw_1122 (i : Fin 1) : Nat := fw_1122_list.getD i.1 0
def fq_1122_list : List Bool := [false]
def fq_1122 (i : Fin 1) : Bool := fq_1122_list.getD i.1 false
theorem j_1122_force_checked : ObeliskDictionary.evalForce fw_1122 0 fq_1122 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1123_list : List Nat := [0]
def fw_1123 (i : Fin 1) : Nat := fw_1123_list.getD i.1 0
def fq_1123_list : List Bool := [false]
def fq_1123 (i : Fin 1) : Bool := fq_1123_list.getD i.1 false
theorem j_1123_force_checked : ObeliskDictionary.evalForce fw_1123 0 fq_1123 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1124_list : List Nat := [0]
def fw_1124 (i : Fin 1) : Nat := fw_1124_list.getD i.1 0
def fq_1124_list : List Bool := [false]
def fq_1124 (i : Fin 1) : Bool := fq_1124_list.getD i.1 false
theorem j_1124_force_checked : ObeliskDictionary.evalForce fw_1124 0 fq_1124 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1125_list : List Nat := [0]
def fw_1125 (i : Fin 1) : Nat := fw_1125_list.getD i.1 0
def fq_1125_list : List Bool := [false]
def fq_1125 (i : Fin 1) : Bool := fq_1125_list.getD i.1 false
theorem j_1125_force_checked : ObeliskDictionary.evalForce fw_1125 0 fq_1125 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1126_list : List Nat := [0]
def fw_1126 (i : Fin 1) : Nat := fw_1126_list.getD i.1 0
def fq_1126_list : List Bool := [false]
def fq_1126 (i : Fin 1) : Bool := fq_1126_list.getD i.1 false
theorem j_1126_force_checked : ObeliskDictionary.evalForce fw_1126 0 fq_1126 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1127_list : List Nat := [0]
def fw_1127 (i : Fin 1) : Nat := fw_1127_list.getD i.1 0
def fq_1127_list : List Bool := [false]
def fq_1127 (i : Fin 1) : Bool := fq_1127_list.getD i.1 false
theorem j_1127_force_checked : ObeliskDictionary.evalForce fw_1127 0 fq_1127 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1128_list : List Nat := [0]
def fw_1128 (i : Fin 1) : Nat := fw_1128_list.getD i.1 0
def fq_1128_list : List Bool := [false]
def fq_1128 (i : Fin 1) : Bool := fq_1128_list.getD i.1 false
theorem j_1128_force_checked : ObeliskDictionary.evalForce fw_1128 0 fq_1128 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1129_list : List Nat := [0]
def fw_1129 (i : Fin 1) : Nat := fw_1129_list.getD i.1 0
def fq_1129_list : List Bool := [false]
def fq_1129 (i : Fin 1) : Bool := fq_1129_list.getD i.1 false
theorem j_1129_force_checked : ObeliskDictionary.evalForce fw_1129 0 fq_1129 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1130_list : List Nat := [0]
def fw_1130 (i : Fin 1) : Nat := fw_1130_list.getD i.1 0
def fq_1130_list : List Bool := [false]
def fq_1130 (i : Fin 1) : Bool := fq_1130_list.getD i.1 false
theorem j_1130_force_checked : ObeliskDictionary.evalForce fw_1130 0 fq_1130 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1131_list : List Nat := [0]
def fw_1131 (i : Fin 1) : Nat := fw_1131_list.getD i.1 0
def fq_1131_list : List Bool := [false]
def fq_1131 (i : Fin 1) : Bool := fq_1131_list.getD i.1 false
theorem j_1131_force_checked : ObeliskDictionary.evalForce fw_1131 0 fq_1131 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1132_list : List Nat := [0]
def fw_1132 (i : Fin 1) : Nat := fw_1132_list.getD i.1 0
def fq_1132_list : List Bool := [false]
def fq_1132 (i : Fin 1) : Bool := fq_1132_list.getD i.1 false
theorem j_1132_force_checked : ObeliskDictionary.evalForce fw_1132 0 fq_1132 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1133_list : List Nat := [0]
def fw_1133 (i : Fin 1) : Nat := fw_1133_list.getD i.1 0
def fq_1133_list : List Bool := [false]
def fq_1133 (i : Fin 1) : Bool := fq_1133_list.getD i.1 false
theorem j_1133_force_checked : ObeliskDictionary.evalForce fw_1133 0 fq_1133 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1134_list : List Nat := [0]
def fw_1134 (i : Fin 1) : Nat := fw_1134_list.getD i.1 0
def fq_1134_list : List Bool := [false]
def fq_1134 (i : Fin 1) : Bool := fq_1134_list.getD i.1 false
theorem j_1134_force_checked : ObeliskDictionary.evalForce fw_1134 0 fq_1134 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1135_list : List Nat := [0]
def fw_1135 (i : Fin 1) : Nat := fw_1135_list.getD i.1 0
def fq_1135_list : List Bool := [false]
def fq_1135 (i : Fin 1) : Bool := fq_1135_list.getD i.1 false
theorem j_1135_force_checked : ObeliskDictionary.evalForce fw_1135 0 fq_1135 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1136_list : List Nat := [0]
def fw_1136 (i : Fin 1) : Nat := fw_1136_list.getD i.1 0
def fq_1136_list : List Bool := [false]
def fq_1136 (i : Fin 1) : Bool := fq_1136_list.getD i.1 false
theorem j_1136_force_checked : ObeliskDictionary.evalForce fw_1136 0 fq_1136 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1137_list : List Nat := [0]
def fw_1137 (i : Fin 1) : Nat := fw_1137_list.getD i.1 0
def fq_1137_list : List Bool := [false]
def fq_1137 (i : Fin 1) : Bool := fq_1137_list.getD i.1 false
theorem j_1137_force_checked : ObeliskDictionary.evalForce fw_1137 0 fq_1137 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1138_list : List Nat := [0]
def fw_1138 (i : Fin 1) : Nat := fw_1138_list.getD i.1 0
def fq_1138_list : List Bool := [false]
def fq_1138 (i : Fin 1) : Bool := fq_1138_list.getD i.1 false
theorem j_1138_force_checked : ObeliskDictionary.evalForce fw_1138 0 fq_1138 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1139_list : List Nat := [0]
def fw_1139 (i : Fin 1) : Nat := fw_1139_list.getD i.1 0
def fq_1139_list : List Bool := [false]
def fq_1139 (i : Fin 1) : Bool := fq_1139_list.getD i.1 false
theorem j_1139_force_checked : ObeliskDictionary.evalForce fw_1139 0 fq_1139 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1140_list : List Nat := [0]
def fw_1140 (i : Fin 1) : Nat := fw_1140_list.getD i.1 0
def fq_1140_list : List Bool := [false]
def fq_1140 (i : Fin 1) : Bool := fq_1140_list.getD i.1 false
theorem j_1140_force_checked : ObeliskDictionary.evalForce fw_1140 0 fq_1140 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1141_list : List Nat := [0]
def fw_1141 (i : Fin 1) : Nat := fw_1141_list.getD i.1 0
def fq_1141_list : List Bool := [false]
def fq_1141 (i : Fin 1) : Bool := fq_1141_list.getD i.1 false
theorem j_1141_force_checked : ObeliskDictionary.evalForce fw_1141 0 fq_1141 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1142_list : List Nat := [0]
def fw_1142 (i : Fin 1) : Nat := fw_1142_list.getD i.1 0
def fq_1142_list : List Bool := [false]
def fq_1142 (i : Fin 1) : Bool := fq_1142_list.getD i.1 false
theorem j_1142_force_checked : ObeliskDictionary.evalForce fw_1142 0 fq_1142 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1143_list : List Nat := [0]
def fw_1143 (i : Fin 1) : Nat := fw_1143_list.getD i.1 0
def fq_1143_list : List Bool := [false]
def fq_1143 (i : Fin 1) : Bool := fq_1143_list.getD i.1 false
theorem j_1143_force_checked : ObeliskDictionary.evalForce fw_1143 0 fq_1143 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1144_list : List Nat := [0]
def fw_1144 (i : Fin 1) : Nat := fw_1144_list.getD i.1 0
def fq_1144_list : List Bool := [false]
def fq_1144 (i : Fin 1) : Bool := fq_1144_list.getD i.1 false
theorem j_1144_force_checked : ObeliskDictionary.evalForce fw_1144 0 fq_1144 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1145_list : List Nat := [0]
def fw_1145 (i : Fin 1) : Nat := fw_1145_list.getD i.1 0
def fq_1145_list : List Bool := [false]
def fq_1145 (i : Fin 1) : Bool := fq_1145_list.getD i.1 false
theorem j_1145_force_checked : ObeliskDictionary.evalForce fw_1145 0 fq_1145 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1146_list : List Nat := [0]
def fw_1146 (i : Fin 1) : Nat := fw_1146_list.getD i.1 0
def fq_1146_list : List Bool := [false]
def fq_1146 (i : Fin 1) : Bool := fq_1146_list.getD i.1 false
theorem j_1146_force_checked : ObeliskDictionary.evalForce fw_1146 0 fq_1146 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1147_list : List Nat := [0]
def fw_1147 (i : Fin 1) : Nat := fw_1147_list.getD i.1 0
def fq_1147_list : List Bool := [false]
def fq_1147 (i : Fin 1) : Bool := fq_1147_list.getD i.1 false
theorem j_1147_force_checked : ObeliskDictionary.evalForce fw_1147 0 fq_1147 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1148_list : List Nat := [0]
def fw_1148 (i : Fin 1) : Nat := fw_1148_list.getD i.1 0
def fq_1148_list : List Bool := [false]
def fq_1148 (i : Fin 1) : Bool := fq_1148_list.getD i.1 false
theorem j_1148_force_checked : ObeliskDictionary.evalForce fw_1148 0 fq_1148 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1149_list : List Nat := [0]
def fw_1149 (i : Fin 1) : Nat := fw_1149_list.getD i.1 0
def fq_1149_list : List Bool := [false]
def fq_1149 (i : Fin 1) : Bool := fq_1149_list.getD i.1 false
theorem j_1149_force_checked : ObeliskDictionary.evalForce fw_1149 0 fq_1149 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1150_list : List Nat := [0]
def fw_1150 (i : Fin 1) : Nat := fw_1150_list.getD i.1 0
def fq_1150_list : List Bool := [false]
def fq_1150 (i : Fin 1) : Bool := fq_1150_list.getD i.1 false
theorem j_1150_force_checked : ObeliskDictionary.evalForce fw_1150 0 fq_1150 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1151_list : List Nat := [0]
def fw_1151 (i : Fin 1) : Nat := fw_1151_list.getD i.1 0
def fq_1151_list : List Bool := [true]
def fq_1151 (i : Fin 1) : Bool := fq_1151_list.getD i.1 false
theorem j_1151_force_checked : ObeliskDictionary.evalForce fw_1151 0 fq_1151 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1152_list : List Nat := [0]
def fw_1152 (i : Fin 1) : Nat := fw_1152_list.getD i.1 0
def fq_1152_list : List Bool := [false]
def fq_1152 (i : Fin 1) : Bool := fq_1152_list.getD i.1 false
theorem j_1152_force_checked : ObeliskDictionary.evalForce fw_1152 0 fq_1152 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1153_list : List Nat := [0]
def fw_1153 (i : Fin 1) : Nat := fw_1153_list.getD i.1 0
def fq_1153_list : List Bool := [false]
def fq_1153 (i : Fin 1) : Bool := fq_1153_list.getD i.1 false
theorem j_1153_force_checked : ObeliskDictionary.evalForce fw_1153 0 fq_1153 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1154_list : List Nat := [0]
def fw_1154 (i : Fin 1) : Nat := fw_1154_list.getD i.1 0
def fq_1154_list : List Bool := [false]
def fq_1154 (i : Fin 1) : Bool := fq_1154_list.getD i.1 false
theorem j_1154_force_checked : ObeliskDictionary.evalForce fw_1154 0 fq_1154 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1155_list : List Nat := [0]
def fw_1155 (i : Fin 1) : Nat := fw_1155_list.getD i.1 0
def fq_1155_list : List Bool := [false]
def fq_1155 (i : Fin 1) : Bool := fq_1155_list.getD i.1 false
theorem j_1155_force_checked : ObeliskDictionary.evalForce fw_1155 0 fq_1155 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1156_list : List Nat := [0]
def fw_1156 (i : Fin 1) : Nat := fw_1156_list.getD i.1 0
def fq_1156_list : List Bool := [false]
def fq_1156 (i : Fin 1) : Bool := fq_1156_list.getD i.1 false
theorem j_1156_force_checked : ObeliskDictionary.evalForce fw_1156 0 fq_1156 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1157_list : List Nat := [0]
def fw_1157 (i : Fin 1) : Nat := fw_1157_list.getD i.1 0
def fq_1157_list : List Bool := [false]
def fq_1157 (i : Fin 1) : Bool := fq_1157_list.getD i.1 false
theorem j_1157_force_checked : ObeliskDictionary.evalForce fw_1157 0 fq_1157 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1158_list : List Nat := [0]
def fw_1158 (i : Fin 1) : Nat := fw_1158_list.getD i.1 0
def fq_1158_list : List Bool := [false]
def fq_1158 (i : Fin 1) : Bool := fq_1158_list.getD i.1 false
theorem j_1158_force_checked : ObeliskDictionary.evalForce fw_1158 0 fq_1158 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1159_list : List Nat := [0]
def fw_1159 (i : Fin 1) : Nat := fw_1159_list.getD i.1 0
def fq_1159_list : List Bool := [false]
def fq_1159 (i : Fin 1) : Bool := fq_1159_list.getD i.1 false
theorem j_1159_force_checked : ObeliskDictionary.evalForce fw_1159 0 fq_1159 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1160_list : List Nat := [0]
def fw_1160 (i : Fin 1) : Nat := fw_1160_list.getD i.1 0
def fq_1160_list : List Bool := [false]
def fq_1160 (i : Fin 1) : Bool := fq_1160_list.getD i.1 false
theorem j_1160_force_checked : ObeliskDictionary.evalForce fw_1160 0 fq_1160 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1161_list : List Nat := [0]
def fw_1161 (i : Fin 1) : Nat := fw_1161_list.getD i.1 0
def fq_1161_list : List Bool := [false]
def fq_1161 (i : Fin 1) : Bool := fq_1161_list.getD i.1 false
theorem j_1161_force_checked : ObeliskDictionary.evalForce fw_1161 0 fq_1161 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1162_list : List Nat := [0]
def fw_1162 (i : Fin 1) : Nat := fw_1162_list.getD i.1 0
def fq_1162_list : List Bool := [false]
def fq_1162 (i : Fin 1) : Bool := fq_1162_list.getD i.1 false
theorem j_1162_force_checked : ObeliskDictionary.evalForce fw_1162 0 fq_1162 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1163_list : List Nat := [0]
def fw_1163 (i : Fin 1) : Nat := fw_1163_list.getD i.1 0
def fq_1163_list : List Bool := [false]
def fq_1163 (i : Fin 1) : Bool := fq_1163_list.getD i.1 false
theorem j_1163_force_checked : ObeliskDictionary.evalForce fw_1163 0 fq_1163 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1164_list : List Nat := [0]
def fw_1164 (i : Fin 1) : Nat := fw_1164_list.getD i.1 0
def fq_1164_list : List Bool := [false]
def fq_1164 (i : Fin 1) : Bool := fq_1164_list.getD i.1 false
theorem j_1164_force_checked : ObeliskDictionary.evalForce fw_1164 0 fq_1164 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1165_list : List Nat := [0]
def fw_1165 (i : Fin 1) : Nat := fw_1165_list.getD i.1 0
def fq_1165_list : List Bool := [false]
def fq_1165 (i : Fin 1) : Bool := fq_1165_list.getD i.1 false
theorem j_1165_force_checked : ObeliskDictionary.evalForce fw_1165 0 fq_1165 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1166_list : List Nat := [0]
def fw_1166 (i : Fin 1) : Nat := fw_1166_list.getD i.1 0
def fq_1166_list : List Bool := [false]
def fq_1166 (i : Fin 1) : Bool := fq_1166_list.getD i.1 false
theorem j_1166_force_checked : ObeliskDictionary.evalForce fw_1166 0 fq_1166 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1167_list : List Nat := [0]
def fw_1167 (i : Fin 1) : Nat := fw_1167_list.getD i.1 0
def fq_1167_list : List Bool := [false]
def fq_1167 (i : Fin 1) : Bool := fq_1167_list.getD i.1 false
theorem j_1167_force_checked : ObeliskDictionary.evalForce fw_1167 0 fq_1167 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1168_list : List Nat := [0]
def fw_1168 (i : Fin 1) : Nat := fw_1168_list.getD i.1 0
def fq_1168_list : List Bool := [false]
def fq_1168 (i : Fin 1) : Bool := fq_1168_list.getD i.1 false
theorem j_1168_force_checked : ObeliskDictionary.evalForce fw_1168 0 fq_1168 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1169_list : List Nat := [0]
def fw_1169 (i : Fin 1) : Nat := fw_1169_list.getD i.1 0
def fq_1169_list : List Bool := [false]
def fq_1169 (i : Fin 1) : Bool := fq_1169_list.getD i.1 false
theorem j_1169_force_checked : ObeliskDictionary.evalForce fw_1169 0 fq_1169 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1170_list : List Nat := [0]
def fw_1170 (i : Fin 1) : Nat := fw_1170_list.getD i.1 0
def fq_1170_list : List Bool := [false]
def fq_1170 (i : Fin 1) : Bool := fq_1170_list.getD i.1 false
theorem j_1170_force_checked : ObeliskDictionary.evalForce fw_1170 0 fq_1170 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1171_list : List Nat := [0]
def fw_1171 (i : Fin 1) : Nat := fw_1171_list.getD i.1 0
def fq_1171_list : List Bool := [false]
def fq_1171 (i : Fin 1) : Bool := fq_1171_list.getD i.1 false
theorem j_1171_force_checked : ObeliskDictionary.evalForce fw_1171 0 fq_1171 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1172_list : List Nat := [0]
def fw_1172 (i : Fin 1) : Nat := fw_1172_list.getD i.1 0
def fq_1172_list : List Bool := [false]
def fq_1172 (i : Fin 1) : Bool := fq_1172_list.getD i.1 false
theorem j_1172_force_checked : ObeliskDictionary.evalForce fw_1172 0 fq_1172 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1173_list : List Nat := [0]
def fw_1173 (i : Fin 1) : Nat := fw_1173_list.getD i.1 0
def fq_1173_list : List Bool := [false]
def fq_1173 (i : Fin 1) : Bool := fq_1173_list.getD i.1 false
theorem j_1173_force_checked : ObeliskDictionary.evalForce fw_1173 0 fq_1173 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1174_list : List Nat := [0]
def fw_1174 (i : Fin 1) : Nat := fw_1174_list.getD i.1 0
def fq_1174_list : List Bool := [false]
def fq_1174 (i : Fin 1) : Bool := fq_1174_list.getD i.1 false
theorem j_1174_force_checked : ObeliskDictionary.evalForce fw_1174 0 fq_1174 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1175_list : List Nat := [0]
def fw_1175 (i : Fin 1) : Nat := fw_1175_list.getD i.1 0
def fq_1175_list : List Bool := [false]
def fq_1175 (i : Fin 1) : Bool := fq_1175_list.getD i.1 false
theorem j_1175_force_checked : ObeliskDictionary.evalForce fw_1175 0 fq_1175 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1176_list : List Nat := [0]
def fw_1176 (i : Fin 1) : Nat := fw_1176_list.getD i.1 0
def fq_1176_list : List Bool := [false]
def fq_1176 (i : Fin 1) : Bool := fq_1176_list.getD i.1 false
theorem j_1176_force_checked : ObeliskDictionary.evalForce fw_1176 0 fq_1176 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1177_list : List Nat := [0]
def fw_1177 (i : Fin 1) : Nat := fw_1177_list.getD i.1 0
def fq_1177_list : List Bool := [false]
def fq_1177 (i : Fin 1) : Bool := fq_1177_list.getD i.1 false
theorem j_1177_force_checked : ObeliskDictionary.evalForce fw_1177 0 fq_1177 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1178_list : List Nat := [0]
def fw_1178 (i : Fin 1) : Nat := fw_1178_list.getD i.1 0
def fq_1178_list : List Bool := [false]
def fq_1178 (i : Fin 1) : Bool := fq_1178_list.getD i.1 false
theorem j_1178_force_checked : ObeliskDictionary.evalForce fw_1178 0 fq_1178 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1179_list : List Nat := [0]
def fw_1179 (i : Fin 1) : Nat := fw_1179_list.getD i.1 0
def fq_1179_list : List Bool := [false]
def fq_1179 (i : Fin 1) : Bool := fq_1179_list.getD i.1 false
theorem j_1179_force_checked : ObeliskDictionary.evalForce fw_1179 0 fq_1179 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1180_list : List Nat := [0]
def fw_1180 (i : Fin 1) : Nat := fw_1180_list.getD i.1 0
def fq_1180_list : List Bool := [false]
def fq_1180 (i : Fin 1) : Bool := fq_1180_list.getD i.1 false
theorem j_1180_force_checked : ObeliskDictionary.evalForce fw_1180 0 fq_1180 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1181_list : List Nat := [0]
def fw_1181 (i : Fin 1) : Nat := fw_1181_list.getD i.1 0
def fq_1181_list : List Bool := [false]
def fq_1181 (i : Fin 1) : Bool := fq_1181_list.getD i.1 false
theorem j_1181_force_checked : ObeliskDictionary.evalForce fw_1181 0 fq_1181 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1182_list : List Nat := [0]
def fw_1182 (i : Fin 1) : Nat := fw_1182_list.getD i.1 0
def fq_1182_list : List Bool := [false]
def fq_1182 (i : Fin 1) : Bool := fq_1182_list.getD i.1 false
theorem j_1182_force_checked : ObeliskDictionary.evalForce fw_1182 0 fq_1182 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1183_list : List Nat := [0]
def fw_1183 (i : Fin 1) : Nat := fw_1183_list.getD i.1 0
def fq_1183_list : List Bool := [false]
def fq_1183 (i : Fin 1) : Bool := fq_1183_list.getD i.1 false
theorem j_1183_force_checked : ObeliskDictionary.evalForce fw_1183 0 fq_1183 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1184_list : List Nat := [0]
def fw_1184 (i : Fin 1) : Nat := fw_1184_list.getD i.1 0
def fq_1184_list : List Bool := [false]
def fq_1184 (i : Fin 1) : Bool := fq_1184_list.getD i.1 false
theorem j_1184_force_checked : ObeliskDictionary.evalForce fw_1184 0 fq_1184 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1185_list : List Nat := [0]
def fw_1185 (i : Fin 1) : Nat := fw_1185_list.getD i.1 0
def fq_1185_list : List Bool := [false]
def fq_1185 (i : Fin 1) : Bool := fq_1185_list.getD i.1 false
theorem j_1185_force_checked : ObeliskDictionary.evalForce fw_1185 0 fq_1185 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1186_list : List Nat := [0]
def fw_1186 (i : Fin 1) : Nat := fw_1186_list.getD i.1 0
def fq_1186_list : List Bool := [false]
def fq_1186 (i : Fin 1) : Bool := fq_1186_list.getD i.1 false
theorem j_1186_force_checked : ObeliskDictionary.evalForce fw_1186 0 fq_1186 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1187_list : List Nat := [0]
def fw_1187 (i : Fin 1) : Nat := fw_1187_list.getD i.1 0
def fq_1187_list : List Bool := [false]
def fq_1187 (i : Fin 1) : Bool := fq_1187_list.getD i.1 false
theorem j_1187_force_checked : ObeliskDictionary.evalForce fw_1187 0 fq_1187 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1188_list : List Nat := [0]
def fw_1188 (i : Fin 1) : Nat := fw_1188_list.getD i.1 0
def fq_1188_list : List Bool := [false]
def fq_1188 (i : Fin 1) : Bool := fq_1188_list.getD i.1 false
theorem j_1188_force_checked : ObeliskDictionary.evalForce fw_1188 0 fq_1188 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1189_list : List Nat := [0]
def fw_1189 (i : Fin 1) : Nat := fw_1189_list.getD i.1 0
def fq_1189_list : List Bool := [false]
def fq_1189 (i : Fin 1) : Bool := fq_1189_list.getD i.1 false
theorem j_1189_force_checked : ObeliskDictionary.evalForce fw_1189 0 fq_1189 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1190_list : List Nat := [0]
def fw_1190 (i : Fin 1) : Nat := fw_1190_list.getD i.1 0
def fq_1190_list : List Bool := [false]
def fq_1190 (i : Fin 1) : Bool := fq_1190_list.getD i.1 false
theorem j_1190_force_checked : ObeliskDictionary.evalForce fw_1190 0 fq_1190 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1191_list : List Nat := [0]
def fw_1191 (i : Fin 1) : Nat := fw_1191_list.getD i.1 0
def fq_1191_list : List Bool := [false]
def fq_1191 (i : Fin 1) : Bool := fq_1191_list.getD i.1 false
theorem j_1191_force_checked : ObeliskDictionary.evalForce fw_1191 0 fq_1191 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1192_list : List Nat := [0]
def fw_1192 (i : Fin 1) : Nat := fw_1192_list.getD i.1 0
def fq_1192_list : List Bool := [false]
def fq_1192 (i : Fin 1) : Bool := fq_1192_list.getD i.1 false
theorem j_1192_force_checked : ObeliskDictionary.evalForce fw_1192 0 fq_1192 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1193_list : List Nat := [0]
def fw_1193 (i : Fin 1) : Nat := fw_1193_list.getD i.1 0
def fq_1193_list : List Bool := [true]
def fq_1193 (i : Fin 1) : Bool := fq_1193_list.getD i.1 false
theorem j_1193_force_checked : ObeliskDictionary.evalForce fw_1193 0 fq_1193 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1194_list : List Nat := [0]
def fw_1194 (i : Fin 1) : Nat := fw_1194_list.getD i.1 0
def fq_1194_list : List Bool := [false]
def fq_1194 (i : Fin 1) : Bool := fq_1194_list.getD i.1 false
theorem j_1194_force_checked : ObeliskDictionary.evalForce fw_1194 0 fq_1194 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1195_list : List Nat := [0]
def fw_1195 (i : Fin 1) : Nat := fw_1195_list.getD i.1 0
def fq_1195_list : List Bool := [false]
def fq_1195 (i : Fin 1) : Bool := fq_1195_list.getD i.1 false
theorem j_1195_force_checked : ObeliskDictionary.evalForce fw_1195 0 fq_1195 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1196_list : List Nat := [0]
def fw_1196 (i : Fin 1) : Nat := fw_1196_list.getD i.1 0
def fq_1196_list : List Bool := [false]
def fq_1196 (i : Fin 1) : Bool := fq_1196_list.getD i.1 false
theorem j_1196_force_checked : ObeliskDictionary.evalForce fw_1196 0 fq_1196 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1197_list : List Nat := [0]
def fw_1197 (i : Fin 1) : Nat := fw_1197_list.getD i.1 0
def fq_1197_list : List Bool := [false]
def fq_1197 (i : Fin 1) : Bool := fq_1197_list.getD i.1 false
theorem j_1197_force_checked : ObeliskDictionary.evalForce fw_1197 0 fq_1197 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1198_list : List Nat := [0]
def fw_1198 (i : Fin 1) : Nat := fw_1198_list.getD i.1 0
def fq_1198_list : List Bool := [false]
def fq_1198 (i : Fin 1) : Bool := fq_1198_list.getD i.1 false
theorem j_1198_force_checked : ObeliskDictionary.evalForce fw_1198 0 fq_1198 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1199_list : List Nat := [0]
def fw_1199 (i : Fin 1) : Nat := fw_1199_list.getD i.1 0
def fq_1199_list : List Bool := [false]
def fq_1199 (i : Fin 1) : Bool := fq_1199_list.getD i.1 false
theorem j_1199_force_checked : ObeliskDictionary.evalForce fw_1199 0 fq_1199 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1200_list : List Nat := [0]
def fw_1200 (i : Fin 1) : Nat := fw_1200_list.getD i.1 0
def fq_1200_list : List Bool := [false]
def fq_1200 (i : Fin 1) : Bool := fq_1200_list.getD i.1 false
theorem j_1200_force_checked : ObeliskDictionary.evalForce fw_1200 0 fq_1200 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1201_list : List Nat := [0]
def fw_1201 (i : Fin 1) : Nat := fw_1201_list.getD i.1 0
def fq_1201_list : List Bool := [false]
def fq_1201 (i : Fin 1) : Bool := fq_1201_list.getD i.1 false
theorem j_1201_force_checked : ObeliskDictionary.evalForce fw_1201 0 fq_1201 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1202_list : List Nat := [0]
def fw_1202 (i : Fin 1) : Nat := fw_1202_list.getD i.1 0
def fq_1202_list : List Bool := [false]
def fq_1202 (i : Fin 1) : Bool := fq_1202_list.getD i.1 false
theorem j_1202_force_checked : ObeliskDictionary.evalForce fw_1202 0 fq_1202 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1203_list : List Nat := [0]
def fw_1203 (i : Fin 1) : Nat := fw_1203_list.getD i.1 0
def fq_1203_list : List Bool := [false]
def fq_1203 (i : Fin 1) : Bool := fq_1203_list.getD i.1 false
theorem j_1203_force_checked : ObeliskDictionary.evalForce fw_1203 0 fq_1203 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1204_list : List Nat := [0]
def fw_1204 (i : Fin 1) : Nat := fw_1204_list.getD i.1 0
def fq_1204_list : List Bool := [false]
def fq_1204 (i : Fin 1) : Bool := fq_1204_list.getD i.1 false
theorem j_1204_force_checked : ObeliskDictionary.evalForce fw_1204 0 fq_1204 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1205_list : List Nat := [0]
def fw_1205 (i : Fin 1) : Nat := fw_1205_list.getD i.1 0
def fq_1205_list : List Bool := [false]
def fq_1205 (i : Fin 1) : Bool := fq_1205_list.getD i.1 false
theorem j_1205_force_checked : ObeliskDictionary.evalForce fw_1205 0 fq_1205 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1206_list : List Nat := [0]
def fw_1206 (i : Fin 1) : Nat := fw_1206_list.getD i.1 0
def fq_1206_list : List Bool := [false]
def fq_1206 (i : Fin 1) : Bool := fq_1206_list.getD i.1 false
theorem j_1206_force_checked : ObeliskDictionary.evalForce fw_1206 0 fq_1206 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1207_list : List Nat := [0]
def fw_1207 (i : Fin 1) : Nat := fw_1207_list.getD i.1 0
def fq_1207_list : List Bool := [false]
def fq_1207 (i : Fin 1) : Bool := fq_1207_list.getD i.1 false
theorem j_1207_force_checked : ObeliskDictionary.evalForce fw_1207 0 fq_1207 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1208_list : List Nat := [0]
def fw_1208 (i : Fin 1) : Nat := fw_1208_list.getD i.1 0
def fq_1208_list : List Bool := [false]
def fq_1208 (i : Fin 1) : Bool := fq_1208_list.getD i.1 false
theorem j_1208_force_checked : ObeliskDictionary.evalForce fw_1208 0 fq_1208 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1209_list : List Nat := [0]
def fw_1209 (i : Fin 1) : Nat := fw_1209_list.getD i.1 0
def fq_1209_list : List Bool := [false]
def fq_1209 (i : Fin 1) : Bool := fq_1209_list.getD i.1 false
theorem j_1209_force_checked : ObeliskDictionary.evalForce fw_1209 0 fq_1209 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1210_list : List Nat := [0]
def fw_1210 (i : Fin 1) : Nat := fw_1210_list.getD i.1 0
def fq_1210_list : List Bool := [false]
def fq_1210 (i : Fin 1) : Bool := fq_1210_list.getD i.1 false
theorem j_1210_force_checked : ObeliskDictionary.evalForce fw_1210 0 fq_1210 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1211_list : List Nat := [0]
def fw_1211 (i : Fin 1) : Nat := fw_1211_list.getD i.1 0
def fq_1211_list : List Bool := [false]
def fq_1211 (i : Fin 1) : Bool := fq_1211_list.getD i.1 false
theorem j_1211_force_checked : ObeliskDictionary.evalForce fw_1211 0 fq_1211 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1212_list : List Nat := [0]
def fw_1212 (i : Fin 1) : Nat := fw_1212_list.getD i.1 0
def fq_1212_list : List Bool := [false]
def fq_1212 (i : Fin 1) : Bool := fq_1212_list.getD i.1 false
theorem j_1212_force_checked : ObeliskDictionary.evalForce fw_1212 0 fq_1212 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1213_list : List Nat := [0]
def fw_1213 (i : Fin 1) : Nat := fw_1213_list.getD i.1 0
def fq_1213_list : List Bool := [false]
def fq_1213 (i : Fin 1) : Bool := fq_1213_list.getD i.1 false
theorem j_1213_force_checked : ObeliskDictionary.evalForce fw_1213 0 fq_1213 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1214_list : List Nat := [0]
def fw_1214 (i : Fin 1) : Nat := fw_1214_list.getD i.1 0
def fq_1214_list : List Bool := [true]
def fq_1214 (i : Fin 1) : Bool := fq_1214_list.getD i.1 false
theorem j_1214_force_checked : ObeliskDictionary.evalForce fw_1214 0 fq_1214 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1215_list : List Nat := [0]
def fw_1215 (i : Fin 1) : Nat := fw_1215_list.getD i.1 0
def fq_1215_list : List Bool := [false]
def fq_1215 (i : Fin 1) : Bool := fq_1215_list.getD i.1 false
theorem j_1215_force_checked : ObeliskDictionary.evalForce fw_1215 0 fq_1215 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1216_list : List Nat := [0]
def fw_1216 (i : Fin 1) : Nat := fw_1216_list.getD i.1 0
def fq_1216_list : List Bool := [false]
def fq_1216 (i : Fin 1) : Bool := fq_1216_list.getD i.1 false
theorem j_1216_force_checked : ObeliskDictionary.evalForce fw_1216 0 fq_1216 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1217_list : List Nat := [0]
def fw_1217 (i : Fin 1) : Nat := fw_1217_list.getD i.1 0
def fq_1217_list : List Bool := [false]
def fq_1217 (i : Fin 1) : Bool := fq_1217_list.getD i.1 false
theorem j_1217_force_checked : ObeliskDictionary.evalForce fw_1217 0 fq_1217 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1218_list : List Nat := [0]
def fw_1218 (i : Fin 1) : Nat := fw_1218_list.getD i.1 0
def fq_1218_list : List Bool := [false]
def fq_1218 (i : Fin 1) : Bool := fq_1218_list.getD i.1 false
theorem j_1218_force_checked : ObeliskDictionary.evalForce fw_1218 0 fq_1218 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1219_list : List Nat := [0]
def fw_1219 (i : Fin 1) : Nat := fw_1219_list.getD i.1 0
def fq_1219_list : List Bool := [false]
def fq_1219 (i : Fin 1) : Bool := fq_1219_list.getD i.1 false
theorem j_1219_force_checked : ObeliskDictionary.evalForce fw_1219 0 fq_1219 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1220_list : List Nat := [0]
def fw_1220 (i : Fin 1) : Nat := fw_1220_list.getD i.1 0
def fq_1220_list : List Bool := [false]
def fq_1220 (i : Fin 1) : Bool := fq_1220_list.getD i.1 false
theorem j_1220_force_checked : ObeliskDictionary.evalForce fw_1220 0 fq_1220 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1221_list : List Nat := [0]
def fw_1221 (i : Fin 1) : Nat := fw_1221_list.getD i.1 0
def fq_1221_list : List Bool := [false]
def fq_1221 (i : Fin 1) : Bool := fq_1221_list.getD i.1 false
theorem j_1221_force_checked : ObeliskDictionary.evalForce fw_1221 0 fq_1221 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1222_list : List Nat := [0]
def fw_1222 (i : Fin 1) : Nat := fw_1222_list.getD i.1 0
def fq_1222_list : List Bool := [false]
def fq_1222 (i : Fin 1) : Bool := fq_1222_list.getD i.1 false
theorem j_1222_force_checked : ObeliskDictionary.evalForce fw_1222 0 fq_1222 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1223_list : List Nat := [0]
def fw_1223 (i : Fin 1) : Nat := fw_1223_list.getD i.1 0
def fq_1223_list : List Bool := [false]
def fq_1223 (i : Fin 1) : Bool := fq_1223_list.getD i.1 false
theorem j_1223_force_checked : ObeliskDictionary.evalForce fw_1223 0 fq_1223 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1224_list : List Nat := [0]
def fw_1224 (i : Fin 1) : Nat := fw_1224_list.getD i.1 0
def fq_1224_list : List Bool := [false]
def fq_1224 (i : Fin 1) : Bool := fq_1224_list.getD i.1 false
theorem j_1224_force_checked : ObeliskDictionary.evalForce fw_1224 0 fq_1224 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1225_list : List Nat := [0]
def fw_1225 (i : Fin 1) : Nat := fw_1225_list.getD i.1 0
def fq_1225_list : List Bool := [true]
def fq_1225 (i : Fin 1) : Bool := fq_1225_list.getD i.1 false
theorem j_1225_force_checked : ObeliskDictionary.evalForce fw_1225 0 fq_1225 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1226_list : List Nat := [0]
def fw_1226 (i : Fin 1) : Nat := fw_1226_list.getD i.1 0
def fq_1226_list : List Bool := [true]
def fq_1226 (i : Fin 1) : Bool := fq_1226_list.getD i.1 false
theorem j_1226_force_checked : ObeliskDictionary.evalForce fw_1226 0 fq_1226 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1227_list : List Nat := [0]
def fw_1227 (i : Fin 1) : Nat := fw_1227_list.getD i.1 0
def fq_1227_list : List Bool := [true]
def fq_1227 (i : Fin 1) : Bool := fq_1227_list.getD i.1 false
theorem j_1227_force_checked : ObeliskDictionary.evalForce fw_1227 0 fq_1227 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1228_list : List Nat := [0]
def fw_1228 (i : Fin 1) : Nat := fw_1228_list.getD i.1 0
def fq_1228_list : List Bool := [false]
def fq_1228 (i : Fin 1) : Bool := fq_1228_list.getD i.1 false
theorem j_1228_force_checked : ObeliskDictionary.evalForce fw_1228 0 fq_1228 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1229_list : List Nat := [0]
def fw_1229 (i : Fin 1) : Nat := fw_1229_list.getD i.1 0
def fq_1229_list : List Bool := [false]
def fq_1229 (i : Fin 1) : Bool := fq_1229_list.getD i.1 false
theorem j_1229_force_checked : ObeliskDictionary.evalForce fw_1229 0 fq_1229 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1230_list : List Nat := [0]
def fw_1230 (i : Fin 1) : Nat := fw_1230_list.getD i.1 0
def fq_1230_list : List Bool := [true]
def fq_1230 (i : Fin 1) : Bool := fq_1230_list.getD i.1 false
theorem j_1230_force_checked : ObeliskDictionary.evalForce fw_1230 0 fq_1230 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1231_list : List Nat := [0]
def fw_1231 (i : Fin 1) : Nat := fw_1231_list.getD i.1 0
def fq_1231_list : List Bool := [true]
def fq_1231 (i : Fin 1) : Bool := fq_1231_list.getD i.1 false
theorem j_1231_force_checked : ObeliskDictionary.evalForce fw_1231 0 fq_1231 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1232_list : List Nat := [0]
def fw_1232 (i : Fin 1) : Nat := fw_1232_list.getD i.1 0
def fq_1232_list : List Bool := [false]
def fq_1232 (i : Fin 1) : Bool := fq_1232_list.getD i.1 false
theorem j_1232_force_checked : ObeliskDictionary.evalForce fw_1232 0 fq_1232 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1233_list : List Nat := [0]
def fw_1233 (i : Fin 1) : Nat := fw_1233_list.getD i.1 0
def fq_1233_list : List Bool := [false]
def fq_1233 (i : Fin 1) : Bool := fq_1233_list.getD i.1 false
theorem j_1233_force_checked : ObeliskDictionary.evalForce fw_1233 0 fq_1233 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1234_list : List Nat := [0]
def fw_1234 (i : Fin 1) : Nat := fw_1234_list.getD i.1 0
def fq_1234_list : List Bool := [false]
def fq_1234 (i : Fin 1) : Bool := fq_1234_list.getD i.1 false
theorem j_1234_force_checked : ObeliskDictionary.evalForce fw_1234 0 fq_1234 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1235_list : List Nat := [0]
def fw_1235 (i : Fin 1) : Nat := fw_1235_list.getD i.1 0
def fq_1235_list : List Bool := [false]
def fq_1235 (i : Fin 1) : Bool := fq_1235_list.getD i.1 false
theorem j_1235_force_checked : ObeliskDictionary.evalForce fw_1235 0 fq_1235 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1236_list : List Nat := [0]
def fw_1236 (i : Fin 1) : Nat := fw_1236_list.getD i.1 0
def fq_1236_list : List Bool := [false]
def fq_1236 (i : Fin 1) : Bool := fq_1236_list.getD i.1 false
theorem j_1236_force_checked : ObeliskDictionary.evalForce fw_1236 0 fq_1236 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1237_list : List Nat := [0]
def fw_1237 (i : Fin 1) : Nat := fw_1237_list.getD i.1 0
def fq_1237_list : List Bool := [false]
def fq_1237 (i : Fin 1) : Bool := fq_1237_list.getD i.1 false
theorem j_1237_force_checked : ObeliskDictionary.evalForce fw_1237 0 fq_1237 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1238_list : List Nat := [0]
def fw_1238 (i : Fin 1) : Nat := fw_1238_list.getD i.1 0
def fq_1238_list : List Bool := [false]
def fq_1238 (i : Fin 1) : Bool := fq_1238_list.getD i.1 false
theorem j_1238_force_checked : ObeliskDictionary.evalForce fw_1238 0 fq_1238 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1239_list : List Nat := [0]
def fw_1239 (i : Fin 1) : Nat := fw_1239_list.getD i.1 0
def fq_1239_list : List Bool := [false]
def fq_1239 (i : Fin 1) : Bool := fq_1239_list.getD i.1 false
theorem j_1239_force_checked : ObeliskDictionary.evalForce fw_1239 0 fq_1239 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1240_list : List Nat := [0]
def fw_1240 (i : Fin 1) : Nat := fw_1240_list.getD i.1 0
def fq_1240_list : List Bool := [false]
def fq_1240 (i : Fin 1) : Bool := fq_1240_list.getD i.1 false
theorem j_1240_force_checked : ObeliskDictionary.evalForce fw_1240 0 fq_1240 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1241_list : List Nat := [0]
def fw_1241 (i : Fin 1) : Nat := fw_1241_list.getD i.1 0
def fq_1241_list : List Bool := [false]
def fq_1241 (i : Fin 1) : Bool := fq_1241_list.getD i.1 false
theorem j_1241_force_checked : ObeliskDictionary.evalForce fw_1241 0 fq_1241 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1242_list : List Nat := [0]
def fw_1242 (i : Fin 1) : Nat := fw_1242_list.getD i.1 0
def fq_1242_list : List Bool := [false]
def fq_1242 (i : Fin 1) : Bool := fq_1242_list.getD i.1 false
theorem j_1242_force_checked : ObeliskDictionary.evalForce fw_1242 0 fq_1242 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1243_list : List Nat := [0]
def fw_1243 (i : Fin 1) : Nat := fw_1243_list.getD i.1 0
def fq_1243_list : List Bool := [false]
def fq_1243 (i : Fin 1) : Bool := fq_1243_list.getD i.1 false
theorem j_1243_force_checked : ObeliskDictionary.evalForce fw_1243 0 fq_1243 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1244_list : List Nat := [0]
def fw_1244 (i : Fin 1) : Nat := fw_1244_list.getD i.1 0
def fq_1244_list : List Bool := [false]
def fq_1244 (i : Fin 1) : Bool := fq_1244_list.getD i.1 false
theorem j_1244_force_checked : ObeliskDictionary.evalForce fw_1244 0 fq_1244 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1245_list : List Nat := [0]
def fw_1245 (i : Fin 1) : Nat := fw_1245_list.getD i.1 0
def fq_1245_list : List Bool := [false]
def fq_1245 (i : Fin 1) : Bool := fq_1245_list.getD i.1 false
theorem j_1245_force_checked : ObeliskDictionary.evalForce fw_1245 0 fq_1245 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1246_list : List Nat := [0]
def fw_1246 (i : Fin 1) : Nat := fw_1246_list.getD i.1 0
def fq_1246_list : List Bool := [false]
def fq_1246 (i : Fin 1) : Bool := fq_1246_list.getD i.1 false
theorem j_1246_force_checked : ObeliskDictionary.evalForce fw_1246 0 fq_1246 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1247_list : List Nat := [0]
def fw_1247 (i : Fin 1) : Nat := fw_1247_list.getD i.1 0
def fq_1247_list : List Bool := [false]
def fq_1247 (i : Fin 1) : Bool := fq_1247_list.getD i.1 false
theorem j_1247_force_checked : ObeliskDictionary.evalForce fw_1247 0 fq_1247 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1248_list : List Nat := [0]
def fw_1248 (i : Fin 1) : Nat := fw_1248_list.getD i.1 0
def fq_1248_list : List Bool := [false]
def fq_1248 (i : Fin 1) : Bool := fq_1248_list.getD i.1 false
theorem j_1248_force_checked : ObeliskDictionary.evalForce fw_1248 0 fq_1248 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1249_list : List Nat := [0]
def fw_1249 (i : Fin 1) : Nat := fw_1249_list.getD i.1 0
def fq_1249_list : List Bool := [false]
def fq_1249 (i : Fin 1) : Bool := fq_1249_list.getD i.1 false
theorem j_1249_force_checked : ObeliskDictionary.evalForce fw_1249 0 fq_1249 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1250_list : List Nat := [0]
def fw_1250 (i : Fin 1) : Nat := fw_1250_list.getD i.1 0
def fq_1250_list : List Bool := [false]
def fq_1250 (i : Fin 1) : Bool := fq_1250_list.getD i.1 false
theorem j_1250_force_checked : ObeliskDictionary.evalForce fw_1250 0 fq_1250 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1251_list : List Nat := [0]
def fw_1251 (i : Fin 1) : Nat := fw_1251_list.getD i.1 0
def fq_1251_list : List Bool := [false]
def fq_1251 (i : Fin 1) : Bool := fq_1251_list.getD i.1 false
theorem j_1251_force_checked : ObeliskDictionary.evalForce fw_1251 0 fq_1251 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1252_list : List Nat := [0]
def fw_1252 (i : Fin 1) : Nat := fw_1252_list.getD i.1 0
def fq_1252_list : List Bool := [false]
def fq_1252 (i : Fin 1) : Bool := fq_1252_list.getD i.1 false
theorem j_1252_force_checked : ObeliskDictionary.evalForce fw_1252 0 fq_1252 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1253_list : List Nat := [0]
def fw_1253 (i : Fin 1) : Nat := fw_1253_list.getD i.1 0
def fq_1253_list : List Bool := [true]
def fq_1253 (i : Fin 1) : Bool := fq_1253_list.getD i.1 false
theorem j_1253_force_checked : ObeliskDictionary.evalForce fw_1253 0 fq_1253 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1254_list : List Nat := [0]
def fw_1254 (i : Fin 1) : Nat := fw_1254_list.getD i.1 0
def fq_1254_list : List Bool := [false]
def fq_1254 (i : Fin 1) : Bool := fq_1254_list.getD i.1 false
theorem j_1254_force_checked : ObeliskDictionary.evalForce fw_1254 0 fq_1254 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1255_list : List Nat := [0]
def fw_1255 (i : Fin 1) : Nat := fw_1255_list.getD i.1 0
def fq_1255_list : List Bool := [false]
def fq_1255 (i : Fin 1) : Bool := fq_1255_list.getD i.1 false
theorem j_1255_force_checked : ObeliskDictionary.evalForce fw_1255 0 fq_1255 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1256_list : List Nat := [0]
def fw_1256 (i : Fin 1) : Nat := fw_1256_list.getD i.1 0
def fq_1256_list : List Bool := [false]
def fq_1256 (i : Fin 1) : Bool := fq_1256_list.getD i.1 false
theorem j_1256_force_checked : ObeliskDictionary.evalForce fw_1256 0 fq_1256 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1257_list : List Nat := [0]
def fw_1257 (i : Fin 1) : Nat := fw_1257_list.getD i.1 0
def fq_1257_list : List Bool := [false]
def fq_1257 (i : Fin 1) : Bool := fq_1257_list.getD i.1 false
theorem j_1257_force_checked : ObeliskDictionary.evalForce fw_1257 0 fq_1257 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1258_list : List Nat := [0]
def fw_1258 (i : Fin 1) : Nat := fw_1258_list.getD i.1 0
def fq_1258_list : List Bool := [false]
def fq_1258 (i : Fin 1) : Bool := fq_1258_list.getD i.1 false
theorem j_1258_force_checked : ObeliskDictionary.evalForce fw_1258 0 fq_1258 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1259_list : List Nat := [0]
def fw_1259 (i : Fin 1) : Nat := fw_1259_list.getD i.1 0
def fq_1259_list : List Bool := [false]
def fq_1259 (i : Fin 1) : Bool := fq_1259_list.getD i.1 false
theorem j_1259_force_checked : ObeliskDictionary.evalForce fw_1259 0 fq_1259 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1260_list : List Nat := [0]
def fw_1260 (i : Fin 1) : Nat := fw_1260_list.getD i.1 0
def fq_1260_list : List Bool := [false]
def fq_1260 (i : Fin 1) : Bool := fq_1260_list.getD i.1 false
theorem j_1260_force_checked : ObeliskDictionary.evalForce fw_1260 0 fq_1260 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1261_list : List Nat := [0]
def fw_1261 (i : Fin 1) : Nat := fw_1261_list.getD i.1 0
def fq_1261_list : List Bool := [false]
def fq_1261 (i : Fin 1) : Bool := fq_1261_list.getD i.1 false
theorem j_1261_force_checked : ObeliskDictionary.evalForce fw_1261 0 fq_1261 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1262_list : List Nat := [0]
def fw_1262 (i : Fin 1) : Nat := fw_1262_list.getD i.1 0
def fq_1262_list : List Bool := [false]
def fq_1262 (i : Fin 1) : Bool := fq_1262_list.getD i.1 false
theorem j_1262_force_checked : ObeliskDictionary.evalForce fw_1262 0 fq_1262 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1263_list : List Nat := [0]
def fw_1263 (i : Fin 1) : Nat := fw_1263_list.getD i.1 0
def fq_1263_list : List Bool := [false]
def fq_1263 (i : Fin 1) : Bool := fq_1263_list.getD i.1 false
theorem j_1263_force_checked : ObeliskDictionary.evalForce fw_1263 0 fq_1263 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1264_list : List Nat := [0]
def fw_1264 (i : Fin 1) : Nat := fw_1264_list.getD i.1 0
def fq_1264_list : List Bool := [false]
def fq_1264 (i : Fin 1) : Bool := fq_1264_list.getD i.1 false
theorem j_1264_force_checked : ObeliskDictionary.evalForce fw_1264 0 fq_1264 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1265_list : List Nat := [0]
def fw_1265 (i : Fin 1) : Nat := fw_1265_list.getD i.1 0
def fq_1265_list : List Bool := [false]
def fq_1265 (i : Fin 1) : Bool := fq_1265_list.getD i.1 false
theorem j_1265_force_checked : ObeliskDictionary.evalForce fw_1265 0 fq_1265 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1266_list : List Nat := [0]
def fw_1266 (i : Fin 1) : Nat := fw_1266_list.getD i.1 0
def fq_1266_list : List Bool := [false]
def fq_1266 (i : Fin 1) : Bool := fq_1266_list.getD i.1 false
theorem j_1266_force_checked : ObeliskDictionary.evalForce fw_1266 0 fq_1266 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1267_list : List Nat := [0]
def fw_1267 (i : Fin 1) : Nat := fw_1267_list.getD i.1 0
def fq_1267_list : List Bool := [false]
def fq_1267 (i : Fin 1) : Bool := fq_1267_list.getD i.1 false
theorem j_1267_force_checked : ObeliskDictionary.evalForce fw_1267 0 fq_1267 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1268_list : List Nat := [0]
def fw_1268 (i : Fin 1) : Nat := fw_1268_list.getD i.1 0
def fq_1268_list : List Bool := [false]
def fq_1268 (i : Fin 1) : Bool := fq_1268_list.getD i.1 false
theorem j_1268_force_checked : ObeliskDictionary.evalForce fw_1268 0 fq_1268 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1269_list : List Nat := [0]
def fw_1269 (i : Fin 1) : Nat := fw_1269_list.getD i.1 0
def fq_1269_list : List Bool := [false]
def fq_1269 (i : Fin 1) : Bool := fq_1269_list.getD i.1 false
theorem j_1269_force_checked : ObeliskDictionary.evalForce fw_1269 0 fq_1269 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1270_list : List Nat := [0]
def fw_1270 (i : Fin 1) : Nat := fw_1270_list.getD i.1 0
def fq_1270_list : List Bool := [false]
def fq_1270 (i : Fin 1) : Bool := fq_1270_list.getD i.1 false
theorem j_1270_force_checked : ObeliskDictionary.evalForce fw_1270 0 fq_1270 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1271_list : List Nat := [0]
def fw_1271 (i : Fin 1) : Nat := fw_1271_list.getD i.1 0
def fq_1271_list : List Bool := [false]
def fq_1271 (i : Fin 1) : Bool := fq_1271_list.getD i.1 false
theorem j_1271_force_checked : ObeliskDictionary.evalForce fw_1271 0 fq_1271 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1272_list : List Nat := [0]
def fw_1272 (i : Fin 1) : Nat := fw_1272_list.getD i.1 0
def fq_1272_list : List Bool := [false]
def fq_1272 (i : Fin 1) : Bool := fq_1272_list.getD i.1 false
theorem j_1272_force_checked : ObeliskDictionary.evalForce fw_1272 0 fq_1272 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1273_list : List Nat := [0]
def fw_1273 (i : Fin 1) : Nat := fw_1273_list.getD i.1 0
def fq_1273_list : List Bool := [false]
def fq_1273 (i : Fin 1) : Bool := fq_1273_list.getD i.1 false
theorem j_1273_force_checked : ObeliskDictionary.evalForce fw_1273 0 fq_1273 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1274_list : List Nat := [0]
def fw_1274 (i : Fin 1) : Nat := fw_1274_list.getD i.1 0
def fq_1274_list : List Bool := [true]
def fq_1274 (i : Fin 1) : Bool := fq_1274_list.getD i.1 false
theorem j_1274_force_checked : ObeliskDictionary.evalForce fw_1274 0 fq_1274 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1275_list : List Nat := [0]
def fw_1275 (i : Fin 1) : Nat := fw_1275_list.getD i.1 0
def fq_1275_list : List Bool := [false]
def fq_1275 (i : Fin 1) : Bool := fq_1275_list.getD i.1 false
theorem j_1275_force_checked : ObeliskDictionary.evalForce fw_1275 0 fq_1275 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1276_list : List Nat := [0]
def fw_1276 (i : Fin 1) : Nat := fw_1276_list.getD i.1 0
def fq_1276_list : List Bool := [false]
def fq_1276 (i : Fin 1) : Bool := fq_1276_list.getD i.1 false
theorem j_1276_force_checked : ObeliskDictionary.evalForce fw_1276 0 fq_1276 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1277_list : List Nat := [0]
def fw_1277 (i : Fin 1) : Nat := fw_1277_list.getD i.1 0
def fq_1277_list : List Bool := [false]
def fq_1277 (i : Fin 1) : Bool := fq_1277_list.getD i.1 false
theorem j_1277_force_checked : ObeliskDictionary.evalForce fw_1277 0 fq_1277 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1278_list : List Nat := [0]
def fw_1278 (i : Fin 1) : Nat := fw_1278_list.getD i.1 0
def fq_1278_list : List Bool := [false]
def fq_1278 (i : Fin 1) : Bool := fq_1278_list.getD i.1 false
theorem j_1278_force_checked : ObeliskDictionary.evalForce fw_1278 0 fq_1278 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1279_list : List Nat := [0]
def fw_1279 (i : Fin 1) : Nat := fw_1279_list.getD i.1 0
def fq_1279_list : List Bool := [false]
def fq_1279 (i : Fin 1) : Bool := fq_1279_list.getD i.1 false
theorem j_1279_force_checked : ObeliskDictionary.evalForce fw_1279 0 fq_1279 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1280_list : List Nat := [0]
def fw_1280 (i : Fin 1) : Nat := fw_1280_list.getD i.1 0
def fq_1280_list : List Bool := [false]
def fq_1280 (i : Fin 1) : Bool := fq_1280_list.getD i.1 false
theorem j_1280_force_checked : ObeliskDictionary.evalForce fw_1280 0 fq_1280 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1281_list : List Nat := [0]
def fw_1281 (i : Fin 1) : Nat := fw_1281_list.getD i.1 0
def fq_1281_list : List Bool := [false]
def fq_1281 (i : Fin 1) : Bool := fq_1281_list.getD i.1 false
theorem j_1281_force_checked : ObeliskDictionary.evalForce fw_1281 0 fq_1281 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1282_list : List Nat := [0]
def fw_1282 (i : Fin 1) : Nat := fw_1282_list.getD i.1 0
def fq_1282_list : List Bool := [false]
def fq_1282 (i : Fin 1) : Bool := fq_1282_list.getD i.1 false
theorem j_1282_force_checked : ObeliskDictionary.evalForce fw_1282 0 fq_1282 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1283_list : List Nat := [0]
def fw_1283 (i : Fin 1) : Nat := fw_1283_list.getD i.1 0
def fq_1283_list : List Bool := [false]
def fq_1283 (i : Fin 1) : Bool := fq_1283_list.getD i.1 false
theorem j_1283_force_checked : ObeliskDictionary.evalForce fw_1283 0 fq_1283 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1284_list : List Nat := [0]
def fw_1284 (i : Fin 1) : Nat := fw_1284_list.getD i.1 0
def fq_1284_list : List Bool := [false]
def fq_1284 (i : Fin 1) : Bool := fq_1284_list.getD i.1 false
theorem j_1284_force_checked : ObeliskDictionary.evalForce fw_1284 0 fq_1284 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1285_list : List Nat := [0]
def fw_1285 (i : Fin 1) : Nat := fw_1285_list.getD i.1 0
def fq_1285_list : List Bool := [false]
def fq_1285 (i : Fin 1) : Bool := fq_1285_list.getD i.1 false
theorem j_1285_force_checked : ObeliskDictionary.evalForce fw_1285 0 fq_1285 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1286_list : List Nat := [0]
def fw_1286 (i : Fin 1) : Nat := fw_1286_list.getD i.1 0
def fq_1286_list : List Bool := [false]
def fq_1286 (i : Fin 1) : Bool := fq_1286_list.getD i.1 false
theorem j_1286_force_checked : ObeliskDictionary.evalForce fw_1286 0 fq_1286 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1287_list : List Nat := [0]
def fw_1287 (i : Fin 1) : Nat := fw_1287_list.getD i.1 0
def fq_1287_list : List Bool := [false]
def fq_1287 (i : Fin 1) : Bool := fq_1287_list.getD i.1 false
theorem j_1287_force_checked : ObeliskDictionary.evalForce fw_1287 0 fq_1287 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1288_list : List Nat := [0]
def fw_1288 (i : Fin 1) : Nat := fw_1288_list.getD i.1 0
def fq_1288_list : List Bool := [false]
def fq_1288 (i : Fin 1) : Bool := fq_1288_list.getD i.1 false
theorem j_1288_force_checked : ObeliskDictionary.evalForce fw_1288 0 fq_1288 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1289_list : List Nat := [0]
def fw_1289 (i : Fin 1) : Nat := fw_1289_list.getD i.1 0
def fq_1289_list : List Bool := [false]
def fq_1289 (i : Fin 1) : Bool := fq_1289_list.getD i.1 false
theorem j_1289_force_checked : ObeliskDictionary.evalForce fw_1289 0 fq_1289 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1290_list : List Nat := [0]
def fw_1290 (i : Fin 1) : Nat := fw_1290_list.getD i.1 0
def fq_1290_list : List Bool := [false]
def fq_1290 (i : Fin 1) : Bool := fq_1290_list.getD i.1 false
theorem j_1290_force_checked : ObeliskDictionary.evalForce fw_1290 0 fq_1290 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1291_list : List Nat := [0]
def fw_1291 (i : Fin 1) : Nat := fw_1291_list.getD i.1 0
def fq_1291_list : List Bool := [false]
def fq_1291 (i : Fin 1) : Bool := fq_1291_list.getD i.1 false
theorem j_1291_force_checked : ObeliskDictionary.evalForce fw_1291 0 fq_1291 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1292_list : List Nat := [0]
def fw_1292 (i : Fin 1) : Nat := fw_1292_list.getD i.1 0
def fq_1292_list : List Bool := [false]
def fq_1292 (i : Fin 1) : Bool := fq_1292_list.getD i.1 false
theorem j_1292_force_checked : ObeliskDictionary.evalForce fw_1292 0 fq_1292 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1293_list : List Nat := [0]
def fw_1293 (i : Fin 1) : Nat := fw_1293_list.getD i.1 0
def fq_1293_list : List Bool := [false]
def fq_1293 (i : Fin 1) : Bool := fq_1293_list.getD i.1 false
theorem j_1293_force_checked : ObeliskDictionary.evalForce fw_1293 0 fq_1293 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1294_list : List Nat := [0]
def fw_1294 (i : Fin 1) : Nat := fw_1294_list.getD i.1 0
def fq_1294_list : List Bool := [false]
def fq_1294 (i : Fin 1) : Bool := fq_1294_list.getD i.1 false
theorem j_1294_force_checked : ObeliskDictionary.evalForce fw_1294 0 fq_1294 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1295_list : List Nat := [0]
def fw_1295 (i : Fin 1) : Nat := fw_1295_list.getD i.1 0
def fq_1295_list : List Bool := [true]
def fq_1295 (i : Fin 1) : Bool := fq_1295_list.getD i.1 false
theorem j_1295_force_checked : ObeliskDictionary.evalForce fw_1295 0 fq_1295 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1296_list : List Nat := [0]
def fw_1296 (i : Fin 1) : Nat := fw_1296_list.getD i.1 0
def fq_1296_list : List Bool := [false]
def fq_1296 (i : Fin 1) : Bool := fq_1296_list.getD i.1 false
theorem j_1296_force_checked : ObeliskDictionary.evalForce fw_1296 0 fq_1296 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1297_list : List Nat := [0]
def fw_1297 (i : Fin 1) : Nat := fw_1297_list.getD i.1 0
def fq_1297_list : List Bool := [false]
def fq_1297 (i : Fin 1) : Bool := fq_1297_list.getD i.1 false
theorem j_1297_force_checked : ObeliskDictionary.evalForce fw_1297 0 fq_1297 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1298_list : List Nat := [0]
def fw_1298 (i : Fin 1) : Nat := fw_1298_list.getD i.1 0
def fq_1298_list : List Bool := [false]
def fq_1298 (i : Fin 1) : Bool := fq_1298_list.getD i.1 false
theorem j_1298_force_checked : ObeliskDictionary.evalForce fw_1298 0 fq_1298 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1299_list : List Nat := [0]
def fw_1299 (i : Fin 1) : Nat := fw_1299_list.getD i.1 0
def fq_1299_list : List Bool := [false]
def fq_1299 (i : Fin 1) : Bool := fq_1299_list.getD i.1 false
theorem j_1299_force_checked : ObeliskDictionary.evalForce fw_1299 0 fq_1299 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1300_list : List Nat := [0]
def fw_1300 (i : Fin 1) : Nat := fw_1300_list.getD i.1 0
def fq_1300_list : List Bool := [false]
def fq_1300 (i : Fin 1) : Bool := fq_1300_list.getD i.1 false
theorem j_1300_force_checked : ObeliskDictionary.evalForce fw_1300 0 fq_1300 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1301_list : List Nat := [0]
def fw_1301 (i : Fin 1) : Nat := fw_1301_list.getD i.1 0
def fq_1301_list : List Bool := [false]
def fq_1301 (i : Fin 1) : Bool := fq_1301_list.getD i.1 false
theorem j_1301_force_checked : ObeliskDictionary.evalForce fw_1301 0 fq_1301 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1302_list : List Nat := [0]
def fw_1302 (i : Fin 1) : Nat := fw_1302_list.getD i.1 0
def fq_1302_list : List Bool := [false]
def fq_1302 (i : Fin 1) : Bool := fq_1302_list.getD i.1 false
theorem j_1302_force_checked : ObeliskDictionary.evalForce fw_1302 0 fq_1302 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1303_list : List Nat := [0]
def fw_1303 (i : Fin 1) : Nat := fw_1303_list.getD i.1 0
def fq_1303_list : List Bool := [false]
def fq_1303 (i : Fin 1) : Bool := fq_1303_list.getD i.1 false
theorem j_1303_force_checked : ObeliskDictionary.evalForce fw_1303 0 fq_1303 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1304_list : List Nat := [0]
def fw_1304 (i : Fin 1) : Nat := fw_1304_list.getD i.1 0
def fq_1304_list : List Bool := [false]
def fq_1304 (i : Fin 1) : Bool := fq_1304_list.getD i.1 false
theorem j_1304_force_checked : ObeliskDictionary.evalForce fw_1304 0 fq_1304 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1305_list : List Nat := [0]
def fw_1305 (i : Fin 1) : Nat := fw_1305_list.getD i.1 0
def fq_1305_list : List Bool := [false]
def fq_1305 (i : Fin 1) : Bool := fq_1305_list.getD i.1 false
theorem j_1305_force_checked : ObeliskDictionary.evalForce fw_1305 0 fq_1305 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1306_list : List Nat := [0]
def fw_1306 (i : Fin 1) : Nat := fw_1306_list.getD i.1 0
def fq_1306_list : List Bool := [true]
def fq_1306 (i : Fin 1) : Bool := fq_1306_list.getD i.1 false
theorem j_1306_force_checked : ObeliskDictionary.evalForce fw_1306 0 fq_1306 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1307_list : List Nat := [0]
def fw_1307 (i : Fin 1) : Nat := fw_1307_list.getD i.1 0
def fq_1307_list : List Bool := [true]
def fq_1307 (i : Fin 1) : Bool := fq_1307_list.getD i.1 false
theorem j_1307_force_checked : ObeliskDictionary.evalForce fw_1307 0 fq_1307 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1308_list : List Nat := [0]
def fw_1308 (i : Fin 1) : Nat := fw_1308_list.getD i.1 0
def fq_1308_list : List Bool := [true]
def fq_1308 (i : Fin 1) : Bool := fq_1308_list.getD i.1 false
theorem j_1308_force_checked : ObeliskDictionary.evalForce fw_1308 0 fq_1308 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1309_list : List Nat := [0]
def fw_1309 (i : Fin 1) : Nat := fw_1309_list.getD i.1 0
def fq_1309_list : List Bool := [true]
def fq_1309 (i : Fin 1) : Bool := fq_1309_list.getD i.1 false
theorem j_1309_force_checked : ObeliskDictionary.evalForce fw_1309 0 fq_1309 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1310_list : List Nat := [0]
def fw_1310 (i : Fin 1) : Nat := fw_1310_list.getD i.1 0
def fq_1310_list : List Bool := [false]
def fq_1310 (i : Fin 1) : Bool := fq_1310_list.getD i.1 false
theorem j_1310_force_checked : ObeliskDictionary.evalForce fw_1310 0 fq_1310 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1311_list : List Nat := [0]
def fw_1311 (i : Fin 1) : Nat := fw_1311_list.getD i.1 0
def fq_1311_list : List Bool := [false]
def fq_1311 (i : Fin 1) : Bool := fq_1311_list.getD i.1 false
theorem j_1311_force_checked : ObeliskDictionary.evalForce fw_1311 0 fq_1311 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1312_list : List Nat := [0]
def fw_1312 (i : Fin 1) : Nat := fw_1312_list.getD i.1 0
def fq_1312_list : List Bool := [true]
def fq_1312 (i : Fin 1) : Bool := fq_1312_list.getD i.1 false
theorem j_1312_force_checked : ObeliskDictionary.evalForce fw_1312 0 fq_1312 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1313_list : List Nat := [0]
def fw_1313 (i : Fin 1) : Nat := fw_1313_list.getD i.1 0
def fq_1313_list : List Bool := [false]
def fq_1313 (i : Fin 1) : Bool := fq_1313_list.getD i.1 false
theorem j_1313_force_checked : ObeliskDictionary.evalForce fw_1313 0 fq_1313 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1314_list : List Nat := [0]
def fw_1314 (i : Fin 1) : Nat := fw_1314_list.getD i.1 0
def fq_1314_list : List Bool := [true]
def fq_1314 (i : Fin 1) : Bool := fq_1314_list.getD i.1 false
theorem j_1314_force_checked : ObeliskDictionary.evalForce fw_1314 0 fq_1314 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1315_list : List Nat := [0]
def fw_1315 (i : Fin 1) : Nat := fw_1315_list.getD i.1 0
def fq_1315_list : List Bool := [true]
def fq_1315 (i : Fin 1) : Bool := fq_1315_list.getD i.1 false
theorem j_1315_force_checked : ObeliskDictionary.evalForce fw_1315 0 fq_1315 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1316_list : List Nat := [0]
def fw_1316 (i : Fin 1) : Nat := fw_1316_list.getD i.1 0
def fq_1316_list : List Bool := [false]
def fq_1316 (i : Fin 1) : Bool := fq_1316_list.getD i.1 false
theorem j_1316_force_checked : ObeliskDictionary.evalForce fw_1316 0 fq_1316 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1317_list : List Nat := [0]
def fw_1317 (i : Fin 1) : Nat := fw_1317_list.getD i.1 0
def fq_1317_list : List Bool := [false]
def fq_1317 (i : Fin 1) : Bool := fq_1317_list.getD i.1 false
theorem j_1317_force_checked : ObeliskDictionary.evalForce fw_1317 0 fq_1317 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1318_list : List Nat := [0]
def fw_1318 (i : Fin 1) : Nat := fw_1318_list.getD i.1 0
def fq_1318_list : List Bool := [false]
def fq_1318 (i : Fin 1) : Bool := fq_1318_list.getD i.1 false
theorem j_1318_force_checked : ObeliskDictionary.evalForce fw_1318 0 fq_1318 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1319_list : List Nat := [0]
def fw_1319 (i : Fin 1) : Nat := fw_1319_list.getD i.1 0
def fq_1319_list : List Bool := [false]
def fq_1319 (i : Fin 1) : Bool := fq_1319_list.getD i.1 false
theorem j_1319_force_checked : ObeliskDictionary.evalForce fw_1319 0 fq_1319 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1320_list : List Nat := [0]
def fw_1320 (i : Fin 1) : Nat := fw_1320_list.getD i.1 0
def fq_1320_list : List Bool := [false]
def fq_1320 (i : Fin 1) : Bool := fq_1320_list.getD i.1 false
theorem j_1320_force_checked : ObeliskDictionary.evalForce fw_1320 0 fq_1320 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1321_list : List Nat := [0]
def fw_1321 (i : Fin 1) : Nat := fw_1321_list.getD i.1 0
def fq_1321_list : List Bool := [false]
def fq_1321 (i : Fin 1) : Bool := fq_1321_list.getD i.1 false
theorem j_1321_force_checked : ObeliskDictionary.evalForce fw_1321 0 fq_1321 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1322_list : List Nat := [0]
def fw_1322 (i : Fin 1) : Nat := fw_1322_list.getD i.1 0
def fq_1322_list : List Bool := [false]
def fq_1322 (i : Fin 1) : Bool := fq_1322_list.getD i.1 false
theorem j_1322_force_checked : ObeliskDictionary.evalForce fw_1322 0 fq_1322 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1323_list : List Nat := [0]
def fw_1323 (i : Fin 1) : Nat := fw_1323_list.getD i.1 0
def fq_1323_list : List Bool := [false]
def fq_1323 (i : Fin 1) : Bool := fq_1323_list.getD i.1 false
theorem j_1323_force_checked : ObeliskDictionary.evalForce fw_1323 0 fq_1323 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1324_list : List Nat := [0]
def fw_1324 (i : Fin 1) : Nat := fw_1324_list.getD i.1 0
def fq_1324_list : List Bool := [false]
def fq_1324 (i : Fin 1) : Bool := fq_1324_list.getD i.1 false
theorem j_1324_force_checked : ObeliskDictionary.evalForce fw_1324 0 fq_1324 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1325_list : List Nat := [0]
def fw_1325 (i : Fin 1) : Nat := fw_1325_list.getD i.1 0
def fq_1325_list : List Bool := [false]
def fq_1325 (i : Fin 1) : Bool := fq_1325_list.getD i.1 false
theorem j_1325_force_checked : ObeliskDictionary.evalForce fw_1325 0 fq_1325 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1326_list : List Nat := [0]
def fw_1326 (i : Fin 1) : Nat := fw_1326_list.getD i.1 0
def fq_1326_list : List Bool := [false]
def fq_1326 (i : Fin 1) : Bool := fq_1326_list.getD i.1 false
theorem j_1326_force_checked : ObeliskDictionary.evalForce fw_1326 0 fq_1326 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1327_list : List Nat := [0]
def fw_1327 (i : Fin 1) : Nat := fw_1327_list.getD i.1 0
def fq_1327_list : List Bool := [false]
def fq_1327 (i : Fin 1) : Bool := fq_1327_list.getD i.1 false
theorem j_1327_force_checked : ObeliskDictionary.evalForce fw_1327 0 fq_1327 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1328_list : List Nat := [0]
def fw_1328 (i : Fin 1) : Nat := fw_1328_list.getD i.1 0
def fq_1328_list : List Bool := [false]
def fq_1328 (i : Fin 1) : Bool := fq_1328_list.getD i.1 false
theorem j_1328_force_checked : ObeliskDictionary.evalForce fw_1328 0 fq_1328 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1329_list : List Nat := [0]
def fw_1329 (i : Fin 1) : Nat := fw_1329_list.getD i.1 0
def fq_1329_list : List Bool := [false]
def fq_1329 (i : Fin 1) : Bool := fq_1329_list.getD i.1 false
theorem j_1329_force_checked : ObeliskDictionary.evalForce fw_1329 0 fq_1329 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1330_list : List Nat := [0]
def fw_1330 (i : Fin 1) : Nat := fw_1330_list.getD i.1 0
def fq_1330_list : List Bool := [false]
def fq_1330 (i : Fin 1) : Bool := fq_1330_list.getD i.1 false
theorem j_1330_force_checked : ObeliskDictionary.evalForce fw_1330 0 fq_1330 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1331_list : List Nat := [0]
def fw_1331 (i : Fin 1) : Nat := fw_1331_list.getD i.1 0
def fq_1331_list : List Bool := [false]
def fq_1331 (i : Fin 1) : Bool := fq_1331_list.getD i.1 false
theorem j_1331_force_checked : ObeliskDictionary.evalForce fw_1331 0 fq_1331 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1332_list : List Nat := [0]
def fw_1332 (i : Fin 1) : Nat := fw_1332_list.getD i.1 0
def fq_1332_list : List Bool := [false]
def fq_1332 (i : Fin 1) : Bool := fq_1332_list.getD i.1 false
theorem j_1332_force_checked : ObeliskDictionary.evalForce fw_1332 0 fq_1332 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1333_list : List Nat := [0]
def fw_1333 (i : Fin 1) : Nat := fw_1333_list.getD i.1 0
def fq_1333_list : List Bool := [false]
def fq_1333 (i : Fin 1) : Bool := fq_1333_list.getD i.1 false
theorem j_1333_force_checked : ObeliskDictionary.evalForce fw_1333 0 fq_1333 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1334_list : List Nat := [0]
def fw_1334 (i : Fin 1) : Nat := fw_1334_list.getD i.1 0
def fq_1334_list : List Bool := [false]
def fq_1334 (i : Fin 1) : Bool := fq_1334_list.getD i.1 false
theorem j_1334_force_checked : ObeliskDictionary.evalForce fw_1334 0 fq_1334 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1335_list : List Nat := [0]
def fw_1335 (i : Fin 1) : Nat := fw_1335_list.getD i.1 0
def fq_1335_list : List Bool := [false]
def fq_1335 (i : Fin 1) : Bool := fq_1335_list.getD i.1 false
theorem j_1335_force_checked : ObeliskDictionary.evalForce fw_1335 0 fq_1335 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1336_list : List Nat := [0]
def fw_1336 (i : Fin 1) : Nat := fw_1336_list.getD i.1 0
def fq_1336_list : List Bool := [false]
def fq_1336 (i : Fin 1) : Bool := fq_1336_list.getD i.1 false
theorem j_1336_force_checked : ObeliskDictionary.evalForce fw_1336 0 fq_1336 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1337_list : List Nat := [0]
def fw_1337 (i : Fin 1) : Nat := fw_1337_list.getD i.1 0
def fq_1337_list : List Bool := [false]
def fq_1337 (i : Fin 1) : Bool := fq_1337_list.getD i.1 false
theorem j_1337_force_checked : ObeliskDictionary.evalForce fw_1337 0 fq_1337 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1338_list : List Nat := [0]
def fw_1338 (i : Fin 1) : Nat := fw_1338_list.getD i.1 0
def fq_1338_list : List Bool := [false]
def fq_1338 (i : Fin 1) : Bool := fq_1338_list.getD i.1 false
theorem j_1338_force_checked : ObeliskDictionary.evalForce fw_1338 0 fq_1338 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1339_list : List Nat := [0]
def fw_1339 (i : Fin 1) : Nat := fw_1339_list.getD i.1 0
def fq_1339_list : List Bool := [true]
def fq_1339 (i : Fin 1) : Bool := fq_1339_list.getD i.1 false
theorem j_1339_force_checked : ObeliskDictionary.evalForce fw_1339 0 fq_1339 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1340_list : List Nat := [0]
def fw_1340 (i : Fin 1) : Nat := fw_1340_list.getD i.1 0
def fq_1340_list : List Bool := [false]
def fq_1340 (i : Fin 1) : Bool := fq_1340_list.getD i.1 false
theorem j_1340_force_checked : ObeliskDictionary.evalForce fw_1340 0 fq_1340 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1341_list : List Nat := [0]
def fw_1341 (i : Fin 1) : Nat := fw_1341_list.getD i.1 0
def fq_1341_list : List Bool := [false]
def fq_1341 (i : Fin 1) : Bool := fq_1341_list.getD i.1 false
theorem j_1341_force_checked : ObeliskDictionary.evalForce fw_1341 0 fq_1341 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1342_list : List Nat := [0]
def fw_1342 (i : Fin 1) : Nat := fw_1342_list.getD i.1 0
def fq_1342_list : List Bool := [false]
def fq_1342 (i : Fin 1) : Bool := fq_1342_list.getD i.1 false
theorem j_1342_force_checked : ObeliskDictionary.evalForce fw_1342 0 fq_1342 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1343_list : List Nat := [0]
def fw_1343 (i : Fin 1) : Nat := fw_1343_list.getD i.1 0
def fq_1343_list : List Bool := [false]
def fq_1343 (i : Fin 1) : Bool := fq_1343_list.getD i.1 false
theorem j_1343_force_checked : ObeliskDictionary.evalForce fw_1343 0 fq_1343 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1344_list : List Nat := [0]
def fw_1344 (i : Fin 1) : Nat := fw_1344_list.getD i.1 0
def fq_1344_list : List Bool := [false]
def fq_1344 (i : Fin 1) : Bool := fq_1344_list.getD i.1 false
theorem j_1344_force_checked : ObeliskDictionary.evalForce fw_1344 0 fq_1344 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1345_list : List Nat := [0]
def fw_1345 (i : Fin 1) : Nat := fw_1345_list.getD i.1 0
def fq_1345_list : List Bool := [false]
def fq_1345 (i : Fin 1) : Bool := fq_1345_list.getD i.1 false
theorem j_1345_force_checked : ObeliskDictionary.evalForce fw_1345 0 fq_1345 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1346_list : List Nat := [0]
def fw_1346 (i : Fin 1) : Nat := fw_1346_list.getD i.1 0
def fq_1346_list : List Bool := [false]
def fq_1346 (i : Fin 1) : Bool := fq_1346_list.getD i.1 false
theorem j_1346_force_checked : ObeliskDictionary.evalForce fw_1346 0 fq_1346 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1347_list : List Nat := [0]
def fw_1347 (i : Fin 1) : Nat := fw_1347_list.getD i.1 0
def fq_1347_list : List Bool := [false]
def fq_1347 (i : Fin 1) : Bool := fq_1347_list.getD i.1 false
theorem j_1347_force_checked : ObeliskDictionary.evalForce fw_1347 0 fq_1347 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1348_list : List Nat := [0]
def fw_1348 (i : Fin 1) : Nat := fw_1348_list.getD i.1 0
def fq_1348_list : List Bool := [false]
def fq_1348 (i : Fin 1) : Bool := fq_1348_list.getD i.1 false
theorem j_1348_force_checked : ObeliskDictionary.evalForce fw_1348 0 fq_1348 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1349_list : List Nat := [0]
def fw_1349 (i : Fin 1) : Nat := fw_1349_list.getD i.1 0
def fq_1349_list : List Bool := [false]
def fq_1349 (i : Fin 1) : Bool := fq_1349_list.getD i.1 false
theorem j_1349_force_checked : ObeliskDictionary.evalForce fw_1349 0 fq_1349 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1350_list : List Nat := [0]
def fw_1350 (i : Fin 1) : Nat := fw_1350_list.getD i.1 0
def fq_1350_list : List Bool := [false]
def fq_1350 (i : Fin 1) : Bool := fq_1350_list.getD i.1 false
theorem j_1350_force_checked : ObeliskDictionary.evalForce fw_1350 0 fq_1350 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1351_list : List Nat := [0]
def fw_1351 (i : Fin 1) : Nat := fw_1351_list.getD i.1 0
def fq_1351_list : List Bool := [false]
def fq_1351 (i : Fin 1) : Bool := fq_1351_list.getD i.1 false
theorem j_1351_force_checked : ObeliskDictionary.evalForce fw_1351 0 fq_1351 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1352_list : List Nat := [0]
def fw_1352 (i : Fin 1) : Nat := fw_1352_list.getD i.1 0
def fq_1352_list : List Bool := [false]
def fq_1352 (i : Fin 1) : Bool := fq_1352_list.getD i.1 false
theorem j_1352_force_checked : ObeliskDictionary.evalForce fw_1352 0 fq_1352 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1353_list : List Nat := [0]
def fw_1353 (i : Fin 1) : Nat := fw_1353_list.getD i.1 0
def fq_1353_list : List Bool := [false]
def fq_1353 (i : Fin 1) : Bool := fq_1353_list.getD i.1 false
theorem j_1353_force_checked : ObeliskDictionary.evalForce fw_1353 0 fq_1353 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1354_list : List Nat := [0]
def fw_1354 (i : Fin 1) : Nat := fw_1354_list.getD i.1 0
def fq_1354_list : List Bool := [false]
def fq_1354 (i : Fin 1) : Bool := fq_1354_list.getD i.1 false
theorem j_1354_force_checked : ObeliskDictionary.evalForce fw_1354 0 fq_1354 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1355_list : List Nat := [0]
def fw_1355 (i : Fin 1) : Nat := fw_1355_list.getD i.1 0
def fq_1355_list : List Bool := [false]
def fq_1355 (i : Fin 1) : Bool := fq_1355_list.getD i.1 false
theorem j_1355_force_checked : ObeliskDictionary.evalForce fw_1355 0 fq_1355 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1356_list : List Nat := [0]
def fw_1356 (i : Fin 1) : Nat := fw_1356_list.getD i.1 0
def fq_1356_list : List Bool := [false]
def fq_1356 (i : Fin 1) : Bool := fq_1356_list.getD i.1 false
theorem j_1356_force_checked : ObeliskDictionary.evalForce fw_1356 0 fq_1356 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1357_list : List Nat := [0]
def fw_1357 (i : Fin 1) : Nat := fw_1357_list.getD i.1 0
def fq_1357_list : List Bool := [false]
def fq_1357 (i : Fin 1) : Bool := fq_1357_list.getD i.1 false
theorem j_1357_force_checked : ObeliskDictionary.evalForce fw_1357 0 fq_1357 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1358_list : List Nat := [0]
def fw_1358 (i : Fin 1) : Nat := fw_1358_list.getD i.1 0
def fq_1358_list : List Bool := [false]
def fq_1358 (i : Fin 1) : Bool := fq_1358_list.getD i.1 false
theorem j_1358_force_checked : ObeliskDictionary.evalForce fw_1358 0 fq_1358 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1359_list : List Nat := [0]
def fw_1359 (i : Fin 1) : Nat := fw_1359_list.getD i.1 0
def fq_1359_list : List Bool := [false]
def fq_1359 (i : Fin 1) : Bool := fq_1359_list.getD i.1 false
theorem j_1359_force_checked : ObeliskDictionary.evalForce fw_1359 0 fq_1359 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1360_list : List Nat := [0]
def fw_1360 (i : Fin 1) : Nat := fw_1360_list.getD i.1 0
def fq_1360_list : List Bool := [false]
def fq_1360 (i : Fin 1) : Bool := fq_1360_list.getD i.1 false
theorem j_1360_force_checked : ObeliskDictionary.evalForce fw_1360 0 fq_1360 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1361_list : List Nat := [0]
def fw_1361 (i : Fin 1) : Nat := fw_1361_list.getD i.1 0
def fq_1361_list : List Bool := [false]
def fq_1361 (i : Fin 1) : Bool := fq_1361_list.getD i.1 false
theorem j_1361_force_checked : ObeliskDictionary.evalForce fw_1361 0 fq_1361 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1362_list : List Nat := [0]
def fw_1362 (i : Fin 1) : Nat := fw_1362_list.getD i.1 0
def fq_1362_list : List Bool := [false]
def fq_1362 (i : Fin 1) : Bool := fq_1362_list.getD i.1 false
theorem j_1362_force_checked : ObeliskDictionary.evalForce fw_1362 0 fq_1362 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1363_list : List Nat := [0]
def fw_1363 (i : Fin 1) : Nat := fw_1363_list.getD i.1 0
def fq_1363_list : List Bool := [false]
def fq_1363 (i : Fin 1) : Bool := fq_1363_list.getD i.1 false
theorem j_1363_force_checked : ObeliskDictionary.evalForce fw_1363 0 fq_1363 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1364_list : List Nat := [0]
def fw_1364 (i : Fin 1) : Nat := fw_1364_list.getD i.1 0
def fq_1364_list : List Bool := [false]
def fq_1364 (i : Fin 1) : Bool := fq_1364_list.getD i.1 false
theorem j_1364_force_checked : ObeliskDictionary.evalForce fw_1364 0 fq_1364 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1365_list : List Nat := [0]
def fw_1365 (i : Fin 1) : Nat := fw_1365_list.getD i.1 0
def fq_1365_list : List Bool := [false]
def fq_1365 (i : Fin 1) : Bool := fq_1365_list.getD i.1 false
theorem j_1365_force_checked : ObeliskDictionary.evalForce fw_1365 0 fq_1365 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1366_list : List Nat := [0]
def fw_1366 (i : Fin 1) : Nat := fw_1366_list.getD i.1 0
def fq_1366_list : List Bool := [false]
def fq_1366 (i : Fin 1) : Bool := fq_1366_list.getD i.1 false
theorem j_1366_force_checked : ObeliskDictionary.evalForce fw_1366 0 fq_1366 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1367_list : List Nat := [0]
def fw_1367 (i : Fin 1) : Nat := fw_1367_list.getD i.1 0
def fq_1367_list : List Bool := [false]
def fq_1367 (i : Fin 1) : Bool := fq_1367_list.getD i.1 false
theorem j_1367_force_checked : ObeliskDictionary.evalForce fw_1367 0 fq_1367 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1368_list : List Nat := [0]
def fw_1368 (i : Fin 1) : Nat := fw_1368_list.getD i.1 0
def fq_1368_list : List Bool := [false]
def fq_1368 (i : Fin 1) : Bool := fq_1368_list.getD i.1 false
theorem j_1368_force_checked : ObeliskDictionary.evalForce fw_1368 0 fq_1368 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1369_list : List Nat := [0]
def fw_1369 (i : Fin 1) : Nat := fw_1369_list.getD i.1 0
def fq_1369_list : List Bool := [false]
def fq_1369 (i : Fin 1) : Bool := fq_1369_list.getD i.1 false
theorem j_1369_force_checked : ObeliskDictionary.evalForce fw_1369 0 fq_1369 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1370_list : List Nat := [0]
def fw_1370 (i : Fin 1) : Nat := fw_1370_list.getD i.1 0
def fq_1370_list : List Bool := [false]
def fq_1370 (i : Fin 1) : Bool := fq_1370_list.getD i.1 false
theorem j_1370_force_checked : ObeliskDictionary.evalForce fw_1370 0 fq_1370 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1371_list : List Nat := [0]
def fw_1371 (i : Fin 1) : Nat := fw_1371_list.getD i.1 0
def fq_1371_list : List Bool := [false]
def fq_1371 (i : Fin 1) : Bool := fq_1371_list.getD i.1 false
theorem j_1371_force_checked : ObeliskDictionary.evalForce fw_1371 0 fq_1371 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1372_list : List Nat := [0]
def fw_1372 (i : Fin 1) : Nat := fw_1372_list.getD i.1 0
def fq_1372_list : List Bool := [false]
def fq_1372 (i : Fin 1) : Bool := fq_1372_list.getD i.1 false
theorem j_1372_force_checked : ObeliskDictionary.evalForce fw_1372 0 fq_1372 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1373_list : List Nat := [0]
def fw_1373 (i : Fin 1) : Nat := fw_1373_list.getD i.1 0
def fq_1373_list : List Bool := [false]
def fq_1373 (i : Fin 1) : Bool := fq_1373_list.getD i.1 false
theorem j_1373_force_checked : ObeliskDictionary.evalForce fw_1373 0 fq_1373 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1374_list : List Nat := [0]
def fw_1374 (i : Fin 1) : Nat := fw_1374_list.getD i.1 0
def fq_1374_list : List Bool := [false]
def fq_1374 (i : Fin 1) : Bool := fq_1374_list.getD i.1 false
theorem j_1374_force_checked : ObeliskDictionary.evalForce fw_1374 0 fq_1374 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1375_list : List Nat := [0]
def fw_1375 (i : Fin 1) : Nat := fw_1375_list.getD i.1 0
def fq_1375_list : List Bool := [false]
def fq_1375 (i : Fin 1) : Bool := fq_1375_list.getD i.1 false
theorem j_1375_force_checked : ObeliskDictionary.evalForce fw_1375 0 fq_1375 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1376_list : List Nat := [0]
def fw_1376 (i : Fin 1) : Nat := fw_1376_list.getD i.1 0
def fq_1376_list : List Bool := [false]
def fq_1376 (i : Fin 1) : Bool := fq_1376_list.getD i.1 false
theorem j_1376_force_checked : ObeliskDictionary.evalForce fw_1376 0 fq_1376 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1377_list : List Nat := [0]
def fw_1377 (i : Fin 1) : Nat := fw_1377_list.getD i.1 0
def fq_1377_list : List Bool := [false]
def fq_1377 (i : Fin 1) : Bool := fq_1377_list.getD i.1 false
theorem j_1377_force_checked : ObeliskDictionary.evalForce fw_1377 0 fq_1377 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1378_list : List Nat := [0]
def fw_1378 (i : Fin 1) : Nat := fw_1378_list.getD i.1 0
def fq_1378_list : List Bool := [false]
def fq_1378 (i : Fin 1) : Bool := fq_1378_list.getD i.1 false
theorem j_1378_force_checked : ObeliskDictionary.evalForce fw_1378 0 fq_1378 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1379_list : List Nat := [0]
def fw_1379 (i : Fin 1) : Nat := fw_1379_list.getD i.1 0
def fq_1379_list : List Bool := [false]
def fq_1379 (i : Fin 1) : Bool := fq_1379_list.getD i.1 false
theorem j_1379_force_checked : ObeliskDictionary.evalForce fw_1379 0 fq_1379 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1380_list : List Nat := [0]
def fw_1380 (i : Fin 1) : Nat := fw_1380_list.getD i.1 0
def fq_1380_list : List Bool := [false]
def fq_1380 (i : Fin 1) : Bool := fq_1380_list.getD i.1 false
theorem j_1380_force_checked : ObeliskDictionary.evalForce fw_1380 0 fq_1380 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1381_list : List Nat := [0]
def fw_1381 (i : Fin 1) : Nat := fw_1381_list.getD i.1 0
def fq_1381_list : List Bool := [true]
def fq_1381 (i : Fin 1) : Bool := fq_1381_list.getD i.1 false
theorem j_1381_force_checked : ObeliskDictionary.evalForce fw_1381 0 fq_1381 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1382_list : List Nat := [0]
def fw_1382 (i : Fin 1) : Nat := fw_1382_list.getD i.1 0
def fq_1382_list : List Bool := [false]
def fq_1382 (i : Fin 1) : Bool := fq_1382_list.getD i.1 false
theorem j_1382_force_checked : ObeliskDictionary.evalForce fw_1382 0 fq_1382 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1383_list : List Nat := [0]
def fw_1383 (i : Fin 1) : Nat := fw_1383_list.getD i.1 0
def fq_1383_list : List Bool := [false]
def fq_1383 (i : Fin 1) : Bool := fq_1383_list.getD i.1 false
theorem j_1383_force_checked : ObeliskDictionary.evalForce fw_1383 0 fq_1383 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1384_list : List Nat := [0]
def fw_1384 (i : Fin 1) : Nat := fw_1384_list.getD i.1 0
def fq_1384_list : List Bool := [false]
def fq_1384 (i : Fin 1) : Bool := fq_1384_list.getD i.1 false
theorem j_1384_force_checked : ObeliskDictionary.evalForce fw_1384 0 fq_1384 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1385_list : List Nat := [0]
def fw_1385 (i : Fin 1) : Nat := fw_1385_list.getD i.1 0
def fq_1385_list : List Bool := [false]
def fq_1385 (i : Fin 1) : Bool := fq_1385_list.getD i.1 false
theorem j_1385_force_checked : ObeliskDictionary.evalForce fw_1385 0 fq_1385 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1386_list : List Nat := [0]
def fw_1386 (i : Fin 1) : Nat := fw_1386_list.getD i.1 0
def fq_1386_list : List Bool := [false]
def fq_1386 (i : Fin 1) : Bool := fq_1386_list.getD i.1 false
theorem j_1386_force_checked : ObeliskDictionary.evalForce fw_1386 0 fq_1386 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1387_list : List Nat := [0]
def fw_1387 (i : Fin 1) : Nat := fw_1387_list.getD i.1 0
def fq_1387_list : List Bool := [false]
def fq_1387 (i : Fin 1) : Bool := fq_1387_list.getD i.1 false
theorem j_1387_force_checked : ObeliskDictionary.evalForce fw_1387 0 fq_1387 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1388_list : List Nat := [0]
def fw_1388 (i : Fin 1) : Nat := fw_1388_list.getD i.1 0
def fq_1388_list : List Bool := [false]
def fq_1388 (i : Fin 1) : Bool := fq_1388_list.getD i.1 false
theorem j_1388_force_checked : ObeliskDictionary.evalForce fw_1388 0 fq_1388 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1389_list : List Nat := [0]
def fw_1389 (i : Fin 1) : Nat := fw_1389_list.getD i.1 0
def fq_1389_list : List Bool := [false]
def fq_1389 (i : Fin 1) : Bool := fq_1389_list.getD i.1 false
theorem j_1389_force_checked : ObeliskDictionary.evalForce fw_1389 0 fq_1389 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1390_list : List Nat := [0]
def fw_1390 (i : Fin 1) : Nat := fw_1390_list.getD i.1 0
def fq_1390_list : List Bool := [false]
def fq_1390 (i : Fin 1) : Bool := fq_1390_list.getD i.1 false
theorem j_1390_force_checked : ObeliskDictionary.evalForce fw_1390 0 fq_1390 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1391_list : List Nat := [0]
def fw_1391 (i : Fin 1) : Nat := fw_1391_list.getD i.1 0
def fq_1391_list : List Bool := [true]
def fq_1391 (i : Fin 1) : Bool := fq_1391_list.getD i.1 false
theorem j_1391_force_checked : ObeliskDictionary.evalForce fw_1391 0 fq_1391 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1392_list : List Nat := [0]
def fw_1392 (i : Fin 1) : Nat := fw_1392_list.getD i.1 0
def fq_1392_list : List Bool := [false]
def fq_1392 (i : Fin 1) : Bool := fq_1392_list.getD i.1 false
theorem j_1392_force_checked : ObeliskDictionary.evalForce fw_1392 0 fq_1392 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1393_list : List Nat := [0]
def fw_1393 (i : Fin 1) : Nat := fw_1393_list.getD i.1 0
def fq_1393_list : List Bool := [true]
def fq_1393 (i : Fin 1) : Bool := fq_1393_list.getD i.1 false
theorem j_1393_force_checked : ObeliskDictionary.evalForce fw_1393 0 fq_1393 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1394_list : List Nat := [0]
def fw_1394 (i : Fin 1) : Nat := fw_1394_list.getD i.1 0
def fq_1394_list : List Bool := [true]
def fq_1394 (i : Fin 1) : Bool := fq_1394_list.getD i.1 false
theorem j_1394_force_checked : ObeliskDictionary.evalForce fw_1394 0 fq_1394 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1395_list : List Nat := [0]
def fw_1395 (i : Fin 1) : Nat := fw_1395_list.getD i.1 0
def fq_1395_list : List Bool := [true]
def fq_1395 (i : Fin 1) : Bool := fq_1395_list.getD i.1 false
theorem j_1395_force_checked : ObeliskDictionary.evalForce fw_1395 0 fq_1395 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1396_list : List Nat := [0]
def fw_1396 (i : Fin 1) : Nat := fw_1396_list.getD i.1 0
def fq_1396_list : List Bool := [false]
def fq_1396 (i : Fin 1) : Bool := fq_1396_list.getD i.1 false
theorem j_1396_force_checked : ObeliskDictionary.evalForce fw_1396 0 fq_1396 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1397_list : List Nat := [0]
def fw_1397 (i : Fin 1) : Nat := fw_1397_list.getD i.1 0
def fq_1397_list : List Bool := [true]
def fq_1397 (i : Fin 1) : Bool := fq_1397_list.getD i.1 false
theorem j_1397_force_checked : ObeliskDictionary.evalForce fw_1397 0 fq_1397 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1398_list : List Nat := [0]
def fw_1398 (i : Fin 1) : Nat := fw_1398_list.getD i.1 0
def fq_1398_list : List Bool := [true]
def fq_1398 (i : Fin 1) : Bool := fq_1398_list.getD i.1 false
theorem j_1398_force_checked : ObeliskDictionary.evalForce fw_1398 0 fq_1398 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1399_list : List Nat := [0]
def fw_1399 (i : Fin 1) : Nat := fw_1399_list.getD i.1 0
def fq_1399_list : List Bool := [true]
def fq_1399 (i : Fin 1) : Bool := fq_1399_list.getD i.1 false
theorem j_1399_force_checked : ObeliskDictionary.evalForce fw_1399 0 fq_1399 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1400_list : List Nat := [0]
def fw_1400 (i : Fin 1) : Nat := fw_1400_list.getD i.1 0
def fq_1400_list : List Bool := [false]
def fq_1400 (i : Fin 1) : Bool := fq_1400_list.getD i.1 false
theorem j_1400_force_checked : ObeliskDictionary.evalForce fw_1400 0 fq_1400 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1401_list : List Nat := [0]
def fw_1401 (i : Fin 1) : Nat := fw_1401_list.getD i.1 0
def fq_1401_list : List Bool := [false]
def fq_1401 (i : Fin 1) : Bool := fq_1401_list.getD i.1 false
theorem j_1401_force_checked : ObeliskDictionary.evalForce fw_1401 0 fq_1401 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1402_list : List Nat := [0]
def fw_1402 (i : Fin 1) : Nat := fw_1402_list.getD i.1 0
def fq_1402_list : List Bool := [false]
def fq_1402 (i : Fin 1) : Bool := fq_1402_list.getD i.1 false
theorem j_1402_force_checked : ObeliskDictionary.evalForce fw_1402 0 fq_1402 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1403_list : List Nat := [0]
def fw_1403 (i : Fin 1) : Nat := fw_1403_list.getD i.1 0
def fq_1403_list : List Bool := [false]
def fq_1403 (i : Fin 1) : Bool := fq_1403_list.getD i.1 false
theorem j_1403_force_checked : ObeliskDictionary.evalForce fw_1403 0 fq_1403 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1404_list : List Nat := [0]
def fw_1404 (i : Fin 1) : Nat := fw_1404_list.getD i.1 0
def fq_1404_list : List Bool := [true]
def fq_1404 (i : Fin 1) : Bool := fq_1404_list.getD i.1 false
theorem j_1404_force_checked : ObeliskDictionary.evalForce fw_1404 0 fq_1404 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1405_list : List Nat := [0]
def fw_1405 (i : Fin 1) : Nat := fw_1405_list.getD i.1 0
def fq_1405_list : List Bool := [true]
def fq_1405 (i : Fin 1) : Bool := fq_1405_list.getD i.1 false
theorem j_1405_force_checked : ObeliskDictionary.evalForce fw_1405 0 fq_1405 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1406_list : List Nat := [0]
def fw_1406 (i : Fin 1) : Nat := fw_1406_list.getD i.1 0
def fq_1406_list : List Bool := [false]
def fq_1406 (i : Fin 1) : Bool := fq_1406_list.getD i.1 false
theorem j_1406_force_checked : ObeliskDictionary.evalForce fw_1406 0 fq_1406 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1407_list : List Nat := [0]
def fw_1407 (i : Fin 1) : Nat := fw_1407_list.getD i.1 0
def fq_1407_list : List Bool := [false]
def fq_1407 (i : Fin 1) : Bool := fq_1407_list.getD i.1 false
theorem j_1407_force_checked : ObeliskDictionary.evalForce fw_1407 0 fq_1407 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1408_list : List Nat := [0]
def fw_1408 (i : Fin 1) : Nat := fw_1408_list.getD i.1 0
def fq_1408_list : List Bool := [false]
def fq_1408 (i : Fin 1) : Bool := fq_1408_list.getD i.1 false
theorem j_1408_force_checked : ObeliskDictionary.evalForce fw_1408 0 fq_1408 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1409_list : List Nat := [0]
def fw_1409 (i : Fin 1) : Nat := fw_1409_list.getD i.1 0
def fq_1409_list : List Bool := [false]
def fq_1409 (i : Fin 1) : Bool := fq_1409_list.getD i.1 false
theorem j_1409_force_checked : ObeliskDictionary.evalForce fw_1409 0 fq_1409 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1410_list : List Nat := [0]
def fw_1410 (i : Fin 1) : Nat := fw_1410_list.getD i.1 0
def fq_1410_list : List Bool := [false]
def fq_1410 (i : Fin 1) : Bool := fq_1410_list.getD i.1 false
theorem j_1410_force_checked : ObeliskDictionary.evalForce fw_1410 0 fq_1410 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1411_list : List Nat := [0]
def fw_1411 (i : Fin 1) : Nat := fw_1411_list.getD i.1 0
def fq_1411_list : List Bool := [false]
def fq_1411 (i : Fin 1) : Bool := fq_1411_list.getD i.1 false
theorem j_1411_force_checked : ObeliskDictionary.evalForce fw_1411 0 fq_1411 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1412_list : List Nat := [0]
def fw_1412 (i : Fin 1) : Nat := fw_1412_list.getD i.1 0
def fq_1412_list : List Bool := [false]
def fq_1412 (i : Fin 1) : Bool := fq_1412_list.getD i.1 false
theorem j_1412_force_checked : ObeliskDictionary.evalForce fw_1412 0 fq_1412 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1413_list : List Nat := [0]
def fw_1413 (i : Fin 1) : Nat := fw_1413_list.getD i.1 0
def fq_1413_list : List Bool := [false]
def fq_1413 (i : Fin 1) : Bool := fq_1413_list.getD i.1 false
theorem j_1413_force_checked : ObeliskDictionary.evalForce fw_1413 0 fq_1413 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1414_list : List Nat := [0]
def fw_1414 (i : Fin 1) : Nat := fw_1414_list.getD i.1 0
def fq_1414_list : List Bool := [false]
def fq_1414 (i : Fin 1) : Bool := fq_1414_list.getD i.1 false
theorem j_1414_force_checked : ObeliskDictionary.evalForce fw_1414 0 fq_1414 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1415_list : List Nat := [0]
def fw_1415 (i : Fin 1) : Nat := fw_1415_list.getD i.1 0
def fq_1415_list : List Bool := [false]
def fq_1415 (i : Fin 1) : Bool := fq_1415_list.getD i.1 false
theorem j_1415_force_checked : ObeliskDictionary.evalForce fw_1415 0 fq_1415 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1416_list : List Nat := [0]
def fw_1416 (i : Fin 1) : Nat := fw_1416_list.getD i.1 0
def fq_1416_list : List Bool := [false]
def fq_1416 (i : Fin 1) : Bool := fq_1416_list.getD i.1 false
theorem j_1416_force_checked : ObeliskDictionary.evalForce fw_1416 0 fq_1416 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1417_list : List Nat := [0]
def fw_1417 (i : Fin 1) : Nat := fw_1417_list.getD i.1 0
def fq_1417_list : List Bool := [true]
def fq_1417 (i : Fin 1) : Bool := fq_1417_list.getD i.1 false
theorem j_1417_force_checked : ObeliskDictionary.evalForce fw_1417 0 fq_1417 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1418_list : List Nat := [0]
def fw_1418 (i : Fin 1) : Nat := fw_1418_list.getD i.1 0
def fq_1418_list : List Bool := [true]
def fq_1418 (i : Fin 1) : Bool := fq_1418_list.getD i.1 false
theorem j_1418_force_checked : ObeliskDictionary.evalForce fw_1418 0 fq_1418 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1419_list : List Nat := [0]
def fw_1419 (i : Fin 1) : Nat := fw_1419_list.getD i.1 0
def fq_1419_list : List Bool := [false]
def fq_1419 (i : Fin 1) : Bool := fq_1419_list.getD i.1 false
theorem j_1419_force_checked : ObeliskDictionary.evalForce fw_1419 0 fq_1419 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1420_list : List Nat := [0]
def fw_1420 (i : Fin 1) : Nat := fw_1420_list.getD i.1 0
def fq_1420_list : List Bool := [false]
def fq_1420 (i : Fin 1) : Bool := fq_1420_list.getD i.1 false
theorem j_1420_force_checked : ObeliskDictionary.evalForce fw_1420 0 fq_1420 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1421_list : List Nat := [0]
def fw_1421 (i : Fin 1) : Nat := fw_1421_list.getD i.1 0
def fq_1421_list : List Bool := [false]
def fq_1421 (i : Fin 1) : Bool := fq_1421_list.getD i.1 false
theorem j_1421_force_checked : ObeliskDictionary.evalForce fw_1421 0 fq_1421 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1422_list : List Nat := [0]
def fw_1422 (i : Fin 1) : Nat := fw_1422_list.getD i.1 0
def fq_1422_list : List Bool := [false]
def fq_1422 (i : Fin 1) : Bool := fq_1422_list.getD i.1 false
theorem j_1422_force_checked : ObeliskDictionary.evalForce fw_1422 0 fq_1422 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1423_list : List Nat := [0]
def fw_1423 (i : Fin 1) : Nat := fw_1423_list.getD i.1 0
def fq_1423_list : List Bool := [false]
def fq_1423 (i : Fin 1) : Bool := fq_1423_list.getD i.1 false
theorem j_1423_force_checked : ObeliskDictionary.evalForce fw_1423 0 fq_1423 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1424_list : List Nat := [0]
def fw_1424 (i : Fin 1) : Nat := fw_1424_list.getD i.1 0
def fq_1424_list : List Bool := [false]
def fq_1424 (i : Fin 1) : Bool := fq_1424_list.getD i.1 false
theorem j_1424_force_checked : ObeliskDictionary.evalForce fw_1424 0 fq_1424 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1425_list : List Nat := [0]
def fw_1425 (i : Fin 1) : Nat := fw_1425_list.getD i.1 0
def fq_1425_list : List Bool := [false]
def fq_1425 (i : Fin 1) : Bool := fq_1425_list.getD i.1 false
theorem j_1425_force_checked : ObeliskDictionary.evalForce fw_1425 0 fq_1425 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1426_list : List Nat := [0]
def fw_1426 (i : Fin 1) : Nat := fw_1426_list.getD i.1 0
def fq_1426_list : List Bool := [false]
def fq_1426 (i : Fin 1) : Bool := fq_1426_list.getD i.1 false
theorem j_1426_force_checked : ObeliskDictionary.evalForce fw_1426 0 fq_1426 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1427_list : List Nat := [0]
def fw_1427 (i : Fin 1) : Nat := fw_1427_list.getD i.1 0
def fq_1427_list : List Bool := [false]
def fq_1427 (i : Fin 1) : Bool := fq_1427_list.getD i.1 false
theorem j_1427_force_checked : ObeliskDictionary.evalForce fw_1427 0 fq_1427 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1428_list : List Nat := [0]
def fw_1428 (i : Fin 1) : Nat := fw_1428_list.getD i.1 0
def fq_1428_list : List Bool := [false]
def fq_1428 (i : Fin 1) : Bool := fq_1428_list.getD i.1 false
theorem j_1428_force_checked : ObeliskDictionary.evalForce fw_1428 0 fq_1428 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1429_list : List Nat := [0]
def fw_1429 (i : Fin 1) : Nat := fw_1429_list.getD i.1 0
def fq_1429_list : List Bool := [true]
def fq_1429 (i : Fin 1) : Bool := fq_1429_list.getD i.1 false
theorem j_1429_force_checked : ObeliskDictionary.evalForce fw_1429 0 fq_1429 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1430_list : List Nat := [0]
def fw_1430 (i : Fin 1) : Nat := fw_1430_list.getD i.1 0
def fq_1430_list : List Bool := [false]
def fq_1430 (i : Fin 1) : Bool := fq_1430_list.getD i.1 false
theorem j_1430_force_checked : ObeliskDictionary.evalForce fw_1430 0 fq_1430 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1431_list : List Nat := [0]
def fw_1431 (i : Fin 1) : Nat := fw_1431_list.getD i.1 0
def fq_1431_list : List Bool := [true]
def fq_1431 (i : Fin 1) : Bool := fq_1431_list.getD i.1 false
theorem j_1431_force_checked : ObeliskDictionary.evalForce fw_1431 0 fq_1431 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1432_list : List Nat := [0]
def fw_1432 (i : Fin 1) : Nat := fw_1432_list.getD i.1 0
def fq_1432_list : List Bool := [false]
def fq_1432 (i : Fin 1) : Bool := fq_1432_list.getD i.1 false
theorem j_1432_force_checked : ObeliskDictionary.evalForce fw_1432 0 fq_1432 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1433_list : List Nat := [0]
def fw_1433 (i : Fin 1) : Nat := fw_1433_list.getD i.1 0
def fq_1433_list : List Bool := [false]
def fq_1433 (i : Fin 1) : Bool := fq_1433_list.getD i.1 false
theorem j_1433_force_checked : ObeliskDictionary.evalForce fw_1433 0 fq_1433 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1434_list : List Nat := [0]
def fw_1434 (i : Fin 1) : Nat := fw_1434_list.getD i.1 0
def fq_1434_list : List Bool := [false]
def fq_1434 (i : Fin 1) : Bool := fq_1434_list.getD i.1 false
theorem j_1434_force_checked : ObeliskDictionary.evalForce fw_1434 0 fq_1434 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1435_list : List Nat := [0]
def fw_1435 (i : Fin 1) : Nat := fw_1435_list.getD i.1 0
def fq_1435_list : List Bool := [false]
def fq_1435 (i : Fin 1) : Bool := fq_1435_list.getD i.1 false
theorem j_1435_force_checked : ObeliskDictionary.evalForce fw_1435 0 fq_1435 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1436_list : List Nat := [0]
def fw_1436 (i : Fin 1) : Nat := fw_1436_list.getD i.1 0
def fq_1436_list : List Bool := [false]
def fq_1436 (i : Fin 1) : Bool := fq_1436_list.getD i.1 false
theorem j_1436_force_checked : ObeliskDictionary.evalForce fw_1436 0 fq_1436 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1437_list : List Nat := [0]
def fw_1437 (i : Fin 1) : Nat := fw_1437_list.getD i.1 0
def fq_1437_list : List Bool := [false]
def fq_1437 (i : Fin 1) : Bool := fq_1437_list.getD i.1 false
theorem j_1437_force_checked : ObeliskDictionary.evalForce fw_1437 0 fq_1437 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1438_list : List Nat := [0]
def fw_1438 (i : Fin 1) : Nat := fw_1438_list.getD i.1 0
def fq_1438_list : List Bool := [false]
def fq_1438 (i : Fin 1) : Bool := fq_1438_list.getD i.1 false
theorem j_1438_force_checked : ObeliskDictionary.evalForce fw_1438 0 fq_1438 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1439_list : List Nat := [0]
def fw_1439 (i : Fin 1) : Nat := fw_1439_list.getD i.1 0
def fq_1439_list : List Bool := [false]
def fq_1439 (i : Fin 1) : Bool := fq_1439_list.getD i.1 false
theorem j_1439_force_checked : ObeliskDictionary.evalForce fw_1439 0 fq_1439 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1440_list : List Nat := [0]
def fw_1440 (i : Fin 1) : Nat := fw_1440_list.getD i.1 0
def fq_1440_list : List Bool := [false]
def fq_1440 (i : Fin 1) : Bool := fq_1440_list.getD i.1 false
theorem j_1440_force_checked : ObeliskDictionary.evalForce fw_1440 0 fq_1440 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1441_list : List Nat := [0]
def fw_1441 (i : Fin 1) : Nat := fw_1441_list.getD i.1 0
def fq_1441_list : List Bool := [false]
def fq_1441 (i : Fin 1) : Bool := fq_1441_list.getD i.1 false
theorem j_1441_force_checked : ObeliskDictionary.evalForce fw_1441 0 fq_1441 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1442_list : List Nat := [0]
def fw_1442 (i : Fin 1) : Nat := fw_1442_list.getD i.1 0
def fq_1442_list : List Bool := [true]
def fq_1442 (i : Fin 1) : Bool := fq_1442_list.getD i.1 false
theorem j_1442_force_checked : ObeliskDictionary.evalForce fw_1442 0 fq_1442 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1443_list : List Nat := [0]
def fw_1443 (i : Fin 1) : Nat := fw_1443_list.getD i.1 0
def fq_1443_list : List Bool := [false]
def fq_1443 (i : Fin 1) : Bool := fq_1443_list.getD i.1 false
theorem j_1443_force_checked : ObeliskDictionary.evalForce fw_1443 0 fq_1443 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1444_list : List Nat := [0]
def fw_1444 (i : Fin 1) : Nat := fw_1444_list.getD i.1 0
def fq_1444_list : List Bool := [false]
def fq_1444 (i : Fin 1) : Bool := fq_1444_list.getD i.1 false
theorem j_1444_force_checked : ObeliskDictionary.evalForce fw_1444 0 fq_1444 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1445_list : List Nat := [0]
def fw_1445 (i : Fin 1) : Nat := fw_1445_list.getD i.1 0
def fq_1445_list : List Bool := [false]
def fq_1445 (i : Fin 1) : Bool := fq_1445_list.getD i.1 false
theorem j_1445_force_checked : ObeliskDictionary.evalForce fw_1445 0 fq_1445 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1446_list : List Nat := [0]
def fw_1446 (i : Fin 1) : Nat := fw_1446_list.getD i.1 0
def fq_1446_list : List Bool := [false]
def fq_1446 (i : Fin 1) : Bool := fq_1446_list.getD i.1 false
theorem j_1446_force_checked : ObeliskDictionary.evalForce fw_1446 0 fq_1446 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1447_list : List Nat := [0]
def fw_1447 (i : Fin 1) : Nat := fw_1447_list.getD i.1 0
def fq_1447_list : List Bool := [false]
def fq_1447 (i : Fin 1) : Bool := fq_1447_list.getD i.1 false
theorem j_1447_force_checked : ObeliskDictionary.evalForce fw_1447 0 fq_1447 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1448_list : List Nat := [0]
def fw_1448 (i : Fin 1) : Nat := fw_1448_list.getD i.1 0
def fq_1448_list : List Bool := [false]
def fq_1448 (i : Fin 1) : Bool := fq_1448_list.getD i.1 false
theorem j_1448_force_checked : ObeliskDictionary.evalForce fw_1448 0 fq_1448 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1449_list : List Nat := [0]
def fw_1449 (i : Fin 1) : Nat := fw_1449_list.getD i.1 0
def fq_1449_list : List Bool := [false]
def fq_1449 (i : Fin 1) : Bool := fq_1449_list.getD i.1 false
theorem j_1449_force_checked : ObeliskDictionary.evalForce fw_1449 0 fq_1449 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1450_list : List Nat := [0]
def fw_1450 (i : Fin 1) : Nat := fw_1450_list.getD i.1 0
def fq_1450_list : List Bool := [false]
def fq_1450 (i : Fin 1) : Bool := fq_1450_list.getD i.1 false
theorem j_1450_force_checked : ObeliskDictionary.evalForce fw_1450 0 fq_1450 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1451_list : List Nat := [0]
def fw_1451 (i : Fin 1) : Nat := fw_1451_list.getD i.1 0
def fq_1451_list : List Bool := [false]
def fq_1451 (i : Fin 1) : Bool := fq_1451_list.getD i.1 false
theorem j_1451_force_checked : ObeliskDictionary.evalForce fw_1451 0 fq_1451 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1452_list : List Nat := [0]
def fw_1452 (i : Fin 1) : Nat := fw_1452_list.getD i.1 0
def fq_1452_list : List Bool := [true]
def fq_1452 (i : Fin 1) : Bool := fq_1452_list.getD i.1 false
theorem j_1452_force_checked : ObeliskDictionary.evalForce fw_1452 0 fq_1452 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1453_list : List Nat := [0]
def fw_1453 (i : Fin 1) : Nat := fw_1453_list.getD i.1 0
def fq_1453_list : List Bool := [false]
def fq_1453 (i : Fin 1) : Bool := fq_1453_list.getD i.1 false
theorem j_1453_force_checked : ObeliskDictionary.evalForce fw_1453 0 fq_1453 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1454_list : List Nat := [0]
def fw_1454 (i : Fin 1) : Nat := fw_1454_list.getD i.1 0
def fq_1454_list : List Bool := [true]
def fq_1454 (i : Fin 1) : Bool := fq_1454_list.getD i.1 false
theorem j_1454_force_checked : ObeliskDictionary.evalForce fw_1454 0 fq_1454 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1455_list : List Nat := [0]
def fw_1455 (i : Fin 1) : Nat := fw_1455_list.getD i.1 0
def fq_1455_list : List Bool := [false]
def fq_1455 (i : Fin 1) : Bool := fq_1455_list.getD i.1 false
theorem j_1455_force_checked : ObeliskDictionary.evalForce fw_1455 0 fq_1455 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1456_list : List Nat := [0]
def fw_1456 (i : Fin 1) : Nat := fw_1456_list.getD i.1 0
def fq_1456_list : List Bool := [false]
def fq_1456 (i : Fin 1) : Bool := fq_1456_list.getD i.1 false
theorem j_1456_force_checked : ObeliskDictionary.evalForce fw_1456 0 fq_1456 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1457_list : List Nat := [0]
def fw_1457 (i : Fin 1) : Nat := fw_1457_list.getD i.1 0
def fq_1457_list : List Bool := [false]
def fq_1457 (i : Fin 1) : Bool := fq_1457_list.getD i.1 false
theorem j_1457_force_checked : ObeliskDictionary.evalForce fw_1457 0 fq_1457 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1458_list : List Nat := [0]
def fw_1458 (i : Fin 1) : Nat := fw_1458_list.getD i.1 0
def fq_1458_list : List Bool := [false]
def fq_1458 (i : Fin 1) : Bool := fq_1458_list.getD i.1 false
theorem j_1458_force_checked : ObeliskDictionary.evalForce fw_1458 0 fq_1458 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1459_list : List Nat := [0]
def fw_1459 (i : Fin 1) : Nat := fw_1459_list.getD i.1 0
def fq_1459_list : List Bool := [false]
def fq_1459 (i : Fin 1) : Bool := fq_1459_list.getD i.1 false
theorem j_1459_force_checked : ObeliskDictionary.evalForce fw_1459 0 fq_1459 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1460_list : List Nat := [0]
def fw_1460 (i : Fin 1) : Nat := fw_1460_list.getD i.1 0
def fq_1460_list : List Bool := [false]
def fq_1460 (i : Fin 1) : Bool := fq_1460_list.getD i.1 false
theorem j_1460_force_checked : ObeliskDictionary.evalForce fw_1460 0 fq_1460 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1461_list : List Nat := [0]
def fw_1461 (i : Fin 1) : Nat := fw_1461_list.getD i.1 0
def fq_1461_list : List Bool := [false]
def fq_1461 (i : Fin 1) : Bool := fq_1461_list.getD i.1 false
theorem j_1461_force_checked : ObeliskDictionary.evalForce fw_1461 0 fq_1461 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1462_list : List Nat := [0]
def fw_1462 (i : Fin 1) : Nat := fw_1462_list.getD i.1 0
def fq_1462_list : List Bool := [false]
def fq_1462 (i : Fin 1) : Bool := fq_1462_list.getD i.1 false
theorem j_1462_force_checked : ObeliskDictionary.evalForce fw_1462 0 fq_1462 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1463_list : List Nat := [0]
def fw_1463 (i : Fin 1) : Nat := fw_1463_list.getD i.1 0
def fq_1463_list : List Bool := [false]
def fq_1463 (i : Fin 1) : Bool := fq_1463_list.getD i.1 false
theorem j_1463_force_checked : ObeliskDictionary.evalForce fw_1463 0 fq_1463 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1464_list : List Nat := [0]
def fw_1464 (i : Fin 1) : Nat := fw_1464_list.getD i.1 0
def fq_1464_list : List Bool := [false]
def fq_1464 (i : Fin 1) : Bool := fq_1464_list.getD i.1 false
theorem j_1464_force_checked : ObeliskDictionary.evalForce fw_1464 0 fq_1464 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1465_list : List Nat := [0]
def fw_1465 (i : Fin 1) : Nat := fw_1465_list.getD i.1 0
def fq_1465_list : List Bool := [true]
def fq_1465 (i : Fin 1) : Bool := fq_1465_list.getD i.1 false
theorem j_1465_force_checked : ObeliskDictionary.evalForce fw_1465 0 fq_1465 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1466_list : List Nat := [0]
def fw_1466 (i : Fin 1) : Nat := fw_1466_list.getD i.1 0
def fq_1466_list : List Bool := [false]
def fq_1466 (i : Fin 1) : Bool := fq_1466_list.getD i.1 false
theorem j_1466_force_checked : ObeliskDictionary.evalForce fw_1466 0 fq_1466 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1467_list : List Nat := [0]
def fw_1467 (i : Fin 1) : Nat := fw_1467_list.getD i.1 0
def fq_1467_list : List Bool := [false]
def fq_1467 (i : Fin 1) : Bool := fq_1467_list.getD i.1 false
theorem j_1467_force_checked : ObeliskDictionary.evalForce fw_1467 0 fq_1467 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1468_list : List Nat := [0]
def fw_1468 (i : Fin 1) : Nat := fw_1468_list.getD i.1 0
def fq_1468_list : List Bool := [false]
def fq_1468 (i : Fin 1) : Bool := fq_1468_list.getD i.1 false
theorem j_1468_force_checked : ObeliskDictionary.evalForce fw_1468 0 fq_1468 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1469_list : List Nat := [0]
def fw_1469 (i : Fin 1) : Nat := fw_1469_list.getD i.1 0
def fq_1469_list : List Bool := [false]
def fq_1469 (i : Fin 1) : Bool := fq_1469_list.getD i.1 false
theorem j_1469_force_checked : ObeliskDictionary.evalForce fw_1469 0 fq_1469 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1470_list : List Nat := [0]
def fw_1470 (i : Fin 1) : Nat := fw_1470_list.getD i.1 0
def fq_1470_list : List Bool := [false]
def fq_1470 (i : Fin 1) : Bool := fq_1470_list.getD i.1 false
theorem j_1470_force_checked : ObeliskDictionary.evalForce fw_1470 0 fq_1470 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1471_list : List Nat := [0]
def fw_1471 (i : Fin 1) : Nat := fw_1471_list.getD i.1 0
def fq_1471_list : List Bool := [false]
def fq_1471 (i : Fin 1) : Bool := fq_1471_list.getD i.1 false
theorem j_1471_force_checked : ObeliskDictionary.evalForce fw_1471 0 fq_1471 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1472_list : List Nat := [0]
def fw_1472 (i : Fin 1) : Nat := fw_1472_list.getD i.1 0
def fq_1472_list : List Bool := [false]
def fq_1472 (i : Fin 1) : Bool := fq_1472_list.getD i.1 false
theorem j_1472_force_checked : ObeliskDictionary.evalForce fw_1472 0 fq_1472 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1473_list : List Nat := [0]
def fw_1473 (i : Fin 1) : Nat := fw_1473_list.getD i.1 0
def fq_1473_list : List Bool := [false]
def fq_1473 (i : Fin 1) : Bool := fq_1473_list.getD i.1 false
theorem j_1473_force_checked : ObeliskDictionary.evalForce fw_1473 0 fq_1473 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1474_list : List Nat := [0]
def fw_1474 (i : Fin 1) : Nat := fw_1474_list.getD i.1 0
def fq_1474_list : List Bool := [false]
def fq_1474 (i : Fin 1) : Bool := fq_1474_list.getD i.1 false
theorem j_1474_force_checked : ObeliskDictionary.evalForce fw_1474 0 fq_1474 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1475_list : List Nat := [0]
def fw_1475 (i : Fin 1) : Nat := fw_1475_list.getD i.1 0
def fq_1475_list : List Bool := [false]
def fq_1475 (i : Fin 1) : Bool := fq_1475_list.getD i.1 false
theorem j_1475_force_checked : ObeliskDictionary.evalForce fw_1475 0 fq_1475 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1476_list : List Nat := [0]
def fw_1476 (i : Fin 1) : Nat := fw_1476_list.getD i.1 0
def fq_1476_list : List Bool := [false]
def fq_1476 (i : Fin 1) : Bool := fq_1476_list.getD i.1 false
theorem j_1476_force_checked : ObeliskDictionary.evalForce fw_1476 0 fq_1476 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1477_list : List Nat := [0]
def fw_1477 (i : Fin 1) : Nat := fw_1477_list.getD i.1 0
def fq_1477_list : List Bool := [false]
def fq_1477 (i : Fin 1) : Bool := fq_1477_list.getD i.1 false
theorem j_1477_force_checked : ObeliskDictionary.evalForce fw_1477 0 fq_1477 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1478_list : List Nat := [0]
def fw_1478 (i : Fin 1) : Nat := fw_1478_list.getD i.1 0
def fq_1478_list : List Bool := [true]
def fq_1478 (i : Fin 1) : Bool := fq_1478_list.getD i.1 false
theorem j_1478_force_checked : ObeliskDictionary.evalForce fw_1478 0 fq_1478 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1479_list : List Nat := [0]
def fw_1479 (i : Fin 1) : Nat := fw_1479_list.getD i.1 0
def fq_1479_list : List Bool := [false]
def fq_1479 (i : Fin 1) : Bool := fq_1479_list.getD i.1 false
theorem j_1479_force_checked : ObeliskDictionary.evalForce fw_1479 0 fq_1479 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1480_list : List Nat := [0]
def fw_1480 (i : Fin 1) : Nat := fw_1480_list.getD i.1 0
def fq_1480_list : List Bool := [true]
def fq_1480 (i : Fin 1) : Bool := fq_1480_list.getD i.1 false
theorem j_1480_force_checked : ObeliskDictionary.evalForce fw_1480 0 fq_1480 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1481_list : List Nat := [0]
def fw_1481 (i : Fin 1) : Nat := fw_1481_list.getD i.1 0
def fq_1481_list : List Bool := [false]
def fq_1481 (i : Fin 1) : Bool := fq_1481_list.getD i.1 false
theorem j_1481_force_checked : ObeliskDictionary.evalForce fw_1481 0 fq_1481 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1482_list : List Nat := [0]
def fw_1482 (i : Fin 1) : Nat := fw_1482_list.getD i.1 0
def fq_1482_list : List Bool := [false]
def fq_1482 (i : Fin 1) : Bool := fq_1482_list.getD i.1 false
theorem j_1482_force_checked : ObeliskDictionary.evalForce fw_1482 0 fq_1482 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1483_list : List Nat := [0]
def fw_1483 (i : Fin 1) : Nat := fw_1483_list.getD i.1 0
def fq_1483_list : List Bool := [false]
def fq_1483 (i : Fin 1) : Bool := fq_1483_list.getD i.1 false
theorem j_1483_force_checked : ObeliskDictionary.evalForce fw_1483 0 fq_1483 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1484_list : List Nat := [0]
def fw_1484 (i : Fin 1) : Nat := fw_1484_list.getD i.1 0
def fq_1484_list : List Bool := [false]
def fq_1484 (i : Fin 1) : Bool := fq_1484_list.getD i.1 false
theorem j_1484_force_checked : ObeliskDictionary.evalForce fw_1484 0 fq_1484 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1485_list : List Nat := [0]
def fw_1485 (i : Fin 1) : Nat := fw_1485_list.getD i.1 0
def fq_1485_list : List Bool := [false]
def fq_1485 (i : Fin 1) : Bool := fq_1485_list.getD i.1 false
theorem j_1485_force_checked : ObeliskDictionary.evalForce fw_1485 0 fq_1485 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1486_list : List Nat := [0]
def fw_1486 (i : Fin 1) : Nat := fw_1486_list.getD i.1 0
def fq_1486_list : List Bool := [false]
def fq_1486 (i : Fin 1) : Bool := fq_1486_list.getD i.1 false
theorem j_1486_force_checked : ObeliskDictionary.evalForce fw_1486 0 fq_1486 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1487_list : List Nat := [0]
def fw_1487 (i : Fin 1) : Nat := fw_1487_list.getD i.1 0
def fq_1487_list : List Bool := [false]
def fq_1487 (i : Fin 1) : Bool := fq_1487_list.getD i.1 false
theorem j_1487_force_checked : ObeliskDictionary.evalForce fw_1487 0 fq_1487 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1488_list : List Nat := [0]
def fw_1488 (i : Fin 1) : Nat := fw_1488_list.getD i.1 0
def fq_1488_list : List Bool := [false]
def fq_1488 (i : Fin 1) : Bool := fq_1488_list.getD i.1 false
theorem j_1488_force_checked : ObeliskDictionary.evalForce fw_1488 0 fq_1488 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1489_list : List Nat := [0]
def fw_1489 (i : Fin 1) : Nat := fw_1489_list.getD i.1 0
def fq_1489_list : List Bool := [false]
def fq_1489 (i : Fin 1) : Bool := fq_1489_list.getD i.1 false
theorem j_1489_force_checked : ObeliskDictionary.evalForce fw_1489 0 fq_1489 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1490_list : List Nat := [0]
def fw_1490 (i : Fin 1) : Nat := fw_1490_list.getD i.1 0
def fq_1490_list : List Bool := [false]
def fq_1490 (i : Fin 1) : Bool := fq_1490_list.getD i.1 false
theorem j_1490_force_checked : ObeliskDictionary.evalForce fw_1490 0 fq_1490 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1491_list : List Nat := [0]
def fw_1491 (i : Fin 1) : Nat := fw_1491_list.getD i.1 0
def fq_1491_list : List Bool := [true]
def fq_1491 (i : Fin 1) : Bool := fq_1491_list.getD i.1 false
theorem j_1491_force_checked : ObeliskDictionary.evalForce fw_1491 0 fq_1491 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1492_list : List Nat := [0]
def fw_1492 (i : Fin 1) : Nat := fw_1492_list.getD i.1 0
def fq_1492_list : List Bool := [false]
def fq_1492 (i : Fin 1) : Bool := fq_1492_list.getD i.1 false
theorem j_1492_force_checked : ObeliskDictionary.evalForce fw_1492 0 fq_1492 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1493_list : List Nat := [0]
def fw_1493 (i : Fin 1) : Nat := fw_1493_list.getD i.1 0
def fq_1493_list : List Bool := [true]
def fq_1493 (i : Fin 1) : Bool := fq_1493_list.getD i.1 false
theorem j_1493_force_checked : ObeliskDictionary.evalForce fw_1493 0 fq_1493 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1494_list : List Nat := [0]
def fw_1494 (i : Fin 1) : Nat := fw_1494_list.getD i.1 0
def fq_1494_list : List Bool := [false]
def fq_1494 (i : Fin 1) : Bool := fq_1494_list.getD i.1 false
theorem j_1494_force_checked : ObeliskDictionary.evalForce fw_1494 0 fq_1494 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1495_list : List Nat := [0]
def fw_1495 (i : Fin 1) : Nat := fw_1495_list.getD i.1 0
def fq_1495_list : List Bool := [false]
def fq_1495 (i : Fin 1) : Bool := fq_1495_list.getD i.1 false
theorem j_1495_force_checked : ObeliskDictionary.evalForce fw_1495 0 fq_1495 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1496_list : List Nat := [0]
def fw_1496 (i : Fin 1) : Nat := fw_1496_list.getD i.1 0
def fq_1496_list : List Bool := [false]
def fq_1496 (i : Fin 1) : Bool := fq_1496_list.getD i.1 false
theorem j_1496_force_checked : ObeliskDictionary.evalForce fw_1496 0 fq_1496 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1497_list : List Nat := [0]
def fw_1497 (i : Fin 1) : Nat := fw_1497_list.getD i.1 0
def fq_1497_list : List Bool := [false]
def fq_1497 (i : Fin 1) : Bool := fq_1497_list.getD i.1 false
theorem j_1497_force_checked : ObeliskDictionary.evalForce fw_1497 0 fq_1497 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1498_list : List Nat := [0]
def fw_1498 (i : Fin 1) : Nat := fw_1498_list.getD i.1 0
def fq_1498_list : List Bool := [false]
def fq_1498 (i : Fin 1) : Bool := fq_1498_list.getD i.1 false
theorem j_1498_force_checked : ObeliskDictionary.evalForce fw_1498 0 fq_1498 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1499_list : List Nat := [0]
def fw_1499 (i : Fin 1) : Nat := fw_1499_list.getD i.1 0
def fq_1499_list : List Bool := [false]
def fq_1499 (i : Fin 1) : Bool := fq_1499_list.getD i.1 false
theorem j_1499_force_checked : ObeliskDictionary.evalForce fw_1499 0 fq_1499 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1500_list : List Nat := [0]
def fw_1500 (i : Fin 1) : Nat := fw_1500_list.getD i.1 0
def fq_1500_list : List Bool := [false]
def fq_1500 (i : Fin 1) : Bool := fq_1500_list.getD i.1 false
theorem j_1500_force_checked : ObeliskDictionary.evalForce fw_1500 0 fq_1500 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1501_list : List Nat := [0]
def fw_1501 (i : Fin 1) : Nat := fw_1501_list.getD i.1 0
def fq_1501_list : List Bool := [false]
def fq_1501 (i : Fin 1) : Bool := fq_1501_list.getD i.1 false
theorem j_1501_force_checked : ObeliskDictionary.evalForce fw_1501 0 fq_1501 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1502_list : List Nat := [0]
def fw_1502 (i : Fin 1) : Nat := fw_1502_list.getD i.1 0
def fq_1502_list : List Bool := [false]
def fq_1502 (i : Fin 1) : Bool := fq_1502_list.getD i.1 false
theorem j_1502_force_checked : ObeliskDictionary.evalForce fw_1502 0 fq_1502 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1503_list : List Nat := [0]
def fw_1503 (i : Fin 1) : Nat := fw_1503_list.getD i.1 0
def fq_1503_list : List Bool := [false]
def fq_1503 (i : Fin 1) : Bool := fq_1503_list.getD i.1 false
theorem j_1503_force_checked : ObeliskDictionary.evalForce fw_1503 0 fq_1503 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1504_list : List Nat := [0]
def fw_1504 (i : Fin 1) : Nat := fw_1504_list.getD i.1 0
def fq_1504_list : List Bool := [true]
def fq_1504 (i : Fin 1) : Bool := fq_1504_list.getD i.1 false
theorem j_1504_force_checked : ObeliskDictionary.evalForce fw_1504 0 fq_1504 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1505_list : List Nat := [0]
def fw_1505 (i : Fin 1) : Nat := fw_1505_list.getD i.1 0
def fq_1505_list : List Bool := [false]
def fq_1505 (i : Fin 1) : Bool := fq_1505_list.getD i.1 false
theorem j_1505_force_checked : ObeliskDictionary.evalForce fw_1505 0 fq_1505 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1506_list : List Nat := [0]
def fw_1506 (i : Fin 1) : Nat := fw_1506_list.getD i.1 0
def fq_1506_list : List Bool := [false]
def fq_1506 (i : Fin 1) : Bool := fq_1506_list.getD i.1 false
theorem j_1506_force_checked : ObeliskDictionary.evalForce fw_1506 0 fq_1506 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1507_list : List Nat := [0]
def fw_1507 (i : Fin 1) : Nat := fw_1507_list.getD i.1 0
def fq_1507_list : List Bool := [false]
def fq_1507 (i : Fin 1) : Bool := fq_1507_list.getD i.1 false
theorem j_1507_force_checked : ObeliskDictionary.evalForce fw_1507 0 fq_1507 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1508_list : List Nat := [0]
def fw_1508 (i : Fin 1) : Nat := fw_1508_list.getD i.1 0
def fq_1508_list : List Bool := [false]
def fq_1508 (i : Fin 1) : Bool := fq_1508_list.getD i.1 false
theorem j_1508_force_checked : ObeliskDictionary.evalForce fw_1508 0 fq_1508 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1509_list : List Nat := [0]
def fw_1509 (i : Fin 1) : Nat := fw_1509_list.getD i.1 0
def fq_1509_list : List Bool := [false]
def fq_1509 (i : Fin 1) : Bool := fq_1509_list.getD i.1 false
theorem j_1509_force_checked : ObeliskDictionary.evalForce fw_1509 0 fq_1509 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1510_list : List Nat := [0]
def fw_1510 (i : Fin 1) : Nat := fw_1510_list.getD i.1 0
def fq_1510_list : List Bool := [false]
def fq_1510 (i : Fin 1) : Bool := fq_1510_list.getD i.1 false
theorem j_1510_force_checked : ObeliskDictionary.evalForce fw_1510 0 fq_1510 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1511_list : List Nat := [0]
def fw_1511 (i : Fin 1) : Nat := fw_1511_list.getD i.1 0
def fq_1511_list : List Bool := [false]
def fq_1511 (i : Fin 1) : Bool := fq_1511_list.getD i.1 false
theorem j_1511_force_checked : ObeliskDictionary.evalForce fw_1511 0 fq_1511 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1512_list : List Nat := [0]
def fw_1512 (i : Fin 1) : Nat := fw_1512_list.getD i.1 0
def fq_1512_list : List Bool := [false]
def fq_1512 (i : Fin 1) : Bool := fq_1512_list.getD i.1 false
theorem j_1512_force_checked : ObeliskDictionary.evalForce fw_1512 0 fq_1512 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1513_list : List Nat := [0]
def fw_1513 (i : Fin 1) : Nat := fw_1513_list.getD i.1 0
def fq_1513_list : List Bool := [false]
def fq_1513 (i : Fin 1) : Bool := fq_1513_list.getD i.1 false
theorem j_1513_force_checked : ObeliskDictionary.evalForce fw_1513 0 fq_1513 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1514_list : List Nat := [0]
def fw_1514 (i : Fin 1) : Nat := fw_1514_list.getD i.1 0
def fq_1514_list : List Bool := [false]
def fq_1514 (i : Fin 1) : Bool := fq_1514_list.getD i.1 false
theorem j_1514_force_checked : ObeliskDictionary.evalForce fw_1514 0 fq_1514 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1515_list : List Nat := [0]
def fw_1515 (i : Fin 1) : Nat := fw_1515_list.getD i.1 0
def fq_1515_list : List Bool := [false]
def fq_1515 (i : Fin 1) : Bool := fq_1515_list.getD i.1 false
theorem j_1515_force_checked : ObeliskDictionary.evalForce fw_1515 0 fq_1515 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1516_list : List Nat := [0]
def fw_1516 (i : Fin 1) : Nat := fw_1516_list.getD i.1 0
def fq_1516_list : List Bool := [true]
def fq_1516 (i : Fin 1) : Bool := fq_1516_list.getD i.1 false
theorem j_1516_force_checked : ObeliskDictionary.evalForce fw_1516 0 fq_1516 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1517_list : List Nat := [0]
def fw_1517 (i : Fin 1) : Nat := fw_1517_list.getD i.1 0
def fq_1517_list : List Bool := [true]
def fq_1517 (i : Fin 1) : Bool := fq_1517_list.getD i.1 false
theorem j_1517_force_checked : ObeliskDictionary.evalForce fw_1517 0 fq_1517 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1518_list : List Nat := [0]
def fw_1518 (i : Fin 1) : Nat := fw_1518_list.getD i.1 0
def fq_1518_list : List Bool := [true]
def fq_1518 (i : Fin 1) : Bool := fq_1518_list.getD i.1 false
theorem j_1518_force_checked : ObeliskDictionary.evalForce fw_1518 0 fq_1518 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1519_list : List Nat := [0]
def fw_1519 (i : Fin 1) : Nat := fw_1519_list.getD i.1 0
def fq_1519_list : List Bool := [true]
def fq_1519 (i : Fin 1) : Bool := fq_1519_list.getD i.1 false
theorem j_1519_force_checked : ObeliskDictionary.evalForce fw_1519 0 fq_1519 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1520_list : List Nat := [0]
def fw_1520 (i : Fin 1) : Nat := fw_1520_list.getD i.1 0
def fq_1520_list : List Bool := [true]
def fq_1520 (i : Fin 1) : Bool := fq_1520_list.getD i.1 false
theorem j_1520_force_checked : ObeliskDictionary.evalForce fw_1520 0 fq_1520 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1521_list : List Nat := [0]
def fw_1521 (i : Fin 1) : Nat := fw_1521_list.getD i.1 0
def fq_1521_list : List Bool := [false]
def fq_1521 (i : Fin 1) : Bool := fq_1521_list.getD i.1 false
theorem j_1521_force_checked : ObeliskDictionary.evalForce fw_1521 0 fq_1521 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1522_list : List Nat := [0]
def fw_1522 (i : Fin 1) : Nat := fw_1522_list.getD i.1 0
def fq_1522_list : List Bool := [false]
def fq_1522 (i : Fin 1) : Bool := fq_1522_list.getD i.1 false
theorem j_1522_force_checked : ObeliskDictionary.evalForce fw_1522 0 fq_1522 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1523_list : List Nat := [0]
def fw_1523 (i : Fin 1) : Nat := fw_1523_list.getD i.1 0
def fq_1523_list : List Bool := [false]
def fq_1523 (i : Fin 1) : Bool := fq_1523_list.getD i.1 false
theorem j_1523_force_checked : ObeliskDictionary.evalForce fw_1523 0 fq_1523 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1524_list : List Nat := [0]
def fw_1524 (i : Fin 1) : Nat := fw_1524_list.getD i.1 0
def fq_1524_list : List Bool := [false]
def fq_1524 (i : Fin 1) : Bool := fq_1524_list.getD i.1 false
theorem j_1524_force_checked : ObeliskDictionary.evalForce fw_1524 0 fq_1524 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1525_list : List Nat := [0]
def fw_1525 (i : Fin 1) : Nat := fw_1525_list.getD i.1 0
def fq_1525_list : List Bool := [false]
def fq_1525 (i : Fin 1) : Bool := fq_1525_list.getD i.1 false
theorem j_1525_force_checked : ObeliskDictionary.evalForce fw_1525 0 fq_1525 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1526_list : List Nat := [0]
def fw_1526 (i : Fin 1) : Nat := fw_1526_list.getD i.1 0
def fq_1526_list : List Bool := [false]
def fq_1526 (i : Fin 1) : Bool := fq_1526_list.getD i.1 false
theorem j_1526_force_checked : ObeliskDictionary.evalForce fw_1526 0 fq_1526 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1527_list : List Nat := [0]
def fw_1527 (i : Fin 1) : Nat := fw_1527_list.getD i.1 0
def fq_1527_list : List Bool := [false]
def fq_1527 (i : Fin 1) : Bool := fq_1527_list.getD i.1 false
theorem j_1527_force_checked : ObeliskDictionary.evalForce fw_1527 0 fq_1527 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1528_list : List Nat := [0]
def fw_1528 (i : Fin 1) : Nat := fw_1528_list.getD i.1 0
def fq_1528_list : List Bool := [false]
def fq_1528 (i : Fin 1) : Bool := fq_1528_list.getD i.1 false
theorem j_1528_force_checked : ObeliskDictionary.evalForce fw_1528 0 fq_1528 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1529_list : List Nat := [0]
def fw_1529 (i : Fin 1) : Nat := fw_1529_list.getD i.1 0
def fq_1529_list : List Bool := [false]
def fq_1529 (i : Fin 1) : Bool := fq_1529_list.getD i.1 false
theorem j_1529_force_checked : ObeliskDictionary.evalForce fw_1529 0 fq_1529 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1530_list : List Nat := [0]
def fw_1530 (i : Fin 1) : Nat := fw_1530_list.getD i.1 0
def fq_1530_list : List Bool := [true]
def fq_1530 (i : Fin 1) : Bool := fq_1530_list.getD i.1 false
theorem j_1530_force_checked : ObeliskDictionary.evalForce fw_1530 0 fq_1530 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1531_list : List Nat := [0]
def fw_1531 (i : Fin 1) : Nat := fw_1531_list.getD i.1 0
def fq_1531_list : List Bool := [true]
def fq_1531 (i : Fin 1) : Bool := fq_1531_list.getD i.1 false
theorem j_1531_force_checked : ObeliskDictionary.evalForce fw_1531 0 fq_1531 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1532_list : List Nat := [0]
def fw_1532 (i : Fin 1) : Nat := fw_1532_list.getD i.1 0
def fq_1532_list : List Bool := [true]
def fq_1532 (i : Fin 1) : Bool := fq_1532_list.getD i.1 false
theorem j_1532_force_checked : ObeliskDictionary.evalForce fw_1532 0 fq_1532 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1533_list : List Nat := [0]
def fw_1533 (i : Fin 1) : Nat := fw_1533_list.getD i.1 0
def fq_1533_list : List Bool := [true]
def fq_1533 (i : Fin 1) : Bool := fq_1533_list.getD i.1 false
theorem j_1533_force_checked : ObeliskDictionary.evalForce fw_1533 0 fq_1533 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1534_list : List Nat := [0]
def fw_1534 (i : Fin 1) : Nat := fw_1534_list.getD i.1 0
def fq_1534_list : List Bool := [false]
def fq_1534 (i : Fin 1) : Bool := fq_1534_list.getD i.1 false
theorem j_1534_force_checked : ObeliskDictionary.evalForce fw_1534 0 fq_1534 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1535_list : List Nat := [0]
def fw_1535 (i : Fin 1) : Nat := fw_1535_list.getD i.1 0
def fq_1535_list : List Bool := [false]
def fq_1535 (i : Fin 1) : Bool := fq_1535_list.getD i.1 false
theorem j_1535_force_checked : ObeliskDictionary.evalForce fw_1535 0 fq_1535 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1536_list : List Nat := [0]
def fw_1536 (i : Fin 1) : Nat := fw_1536_list.getD i.1 0
def fq_1536_list : List Bool := [true]
def fq_1536 (i : Fin 1) : Bool := fq_1536_list.getD i.1 false
theorem j_1536_force_checked : ObeliskDictionary.evalForce fw_1536 0 fq_1536 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1537_list : List Nat := [0]
def fw_1537 (i : Fin 1) : Nat := fw_1537_list.getD i.1 0
def fq_1537_list : List Bool := [true]
def fq_1537 (i : Fin 1) : Bool := fq_1537_list.getD i.1 false
theorem j_1537_force_checked : ObeliskDictionary.evalForce fw_1537 0 fq_1537 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1538_list : List Nat := [0]
def fw_1538 (i : Fin 1) : Nat := fw_1538_list.getD i.1 0
def fq_1538_list : List Bool := [true]
def fq_1538 (i : Fin 1) : Bool := fq_1538_list.getD i.1 false
theorem j_1538_force_checked : ObeliskDictionary.evalForce fw_1538 0 fq_1538 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1539_list : List Nat := [0]
def fw_1539 (i : Fin 1) : Nat := fw_1539_list.getD i.1 0
def fq_1539_list : List Bool := [true]
def fq_1539 (i : Fin 1) : Bool := fq_1539_list.getD i.1 false
theorem j_1539_force_checked : ObeliskDictionary.evalForce fw_1539 0 fq_1539 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1540_list : List Nat := [0]
def fw_1540 (i : Fin 1) : Nat := fw_1540_list.getD i.1 0
def fq_1540_list : List Bool := [true]
def fq_1540 (i : Fin 1) : Bool := fq_1540_list.getD i.1 false
theorem j_1540_force_checked : ObeliskDictionary.evalForce fw_1540 0 fq_1540 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1541_list : List Nat := [0]
def fw_1541 (i : Fin 1) : Nat := fw_1541_list.getD i.1 0
def fq_1541_list : List Bool := [false]
def fq_1541 (i : Fin 1) : Bool := fq_1541_list.getD i.1 false
theorem j_1541_force_checked : ObeliskDictionary.evalForce fw_1541 0 fq_1541 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1542_list : List Nat := [0]
def fw_1542 (i : Fin 1) : Nat := fw_1542_list.getD i.1 0
def fq_1542_list : List Bool := [false]
def fq_1542 (i : Fin 1) : Bool := fq_1542_list.getD i.1 false
theorem j_1542_force_checked : ObeliskDictionary.evalForce fw_1542 0 fq_1542 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1543_list : List Nat := [0]
def fw_1543 (i : Fin 1) : Nat := fw_1543_list.getD i.1 0
def fq_1543_list : List Bool := [false]
def fq_1543 (i : Fin 1) : Bool := fq_1543_list.getD i.1 false
theorem j_1543_force_checked : ObeliskDictionary.evalForce fw_1543 0 fq_1543 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1544_list : List Nat := [0]
def fw_1544 (i : Fin 1) : Nat := fw_1544_list.getD i.1 0
def fq_1544_list : List Bool := [false]
def fq_1544 (i : Fin 1) : Bool := fq_1544_list.getD i.1 false
theorem j_1544_force_checked : ObeliskDictionary.evalForce fw_1544 0 fq_1544 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1545_list : List Nat := [0]
def fw_1545 (i : Fin 1) : Nat := fw_1545_list.getD i.1 0
def fq_1545_list : List Bool := [false]
def fq_1545 (i : Fin 1) : Bool := fq_1545_list.getD i.1 false
theorem j_1545_force_checked : ObeliskDictionary.evalForce fw_1545 0 fq_1545 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1546_list : List Nat := [0]
def fw_1546 (i : Fin 1) : Nat := fw_1546_list.getD i.1 0
def fq_1546_list : List Bool := [true]
def fq_1546 (i : Fin 1) : Bool := fq_1546_list.getD i.1 false
theorem j_1546_force_checked : ObeliskDictionary.evalForce fw_1546 0 fq_1546 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1547_list : List Nat := [0]
def fw_1547 (i : Fin 1) : Nat := fw_1547_list.getD i.1 0
def fq_1547_list : List Bool := [true]
def fq_1547 (i : Fin 1) : Bool := fq_1547_list.getD i.1 false
theorem j_1547_force_checked : ObeliskDictionary.evalForce fw_1547 0 fq_1547 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1548_list : List Nat := [0]
def fw_1548 (i : Fin 1) : Nat := fw_1548_list.getD i.1 0
def fq_1548_list : List Bool := [true]
def fq_1548 (i : Fin 1) : Bool := fq_1548_list.getD i.1 false
theorem j_1548_force_checked : ObeliskDictionary.evalForce fw_1548 0 fq_1548 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1549_list : List Nat := [0]
def fw_1549 (i : Fin 1) : Nat := fw_1549_list.getD i.1 0
def fq_1549_list : List Bool := [true]
def fq_1549 (i : Fin 1) : Bool := fq_1549_list.getD i.1 false
theorem j_1549_force_checked : ObeliskDictionary.evalForce fw_1549 0 fq_1549 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1550_list : List Nat := [0]
def fw_1550 (i : Fin 1) : Nat := fw_1550_list.getD i.1 0
def fq_1550_list : List Bool := [false]
def fq_1550 (i : Fin 1) : Bool := fq_1550_list.getD i.1 false
theorem j_1550_force_checked : ObeliskDictionary.evalForce fw_1550 0 fq_1550 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1551_list : List Nat := [0]
def fw_1551 (i : Fin 1) : Nat := fw_1551_list.getD i.1 0
def fq_1551_list : List Bool := [true]
def fq_1551 (i : Fin 1) : Bool := fq_1551_list.getD i.1 false
theorem j_1551_force_checked : ObeliskDictionary.evalForce fw_1551 0 fq_1551 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1552_list : List Nat := [0]
def fw_1552 (i : Fin 1) : Nat := fw_1552_list.getD i.1 0
def fq_1552_list : List Bool := [false]
def fq_1552 (i : Fin 1) : Bool := fq_1552_list.getD i.1 false
theorem j_1552_force_checked : ObeliskDictionary.evalForce fw_1552 0 fq_1552 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1553_list : List Nat := [0]
def fw_1553 (i : Fin 1) : Nat := fw_1553_list.getD i.1 0
def fq_1553_list : List Bool := [true]
def fq_1553 (i : Fin 1) : Bool := fq_1553_list.getD i.1 false
theorem j_1553_force_checked : ObeliskDictionary.evalForce fw_1553 0 fq_1553 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1554_list : List Nat := [0]
def fw_1554 (i : Fin 1) : Nat := fw_1554_list.getD i.1 0
def fq_1554_list : List Bool := [false]
def fq_1554 (i : Fin 1) : Bool := fq_1554_list.getD i.1 false
theorem j_1554_force_checked : ObeliskDictionary.evalForce fw_1554 0 fq_1554 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1555_list : List Nat := [0]
def fw_1555 (i : Fin 1) : Nat := fw_1555_list.getD i.1 0
def fq_1555_list : List Bool := [false]
def fq_1555 (i : Fin 1) : Bool := fq_1555_list.getD i.1 false
theorem j_1555_force_checked : ObeliskDictionary.evalForce fw_1555 0 fq_1555 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1556_list : List Nat := [0]
def fw_1556 (i : Fin 1) : Nat := fw_1556_list.getD i.1 0
def fq_1556_list : List Bool := [true]
def fq_1556 (i : Fin 1) : Bool := fq_1556_list.getD i.1 false
theorem j_1556_force_checked : ObeliskDictionary.evalForce fw_1556 0 fq_1556 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1557_list : List Nat := [0]
def fw_1557 (i : Fin 1) : Nat := fw_1557_list.getD i.1 0
def fq_1557_list : List Bool := [true]
def fq_1557 (i : Fin 1) : Bool := fq_1557_list.getD i.1 false
theorem j_1557_force_checked : ObeliskDictionary.evalForce fw_1557 0 fq_1557 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1558_list : List Nat := [0]
def fw_1558 (i : Fin 1) : Nat := fw_1558_list.getD i.1 0
def fq_1558_list : List Bool := [true]
def fq_1558 (i : Fin 1) : Bool := fq_1558_list.getD i.1 false
theorem j_1558_force_checked : ObeliskDictionary.evalForce fw_1558 0 fq_1558 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1559_list : List Nat := [0]
def fw_1559 (i : Fin 1) : Nat := fw_1559_list.getD i.1 0
def fq_1559_list : List Bool := [true]
def fq_1559 (i : Fin 1) : Bool := fq_1559_list.getD i.1 false
theorem j_1559_force_checked : ObeliskDictionary.evalForce fw_1559 0 fq_1559 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1560_list : List Nat := [0]
def fw_1560 (i : Fin 1) : Nat := fw_1560_list.getD i.1 0
def fq_1560_list : List Bool := [true]
def fq_1560 (i : Fin 1) : Bool := fq_1560_list.getD i.1 false
theorem j_1560_force_checked : ObeliskDictionary.evalForce fw_1560 0 fq_1560 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_px1_verified
#print axioms alg_pz1_verified
#print axioms alg_px2_verified
#print axioms alg_pz2_verified
#print axioms alg_px3_verified
#print axioms alg_pz3_verified
#print axioms alg_px4_verified
#print axioms alg_pz4_verified
#print axioms alg_i1_verified
#print axioms alg_x_verified
#print axioms alg_y_verified
#print axioms alg_lx_verified
#print axioms alg_z0000_verified
#print axioms alg_w0000_verified
#print axioms alg_lz0000_verified
#print axioms alg_xr_verified
#print axioms alg_zr_verified
#print axioms alg_mi1_verified
#print axioms alg_zm_x_verified
#print axioms alg_r0000_0a_verified
#print axioms alg_r0000_0b_verified
#print axioms alg_r0000_0c_verified
#print axioms alg_e0000_0_verified
#print axioms alg_p0000_0_verified
#print axioms alg_zm_z0000_verified
#print axioms alg_r0000_1a_verified
#print axioms alg_r0000_1b_verified
#print axioms alg_r0000_1c_verified
#print axioms alg_e0000_1_verified
#print axioms alg_p0000_1_verified
#print axioms alg_r0000_2a_verified
#print axioms alg_r0000_2b_verified
#print axioms alg_r0000_2c_verified
#print axioms alg_e0000_2_verified
#print axioms alg_p0000_2_verified
#print axioms alg_r0000_3a_verified
#print axioms alg_r0000_3b_verified
#print axioms alg_r0000_3c_verified
#print axioms alg_e0000_3_verified
#print axioms alg_p0000_3_verified
#print axioms alg_rd0000_verified
#print axioms alg_s0000_1_verified
#print axioms alg_s0000_2a_verified
#print axioms alg_s0000_2b_verified
#print axioms alg_s0000_2c_verified
#print axioms alg_sp0000_2_verified
#print axioms alg_s0000_3_verified
#print axioms alg_sd0000_verified
#print axioms alg_z0001_verified
#print axioms alg_w0001_verified
#print axioms alg_lz0001_verified
#print axioms alg_z0010_verified
#print axioms alg_w0010_verified
#print axioms alg_lz0010_verified
#print axioms alg_z0011_verified
#print axioms alg_w0011_verified
#print axioms alg_lz0011_verified
#print axioms alg_x_V0011t_verified
#print axioms alg_x_V0011_verified
#print axioms alg_x_V0011k0_verified
#print axioms alg_x_V0011k1_verified
#print axioms alg_x_V0011_U0011t_verified
#print axioms alg_x_V0011_U0011_verified
#print axioms alg_x_V0011_U0011k0_verified
#print axioms alg_x_V0011_U0011k1_verified
#print axioms alg_x_U0011t_verified
#print axioms alg_x_U0011_verified
#print axioms alg_x_U0011k0_verified
#print axioms alg_x_U0011k1_verified
#print axioms alg_x_U0011_V0011t_verified
#print axioms alg_x_U0011_V0011_verified
#print axioms alg_x_U0011_V0011k0_verified
#print axioms alg_x_U0011_V0011k1_verified
#print axioms alg_q0011_x_verified
#print axioms alg_z0100_verified
#print axioms alg_w0100_verified
#print axioms alg_lz0100_verified
#print axioms alg_z0101_verified
#print axioms alg_w0101_verified
#print axioms alg_lz0101_verified
#print axioms alg_x_V0101t_verified
#print axioms alg_x_V0101_verified
#print axioms alg_x_V0101k0_verified
#print axioms alg_x_V0101k1_verified
#print axioms alg_x_V0101_U0101t_verified
#print axioms alg_x_V0101_U0101_verified
#print axioms alg_x_V0101_U0101k0_verified
#print axioms alg_x_V0101_U0101k1_verified
#print axioms alg_x_U0011_V0101t_verified
#print axioms alg_x_U0011_V0101_verified
#print axioms alg_x_U0011_V0101k0_verified
#print axioms alg_x_U0011_V0101k1_verified
#print axioms alg_q0101_x_verified
#print axioms alg_z0110_verified
#print axioms alg_w0110_verified
#print axioms alg_lz0110_verified
#print axioms alg_d0110_verified
#print axioms alg_o0110_verified
#print axioms alg_x_V0110t_verified
#print axioms alg_x_V0110_verified
#print axioms alg_x_V0110k0_verified
#print axioms alg_x_V0110k1_verified
#print axioms alg_x_V0110_U0110t_verified
#print axioms alg_x_V0110_U0110_verified
#print axioms alg_x_V0110_U0110k0_verified
#print axioms alg_x_V0110_U0110k1_verified
#print axioms alg_x_U0011_V0110t_verified
#print axioms alg_x_U0011_V0110_verified
#print axioms alg_x_U0011_V0110k0_verified
#print axioms alg_x_U0011_V0110k1_verified
#print axioms alg_q0110_x_verified
#print axioms alg_y_V0110t_verified
#print axioms alg_y_V0110_verified
#print axioms alg_y_V0110k0_verified
#print axioms alg_y_V0110k1_verified
#print axioms alg_y_V0110_U0110t_verified
#print axioms alg_y_V0110_U0110_verified
#print axioms alg_y_V0110_U0110k0_verified
#print axioms alg_y_V0110_U0110k1_verified
#print axioms alg_y_U0110t_verified
#print axioms alg_y_U0110_verified
#print axioms alg_y_U0110k0_verified
#print axioms alg_y_U0110k1_verified
#print axioms alg_y_U0110_V0110t_verified
#print axioms alg_y_U0110_V0110_verified
#print axioms alg_y_U0110_V0110k0_verified
#print axioms alg_y_U0110_V0110k1_verified
#print axioms alg_q0110_y_verified
#print axioms alg_z0110_V0110t_verified
#print axioms alg_z0110_V0110_verified
#print axioms alg_z0110_V0110k0_verified
#print axioms alg_z0110_V0110k1_verified
#print axioms alg_z0110_V0110_U0110t_verified
#print axioms alg_z0110_V0110_U0110_verified
#print axioms alg_z0110_V0110_U0110k0_verified
#print axioms alg_z0110_V0110_U0110k1_verified
#print axioms alg_z0110_U0110t_verified
#print axioms alg_z0110_U0110_verified
#print axioms alg_z0110_U0110k0_verified
#print axioms alg_z0110_U0110k1_verified
#print axioms alg_z0110_U0110_V0110t_verified
#print axioms alg_z0110_U0110_V0110_verified
#print axioms alg_z0110_U0110_V0110k0_verified
#print axioms alg_z0110_U0110_V0110k1_verified
#print axioms alg_q0110_z0110_verified
#print axioms alg_w0110_V0110t_verified
#print axioms alg_w0110_V0110_verified
#print axioms alg_w0110_V0110k0_verified
#print axioms alg_w0110_V0110k1_verified
#print axioms alg_w0110_V0110_U0110t_verified
#print axioms alg_w0110_V0110_U0110_verified
#print axioms alg_w0110_V0110_U0110k0_verified
#print axioms alg_w0110_V0110_U0110k1_verified
#print axioms alg_w0110_U0110t_verified
#print axioms alg_w0110_U0110_verified
#print axioms alg_w0110_U0110k0_verified
#print axioms alg_w0110_U0110k1_verified
#print axioms alg_w0110_U0110_V0110t_verified
#print axioms alg_w0110_U0110_V0110_verified
#print axioms alg_w0110_U0110_V0110k0_verified
#print axioms alg_w0110_U0110_V0110k1_verified
#print axioms alg_q0110_w0110_verified
#print axioms alg_o0110_V0110t_verified
#print axioms alg_o0110_V0110_verified
#print axioms alg_o0110_V0110k0_verified
#print axioms alg_o0110_V0110k1_verified
#print axioms alg_o0110_V0110_U0110t_verified
#print axioms alg_o0110_V0110_U0110_verified
#print axioms alg_o0110_V0110_U0110k0_verified
#print axioms alg_o0110_V0110_U0110k1_verified
#print axioms alg_o0110_U0110t_verified
#print axioms alg_o0110_U0110_verified
#print axioms alg_o0110_U0110k0_verified
#print axioms alg_o0110_U0110k1_verified
#print axioms alg_o0110_U0110_V0110t_verified
#print axioms alg_o0110_U0110_V0110_verified
#print axioms alg_o0110_U0110_V0110k0_verified
#print axioms alg_o0110_U0110_V0110k1_verified
#print axioms alg_q0110_o0110_verified
#print axioms alg_z0111_verified
#print axioms alg_w0111_verified
#print axioms alg_lz0111_verified
#print axioms alg_z1000_verified
#print axioms alg_w1000_verified
#print axioms alg_lz1000_verified
#print axioms alg_z1001_verified
#print axioms alg_w1001_verified
#print axioms alg_lz1001_verified
#print axioms alg_d1001_verified
#print axioms alg_o1001_verified
#print axioms alg_x_V1001t_verified
#print axioms alg_x_V1001_verified
#print axioms alg_x_V1001k0_verified
#print axioms alg_x_V1001k1_verified
#print axioms alg_x_V1001_U1001t_verified
#print axioms alg_x_V1001_U1001_verified
#print axioms alg_x_V1001_U1001k0_verified
#print axioms alg_x_V1001_U1001k1_verified
#print axioms alg_x_U0011_V1001t_verified
#print axioms alg_x_U0011_V1001_verified
#print axioms alg_x_U0011_V1001k0_verified
#print axioms alg_x_U0011_V1001k1_verified
#print axioms alg_q1001_x_verified
#print axioms alg_y_V1001t_verified
#print axioms alg_y_V1001_verified
#print axioms alg_y_V1001k0_verified
#print axioms alg_y_V1001k1_verified
#print axioms alg_y_V1001_U1001t_verified
#print axioms alg_y_V1001_U1001_verified
#print axioms alg_y_V1001_U1001k0_verified
#print axioms alg_y_V1001_U1001k1_verified
#print axioms alg_y_U0110_V1001t_verified
#print axioms alg_y_U0110_V1001_verified
#print axioms alg_y_U0110_V1001k0_verified
#print axioms alg_y_U0110_V1001k1_verified
#print axioms alg_q1001_y_verified
#print axioms alg_z1001_V1001t_verified
#print axioms alg_z1001_V1001_verified
#print axioms alg_z1001_V1001k0_verified
#print axioms alg_z1001_V1001k1_verified
#print axioms alg_z1001_V1001_U1001t_verified
#print axioms alg_z1001_V1001_U1001_verified
#print axioms alg_z1001_V1001_U1001k0_verified
#print axioms alg_z1001_V1001_U1001k1_verified
#print axioms alg_z1001_U1001t_verified
#print axioms alg_z1001_U1001_verified
#print axioms alg_z1001_U1001k0_verified
#print axioms alg_z1001_U1001k1_verified
#print axioms alg_z1001_U1001_V1001t_verified
#print axioms alg_z1001_U1001_V1001_verified
#print axioms alg_z1001_U1001_V1001k0_verified
#print axioms alg_z1001_U1001_V1001k1_verified
#print axioms alg_q1001_z1001_verified
#print axioms alg_w1001_V1001t_verified
#print axioms alg_w1001_V1001_verified
#print axioms alg_w1001_V1001k0_verified
#print axioms alg_w1001_V1001k1_verified
#print axioms alg_w1001_V1001_U1001t_verified
#print axioms alg_w1001_V1001_U1001_verified
#print axioms alg_w1001_V1001_U1001k0_verified
#print axioms alg_w1001_V1001_U1001k1_verified
#print axioms alg_w1001_U1001t_verified
#print axioms alg_w1001_U1001_verified
#print axioms alg_w1001_U1001k0_verified
#print axioms alg_w1001_U1001k1_verified
#print axioms alg_w1001_U1001_V1001t_verified
#print axioms alg_w1001_U1001_V1001_verified
#print axioms alg_w1001_U1001_V1001k0_verified
#print axioms alg_w1001_U1001_V1001k1_verified
#print axioms alg_q1001_w1001_verified
#print axioms alg_o1001_V1001t_verified
#print axioms alg_o1001_V1001_verified
#print axioms alg_o1001_V1001k0_verified
#print axioms alg_o1001_V1001k1_verified
#print axioms alg_o1001_V1001_U1001t_verified
#print axioms alg_o1001_V1001_U1001_verified
#print axioms alg_o1001_V1001_U1001k0_verified
#print axioms alg_o1001_V1001_U1001k1_verified
#print axioms alg_o0110_U0110_V1001t_verified
#print axioms alg_o0110_U0110_V1001_verified
#print axioms alg_o0110_U0110_V1001k0_verified
#print axioms alg_o0110_U0110_V1001k1_verified
#print axioms alg_q1001_o1001_verified
#print axioms alg_z1010_verified
#print axioms alg_w1010_verified
#print axioms alg_lz1010_verified
#print axioms alg_x_V1010t_verified
#print axioms alg_x_V1010_verified
#print axioms alg_x_V1010k0_verified
#print axioms alg_x_V1010k1_verified
#print axioms alg_x_V1010_U1010t_verified
#print axioms alg_x_V1010_U1010_verified
#print axioms alg_x_V1010_U1010k0_verified
#print axioms alg_x_V1010_U1010k1_verified
#print axioms alg_x_U0011_V1010t_verified
#print axioms alg_x_U0011_V1010_verified
#print axioms alg_x_U0011_V1010k0_verified
#print axioms alg_x_U0011_V1010k1_verified
#print axioms alg_q1010_x_verified
#print axioms alg_z1011_verified
#print axioms alg_w1011_verified
#print axioms alg_lz1011_verified
#print axioms alg_z1100_verified
#print axioms alg_w1100_verified
#print axioms alg_lz1100_verified
#print axioms alg_x_V1100t_verified
#print axioms alg_x_V1100_verified
#print axioms alg_x_V1100k0_verified
#print axioms alg_x_V1100k1_verified
#print axioms alg_x_V1100_U1100t_verified
#print axioms alg_x_V1100_U1100_verified
#print axioms alg_x_V1100_U1100k0_verified
#print axioms alg_x_V1100_U1100k1_verified
#print axioms alg_x_U0011_V1100t_verified
#print axioms alg_x_U0011_V1100_verified
#print axioms alg_x_U0011_V1100k0_verified
#print axioms alg_x_U0011_V1100k1_verified
#print axioms alg_q1100_x_verified
#print axioms alg_z1101_verified
#print axioms alg_w1101_verified
#print axioms alg_lz1101_verified
#print axioms alg_z1110_verified
#print axioms alg_w1110_verified
#print axioms alg_lz1110_verified
#print axioms alg_z1111_verified
#print axioms alg_w1111_verified
#print axioms alg_lz1111_verified
#print axioms alg_zm_z1111_verified
#print axioms alg_r1111_1a_verified
#print axioms alg_r1111_1b_verified
#print axioms alg_r1111_1c_verified
#print axioms alg_e1111_1_verified
#print axioms alg_p1111_1_verified
#print axioms alg_r1111_2a_verified
#print axioms alg_r1111_2b_verified
#print axioms alg_r1111_2c_verified
#print axioms alg_e1111_2_verified
#print axioms alg_p1111_2_verified
#print axioms alg_r1111_3a_verified
#print axioms alg_r1111_3b_verified
#print axioms alg_r1111_3c_verified
#print axioms alg_e1111_3_verified
#print axioms alg_p1111_3_verified
#print axioms alg_rd1111_verified
#print axioms alg_s1111_1_verified
#print axioms alg_s1111_2a_verified
#print axioms alg_s1111_2b_verified
#print axioms alg_s1111_2c_verified
#print axioms alg_sp1111_2_verified
#print axioms alg_s1111_3_verified
#print axioms alg_sd1111_verified
#print axioms alg_xm_verified
#print axioms alg_zm_xm_verified
#print axioms alg_m0a_verified
#print axioms alg_m0b_verified
#print axioms alg_m0c_verified
#print axioms alg_mp0_verified
#print axioms alg_m1_verified
#print axioms alg_m2a_verified
#print axioms alg_m2b_verified
#print axioms alg_m2c_verified
#print axioms alg_mp2_verified
#print axioms alg_m3_verified
#print axioms alg_md_verified
#print axioms alg_g1_verified
#print axioms alg_g2_verified
#print axioms alg_g3_verified
#print axioms alg_g4_verified
#print axioms alg_l12_verified
#print axioms alg_l34_verified
#print axioms alg_g2r_verified
#print axioms alg_g4r_verified
#print axioms alg_b_verified
#print axioms alg_xb_verified
#print axioms alg_yb_verified
#print axioms alg_lb_verified
#print axioms alg_b2_verified
#print axioms alg_x2_verified
#print axioms alg_l2_verified
#print axioms alg_b3_verified
#print axioms alg_x3_verified
#print axioms alg_y3_verified
#print axioms alg_w3_verified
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
#print axioms j_206_force_checked
#print axioms j_207_force_checked
#print axioms j_208_force_checked
#print axioms j_209_force_checked
#print axioms j_210_force_checked
#print axioms j_211_force_checked
#print axioms j_212_force_checked
#print axioms j_213_force_checked
#print axioms j_214_force_checked
#print axioms j_215_force_checked
#print axioms j_216_force_checked
#print axioms j_217_force_checked
#print axioms j_218_force_checked
#print axioms j_219_force_checked
#print axioms j_220_force_checked
#print axioms j_221_force_checked
#print axioms j_222_force_checked
#print axioms j_223_force_checked
#print axioms j_224_force_checked
#print axioms j_225_force_checked
#print axioms j_226_force_checked
#print axioms j_227_force_checked
#print axioms j_228_force_checked
#print axioms j_229_force_checked
#print axioms j_230_force_checked
#print axioms j_231_force_checked
#print axioms j_232_force_checked
#print axioms j_233_force_checked
#print axioms j_234_force_checked
#print axioms j_235_force_checked
#print axioms j_236_force_checked
#print axioms j_237_force_checked
#print axioms j_238_force_checked
#print axioms j_239_force_checked
#print axioms j_240_force_checked
#print axioms j_241_force_checked
#print axioms j_242_force_checked
#print axioms j_243_force_checked
#print axioms j_244_force_checked
#print axioms j_245_force_checked
#print axioms j_246_force_checked
#print axioms j_247_force_checked
#print axioms j_248_force_checked
#print axioms j_249_force_checked
#print axioms j_250_force_checked
#print axioms j_251_force_checked
#print axioms j_252_force_checked
#print axioms j_253_force_checked
#print axioms j_254_force_checked
#print axioms j_255_force_checked
#print axioms j_256_force_checked
#print axioms j_257_force_checked
#print axioms j_258_force_checked
#print axioms j_259_force_checked
#print axioms j_260_force_checked
#print axioms j_261_force_checked
#print axioms j_262_force_checked
#print axioms j_263_force_checked
#print axioms j_264_force_checked
#print axioms j_265_force_checked
#print axioms j_266_force_checked
#print axioms j_267_force_checked
#print axioms j_268_force_checked
#print axioms j_269_force_checked
#print axioms j_270_force_checked
#print axioms j_271_force_checked
#print axioms j_272_force_checked
#print axioms j_273_force_checked
#print axioms j_274_force_checked
#print axioms j_275_force_checked
#print axioms j_276_force_checked
#print axioms j_277_force_checked
#print axioms j_278_force_checked
#print axioms j_279_force_checked
#print axioms j_280_force_checked
#print axioms j_281_force_checked
#print axioms j_282_force_checked
#print axioms j_283_force_checked
#print axioms j_284_force_checked
#print axioms j_285_force_checked
#print axioms j_286_force_checked
#print axioms j_287_force_checked
#print axioms j_288_force_checked
#print axioms j_289_force_checked
#print axioms j_290_force_checked
#print axioms j_291_force_checked
#print axioms j_292_force_checked
#print axioms j_293_force_checked
#print axioms j_294_force_checked
#print axioms j_295_force_checked
#print axioms j_296_force_checked
#print axioms j_297_force_checked
#print axioms j_298_force_checked
#print axioms j_299_force_checked
#print axioms j_300_force_checked
#print axioms j_301_force_checked
#print axioms j_302_force_checked
#print axioms j_303_force_checked
#print axioms j_304_force_checked
#print axioms j_305_force_checked
#print axioms j_306_force_checked
#print axioms j_307_force_checked
#print axioms j_308_force_checked
#print axioms j_309_force_checked
#print axioms j_310_force_checked
#print axioms j_311_force_checked
#print axioms j_312_force_checked
#print axioms j_313_force_checked
#print axioms j_314_force_checked
#print axioms j_315_force_checked
#print axioms j_316_force_checked
#print axioms j_317_force_checked
#print axioms j_318_force_checked
#print axioms j_319_force_checked
#print axioms j_320_force_checked
#print axioms j_321_force_checked
#print axioms j_322_force_checked
#print axioms j_323_force_checked
#print axioms j_324_force_checked
#print axioms j_325_force_checked
#print axioms j_326_force_checked
#print axioms j_327_force_checked
#print axioms j_328_force_checked
#print axioms j_329_force_checked
#print axioms j_330_force_checked
#print axioms j_331_force_checked
#print axioms j_332_force_checked
#print axioms j_333_force_checked
#print axioms j_334_force_checked
#print axioms j_335_force_checked
#print axioms j_336_force_checked
#print axioms j_337_force_checked
#print axioms j_338_force_checked
#print axioms j_339_force_checked
#print axioms j_340_force_checked
#print axioms j_341_force_checked
#print axioms j_342_force_checked
#print axioms j_343_force_checked
#print axioms j_344_force_checked
#print axioms j_345_force_checked
#print axioms j_346_force_checked
#print axioms j_347_force_checked
#print axioms j_348_force_checked
#print axioms j_349_force_checked
#print axioms j_350_force_checked
#print axioms j_351_force_checked
#print axioms j_352_force_checked
#print axioms j_353_force_checked
#print axioms j_354_force_checked
#print axioms j_355_force_checked
#print axioms j_356_force_checked
#print axioms j_357_force_checked
#print axioms j_358_force_checked
#print axioms j_359_force_checked
#print axioms j_360_force_checked
#print axioms j_361_force_checked
#print axioms j_362_force_checked
#print axioms j_363_force_checked
#print axioms j_364_force_checked
#print axioms j_365_force_checked
#print axioms j_366_force_checked
#print axioms j_367_force_checked
#print axioms j_368_force_checked
#print axioms j_369_force_checked
#print axioms j_370_force_checked
#print axioms j_371_force_checked
#print axioms j_372_force_checked
#print axioms j_373_force_checked
#print axioms j_374_force_checked
#print axioms j_375_force_checked
#print axioms j_376_force_checked
#print axioms j_377_force_checked
#print axioms j_378_force_checked
#print axioms j_379_force_checked
#print axioms j_380_force_checked
#print axioms j_381_force_checked
#print axioms j_382_force_checked
#print axioms j_383_force_checked
#print axioms j_384_force_checked
#print axioms j_385_force_checked
#print axioms j_386_force_checked
#print axioms j_387_force_checked
#print axioms j_388_force_checked
#print axioms j_389_force_checked
#print axioms j_390_force_checked
#print axioms j_391_force_checked
#print axioms j_392_force_checked
#print axioms j_393_force_checked
#print axioms j_394_force_checked
#print axioms j_395_force_checked
#print axioms j_396_force_checked
#print axioms j_397_force_checked
#print axioms j_398_force_checked
#print axioms j_399_force_checked
#print axioms j_400_force_checked
#print axioms j_401_force_checked
#print axioms j_402_force_checked
#print axioms j_403_force_checked
#print axioms j_404_force_checked
#print axioms j_405_force_checked
#print axioms j_406_force_checked
#print axioms j_407_force_checked
#print axioms j_408_force_checked
#print axioms j_409_force_checked
#print axioms j_410_force_checked
#print axioms j_411_force_checked
#print axioms j_412_force_checked
#print axioms j_413_force_checked
#print axioms j_414_force_checked
#print axioms j_415_force_checked
#print axioms j_416_force_checked
#print axioms j_417_force_checked
#print axioms j_418_force_checked
#print axioms j_419_force_checked
#print axioms j_420_force_checked
#print axioms j_421_force_checked
#print axioms j_422_force_checked
#print axioms j_423_force_checked
#print axioms j_424_force_checked
#print axioms j_425_force_checked
#print axioms j_426_force_checked
#print axioms j_427_force_checked
#print axioms j_428_force_checked
#print axioms j_429_force_checked
#print axioms j_430_force_checked
#print axioms j_431_force_checked
#print axioms j_432_force_checked
#print axioms j_433_force_checked
#print axioms j_434_force_checked
#print axioms j_435_force_checked
#print axioms j_436_force_checked
#print axioms j_437_force_checked
#print axioms j_438_force_checked
#print axioms j_439_force_checked
#print axioms j_440_force_checked
#print axioms j_441_force_checked
#print axioms j_442_force_checked
#print axioms j_443_force_checked
#print axioms j_444_force_checked
#print axioms j_445_force_checked
#print axioms j_446_force_checked
#print axioms j_447_force_checked
#print axioms j_448_force_checked
#print axioms j_449_force_checked
#print axioms j_450_force_checked
#print axioms j_451_force_checked
#print axioms j_452_force_checked
#print axioms j_453_force_checked
#print axioms j_454_force_checked
#print axioms j_455_force_checked
#print axioms j_456_force_checked
#print axioms j_457_force_checked
#print axioms j_458_force_checked
#print axioms j_459_force_checked
#print axioms j_460_force_checked
#print axioms j_461_force_checked
#print axioms j_462_force_checked
#print axioms j_463_force_checked
#print axioms j_464_force_checked
#print axioms j_465_force_checked
#print axioms j_466_force_checked
#print axioms j_467_force_checked
#print axioms j_468_force_checked
#print axioms j_469_force_checked
#print axioms j_470_force_checked
#print axioms j_471_force_checked
#print axioms j_472_force_checked
#print axioms j_473_force_checked
#print axioms j_474_force_checked
#print axioms j_475_force_checked
#print axioms j_476_force_checked
#print axioms j_477_force_checked
#print axioms j_478_force_checked
#print axioms j_479_force_checked
#print axioms j_480_force_checked
#print axioms j_481_force_checked
#print axioms j_482_force_checked
#print axioms j_483_force_checked
#print axioms j_484_force_checked
#print axioms j_485_force_checked
#print axioms j_486_force_checked
#print axioms j_487_force_checked
#print axioms j_488_force_checked
#print axioms j_489_force_checked
#print axioms j_490_force_checked
#print axioms j_491_force_checked
#print axioms j_492_force_checked
#print axioms j_493_force_checked
#print axioms j_494_force_checked
#print axioms j_495_force_checked
#print axioms j_496_force_checked
#print axioms j_497_force_checked
#print axioms j_498_force_checked
#print axioms j_499_force_checked
#print axioms j_500_force_checked
#print axioms j_501_force_checked
#print axioms j_502_force_checked
#print axioms j_503_force_checked
#print axioms j_504_force_checked
#print axioms j_505_force_checked
#print axioms j_506_force_checked
#print axioms j_507_force_checked
#print axioms j_508_force_checked
#print axioms j_509_force_checked
#print axioms j_510_force_checked
#print axioms j_511_force_checked
#print axioms j_512_force_checked
#print axioms j_513_force_checked
#print axioms j_514_force_checked
#print axioms j_515_force_checked
#print axioms j_516_force_checked
#print axioms j_517_force_checked
#print axioms j_518_force_checked
#print axioms j_519_force_checked
#print axioms j_520_force_checked
#print axioms j_521_force_checked
#print axioms j_522_force_checked
#print axioms j_523_force_checked
#print axioms j_524_force_checked
#print axioms j_525_force_checked
#print axioms j_526_force_checked
#print axioms j_527_force_checked
#print axioms j_528_force_checked
#print axioms j_529_force_checked
#print axioms j_530_force_checked
#print axioms j_531_force_checked
#print axioms j_532_force_checked
#print axioms j_533_force_checked
#print axioms j_534_force_checked
#print axioms j_535_force_checked
#print axioms j_536_force_checked
#print axioms j_537_force_checked
#print axioms j_538_force_checked
#print axioms j_539_force_checked
#print axioms j_540_force_checked
#print axioms j_541_force_checked
#print axioms j_542_force_checked
#print axioms j_543_force_checked
#print axioms j_544_force_checked
#print axioms j_545_force_checked
#print axioms j_546_force_checked
#print axioms j_547_force_checked
#print axioms j_548_force_checked
#print axioms j_549_force_checked
#print axioms j_550_force_checked
#print axioms j_551_force_checked
#print axioms j_552_force_checked
#print axioms j_553_force_checked
#print axioms j_554_force_checked
#print axioms j_555_force_checked
#print axioms j_556_force_checked
#print axioms j_557_force_checked
#print axioms j_558_force_checked
#print axioms j_559_force_checked
#print axioms j_560_force_checked
#print axioms j_561_force_checked
#print axioms j_562_force_checked
#print axioms j_563_force_checked
#print axioms j_564_force_checked
#print axioms j_565_force_checked
#print axioms j_566_force_checked
#print axioms j_567_force_checked
#print axioms j_568_force_checked
#print axioms j_569_force_checked
#print axioms j_570_force_checked
#print axioms j_571_force_checked
#print axioms j_572_force_checked
#print axioms j_573_force_checked
#print axioms j_574_force_checked
#print axioms j_575_force_checked
#print axioms j_576_force_checked
#print axioms j_577_force_checked
#print axioms j_578_force_checked
#print axioms j_579_force_checked
#print axioms j_580_force_checked
#print axioms j_581_force_checked
#print axioms j_582_force_checked
#print axioms j_583_force_checked
#print axioms j_584_force_checked
#print axioms j_585_force_checked
#print axioms j_586_force_checked
#print axioms j_587_force_checked
#print axioms j_588_force_checked
#print axioms j_589_force_checked
#print axioms j_590_force_checked
#print axioms j_591_force_checked
#print axioms j_592_force_checked
#print axioms j_593_force_checked
#print axioms j_594_force_checked
#print axioms j_595_force_checked
#print axioms j_596_force_checked
#print axioms j_597_force_checked
#print axioms j_598_force_checked
#print axioms j_599_force_checked
#print axioms j_600_force_checked
#print axioms j_601_force_checked
#print axioms j_602_force_checked
#print axioms j_603_force_checked
#print axioms j_604_force_checked
#print axioms j_605_force_checked
#print axioms j_606_force_checked
#print axioms j_607_force_checked
#print axioms j_608_force_checked
#print axioms j_609_force_checked
#print axioms j_610_force_checked
#print axioms j_611_force_checked
#print axioms j_612_force_checked
#print axioms j_613_force_checked
#print axioms j_614_force_checked
#print axioms j_615_force_checked
#print axioms j_616_force_checked
#print axioms j_617_force_checked
#print axioms j_618_force_checked
#print axioms j_619_force_checked
#print axioms j_620_force_checked
#print axioms j_621_force_checked
#print axioms j_622_force_checked
#print axioms j_623_force_checked
#print axioms j_624_force_checked
#print axioms j_625_force_checked
#print axioms j_626_force_checked
#print axioms j_627_force_checked
#print axioms j_628_force_checked
#print axioms j_629_force_checked
#print axioms j_630_force_checked
#print axioms j_631_force_checked
#print axioms j_632_force_checked
#print axioms j_633_force_checked
#print axioms j_634_force_checked
#print axioms j_635_force_checked
#print axioms j_636_force_checked
#print axioms j_637_force_checked
#print axioms j_638_force_checked
#print axioms j_639_force_checked
#print axioms j_640_force_checked
#print axioms j_641_force_checked
#print axioms j_642_force_checked
#print axioms j_643_force_checked
#print axioms j_644_force_checked
#print axioms j_645_force_checked
#print axioms j_646_force_checked
#print axioms j_647_force_checked
#print axioms j_648_force_checked
#print axioms j_649_force_checked
#print axioms j_650_force_checked
#print axioms j_651_force_checked
#print axioms j_652_force_checked
#print axioms j_653_force_checked
#print axioms j_654_force_checked
#print axioms j_655_force_checked
#print axioms j_656_force_checked
#print axioms j_657_force_checked
#print axioms j_658_force_checked
#print axioms j_659_force_checked
#print axioms j_660_force_checked
#print axioms j_661_force_checked
#print axioms j_662_force_checked
#print axioms j_663_force_checked
#print axioms j_664_force_checked
#print axioms j_665_force_checked
#print axioms j_666_force_checked
#print axioms j_667_force_checked
#print axioms j_668_force_checked
#print axioms j_669_force_checked
#print axioms j_670_force_checked
#print axioms j_671_force_checked
#print axioms j_672_force_checked
#print axioms j_673_force_checked
#print axioms j_674_force_checked
#print axioms j_675_force_checked
#print axioms j_676_force_checked
#print axioms j_677_force_checked
#print axioms j_678_force_checked
#print axioms j_679_force_checked
#print axioms j_680_force_checked
#print axioms j_681_force_checked
#print axioms j_682_force_checked
#print axioms j_683_force_checked
#print axioms j_684_force_checked
#print axioms j_685_force_checked
#print axioms j_686_force_checked
#print axioms j_687_force_checked
#print axioms j_688_force_checked
#print axioms j_689_force_checked
#print axioms j_690_force_checked
#print axioms j_691_force_checked
#print axioms j_692_force_checked
#print axioms j_693_force_checked
#print axioms j_694_force_checked
#print axioms j_695_force_checked
#print axioms j_696_force_checked
#print axioms j_697_force_checked
#print axioms j_698_force_checked
#print axioms j_699_force_checked
#print axioms j_700_force_checked
#print axioms j_701_force_checked
#print axioms j_702_force_checked
#print axioms j_703_force_checked
#print axioms j_704_force_checked
#print axioms j_705_force_checked
#print axioms j_706_force_checked
#print axioms j_707_force_checked
#print axioms j_708_force_checked
#print axioms j_709_force_checked
#print axioms j_710_force_checked
#print axioms j_711_force_checked
#print axioms j_712_force_checked
#print axioms j_713_force_checked
#print axioms j_714_force_checked
#print axioms j_715_force_checked
#print axioms j_716_force_checked
#print axioms j_717_force_checked
#print axioms j_718_force_checked
#print axioms j_719_force_checked
#print axioms j_720_force_checked
#print axioms j_721_force_checked
#print axioms j_722_force_checked
#print axioms j_723_force_checked
#print axioms j_724_force_checked
#print axioms j_725_force_checked
#print axioms j_726_force_checked
#print axioms j_727_force_checked
#print axioms j_728_force_checked
#print axioms j_729_force_checked
#print axioms j_730_force_checked
#print axioms j_731_force_checked
#print axioms j_732_force_checked
#print axioms j_733_force_checked
#print axioms j_734_force_checked
#print axioms j_735_force_checked
#print axioms j_736_force_checked
#print axioms j_737_force_checked
#print axioms j_738_force_checked
#print axioms j_739_force_checked
#print axioms j_740_force_checked
#print axioms j_741_force_checked
#print axioms j_742_force_checked
#print axioms j_743_force_checked
#print axioms j_744_force_checked
#print axioms j_745_force_checked
#print axioms j_746_force_checked
#print axioms j_747_force_checked
#print axioms j_748_force_checked
#print axioms j_749_force_checked
#print axioms j_750_force_checked
#print axioms j_751_force_checked
#print axioms j_752_force_checked
#print axioms j_753_force_checked
#print axioms j_754_force_checked
#print axioms j_755_force_checked
#print axioms j_756_force_checked
#print axioms j_757_force_checked
#print axioms j_758_force_checked
#print axioms j_759_force_checked
#print axioms j_760_force_checked
#print axioms j_761_force_checked
#print axioms j_762_force_checked
#print axioms j_763_force_checked
#print axioms j_764_force_checked
#print axioms j_765_force_checked
#print axioms j_766_force_checked
#print axioms j_767_force_checked
#print axioms j_768_force_checked
#print axioms j_769_force_checked
#print axioms j_770_force_checked
#print axioms j_771_force_checked
#print axioms j_772_force_checked
#print axioms j_773_force_checked
#print axioms j_774_force_checked
#print axioms j_775_force_checked
#print axioms j_776_force_checked
#print axioms j_777_force_checked
#print axioms j_778_force_checked
#print axioms j_779_force_checked
#print axioms j_780_force_checked
#print axioms j_781_force_checked
#print axioms j_782_force_checked
#print axioms j_783_force_checked
#print axioms j_784_force_checked
#print axioms j_785_force_checked
#print axioms j_786_force_checked
#print axioms j_787_force_checked
#print axioms j_788_force_checked
#print axioms j_789_force_checked
#print axioms j_790_force_checked
#print axioms j_791_force_checked
#print axioms j_792_force_checked
#print axioms j_793_force_checked
#print axioms j_794_force_checked
#print axioms j_795_force_checked
#print axioms j_796_force_checked
#print axioms j_797_force_checked
#print axioms j_798_force_checked
#print axioms j_799_force_checked
#print axioms j_800_force_checked
#print axioms j_801_force_checked
#print axioms j_802_force_checked
#print axioms j_803_force_checked
#print axioms j_804_force_checked
#print axioms j_805_force_checked
#print axioms j_806_force_checked
#print axioms j_807_force_checked
#print axioms j_808_force_checked
#print axioms j_809_force_checked
#print axioms j_810_force_checked
#print axioms j_811_force_checked
#print axioms j_812_force_checked
#print axioms j_813_force_checked
#print axioms j_814_force_checked
#print axioms j_815_force_checked
#print axioms j_816_force_checked
#print axioms j_817_force_checked
#print axioms j_818_force_checked
#print axioms j_819_force_checked
#print axioms j_820_force_checked
#print axioms j_821_force_checked
#print axioms j_822_force_checked
#print axioms j_823_force_checked
#print axioms j_824_force_checked
#print axioms j_825_force_checked
#print axioms j_826_force_checked
#print axioms j_827_force_checked
#print axioms j_828_force_checked
#print axioms j_829_force_checked
#print axioms j_830_force_checked
#print axioms j_831_force_checked
#print axioms j_832_force_checked
#print axioms j_833_force_checked
#print axioms j_834_force_checked
#print axioms j_835_force_checked
#print axioms j_836_force_checked
#print axioms j_837_force_checked
#print axioms j_838_force_checked
#print axioms j_839_force_checked
#print axioms j_840_force_checked
#print axioms j_841_force_checked
#print axioms j_842_force_checked
#print axioms j_843_force_checked
#print axioms j_844_force_checked
#print axioms j_845_force_checked
#print axioms j_846_force_checked
#print axioms j_847_force_checked
#print axioms j_848_force_checked
#print axioms j_849_force_checked
#print axioms j_850_force_checked
#print axioms j_851_force_checked
#print axioms j_852_force_checked
#print axioms j_853_force_checked
#print axioms j_854_force_checked
#print axioms j_855_force_checked
#print axioms j_856_force_checked
#print axioms j_857_force_checked
#print axioms j_858_force_checked
#print axioms j_859_force_checked
#print axioms j_860_force_checked
#print axioms j_861_force_checked
#print axioms j_862_force_checked
#print axioms j_863_force_checked
#print axioms j_864_force_checked
#print axioms j_865_force_checked
#print axioms j_866_force_checked
#print axioms j_867_force_checked
#print axioms j_868_force_checked
#print axioms j_869_force_checked
#print axioms j_870_force_checked
#print axioms j_871_force_checked
#print axioms j_872_force_checked
#print axioms j_873_force_checked
#print axioms j_874_force_checked
#print axioms j_875_force_checked
#print axioms j_876_force_checked
#print axioms j_877_force_checked
#print axioms j_878_force_checked
#print axioms j_879_force_checked
#print axioms j_880_force_checked
#print axioms j_881_force_checked
#print axioms j_882_force_checked
#print axioms j_883_force_checked
#print axioms j_884_force_checked
#print axioms j_885_force_checked
#print axioms j_886_force_checked
#print axioms j_887_force_checked
#print axioms j_888_force_checked
#print axioms j_889_force_checked
#print axioms j_890_force_checked
#print axioms j_891_force_checked
#print axioms j_892_force_checked
#print axioms j_893_force_checked
#print axioms j_894_force_checked
#print axioms j_895_force_checked
#print axioms j_896_force_checked
#print axioms j_897_force_checked
#print axioms j_898_force_checked
#print axioms j_899_force_checked
#print axioms j_900_force_checked
#print axioms j_901_force_checked
#print axioms j_902_force_checked
#print axioms j_903_force_checked
#print axioms j_904_force_checked
#print axioms j_905_force_checked
#print axioms j_906_force_checked
#print axioms j_907_force_checked
#print axioms j_908_force_checked
#print axioms j_909_force_checked
#print axioms j_910_force_checked
#print axioms j_911_force_checked
#print axioms j_912_force_checked
#print axioms j_913_force_checked
#print axioms j_914_force_checked
#print axioms j_915_force_checked
#print axioms j_916_force_checked
#print axioms j_917_force_checked
#print axioms j_918_force_checked
#print axioms j_919_force_checked
#print axioms j_920_force_checked
#print axioms j_921_force_checked
#print axioms j_922_force_checked
#print axioms j_923_force_checked
#print axioms j_924_force_checked
#print axioms j_925_force_checked
#print axioms j_926_force_checked
#print axioms j_927_force_checked
#print axioms j_928_force_checked
#print axioms j_929_force_checked
#print axioms j_930_force_checked
#print axioms j_931_force_checked
#print axioms j_932_force_checked
#print axioms j_933_force_checked
#print axioms j_934_force_checked
#print axioms j_935_force_checked
#print axioms j_936_force_checked
#print axioms j_937_force_checked
#print axioms j_938_force_checked
#print axioms j_939_force_checked
#print axioms j_940_force_checked
#print axioms j_941_force_checked
#print axioms j_942_force_checked
#print axioms j_943_force_checked
#print axioms j_944_force_checked
#print axioms j_945_force_checked
#print axioms j_946_force_checked
#print axioms j_947_force_checked
#print axioms j_948_force_checked
#print axioms j_949_force_checked
#print axioms j_950_force_checked
#print axioms j_951_force_checked
#print axioms j_952_force_checked
#print axioms j_953_force_checked
#print axioms j_954_force_checked
#print axioms j_955_force_checked
#print axioms j_956_force_checked
#print axioms j_957_force_checked
#print axioms j_958_force_checked
#print axioms j_959_force_checked
#print axioms j_960_force_checked
#print axioms j_961_force_checked
#print axioms j_962_force_checked
#print axioms j_963_force_checked
#print axioms j_964_force_checked
#print axioms j_965_force_checked
#print axioms j_966_force_checked
#print axioms j_967_force_checked
#print axioms j_968_force_checked
#print axioms j_969_force_checked
#print axioms j_970_force_checked
#print axioms j_971_force_checked
#print axioms j_972_force_checked
#print axioms j_973_force_checked
#print axioms j_974_force_checked
#print axioms j_975_force_checked
#print axioms j_976_force_checked
#print axioms j_977_force_checked
#print axioms j_978_force_checked
#print axioms j_979_force_checked
#print axioms j_980_force_checked
#print axioms j_981_force_checked
#print axioms j_982_force_checked
#print axioms j_983_force_checked
#print axioms j_984_force_checked
#print axioms j_985_force_checked
#print axioms j_986_force_checked
#print axioms j_987_force_checked
#print axioms j_988_force_checked
#print axioms j_989_force_checked
#print axioms j_990_force_checked
#print axioms j_991_force_checked
#print axioms j_992_force_checked
#print axioms j_993_force_checked
#print axioms j_994_force_checked
#print axioms j_995_force_checked
#print axioms j_996_force_checked
#print axioms j_997_force_checked
#print axioms j_998_force_checked
#print axioms j_999_force_checked
#print axioms j_1000_force_checked
#print axioms j_1001_force_checked
#print axioms j_1002_force_checked
#print axioms j_1003_force_checked
#print axioms j_1004_force_checked
#print axioms j_1005_force_checked
#print axioms j_1006_force_checked
#print axioms j_1007_force_checked
#print axioms j_1008_force_checked
#print axioms j_1009_force_checked
#print axioms j_1010_force_checked
#print axioms j_1011_force_checked
#print axioms j_1012_force_checked
#print axioms j_1013_force_checked
#print axioms j_1014_force_checked
#print axioms j_1015_force_checked
#print axioms j_1016_force_checked
#print axioms j_1017_force_checked
#print axioms j_1018_force_checked
#print axioms j_1019_force_checked
#print axioms j_1020_force_checked
#print axioms j_1021_force_checked
#print axioms j_1022_force_checked
#print axioms j_1023_force_checked
#print axioms j_1024_force_checked
#print axioms j_1025_force_checked
#print axioms j_1026_force_checked
#print axioms j_1027_force_checked
#print axioms j_1028_force_checked
#print axioms j_1029_force_checked
#print axioms j_1030_force_checked
#print axioms j_1031_force_checked
#print axioms j_1032_force_checked
#print axioms j_1033_force_checked
#print axioms j_1034_force_checked
#print axioms j_1035_force_checked
#print axioms j_1036_force_checked
#print axioms j_1037_force_checked
#print axioms j_1038_force_checked
#print axioms j_1039_force_checked
#print axioms j_1040_force_checked
#print axioms j_1041_force_checked
#print axioms j_1042_force_checked
#print axioms j_1043_force_checked
#print axioms j_1044_force_checked
#print axioms j_1045_force_checked
#print axioms j_1046_force_checked
#print axioms j_1047_force_checked
#print axioms j_1048_force_checked
#print axioms j_1049_force_checked
#print axioms j_1050_force_checked
#print axioms j_1051_force_checked
#print axioms j_1052_force_checked
#print axioms j_1053_force_checked
#print axioms j_1054_force_checked
#print axioms j_1055_force_checked
#print axioms j_1056_force_checked
#print axioms j_1057_force_checked
#print axioms j_1058_force_checked
#print axioms j_1059_force_checked
#print axioms j_1060_force_checked
#print axioms j_1061_force_checked
#print axioms j_1062_force_checked
#print axioms j_1063_force_checked
#print axioms j_1064_force_checked
#print axioms j_1065_force_checked
#print axioms j_1066_force_checked
#print axioms j_1067_force_checked
#print axioms j_1068_force_checked
#print axioms j_1069_force_checked
#print axioms j_1070_force_checked
#print axioms j_1071_force_checked
#print axioms j_1072_force_checked
#print axioms j_1073_force_checked
#print axioms j_1074_force_checked
#print axioms j_1075_force_checked
#print axioms j_1076_force_checked
#print axioms j_1077_force_checked
#print axioms j_1078_force_checked
#print axioms j_1079_force_checked
#print axioms j_1080_force_checked
#print axioms j_1081_force_checked
#print axioms j_1082_force_checked
#print axioms j_1083_force_checked
#print axioms j_1084_force_checked
#print axioms j_1085_force_checked
#print axioms j_1086_force_checked
#print axioms j_1087_force_checked
#print axioms j_1088_force_checked
#print axioms j_1089_force_checked
#print axioms j_1090_force_checked
#print axioms j_1091_force_checked
#print axioms j_1092_force_checked
#print axioms j_1093_force_checked
#print axioms j_1094_force_checked
#print axioms j_1095_force_checked
#print axioms j_1096_force_checked
#print axioms j_1097_force_checked
#print axioms j_1098_force_checked
#print axioms j_1099_force_checked
#print axioms j_1100_force_checked
#print axioms j_1101_force_checked
#print axioms j_1102_force_checked
#print axioms j_1103_force_checked
#print axioms j_1104_force_checked
#print axioms j_1105_force_checked
#print axioms j_1106_force_checked
#print axioms j_1107_force_checked
#print axioms j_1108_force_checked
#print axioms j_1109_force_checked
#print axioms j_1110_force_checked
#print axioms j_1111_force_checked
#print axioms j_1112_force_checked
#print axioms j_1113_force_checked
#print axioms j_1114_force_checked
#print axioms j_1115_force_checked
#print axioms j_1116_force_checked
#print axioms j_1117_force_checked
#print axioms j_1118_force_checked
#print axioms j_1119_force_checked
#print axioms j_1120_force_checked
#print axioms j_1121_force_checked
#print axioms j_1122_force_checked
#print axioms j_1123_force_checked
#print axioms j_1124_force_checked
#print axioms j_1125_force_checked
#print axioms j_1126_force_checked
#print axioms j_1127_force_checked
#print axioms j_1128_force_checked
#print axioms j_1129_force_checked
#print axioms j_1130_force_checked
#print axioms j_1131_force_checked
#print axioms j_1132_force_checked
#print axioms j_1133_force_checked
#print axioms j_1134_force_checked
#print axioms j_1135_force_checked
#print axioms j_1136_force_checked
#print axioms j_1137_force_checked
#print axioms j_1138_force_checked
#print axioms j_1139_force_checked
#print axioms j_1140_force_checked
#print axioms j_1141_force_checked
#print axioms j_1142_force_checked
#print axioms j_1143_force_checked
#print axioms j_1144_force_checked
#print axioms j_1145_force_checked
#print axioms j_1146_force_checked
#print axioms j_1147_force_checked
#print axioms j_1148_force_checked
#print axioms j_1149_force_checked
#print axioms j_1150_force_checked
#print axioms j_1151_force_checked
#print axioms j_1152_force_checked
#print axioms j_1153_force_checked
#print axioms j_1154_force_checked
#print axioms j_1155_force_checked
#print axioms j_1156_force_checked
#print axioms j_1157_force_checked
#print axioms j_1158_force_checked
#print axioms j_1159_force_checked
#print axioms j_1160_force_checked
#print axioms j_1161_force_checked
#print axioms j_1162_force_checked
#print axioms j_1163_force_checked
#print axioms j_1164_force_checked
#print axioms j_1165_force_checked
#print axioms j_1166_force_checked
#print axioms j_1167_force_checked
#print axioms j_1168_force_checked
#print axioms j_1169_force_checked
#print axioms j_1170_force_checked
#print axioms j_1171_force_checked
#print axioms j_1172_force_checked
#print axioms j_1173_force_checked
#print axioms j_1174_force_checked
#print axioms j_1175_force_checked
#print axioms j_1176_force_checked
#print axioms j_1177_force_checked
#print axioms j_1178_force_checked
#print axioms j_1179_force_checked
#print axioms j_1180_force_checked
#print axioms j_1181_force_checked
#print axioms j_1182_force_checked
#print axioms j_1183_force_checked
#print axioms j_1184_force_checked
#print axioms j_1185_force_checked
#print axioms j_1186_force_checked
#print axioms j_1187_force_checked
#print axioms j_1188_force_checked
#print axioms j_1189_force_checked
#print axioms j_1190_force_checked
#print axioms j_1191_force_checked
#print axioms j_1192_force_checked
#print axioms j_1193_force_checked
#print axioms j_1194_force_checked
#print axioms j_1195_force_checked
#print axioms j_1196_force_checked
#print axioms j_1197_force_checked
#print axioms j_1198_force_checked
#print axioms j_1199_force_checked
#print axioms j_1200_force_checked
#print axioms j_1201_force_checked
#print axioms j_1202_force_checked
#print axioms j_1203_force_checked
#print axioms j_1204_force_checked
#print axioms j_1205_force_checked
#print axioms j_1206_force_checked
#print axioms j_1207_force_checked
#print axioms j_1208_force_checked
#print axioms j_1209_force_checked
#print axioms j_1210_force_checked
#print axioms j_1211_force_checked
#print axioms j_1212_force_checked
#print axioms j_1213_force_checked
#print axioms j_1214_force_checked
#print axioms j_1215_force_checked
#print axioms j_1216_force_checked
#print axioms j_1217_force_checked
#print axioms j_1218_force_checked
#print axioms j_1219_force_checked
#print axioms j_1220_force_checked
#print axioms j_1221_force_checked
#print axioms j_1222_force_checked
#print axioms j_1223_force_checked
#print axioms j_1224_force_checked
#print axioms j_1225_force_checked
#print axioms j_1226_force_checked
#print axioms j_1227_force_checked
#print axioms j_1228_force_checked
#print axioms j_1229_force_checked
#print axioms j_1230_force_checked
#print axioms j_1231_force_checked
#print axioms j_1232_force_checked
#print axioms j_1233_force_checked
#print axioms j_1234_force_checked
#print axioms j_1235_force_checked
#print axioms j_1236_force_checked
#print axioms j_1237_force_checked
#print axioms j_1238_force_checked
#print axioms j_1239_force_checked
#print axioms j_1240_force_checked
#print axioms j_1241_force_checked
#print axioms j_1242_force_checked
#print axioms j_1243_force_checked
#print axioms j_1244_force_checked
#print axioms j_1245_force_checked
#print axioms j_1246_force_checked
#print axioms j_1247_force_checked
#print axioms j_1248_force_checked
#print axioms j_1249_force_checked
#print axioms j_1250_force_checked
#print axioms j_1251_force_checked
#print axioms j_1252_force_checked
#print axioms j_1253_force_checked
#print axioms j_1254_force_checked
#print axioms j_1255_force_checked
#print axioms j_1256_force_checked
#print axioms j_1257_force_checked
#print axioms j_1258_force_checked
#print axioms j_1259_force_checked
#print axioms j_1260_force_checked
#print axioms j_1261_force_checked
#print axioms j_1262_force_checked
#print axioms j_1263_force_checked
#print axioms j_1264_force_checked
#print axioms j_1265_force_checked
#print axioms j_1266_force_checked
#print axioms j_1267_force_checked
#print axioms j_1268_force_checked
#print axioms j_1269_force_checked
#print axioms j_1270_force_checked
#print axioms j_1271_force_checked
#print axioms j_1272_force_checked
#print axioms j_1273_force_checked
#print axioms j_1274_force_checked
#print axioms j_1275_force_checked
#print axioms j_1276_force_checked
#print axioms j_1277_force_checked
#print axioms j_1278_force_checked
#print axioms j_1279_force_checked
#print axioms j_1280_force_checked
#print axioms j_1281_force_checked
#print axioms j_1282_force_checked
#print axioms j_1283_force_checked
#print axioms j_1284_force_checked
#print axioms j_1285_force_checked
#print axioms j_1286_force_checked
#print axioms j_1287_force_checked
#print axioms j_1288_force_checked
#print axioms j_1289_force_checked
#print axioms j_1290_force_checked
#print axioms j_1291_force_checked
#print axioms j_1292_force_checked
#print axioms j_1293_force_checked
#print axioms j_1294_force_checked
#print axioms j_1295_force_checked
#print axioms j_1296_force_checked
#print axioms j_1297_force_checked
#print axioms j_1298_force_checked
#print axioms j_1299_force_checked
#print axioms j_1300_force_checked
#print axioms j_1301_force_checked
#print axioms j_1302_force_checked
#print axioms j_1303_force_checked
#print axioms j_1304_force_checked
#print axioms j_1305_force_checked
#print axioms j_1306_force_checked
#print axioms j_1307_force_checked
#print axioms j_1308_force_checked
#print axioms j_1309_force_checked
#print axioms j_1310_force_checked
#print axioms j_1311_force_checked
#print axioms j_1312_force_checked
#print axioms j_1313_force_checked
#print axioms j_1314_force_checked
#print axioms j_1315_force_checked
#print axioms j_1316_force_checked
#print axioms j_1317_force_checked
#print axioms j_1318_force_checked
#print axioms j_1319_force_checked
#print axioms j_1320_force_checked
#print axioms j_1321_force_checked
#print axioms j_1322_force_checked
#print axioms j_1323_force_checked
#print axioms j_1324_force_checked
#print axioms j_1325_force_checked
#print axioms j_1326_force_checked
#print axioms j_1327_force_checked
#print axioms j_1328_force_checked
#print axioms j_1329_force_checked
#print axioms j_1330_force_checked
#print axioms j_1331_force_checked
#print axioms j_1332_force_checked
#print axioms j_1333_force_checked
#print axioms j_1334_force_checked
#print axioms j_1335_force_checked
#print axioms j_1336_force_checked
#print axioms j_1337_force_checked
#print axioms j_1338_force_checked
#print axioms j_1339_force_checked
#print axioms j_1340_force_checked
#print axioms j_1341_force_checked
#print axioms j_1342_force_checked
#print axioms j_1343_force_checked
#print axioms j_1344_force_checked
#print axioms j_1345_force_checked
#print axioms j_1346_force_checked
#print axioms j_1347_force_checked
#print axioms j_1348_force_checked
#print axioms j_1349_force_checked
#print axioms j_1350_force_checked
#print axioms j_1351_force_checked
#print axioms j_1352_force_checked
#print axioms j_1353_force_checked
#print axioms j_1354_force_checked
#print axioms j_1355_force_checked
#print axioms j_1356_force_checked
#print axioms j_1357_force_checked
#print axioms j_1358_force_checked
#print axioms j_1359_force_checked
#print axioms j_1360_force_checked
#print axioms j_1361_force_checked
#print axioms j_1362_force_checked
#print axioms j_1363_force_checked
#print axioms j_1364_force_checked
#print axioms j_1365_force_checked
#print axioms j_1366_force_checked
#print axioms j_1367_force_checked
#print axioms j_1368_force_checked
#print axioms j_1369_force_checked
#print axioms j_1370_force_checked
#print axioms j_1371_force_checked
#print axioms j_1372_force_checked
#print axioms j_1373_force_checked
#print axioms j_1374_force_checked
#print axioms j_1375_force_checked
#print axioms j_1376_force_checked
#print axioms j_1377_force_checked
#print axioms j_1378_force_checked
#print axioms j_1379_force_checked
#print axioms j_1380_force_checked
#print axioms j_1381_force_checked
#print axioms j_1382_force_checked
#print axioms j_1383_force_checked
#print axioms j_1384_force_checked
#print axioms j_1385_force_checked
#print axioms j_1386_force_checked
#print axioms j_1387_force_checked
#print axioms j_1388_force_checked
#print axioms j_1389_force_checked
#print axioms j_1390_force_checked
#print axioms j_1391_force_checked
#print axioms j_1392_force_checked
#print axioms j_1393_force_checked
#print axioms j_1394_force_checked
#print axioms j_1395_force_checked
#print axioms j_1396_force_checked
#print axioms j_1397_force_checked
#print axioms j_1398_force_checked
#print axioms j_1399_force_checked
#print axioms j_1400_force_checked
#print axioms j_1401_force_checked
#print axioms j_1402_force_checked
#print axioms j_1403_force_checked
#print axioms j_1404_force_checked
#print axioms j_1405_force_checked
#print axioms j_1406_force_checked
#print axioms j_1407_force_checked
#print axioms j_1408_force_checked
#print axioms j_1409_force_checked
#print axioms j_1410_force_checked
#print axioms j_1411_force_checked
#print axioms j_1412_force_checked
#print axioms j_1413_force_checked
#print axioms j_1414_force_checked
#print axioms j_1415_force_checked
#print axioms j_1416_force_checked
#print axioms j_1417_force_checked
#print axioms j_1418_force_checked
#print axioms j_1419_force_checked
#print axioms j_1420_force_checked
#print axioms j_1421_force_checked
#print axioms j_1422_force_checked
#print axioms j_1423_force_checked
#print axioms j_1424_force_checked
#print axioms j_1425_force_checked
#print axioms j_1426_force_checked
#print axioms j_1427_force_checked
#print axioms j_1428_force_checked
#print axioms j_1429_force_checked
#print axioms j_1430_force_checked
#print axioms j_1431_force_checked
#print axioms j_1432_force_checked
#print axioms j_1433_force_checked
#print axioms j_1434_force_checked
#print axioms j_1435_force_checked
#print axioms j_1436_force_checked
#print axioms j_1437_force_checked
#print axioms j_1438_force_checked
#print axioms j_1439_force_checked
#print axioms j_1440_force_checked
#print axioms j_1441_force_checked
#print axioms j_1442_force_checked
#print axioms j_1443_force_checked
#print axioms j_1444_force_checked
#print axioms j_1445_force_checked
#print axioms j_1446_force_checked
#print axioms j_1447_force_checked
#print axioms j_1448_force_checked
#print axioms j_1449_force_checked
#print axioms j_1450_force_checked
#print axioms j_1451_force_checked
#print axioms j_1452_force_checked
#print axioms j_1453_force_checked
#print axioms j_1454_force_checked
#print axioms j_1455_force_checked
#print axioms j_1456_force_checked
#print axioms j_1457_force_checked
#print axioms j_1458_force_checked
#print axioms j_1459_force_checked
#print axioms j_1460_force_checked
#print axioms j_1461_force_checked
#print axioms j_1462_force_checked
#print axioms j_1463_force_checked
#print axioms j_1464_force_checked
#print axioms j_1465_force_checked
#print axioms j_1466_force_checked
#print axioms j_1467_force_checked
#print axioms j_1468_force_checked
#print axioms j_1469_force_checked
#print axioms j_1470_force_checked
#print axioms j_1471_force_checked
#print axioms j_1472_force_checked
#print axioms j_1473_force_checked
#print axioms j_1474_force_checked
#print axioms j_1475_force_checked
#print axioms j_1476_force_checked
#print axioms j_1477_force_checked
#print axioms j_1478_force_checked
#print axioms j_1479_force_checked
#print axioms j_1480_force_checked
#print axioms j_1481_force_checked
#print axioms j_1482_force_checked
#print axioms j_1483_force_checked
#print axioms j_1484_force_checked
#print axioms j_1485_force_checked
#print axioms j_1486_force_checked
#print axioms j_1487_force_checked
#print axioms j_1488_force_checked
#print axioms j_1489_force_checked
#print axioms j_1490_force_checked
#print axioms j_1491_force_checked
#print axioms j_1492_force_checked
#print axioms j_1493_force_checked
#print axioms j_1494_force_checked
#print axioms j_1495_force_checked
#print axioms j_1496_force_checked
#print axioms j_1497_force_checked
#print axioms j_1498_force_checked
#print axioms j_1499_force_checked
#print axioms j_1500_force_checked
#print axioms j_1501_force_checked
#print axioms j_1502_force_checked
#print axioms j_1503_force_checked
#print axioms j_1504_force_checked
#print axioms j_1505_force_checked
#print axioms j_1506_force_checked
#print axioms j_1507_force_checked
#print axioms j_1508_force_checked
#print axioms j_1509_force_checked
#print axioms j_1510_force_checked
#print axioms j_1511_force_checked
#print axioms j_1512_force_checked
#print axioms j_1513_force_checked
#print axioms j_1514_force_checked
#print axioms j_1515_force_checked
#print axioms j_1516_force_checked
#print axioms j_1517_force_checked
#print axioms j_1518_force_checked
#print axioms j_1519_force_checked
#print axioms j_1520_force_checked
#print axioms j_1521_force_checked
#print axioms j_1522_force_checked
#print axioms j_1523_force_checked
#print axioms j_1524_force_checked
#print axioms j_1525_force_checked
#print axioms j_1526_force_checked
#print axioms j_1527_force_checked
#print axioms j_1528_force_checked
#print axioms j_1529_force_checked
#print axioms j_1530_force_checked
#print axioms j_1531_force_checked
#print axioms j_1532_force_checked
#print axioms j_1533_force_checked
#print axioms j_1534_force_checked
#print axioms j_1535_force_checked
#print axioms j_1536_force_checked
#print axioms j_1537_force_checked
#print axioms j_1538_force_checked
#print axioms j_1539_force_checked
#print axioms j_1540_force_checked
#print axioms j_1541_force_checked
#print axioms j_1542_force_checked
#print axioms j_1543_force_checked
#print axioms j_1544_force_checked
#print axioms j_1545_force_checked
#print axioms j_1546_force_checked
#print axioms j_1547_force_checked
#print axioms j_1548_force_checked
#print axioms j_1549_force_checked
#print axioms j_1550_force_checked
#print axioms j_1551_force_checked
#print axioms j_1552_force_checked
#print axioms j_1553_force_checked
#print axioms j_1554_force_checked
#print axioms j_1555_force_checked
#print axioms j_1556_force_checked
#print axioms j_1557_force_checked
#print axioms j_1558_force_checked
#print axioms j_1559_force_checked
#print axioms j_1560_force_checked
end Cert_Contact
