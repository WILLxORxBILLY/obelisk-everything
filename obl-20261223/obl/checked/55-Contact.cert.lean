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

def alg_s0000_0a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_xr)
theorem alg_s0000_0a_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_0a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_0b : ObeliskDictionary.SignedWord 4 := alg_s0000_0a
theorem alg_s0000_0b_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_0b (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_0c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s0000_0b)
theorem alg_s0000_0c_verified : ObeliskDictionary.SignedWord.eqWord alg_s0000_0c (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sp0000_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s0000_0c (ObeliskDictionary.SignedWord.inv alg_e0000_0))
theorem alg_sp0000_0_verified : ObeliskDictionary.SignedWord.eqWord alg_sp0000_0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s0000_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0000 alg_s0000_0c) (ObeliskDictionary.SignedWord.inv alg_z0000))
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

def alg_x_V0011_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0011)
theorem alg_x_V0011_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_Ut (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0011_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0011_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0011_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0011_U (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U0011t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U0011t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U0011_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_Vt : ObeliskDictionary.SignedWord 4 := alg_x_U0011
theorem alg_x_U0011_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_Vt (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0011_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0011 alg_x_U0011_Vt) (ObeliskDictionary.SignedWord.inv alg_z0011))
theorem alg_x_U0011_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0011_V (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0011_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0011_U (ObeliskDictionary.SignedWord.inv alg_x_U0011_V))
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

def alg_x_V0101_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0101)
theorem alg_x_V0101_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_Ut (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0101_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0101_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0101_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0101_U (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0101t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U0101t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0101t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0101 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U0101t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U0101_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0101 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0101_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0101 alg_x_U0101)
theorem alg_x_U0101_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0101_Vt (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0101_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0101 alg_x_U0101_Vt) (ObeliskDictionary.SignedWord.inv alg_z0101))
theorem alg_x_U0101_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0101_V (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0101_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0101_U (ObeliskDictionary.SignedWord.inv alg_x_U0101_V))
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

def alg_x_V0110_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V0110)
theorem alg_x_V0110_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_Ut (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V0110_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V0110_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V0110_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V0110_U (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0110t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0110_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_x_U0110)
theorem alg_x_U0110_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0110_Vt (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U0110_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_x_U0110_Vt) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_x_U0110_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U0110_V (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V0110_U (ObeliskDictionary.SignedWord.inv alg_x_U0110_V))
theorem alg_q0110_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_y)
theorem alg_y_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_y_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y_V0110)
theorem alg_y_V0110_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_Ut (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V0110_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V0110_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_V0110_U_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V0110_U (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y)
theorem alg_y_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_y_U0110)
theorem alg_y_U0110_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_Vt (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U0110_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_y_U0110_Vt) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_y_U0110_V_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U0110_V (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_y : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_y_V0110_U (ObeliskDictionary.SignedWord.inv alg_y_U0110_V))
theorem alg_q0110_y_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_y (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_z0110)
theorem alg_z0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_z0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z0110_V0110)
theorem alg_z0110_V0110_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_Ut (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_V0110_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110_V0110_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z0110_V0110_U_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_V0110_U (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z0110)
theorem alg_z0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_z0110_U0110)
theorem alg_z0110_U0110_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_Vt (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z0110_U0110_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_z0110_U0110_Vt) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_z0110_U0110_V_verified : ObeliskDictionary.SignedWord.eqWord alg_z0110_U0110_V (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_z0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z0110_V0110_U (ObeliskDictionary.SignedWord.inv alg_z0110_U0110_V))
theorem alg_q0110_z0110_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_z0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_w0110)
theorem alg_w0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_w0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w0110_V0110)
theorem alg_w0110_V0110_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_Ut (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_V0110_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110_V0110_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w0110_V0110_U_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_V0110_U (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w0110)
theorem alg_w0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_w0110_U0110)
theorem alg_w0110_U0110_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_Vt (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w0110_U0110_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_w0110_U0110_Vt) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_w0110_U0110_V_verified : ObeliskDictionary.SignedWord.eqWord alg_w0110_U0110_V (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_w0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w0110_V0110_U (ObeliskDictionary.SignedWord.inv alg_w0110_U0110_V))
theorem alg_q0110_w0110_verified : ObeliskDictionary.SignedWord.eqWord alg_q0110_w0110 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_o0110)
theorem alg_o0110_V0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110_V0110t) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_o0110_V0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_Ut : ObeliskDictionary.SignedWord 4 := alg_o0110_V0110
theorem alg_o0110_V0110_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_Ut (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_V0110_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110_V0110_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o0110_V0110_U_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_V0110_U (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110t : ObeliskDictionary.SignedWord 4 := alg_o0110
theorem alg_o0110_U0110t_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110t (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o0110_U0110t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o0110_U0110_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz0110 alg_o0110_U0110)
theorem alg_o0110_U0110_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_Vt (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o0110_U0110_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z0110 alg_o0110_U0110_Vt) (ObeliskDictionary.SignedWord.inv alg_z0110))
theorem alg_o0110_U0110_V_verified : ObeliskDictionary.SignedWord.eqWord alg_o0110_U0110_V (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q0110_o0110 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_o0110_V0110_U (ObeliskDictionary.SignedWord.inv alg_o0110_U0110_V))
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

def alg_x_V1001_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1001)
theorem alg_x_V1001_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_Ut (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1001_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1001_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1001_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1001_U (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1001t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1001_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_x_U1001)
theorem alg_x_U1001_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1001_Vt (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1001_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_x_U1001_Vt) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_x_U1001_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1001_V (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1001_U (ObeliskDictionary.SignedWord.inv alg_x_U1001_V))
theorem alg_q1001_x_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_x (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_y)
theorem alg_y_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_y_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y_V1001)
theorem alg_y_V1001_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_Ut (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_V1001_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_V1001_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_V1001_U_verified : ObeliskDictionary.SignedWord.eqWord alg_y_V1001_U (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_y)
theorem alg_y_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U1001t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_y_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_y_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U1001 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U1001_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_y_U1001)
theorem alg_y_U1001_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U1001_Vt (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_y_U1001_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_y_U1001_Vt) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_y_U1001_V_verified : ObeliskDictionary.SignedWord.eqWord alg_y_U1001_V (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_y : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_y_V1001_U (ObeliskDictionary.SignedWord.inv alg_y_U1001_V))
theorem alg_q1001_y_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_y (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_z1001)
theorem alg_z1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001t (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_z1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001 (⟨fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z1001_V1001)
theorem alg_z1001_V1001_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_Ut (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_V1001_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001_V1001_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z1001_V1001_U_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_V1001_U (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_z1001)
theorem alg_z1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001t (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_z1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_z1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001 (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_z1001_U1001)
theorem alg_z1001_U1001_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_Vt (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_z1001_U1001_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_z1001_U1001_Vt) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_z1001_U1001_V_verified : ObeliskDictionary.SignedWord.eqWord alg_z1001_U1001_V (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_z1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_z1001_V1001_U (ObeliskDictionary.SignedWord.inv alg_z1001_U1001_V))
theorem alg_q1001_z1001_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_z1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_w1001)
theorem alg_w1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001t (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_w1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001 (⟨fun (i : Fin 4) => ([false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w1001_V1001)
theorem alg_w1001_V1001_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_Ut (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_V1001_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001_V1001_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w1001_V1001_U_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_V1001_U (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_w1001)
theorem alg_w1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_w1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_w1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_w1001_U1001)
theorem alg_w1001_U1001_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_Vt (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_w1001_U1001_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_w1001_U1001_Vt) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_w1001_U1001_V_verified : ObeliskDictionary.SignedWord.eqWord alg_w1001_U1001_V (⟨fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_w1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_w1001_V1001_U (ObeliskDictionary.SignedWord.inv alg_w1001_U1001_V))
theorem alg_q1001_w1001_verified : ObeliskDictionary.SignedWord.eqWord alg_q1001_w1001 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_o1001)
theorem alg_o1001_V1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001t (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o1001_V1001t) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_o1001_V1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_Ut : ObeliskDictionary.SignedWord 4 := alg_o1001_V1001
theorem alg_o1001_V1001_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_Ut (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_V1001_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o1001_V1001_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o1001_V1001_U_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_V1001_U (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_U1001t : ObeliskDictionary.SignedWord 4 := alg_o1001
theorem alg_o1001_U1001t_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_U1001t (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_U1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_o1001_U1001t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_o1001_U1001_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_U1001 (⟨fun (i : Fin 4) => ([false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_U1001_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1001 alg_o1001_U1001)
theorem alg_o1001_U1001_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_U1001_Vt (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_o1001_U1001_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1001 alg_o1001_U1001_Vt) (ObeliskDictionary.SignedWord.inv alg_z1001))
theorem alg_o1001_U1001_V_verified : ObeliskDictionary.SignedWord.eqWord alg_o1001_U1001_V (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, true, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1001_o1001 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_o1001_V1001_U (ObeliskDictionary.SignedWord.inv alg_o1001_U1001_V))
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

def alg_x_V1010_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1010)
theorem alg_x_V1010_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_Ut (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1010_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1010_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1010_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1010_U (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1010t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U1010t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1010t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1010 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U1010t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U1010_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1010 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1010_Vt : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lz1010 alg_x_U1010)
theorem alg_x_U1010_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1010_Vt (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1010_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1010 alg_x_U1010_Vt) (ObeliskDictionary.SignedWord.inv alg_z1010))
theorem alg_x_U1010_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1010_V (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1010_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1010_U (ObeliskDictionary.SignedWord.inv alg_x_U1010_V))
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

def alg_x_V1100_Ut : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x_V1100)
theorem alg_x_V1100_Ut_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_Ut (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_V1100_U : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_V1100_Ut) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_V1100_U_verified : ObeliskDictionary.SignedWord.eqWord alg_x_V1100_U (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1100t : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_lx alg_x)
theorem alg_x_U1100t_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1100t (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1100 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_x alg_x_U1100t) (ObeliskDictionary.SignedWord.inv alg_x))
theorem alg_x_U1100_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1100 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1100_Vt : ObeliskDictionary.SignedWord 4 := alg_x_U1100
theorem alg_x_U1100_Vt_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1100_Vt (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_x_U1100_V : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1100 alg_x_U1100_Vt) (ObeliskDictionary.SignedWord.inv alg_z1100))
theorem alg_x_U1100_V_verified : ObeliskDictionary.SignedWord.eqWord alg_x_U1100_V (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_q1100_x : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_x_V1100_U (ObeliskDictionary.SignedWord.inv alg_x_U1100_V))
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

def alg_r1111_0a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_xr)
theorem alg_r1111_0a_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_0a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_0b : ObeliskDictionary.SignedWord 4 := alg_r1111_0a
theorem alg_r1111_0b_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_0b (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_0c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_r1111_0b)
theorem alg_r1111_0c_verified : ObeliskDictionary.SignedWord.eqWord alg_r1111_0c (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_e1111_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_xr alg_x)
theorem alg_e1111_0_verified : ObeliskDictionary.SignedWord.eqWord alg_e1111_0 (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_p1111_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_r1111_0c (ObeliskDictionary.SignedWord.inv alg_e1111_0))
theorem alg_p1111_0_verified : ObeliskDictionary.SignedWord.eqWord alg_p1111_0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_zm_z1111 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_zr alg_z1111)
theorem alg_zm_z1111_verified : ObeliskDictionary.SignedWord.eqWord alg_zm_z1111 (⟨fun (i : Fin 4) => ([true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_r1111_1a : ObeliskDictionary.SignedWord 4 := alg_r1111_0c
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

def alg_s1111_0a : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_mi1 alg_zm_x) alg_xr)
theorem alg_s1111_0a_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_0a (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_0b : ObeliskDictionary.SignedWord 4 := alg_s1111_0a
theorem alg_s1111_0b_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_0b (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_0c : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_i1 alg_zr) alg_s1111_0b)
theorem alg_s1111_0c_verified : ObeliskDictionary.SignedWord.eqWord alg_s1111_0c (⟨fun (i : Fin 4) => ([true, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_sp1111_0 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul alg_s1111_0c (ObeliskDictionary.SignedWord.inv alg_e1111_0))
theorem alg_sp1111_0_verified : ObeliskDictionary.SignedWord.eqWord alg_sp1111_0 (⟨fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 4) => ([false, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 4) = true := by decide

def alg_s1111_1 : ObeliskDictionary.SignedWord 4 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_z1111 alg_s1111_0c) (ObeliskDictionary.SignedWord.inv alg_z1111))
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
def fq_134_list : List Bool := [false]
def fq_134 (i : Fin 1) : Bool := fq_134_list.getD i.1 false
theorem j_134_force_checked : ObeliskDictionary.evalForce fw_134 0 fq_134 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_135_list : List Nat := [0]
def fw_135 (i : Fin 1) : Nat := fw_135_list.getD i.1 0
def fq_135_list : List Bool := [true]
def fq_135 (i : Fin 1) : Bool := fq_135_list.getD i.1 false
theorem j_135_force_checked : ObeliskDictionary.evalForce fw_135 0 fq_135 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_146_list : List Bool := [true]
def fq_146 (i : Fin 1) : Bool := fq_146_list.getD i.1 false
theorem j_146_force_checked : ObeliskDictionary.evalForce fw_146 0 fq_146 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_150_list : List Bool := [true]
def fq_150 (i : Fin 1) : Bool := fq_150_list.getD i.1 false
theorem j_150_force_checked : ObeliskDictionary.evalForce fw_150 0 fq_150 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_151_list : List Nat := [0]
def fw_151 (i : Fin 1) : Nat := fw_151_list.getD i.1 0
def fq_151_list : List Bool := [true]
def fq_151 (i : Fin 1) : Bool := fq_151_list.getD i.1 false
theorem j_151_force_checked : ObeliskDictionary.evalForce fw_151 0 fq_151 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_152_list : List Nat := [0]
def fw_152 (i : Fin 1) : Nat := fw_152_list.getD i.1 0
def fq_152_list : List Bool := [false]
def fq_152 (i : Fin 1) : Bool := fq_152_list.getD i.1 false
theorem j_152_force_checked : ObeliskDictionary.evalForce fw_152 0 fq_152 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_153_list : List Nat := [0]
def fw_153 (i : Fin 1) : Nat := fw_153_list.getD i.1 0
def fq_153_list : List Bool := [true]
def fq_153 (i : Fin 1) : Bool := fq_153_list.getD i.1 false
theorem j_153_force_checked : ObeliskDictionary.evalForce fw_153 0 fq_153 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_154_list : List Nat := [0]
def fw_154 (i : Fin 1) : Nat := fw_154_list.getD i.1 0
def fq_154_list : List Bool := [false]
def fq_154 (i : Fin 1) : Bool := fq_154_list.getD i.1 false
theorem j_154_force_checked : ObeliskDictionary.evalForce fw_154 0 fq_154 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_155_list : List Nat := [0]
def fw_155 (i : Fin 1) : Nat := fw_155_list.getD i.1 0
def fq_155_list : List Bool := [true]
def fq_155 (i : Fin 1) : Bool := fq_155_list.getD i.1 false
theorem j_155_force_checked : ObeliskDictionary.evalForce fw_155 0 fq_155 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_156_list : List Nat := [0]
def fw_156 (i : Fin 1) : Nat := fw_156_list.getD i.1 0
def fq_156_list : List Bool := [true]
def fq_156 (i : Fin 1) : Bool := fq_156_list.getD i.1 false
theorem j_156_force_checked : ObeliskDictionary.evalForce fw_156 0 fq_156 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_157_list : List Nat := [0]
def fw_157 (i : Fin 1) : Nat := fw_157_list.getD i.1 0
def fq_157_list : List Bool := [true]
def fq_157 (i : Fin 1) : Bool := fq_157_list.getD i.1 false
theorem j_157_force_checked : ObeliskDictionary.evalForce fw_157 0 fq_157 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_160_list : List Bool := [true]
def fq_160 (i : Fin 1) : Bool := fq_160_list.getD i.1 false
theorem j_160_force_checked : ObeliskDictionary.evalForce fw_160 0 fq_160 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_163_list : List Bool := [true]
def fq_163 (i : Fin 1) : Bool := fq_163_list.getD i.1 false
theorem j_163_force_checked : ObeliskDictionary.evalForce fw_163 0 fq_163 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_164_list : List Nat := [0]
def fw_164 (i : Fin 1) : Nat := fw_164_list.getD i.1 0
def fq_164_list : List Bool := [true]
def fq_164 (i : Fin 1) : Bool := fq_164_list.getD i.1 false
theorem j_164_force_checked : ObeliskDictionary.evalForce fw_164 0 fq_164 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_165_list : List Nat := [0]
def fw_165 (i : Fin 1) : Nat := fw_165_list.getD i.1 0
def fq_165_list : List Bool := [true]
def fq_165 (i : Fin 1) : Bool := fq_165_list.getD i.1 false
theorem j_165_force_checked : ObeliskDictionary.evalForce fw_165 0 fq_165 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_173_list : List Bool := [false]
def fq_173 (i : Fin 1) : Bool := fq_173_list.getD i.1 false
theorem j_173_force_checked : ObeliskDictionary.evalForce fw_173 0 fq_173 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_177_list : List Bool := [true]
def fq_177 (i : Fin 1) : Bool := fq_177_list.getD i.1 false
theorem j_177_force_checked : ObeliskDictionary.evalForce fw_177 0 fq_177 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_181_list : List Bool := [false]
def fq_181 (i : Fin 1) : Bool := fq_181_list.getD i.1 false
theorem j_181_force_checked : ObeliskDictionary.evalForce fw_181 0 fq_181 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_182_list : List Nat := [0]
def fw_182 (i : Fin 1) : Nat := fw_182_list.getD i.1 0
def fq_182_list : List Bool := [true]
def fq_182 (i : Fin 1) : Bool := fq_182_list.getD i.1 false
theorem j_182_force_checked : ObeliskDictionary.evalForce fw_182 0 fq_182 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_208_list : List Bool := [true]
def fq_208 (i : Fin 1) : Bool := fq_208_list.getD i.1 false
theorem j_208_force_checked : ObeliskDictionary.evalForce fw_208 0 fq_208 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_209_list : List Nat := [0]
def fw_209 (i : Fin 1) : Nat := fw_209_list.getD i.1 0
def fq_209_list : List Bool := [true]
def fq_209 (i : Fin 1) : Bool := fq_209_list.getD i.1 false
theorem j_209_force_checked : ObeliskDictionary.evalForce fw_209 0 fq_209 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_210_list : List Nat := [0]
def fw_210 (i : Fin 1) : Nat := fw_210_list.getD i.1 0
def fq_210_list : List Bool := [true]
def fq_210 (i : Fin 1) : Bool := fq_210_list.getD i.1 false
theorem j_210_force_checked : ObeliskDictionary.evalForce fw_210 0 fq_210 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_215_list : List Bool := [false]
def fq_215 (i : Fin 1) : Bool := fq_215_list.getD i.1 false
theorem j_215_force_checked : ObeliskDictionary.evalForce fw_215 0 fq_215 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_221_list : List Bool := [true]
def fq_221 (i : Fin 1) : Bool := fq_221_list.getD i.1 false
theorem j_221_force_checked : ObeliskDictionary.evalForce fw_221 0 fq_221 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_222_list : List Nat := [0]
def fw_222 (i : Fin 1) : Nat := fw_222_list.getD i.1 0
def fq_222_list : List Bool := [true]
def fq_222 (i : Fin 1) : Bool := fq_222_list.getD i.1 false
theorem j_222_force_checked : ObeliskDictionary.evalForce fw_222 0 fq_222 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_223_list : List Nat := [0]
def fw_223 (i : Fin 1) : Nat := fw_223_list.getD i.1 0
def fq_223_list : List Bool := [true]
def fq_223 (i : Fin 1) : Bool := fq_223_list.getD i.1 false
theorem j_223_force_checked : ObeliskDictionary.evalForce fw_223 0 fq_223 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_226_list : List Bool := [false]
def fq_226 (i : Fin 1) : Bool := fq_226_list.getD i.1 false
theorem j_226_force_checked : ObeliskDictionary.evalForce fw_226 0 fq_226 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_227_list : List Nat := [0]
def fw_227 (i : Fin 1) : Nat := fw_227_list.getD i.1 0
def fq_227_list : List Bool := [false]
def fq_227 (i : Fin 1) : Bool := fq_227_list.getD i.1 false
theorem j_227_force_checked : ObeliskDictionary.evalForce fw_227 0 fq_227 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_230_list : List Bool := [false]
def fq_230 (i : Fin 1) : Bool := fq_230_list.getD i.1 false
theorem j_230_force_checked : ObeliskDictionary.evalForce fw_230 0 fq_230 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_231_list : List Nat := [0]
def fw_231 (i : Fin 1) : Nat := fw_231_list.getD i.1 0
def fq_231_list : List Bool := [false]
def fq_231 (i : Fin 1) : Bool := fq_231_list.getD i.1 false
theorem j_231_force_checked : ObeliskDictionary.evalForce fw_231 0 fq_231 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_232_list : List Nat := [0]
def fw_232 (i : Fin 1) : Nat := fw_232_list.getD i.1 0
def fq_232_list : List Bool := [false]
def fq_232 (i : Fin 1) : Bool := fq_232_list.getD i.1 false
theorem j_232_force_checked : ObeliskDictionary.evalForce fw_232 0 fq_232 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_233_list : List Nat := [0]
def fw_233 (i : Fin 1) : Nat := fw_233_list.getD i.1 0
def fq_233_list : List Bool := [false]
def fq_233 (i : Fin 1) : Bool := fq_233_list.getD i.1 false
theorem j_233_force_checked : ObeliskDictionary.evalForce fw_233 0 fq_233 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_234_list : List Nat := [0]
def fw_234 (i : Fin 1) : Nat := fw_234_list.getD i.1 0
def fq_234_list : List Bool := [true]
def fq_234 (i : Fin 1) : Bool := fq_234_list.getD i.1 false
theorem j_234_force_checked : ObeliskDictionary.evalForce fw_234 0 fq_234 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_237_list : List Bool := [false]
def fq_237 (i : Fin 1) : Bool := fq_237_list.getD i.1 false
theorem j_237_force_checked : ObeliskDictionary.evalForce fw_237 0 fq_237 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_240_list : List Bool := [false]
def fq_240 (i : Fin 1) : Bool := fq_240_list.getD i.1 false
theorem j_240_force_checked : ObeliskDictionary.evalForce fw_240 0 fq_240 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_241_list : List Nat := [0]
def fw_241 (i : Fin 1) : Nat := fw_241_list.getD i.1 0
def fq_241_list : List Bool := [false]
def fq_241 (i : Fin 1) : Bool := fq_241_list.getD i.1 false
theorem j_241_force_checked : ObeliskDictionary.evalForce fw_241 0 fq_241 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_247_list : List Bool := [true]
def fq_247 (i : Fin 1) : Bool := fq_247_list.getD i.1 false
theorem j_247_force_checked : ObeliskDictionary.evalForce fw_247 0 fq_247 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_250_list : List Bool := [true]
def fq_250 (i : Fin 1) : Bool := fq_250_list.getD i.1 false
theorem j_250_force_checked : ObeliskDictionary.evalForce fw_250 0 fq_250 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_251_list : List Nat := [0]
def fw_251 (i : Fin 1) : Nat := fw_251_list.getD i.1 0
def fq_251_list : List Bool := [true]
def fq_251 (i : Fin 1) : Bool := fq_251_list.getD i.1 false
theorem j_251_force_checked : ObeliskDictionary.evalForce fw_251 0 fq_251 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_262_list : List Bool := [true]
def fq_262 (i : Fin 1) : Bool := fq_262_list.getD i.1 false
theorem j_262_force_checked : ObeliskDictionary.evalForce fw_262 0 fq_262 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_263_list : List Nat := [0]
def fw_263 (i : Fin 1) : Nat := fw_263_list.getD i.1 0
def fq_263_list : List Bool := [true]
def fq_263 (i : Fin 1) : Bool := fq_263_list.getD i.1 false
theorem j_263_force_checked : ObeliskDictionary.evalForce fw_263 0 fq_263 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_264_list : List Nat := [0]
def fw_264 (i : Fin 1) : Nat := fw_264_list.getD i.1 0
def fq_264_list : List Bool := [true]
def fq_264 (i : Fin 1) : Bool := fq_264_list.getD i.1 false
theorem j_264_force_checked : ObeliskDictionary.evalForce fw_264 0 fq_264 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_265_list : List Nat := [0]
def fw_265 (i : Fin 1) : Nat := fw_265_list.getD i.1 0
def fq_265_list : List Bool := [false]
def fq_265 (i : Fin 1) : Bool := fq_265_list.getD i.1 false
theorem j_265_force_checked : ObeliskDictionary.evalForce fw_265 0 fq_265 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_266_list : List Nat := [0]
def fw_266 (i : Fin 1) : Nat := fw_266_list.getD i.1 0
def fq_266_list : List Bool := [true]
def fq_266 (i : Fin 1) : Bool := fq_266_list.getD i.1 false
theorem j_266_force_checked : ObeliskDictionary.evalForce fw_266 0 fq_266 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_267_list : List Nat := [0]
def fw_267 (i : Fin 1) : Nat := fw_267_list.getD i.1 0
def fq_267_list : List Bool := [false]
def fq_267 (i : Fin 1) : Bool := fq_267_list.getD i.1 false
theorem j_267_force_checked : ObeliskDictionary.evalForce fw_267 0 fq_267 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_268_list : List Nat := [0]
def fw_268 (i : Fin 1) : Nat := fw_268_list.getD i.1 0
def fq_268_list : List Bool := [true]
def fq_268 (i : Fin 1) : Bool := fq_268_list.getD i.1 false
theorem j_268_force_checked : ObeliskDictionary.evalForce fw_268 0 fq_268 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_269_list : List Nat := [0]
def fw_269 (i : Fin 1) : Nat := fw_269_list.getD i.1 0
def fq_269_list : List Bool := [false]
def fq_269 (i : Fin 1) : Bool := fq_269_list.getD i.1 false
theorem j_269_force_checked : ObeliskDictionary.evalForce fw_269 0 fq_269 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_270_list : List Nat := [0]
def fw_270 (i : Fin 1) : Nat := fw_270_list.getD i.1 0
def fq_270_list : List Bool := [true]
def fq_270 (i : Fin 1) : Bool := fq_270_list.getD i.1 false
theorem j_270_force_checked : ObeliskDictionary.evalForce fw_270 0 fq_270 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_271_list : List Nat := [0]
def fw_271 (i : Fin 1) : Nat := fw_271_list.getD i.1 0
def fq_271_list : List Bool := [false]
def fq_271 (i : Fin 1) : Bool := fq_271_list.getD i.1 false
theorem j_271_force_checked : ObeliskDictionary.evalForce fw_271 0 fq_271 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_272_list : List Nat := [0]
def fw_272 (i : Fin 1) : Nat := fw_272_list.getD i.1 0
def fq_272_list : List Bool := [true]
def fq_272 (i : Fin 1) : Bool := fq_272_list.getD i.1 false
theorem j_272_force_checked : ObeliskDictionary.evalForce fw_272 0 fq_272 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_273_list : List Nat := [0]
def fw_273 (i : Fin 1) : Nat := fw_273_list.getD i.1 0
def fq_273_list : List Bool := [true]
def fq_273 (i : Fin 1) : Bool := fq_273_list.getD i.1 false
theorem j_273_force_checked : ObeliskDictionary.evalForce fw_273 0 fq_273 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_276_list : List Bool := [true]
def fq_276 (i : Fin 1) : Bool := fq_276_list.getD i.1 false
theorem j_276_force_checked : ObeliskDictionary.evalForce fw_276 0 fq_276 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_277_list : List Nat := [0]
def fw_277 (i : Fin 1) : Nat := fw_277_list.getD i.1 0
def fq_277_list : List Bool := [true]
def fq_277 (i : Fin 1) : Bool := fq_277_list.getD i.1 false
theorem j_277_force_checked : ObeliskDictionary.evalForce fw_277 0 fq_277 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_278_list : List Nat := [0]
def fw_278 (i : Fin 1) : Nat := fw_278_list.getD i.1 0
def fq_278_list : List Bool := [false]
def fq_278 (i : Fin 1) : Bool := fq_278_list.getD i.1 false
theorem j_278_force_checked : ObeliskDictionary.evalForce fw_278 0 fq_278 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_279_list : List Nat := [0]
def fw_279 (i : Fin 1) : Nat := fw_279_list.getD i.1 0
def fq_279_list : List Bool := [true]
def fq_279 (i : Fin 1) : Bool := fq_279_list.getD i.1 false
theorem j_279_force_checked : ObeliskDictionary.evalForce fw_279 0 fq_279 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_282_list : List Bool := [true]
def fq_282 (i : Fin 1) : Bool := fq_282_list.getD i.1 false
theorem j_282_force_checked : ObeliskDictionary.evalForce fw_282 0 fq_282 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_283_list : List Nat := [0]
def fw_283 (i : Fin 1) : Nat := fw_283_list.getD i.1 0
def fq_283_list : List Bool := [true]
def fq_283 (i : Fin 1) : Bool := fq_283_list.getD i.1 false
theorem j_283_force_checked : ObeliskDictionary.evalForce fw_283 0 fq_283 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_284_list : List Nat := [0]
def fw_284 (i : Fin 1) : Nat := fw_284_list.getD i.1 0
def fq_284_list : List Bool := [false]
def fq_284 (i : Fin 1) : Bool := fq_284_list.getD i.1 false
theorem j_284_force_checked : ObeliskDictionary.evalForce fw_284 0 fq_284 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_285_list : List Nat := [0]
def fw_285 (i : Fin 1) : Nat := fw_285_list.getD i.1 0
def fq_285_list : List Bool := [false]
def fq_285 (i : Fin 1) : Bool := fq_285_list.getD i.1 false
theorem j_285_force_checked : ObeliskDictionary.evalForce fw_285 0 fq_285 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_286_list : List Nat := [0]
def fw_286 (i : Fin 1) : Nat := fw_286_list.getD i.1 0
def fq_286_list : List Bool := [true]
def fq_286 (i : Fin 1) : Bool := fq_286_list.getD i.1 false
theorem j_286_force_checked : ObeliskDictionary.evalForce fw_286 0 fq_286 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_287_list : List Nat := [0]
def fw_287 (i : Fin 1) : Nat := fw_287_list.getD i.1 0
def fq_287_list : List Bool := [true]
def fq_287 (i : Fin 1) : Bool := fq_287_list.getD i.1 false
theorem j_287_force_checked : ObeliskDictionary.evalForce fw_287 0 fq_287 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_290_list : List Bool := [true]
def fq_290 (i : Fin 1) : Bool := fq_290_list.getD i.1 false
theorem j_290_force_checked : ObeliskDictionary.evalForce fw_290 0 fq_290 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_291_list : List Nat := [0]
def fw_291 (i : Fin 1) : Nat := fw_291_list.getD i.1 0
def fq_291_list : List Bool := [true]
def fq_291 (i : Fin 1) : Bool := fq_291_list.getD i.1 false
theorem j_291_force_checked : ObeliskDictionary.evalForce fw_291 0 fq_291 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_292_list : List Nat := [0]
def fw_292 (i : Fin 1) : Nat := fw_292_list.getD i.1 0
def fq_292_list : List Bool := [true]
def fq_292 (i : Fin 1) : Bool := fq_292_list.getD i.1 false
theorem j_292_force_checked : ObeliskDictionary.evalForce fw_292 0 fq_292 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_293_list : List Nat := [0]
def fw_293 (i : Fin 1) : Nat := fw_293_list.getD i.1 0
def fq_293_list : List Bool := [true]
def fq_293 (i : Fin 1) : Bool := fq_293_list.getD i.1 false
theorem j_293_force_checked : ObeliskDictionary.evalForce fw_293 0 fq_293 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_294_list : List Nat := [0]
def fw_294 (i : Fin 1) : Nat := fw_294_list.getD i.1 0
def fq_294_list : List Bool := [true]
def fq_294 (i : Fin 1) : Bool := fq_294_list.getD i.1 false
theorem j_294_force_checked : ObeliskDictionary.evalForce fw_294 0 fq_294 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_300_list : List Bool := [true]
def fq_300 (i : Fin 1) : Bool := fq_300_list.getD i.1 false
theorem j_300_force_checked : ObeliskDictionary.evalForce fw_300 0 fq_300 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_301_list : List Nat := [0]
def fw_301 (i : Fin 1) : Nat := fw_301_list.getD i.1 0
def fq_301_list : List Bool := [true]
def fq_301 (i : Fin 1) : Bool := fq_301_list.getD i.1 false
theorem j_301_force_checked : ObeliskDictionary.evalForce fw_301 0 fq_301 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_302_list : List Nat := [0]
def fw_302 (i : Fin 1) : Nat := fw_302_list.getD i.1 0
def fq_302_list : List Bool := [true]
def fq_302 (i : Fin 1) : Bool := fq_302_list.getD i.1 false
theorem j_302_force_checked : ObeliskDictionary.evalForce fw_302 0 fq_302 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_305_list : List Bool := [false]
def fq_305 (i : Fin 1) : Bool := fq_305_list.getD i.1 false
theorem j_305_force_checked : ObeliskDictionary.evalForce fw_305 0 fq_305 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_313_list : List Bool := [true]
def fq_313 (i : Fin 1) : Bool := fq_313_list.getD i.1 false
theorem j_313_force_checked : ObeliskDictionary.evalForce fw_313 0 fq_313 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_314_list : List Nat := [0]
def fw_314 (i : Fin 1) : Nat := fw_314_list.getD i.1 0
def fq_314_list : List Bool := [true]
def fq_314 (i : Fin 1) : Bool := fq_314_list.getD i.1 false
theorem j_314_force_checked : ObeliskDictionary.evalForce fw_314 0 fq_314 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_317_list : List Bool := [false]
def fq_317 (i : Fin 1) : Bool := fq_317_list.getD i.1 false
theorem j_317_force_checked : ObeliskDictionary.evalForce fw_317 0 fq_317 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_318_list : List Nat := [0]
def fw_318 (i : Fin 1) : Nat := fw_318_list.getD i.1 0
def fq_318_list : List Bool := [false]
def fq_318 (i : Fin 1) : Bool := fq_318_list.getD i.1 false
theorem j_318_force_checked : ObeliskDictionary.evalForce fw_318 0 fq_318 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_319_list : List Nat := [0]
def fw_319 (i : Fin 1) : Nat := fw_319_list.getD i.1 0
def fq_319_list : List Bool := [false]
def fq_319 (i : Fin 1) : Bool := fq_319_list.getD i.1 false
theorem j_319_force_checked : ObeliskDictionary.evalForce fw_319 0 fq_319 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_320_list : List Nat := [0]
def fw_320 (i : Fin 1) : Nat := fw_320_list.getD i.1 0
def fq_320_list : List Bool := [false]
def fq_320 (i : Fin 1) : Bool := fq_320_list.getD i.1 false
theorem j_320_force_checked : ObeliskDictionary.evalForce fw_320 0 fq_320 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_321_list : List Nat := [0]
def fw_321 (i : Fin 1) : Nat := fw_321_list.getD i.1 0
def fq_321_list : List Bool := [false]
def fq_321 (i : Fin 1) : Bool := fq_321_list.getD i.1 false
theorem j_321_force_checked : ObeliskDictionary.evalForce fw_321 0 fq_321 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_322_list : List Nat := [0]
def fw_322 (i : Fin 1) : Nat := fw_322_list.getD i.1 0
def fq_322_list : List Bool := [false]
def fq_322 (i : Fin 1) : Bool := fq_322_list.getD i.1 false
theorem j_322_force_checked : ObeliskDictionary.evalForce fw_322 0 fq_322 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_328_list : List Bool := [false]
def fq_328 (i : Fin 1) : Bool := fq_328_list.getD i.1 false
theorem j_328_force_checked : ObeliskDictionary.evalForce fw_328 0 fq_328 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_329_list : List Nat := [0]
def fw_329 (i : Fin 1) : Nat := fw_329_list.getD i.1 0
def fq_329_list : List Bool := [false]
def fq_329 (i : Fin 1) : Bool := fq_329_list.getD i.1 false
theorem j_329_force_checked : ObeliskDictionary.evalForce fw_329 0 fq_329 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_335_list : List Bool := [false]
def fq_335 (i : Fin 1) : Bool := fq_335_list.getD i.1 false
theorem j_335_force_checked : ObeliskDictionary.evalForce fw_335 0 fq_335 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_338_list : List Bool := [true]
def fq_338 (i : Fin 1) : Bool := fq_338_list.getD i.1 false
theorem j_338_force_checked : ObeliskDictionary.evalForce fw_338 0 fq_338 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_339_list : List Nat := [0]
def fw_339 (i : Fin 1) : Nat := fw_339_list.getD i.1 0
def fq_339_list : List Bool := [true]
def fq_339 (i : Fin 1) : Bool := fq_339_list.getD i.1 false
theorem j_339_force_checked : ObeliskDictionary.evalForce fw_339 0 fq_339 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_340_list : List Nat := [0]
def fw_340 (i : Fin 1) : Nat := fw_340_list.getD i.1 0
def fq_340_list : List Bool := [true]
def fq_340 (i : Fin 1) : Bool := fq_340_list.getD i.1 false
theorem j_340_force_checked : ObeliskDictionary.evalForce fw_340 0 fq_340 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_351_list : List Bool := [true]
def fq_351 (i : Fin 1) : Bool := fq_351_list.getD i.1 false
theorem j_351_force_checked : ObeliskDictionary.evalForce fw_351 0 fq_351 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_352_list : List Nat := [0]
def fw_352 (i : Fin 1) : Nat := fw_352_list.getD i.1 0
def fq_352_list : List Bool := [false]
def fq_352 (i : Fin 1) : Bool := fq_352_list.getD i.1 false
theorem j_352_force_checked : ObeliskDictionary.evalForce fw_352 0 fq_352 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_353_list : List Nat := [0]
def fw_353 (i : Fin 1) : Nat := fw_353_list.getD i.1 0
def fq_353_list : List Bool := [true]
def fq_353 (i : Fin 1) : Bool := fq_353_list.getD i.1 false
theorem j_353_force_checked : ObeliskDictionary.evalForce fw_353 0 fq_353 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_354_list : List Nat := [0]
def fw_354 (i : Fin 1) : Nat := fw_354_list.getD i.1 0
def fq_354_list : List Bool := [true]
def fq_354 (i : Fin 1) : Bool := fq_354_list.getD i.1 false
theorem j_354_force_checked : ObeliskDictionary.evalForce fw_354 0 fq_354 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_355_list : List Nat := [0]
def fw_355 (i : Fin 1) : Nat := fw_355_list.getD i.1 0
def fq_355_list : List Bool := [false]
def fq_355 (i : Fin 1) : Bool := fq_355_list.getD i.1 false
theorem j_355_force_checked : ObeliskDictionary.evalForce fw_355 0 fq_355 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_356_list : List Nat := [0]
def fw_356 (i : Fin 1) : Nat := fw_356_list.getD i.1 0
def fq_356_list : List Bool := [false]
def fq_356 (i : Fin 1) : Bool := fq_356_list.getD i.1 false
theorem j_356_force_checked : ObeliskDictionary.evalForce fw_356 0 fq_356 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_365_list : List Bool := [true]
def fq_365 (i : Fin 1) : Bool := fq_365_list.getD i.1 false
theorem j_365_force_checked : ObeliskDictionary.evalForce fw_365 0 fq_365 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_366_list : List Nat := [0]
def fw_366 (i : Fin 1) : Nat := fw_366_list.getD i.1 0
def fq_366_list : List Bool := [true]
def fq_366 (i : Fin 1) : Bool := fq_366_list.getD i.1 false
theorem j_366_force_checked : ObeliskDictionary.evalForce fw_366 0 fq_366 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_367_list : List Nat := [0]
def fw_367 (i : Fin 1) : Nat := fw_367_list.getD i.1 0
def fq_367_list : List Bool := [true]
def fq_367 (i : Fin 1) : Bool := fq_367_list.getD i.1 false
theorem j_367_force_checked : ObeliskDictionary.evalForce fw_367 0 fq_367 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_370_list : List Bool := [true]
def fq_370 (i : Fin 1) : Bool := fq_370_list.getD i.1 false
theorem j_370_force_checked : ObeliskDictionary.evalForce fw_370 0 fq_370 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_371_list : List Nat := [0]
def fw_371 (i : Fin 1) : Nat := fw_371_list.getD i.1 0
def fq_371_list : List Bool := [true]
def fq_371 (i : Fin 1) : Bool := fq_371_list.getD i.1 false
theorem j_371_force_checked : ObeliskDictionary.evalForce fw_371 0 fq_371 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_372_list : List Nat := [0]
def fw_372 (i : Fin 1) : Nat := fw_372_list.getD i.1 0
def fq_372_list : List Bool := [false]
def fq_372 (i : Fin 1) : Bool := fq_372_list.getD i.1 false
theorem j_372_force_checked : ObeliskDictionary.evalForce fw_372 0 fq_372 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_373_list : List Nat := [0]
def fw_373 (i : Fin 1) : Nat := fw_373_list.getD i.1 0
def fq_373_list : List Bool := [true]
def fq_373 (i : Fin 1) : Bool := fq_373_list.getD i.1 false
theorem j_373_force_checked : ObeliskDictionary.evalForce fw_373 0 fq_373 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_374_list : List Nat := [0]
def fw_374 (i : Fin 1) : Nat := fw_374_list.getD i.1 0
def fq_374_list : List Bool := [true]
def fq_374 (i : Fin 1) : Bool := fq_374_list.getD i.1 false
theorem j_374_force_checked : ObeliskDictionary.evalForce fw_374 0 fq_374 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_375_list : List Nat := [0]
def fw_375 (i : Fin 1) : Nat := fw_375_list.getD i.1 0
def fq_375_list : List Bool := [true]
def fq_375 (i : Fin 1) : Bool := fq_375_list.getD i.1 false
theorem j_375_force_checked : ObeliskDictionary.evalForce fw_375 0 fq_375 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_376_list : List Nat := [0]
def fw_376 (i : Fin 1) : Nat := fw_376_list.getD i.1 0
def fq_376_list : List Bool := [false]
def fq_376 (i : Fin 1) : Bool := fq_376_list.getD i.1 false
theorem j_376_force_checked : ObeliskDictionary.evalForce fw_376 0 fq_376 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_377_list : List Nat := [0]
def fw_377 (i : Fin 1) : Nat := fw_377_list.getD i.1 0
def fq_377_list : List Bool := [false]
def fq_377 (i : Fin 1) : Bool := fq_377_list.getD i.1 false
theorem j_377_force_checked : ObeliskDictionary.evalForce fw_377 0 fq_377 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_386_list : List Bool := [true]
def fq_386 (i : Fin 1) : Bool := fq_386_list.getD i.1 false
theorem j_386_force_checked : ObeliskDictionary.evalForce fw_386 0 fq_386 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_387_list : List Nat := [0]
def fw_387 (i : Fin 1) : Nat := fw_387_list.getD i.1 0
def fq_387_list : List Bool := [true]
def fq_387 (i : Fin 1) : Bool := fq_387_list.getD i.1 false
theorem j_387_force_checked : ObeliskDictionary.evalForce fw_387 0 fq_387 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_388_list : List Nat := [0]
def fw_388 (i : Fin 1) : Nat := fw_388_list.getD i.1 0
def fq_388_list : List Bool := [true]
def fq_388 (i : Fin 1) : Bool := fq_388_list.getD i.1 false
theorem j_388_force_checked : ObeliskDictionary.evalForce fw_388 0 fq_388 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_389_list : List Nat := [0]
def fw_389 (i : Fin 1) : Nat := fw_389_list.getD i.1 0
def fq_389_list : List Bool := [true]
def fq_389 (i : Fin 1) : Bool := fq_389_list.getD i.1 false
theorem j_389_force_checked : ObeliskDictionary.evalForce fw_389 0 fq_389 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_392_list : List Bool := [true]
def fq_392 (i : Fin 1) : Bool := fq_392_list.getD i.1 false
theorem j_392_force_checked : ObeliskDictionary.evalForce fw_392 0 fq_392 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_393_list : List Nat := [0]
def fw_393 (i : Fin 1) : Nat := fw_393_list.getD i.1 0
def fq_393_list : List Bool := [false]
def fq_393 (i : Fin 1) : Bool := fq_393_list.getD i.1 false
theorem j_393_force_checked : ObeliskDictionary.evalForce fw_393 0 fq_393 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_394_list : List Nat := [0]
def fw_394 (i : Fin 1) : Nat := fw_394_list.getD i.1 0
def fq_394_list : List Bool := [true]
def fq_394 (i : Fin 1) : Bool := fq_394_list.getD i.1 false
theorem j_394_force_checked : ObeliskDictionary.evalForce fw_394 0 fq_394 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_395_list : List Nat := [0]
def fw_395 (i : Fin 1) : Nat := fw_395_list.getD i.1 0
def fq_395_list : List Bool := [true]
def fq_395 (i : Fin 1) : Bool := fq_395_list.getD i.1 false
theorem j_395_force_checked : ObeliskDictionary.evalForce fw_395 0 fq_395 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_399_list : List Bool := [true]
def fq_399 (i : Fin 1) : Bool := fq_399_list.getD i.1 false
theorem j_399_force_checked : ObeliskDictionary.evalForce fw_399 0 fq_399 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_400_list : List Nat := [0]
def fw_400 (i : Fin 1) : Nat := fw_400_list.getD i.1 0
def fq_400_list : List Bool := [false]
def fq_400 (i : Fin 1) : Bool := fq_400_list.getD i.1 false
theorem j_400_force_checked : ObeliskDictionary.evalForce fw_400 0 fq_400 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_401_list : List Nat := [0]
def fw_401 (i : Fin 1) : Nat := fw_401_list.getD i.1 0
def fq_401_list : List Bool := [true]
def fq_401 (i : Fin 1) : Bool := fq_401_list.getD i.1 false
theorem j_401_force_checked : ObeliskDictionary.evalForce fw_401 0 fq_401 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_411_list : List Bool := [true]
def fq_411 (i : Fin 1) : Bool := fq_411_list.getD i.1 false
theorem j_411_force_checked : ObeliskDictionary.evalForce fw_411 0 fq_411 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_412_list : List Nat := [0]
def fw_412 (i : Fin 1) : Nat := fw_412_list.getD i.1 0
def fq_412_list : List Bool := [false]
def fq_412 (i : Fin 1) : Bool := fq_412_list.getD i.1 false
theorem j_412_force_checked : ObeliskDictionary.evalForce fw_412 0 fq_412 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_413_list : List Nat := [0]
def fw_413 (i : Fin 1) : Nat := fw_413_list.getD i.1 0
def fq_413_list : List Bool := [true]
def fq_413 (i : Fin 1) : Bool := fq_413_list.getD i.1 false
theorem j_413_force_checked : ObeliskDictionary.evalForce fw_413 0 fq_413 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_414_list : List Nat := [0]
def fw_414 (i : Fin 1) : Nat := fw_414_list.getD i.1 0
def fq_414_list : List Bool := [true]
def fq_414 (i : Fin 1) : Bool := fq_414_list.getD i.1 false
theorem j_414_force_checked : ObeliskDictionary.evalForce fw_414 0 fq_414 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_415_list : List Nat := [0]
def fw_415 (i : Fin 1) : Nat := fw_415_list.getD i.1 0
def fq_415_list : List Bool := [true]
def fq_415 (i : Fin 1) : Bool := fq_415_list.getD i.1 false
theorem j_415_force_checked : ObeliskDictionary.evalForce fw_415 0 fq_415 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_416_list : List Nat := [0]
def fw_416 (i : Fin 1) : Nat := fw_416_list.getD i.1 0
def fq_416_list : List Bool := [false]
def fq_416 (i : Fin 1) : Bool := fq_416_list.getD i.1 false
theorem j_416_force_checked : ObeliskDictionary.evalForce fw_416 0 fq_416 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_417_list : List Nat := [0]
def fw_417 (i : Fin 1) : Nat := fw_417_list.getD i.1 0
def fq_417_list : List Bool := [true]
def fq_417 (i : Fin 1) : Bool := fq_417_list.getD i.1 false
theorem j_417_force_checked : ObeliskDictionary.evalForce fw_417 0 fq_417 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_418_list : List Nat := [0]
def fw_418 (i : Fin 1) : Nat := fw_418_list.getD i.1 0
def fq_418_list : List Bool := [true]
def fq_418 (i : Fin 1) : Bool := fq_418_list.getD i.1 false
theorem j_418_force_checked : ObeliskDictionary.evalForce fw_418 0 fq_418 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_419_list : List Nat := [0]
def fw_419 (i : Fin 1) : Nat := fw_419_list.getD i.1 0
def fq_419_list : List Bool := [true]
def fq_419 (i : Fin 1) : Bool := fq_419_list.getD i.1 false
theorem j_419_force_checked : ObeliskDictionary.evalForce fw_419 0 fq_419 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_424_list : List Bool := [true]
def fq_424 (i : Fin 1) : Bool := fq_424_list.getD i.1 false
theorem j_424_force_checked : ObeliskDictionary.evalForce fw_424 0 fq_424 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_425_list : List Nat := [0]
def fw_425 (i : Fin 1) : Nat := fw_425_list.getD i.1 0
def fq_425_list : List Bool := [true]
def fq_425 (i : Fin 1) : Bool := fq_425_list.getD i.1 false
theorem j_425_force_checked : ObeliskDictionary.evalForce fw_425 0 fq_425 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_428_list : List Bool := [false]
def fq_428 (i : Fin 1) : Bool := fq_428_list.getD i.1 false
theorem j_428_force_checked : ObeliskDictionary.evalForce fw_428 0 fq_428 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_437_list : List Bool := [true]
def fq_437 (i : Fin 1) : Bool := fq_437_list.getD i.1 false
theorem j_437_force_checked : ObeliskDictionary.evalForce fw_437 0 fq_437 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_438_list : List Nat := [0]
def fw_438 (i : Fin 1) : Nat := fw_438_list.getD i.1 0
def fq_438_list : List Bool := [true]
def fq_438 (i : Fin 1) : Bool := fq_438_list.getD i.1 false
theorem j_438_force_checked : ObeliskDictionary.evalForce fw_438 0 fq_438 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_451_list : List Bool := [true]
def fq_451 (i : Fin 1) : Bool := fq_451_list.getD i.1 false
theorem j_451_force_checked : ObeliskDictionary.evalForce fw_451 0 fq_451 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_462_list : List Bool := [true]
def fq_462 (i : Fin 1) : Bool := fq_462_list.getD i.1 false
theorem j_462_force_checked : ObeliskDictionary.evalForce fw_462 0 fq_462 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_470_list : List Bool := [false]
def fq_470 (i : Fin 1) : Bool := fq_470_list.getD i.1 false
theorem j_470_force_checked : ObeliskDictionary.evalForce fw_470 0 fq_470 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_471_list : List Nat := [0]
def fw_471 (i : Fin 1) : Nat := fw_471_list.getD i.1 0
def fq_471_list : List Bool := [false]
def fq_471 (i : Fin 1) : Bool := fq_471_list.getD i.1 false
theorem j_471_force_checked : ObeliskDictionary.evalForce fw_471 0 fq_471 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_472_list : List Nat := [0]
def fw_472 (i : Fin 1) : Nat := fw_472_list.getD i.1 0
def fq_472_list : List Bool := [true]
def fq_472 (i : Fin 1) : Bool := fq_472_list.getD i.1 false
theorem j_472_force_checked : ObeliskDictionary.evalForce fw_472 0 fq_472 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_473_list : List Nat := [0]
def fw_473 (i : Fin 1) : Nat := fw_473_list.getD i.1 0
def fq_473_list : List Bool := [true]
def fq_473 (i : Fin 1) : Bool := fq_473_list.getD i.1 false
theorem j_473_force_checked : ObeliskDictionary.evalForce fw_473 0 fq_473 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_474_list : List Nat := [0]
def fw_474 (i : Fin 1) : Nat := fw_474_list.getD i.1 0
def fq_474_list : List Bool := [false]
def fq_474 (i : Fin 1) : Bool := fq_474_list.getD i.1 false
theorem j_474_force_checked : ObeliskDictionary.evalForce fw_474 0 fq_474 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_475_list : List Nat := [0]
def fw_475 (i : Fin 1) : Nat := fw_475_list.getD i.1 0
def fq_475_list : List Bool := [true]
def fq_475 (i : Fin 1) : Bool := fq_475_list.getD i.1 false
theorem j_475_force_checked : ObeliskDictionary.evalForce fw_475 0 fq_475 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_486_list : List Bool := [true]
def fq_486 (i : Fin 1) : Bool := fq_486_list.getD i.1 false
theorem j_486_force_checked : ObeliskDictionary.evalForce fw_486 0 fq_486 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_499_list : List Bool := [true]
def fq_499 (i : Fin 1) : Bool := fq_499_list.getD i.1 false
theorem j_499_force_checked : ObeliskDictionary.evalForce fw_499 0 fq_499 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_512_list : List Bool := [true]
def fq_512 (i : Fin 1) : Bool := fq_512_list.getD i.1 false
theorem j_512_force_checked : ObeliskDictionary.evalForce fw_512 0 fq_512 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_513_list : List Nat := [0]
def fw_513 (i : Fin 1) : Nat := fw_513_list.getD i.1 0
def fq_513_list : List Bool := [false]
def fq_513 (i : Fin 1) : Bool := fq_513_list.getD i.1 false
theorem j_513_force_checked : ObeliskDictionary.evalForce fw_513 0 fq_513 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_514_list : List Nat := [0]
def fw_514 (i : Fin 1) : Nat := fw_514_list.getD i.1 0
def fq_514_list : List Bool := [true]
def fq_514 (i : Fin 1) : Bool := fq_514_list.getD i.1 false
theorem j_514_force_checked : ObeliskDictionary.evalForce fw_514 0 fq_514 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_522_list : List Bool := [false]
def fq_522 (i : Fin 1) : Bool := fq_522_list.getD i.1 false
theorem j_522_force_checked : ObeliskDictionary.evalForce fw_522 0 fq_522 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_525_list : List Bool := [true]
def fq_525 (i : Fin 1) : Bool := fq_525_list.getD i.1 false
theorem j_525_force_checked : ObeliskDictionary.evalForce fw_525 0 fq_525 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_537_list : List Bool := [true]
def fq_537 (i : Fin 1) : Bool := fq_537_list.getD i.1 false
theorem j_537_force_checked : ObeliskDictionary.evalForce fw_537 0 fq_537 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_538_list : List Nat := [0]
def fw_538 (i : Fin 1) : Nat := fw_538_list.getD i.1 0
def fq_538_list : List Bool := [true]
def fq_538 (i : Fin 1) : Bool := fq_538_list.getD i.1 false
theorem j_538_force_checked : ObeliskDictionary.evalForce fw_538 0 fq_538 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_539_list : List Nat := [0]
def fw_539 (i : Fin 1) : Nat := fw_539_list.getD i.1 0
def fq_539_list : List Bool := [true]
def fq_539 (i : Fin 1) : Bool := fq_539_list.getD i.1 false
theorem j_539_force_checked : ObeliskDictionary.evalForce fw_539 0 fq_539 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_540_list : List Nat := [0]
def fw_540 (i : Fin 1) : Nat := fw_540_list.getD i.1 0
def fq_540_list : List Bool := [true]
def fq_540 (i : Fin 1) : Bool := fq_540_list.getD i.1 false
theorem j_540_force_checked : ObeliskDictionary.evalForce fw_540 0 fq_540 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_541_list : List Nat := [0]
def fw_541 (i : Fin 1) : Nat := fw_541_list.getD i.1 0
def fq_541_list : List Bool := [true]
def fq_541 (i : Fin 1) : Bool := fq_541_list.getD i.1 false
theorem j_541_force_checked : ObeliskDictionary.evalForce fw_541 0 fq_541 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_551_list : List Bool := [true]
def fq_551 (i : Fin 1) : Bool := fq_551_list.getD i.1 false
theorem j_551_force_checked : ObeliskDictionary.evalForce fw_551 0 fq_551 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_552_list : List Nat := [0]
def fw_552 (i : Fin 1) : Nat := fw_552_list.getD i.1 0
def fq_552_list : List Bool := [true]
def fq_552 (i : Fin 1) : Bool := fq_552_list.getD i.1 false
theorem j_552_force_checked : ObeliskDictionary.evalForce fw_552 0 fq_552 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_553_list : List Nat := [0]
def fw_553 (i : Fin 1) : Nat := fw_553_list.getD i.1 0
def fq_553_list : List Bool := [true]
def fq_553 (i : Fin 1) : Bool := fq_553_list.getD i.1 false
theorem j_553_force_checked : ObeliskDictionary.evalForce fw_553 0 fq_553 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_554_list : List Nat := [0]
def fw_554 (i : Fin 1) : Nat := fw_554_list.getD i.1 0
def fq_554_list : List Bool := [true]
def fq_554 (i : Fin 1) : Bool := fq_554_list.getD i.1 false
theorem j_554_force_checked : ObeliskDictionary.evalForce fw_554 0 fq_554 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_557_list : List Bool := [true]
def fq_557 (i : Fin 1) : Bool := fq_557_list.getD i.1 false
theorem j_557_force_checked : ObeliskDictionary.evalForce fw_557 0 fq_557 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_558_list : List Nat := [0]
def fw_558 (i : Fin 1) : Nat := fw_558_list.getD i.1 0
def fq_558_list : List Bool := [true]
def fq_558 (i : Fin 1) : Bool := fq_558_list.getD i.1 false
theorem j_558_force_checked : ObeliskDictionary.evalForce fw_558 0 fq_558 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_559_list : List Nat := [0]
def fw_559 (i : Fin 1) : Nat := fw_559_list.getD i.1 0
def fq_559_list : List Bool := [true]
def fq_559 (i : Fin 1) : Bool := fq_559_list.getD i.1 false
theorem j_559_force_checked : ObeliskDictionary.evalForce fw_559 0 fq_559 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_560_list : List Nat := [0]
def fw_560 (i : Fin 1) : Nat := fw_560_list.getD i.1 0
def fq_560_list : List Bool := [true]
def fq_560 (i : Fin 1) : Bool := fq_560_list.getD i.1 false
theorem j_560_force_checked : ObeliskDictionary.evalForce fw_560 0 fq_560 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_561_list : List Nat := [0]
def fw_561 (i : Fin 1) : Nat := fw_561_list.getD i.1 0
def fq_561_list : List Bool := [true]
def fq_561 (i : Fin 1) : Bool := fq_561_list.getD i.1 false
theorem j_561_force_checked : ObeliskDictionary.evalForce fw_561 0 fq_561 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_562_list : List Nat := [0]
def fw_562 (i : Fin 1) : Nat := fw_562_list.getD i.1 0
def fq_562_list : List Bool := [false]
def fq_562 (i : Fin 1) : Bool := fq_562_list.getD i.1 false
theorem j_562_force_checked : ObeliskDictionary.evalForce fw_562 0 fq_562 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_563_list : List Nat := [0]
def fw_563 (i : Fin 1) : Nat := fw_563_list.getD i.1 0
def fq_563_list : List Bool := [false]
def fq_563 (i : Fin 1) : Bool := fq_563_list.getD i.1 false
theorem j_563_force_checked : ObeliskDictionary.evalForce fw_563 0 fq_563 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
def fq_567_list : List Bool := [true]
def fq_567 (i : Fin 1) : Bool := fq_567_list.getD i.1 false
theorem j_567_force_checked : ObeliskDictionary.evalForce fw_567 0 fq_567 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_568_list : List Nat := [0]
def fw_568 (i : Fin 1) : Nat := fw_568_list.getD i.1 0
def fq_568_list : List Bool := [true]
def fq_568 (i : Fin 1) : Bool := fq_568_list.getD i.1 false
theorem j_568_force_checked : ObeliskDictionary.evalForce fw_568 0 fq_568 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_569_list : List Nat := [0]
def fw_569 (i : Fin 1) : Nat := fw_569_list.getD i.1 0
def fq_569_list : List Bool := [true]
def fq_569 (i : Fin 1) : Bool := fq_569_list.getD i.1 false
theorem j_569_force_checked : ObeliskDictionary.evalForce fw_569 0 fq_569 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_570_list : List Nat := [0]
def fw_570 (i : Fin 1) : Nat := fw_570_list.getD i.1 0
def fq_570_list : List Bool := [true]
def fq_570 (i : Fin 1) : Bool := fq_570_list.getD i.1 false
theorem j_570_force_checked : ObeliskDictionary.evalForce fw_570 0 fq_570 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_571_list : List Nat := [0]
def fw_571 (i : Fin 1) : Nat := fw_571_list.getD i.1 0
def fq_571_list : List Bool := [false]
def fq_571 (i : Fin 1) : Bool := fq_571_list.getD i.1 false
theorem j_571_force_checked : ObeliskDictionary.evalForce fw_571 0 fq_571 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_572_list : List Nat := [0]
def fw_572 (i : Fin 1) : Nat := fw_572_list.getD i.1 0
def fq_572_list : List Bool := [true]
def fq_572 (i : Fin 1) : Bool := fq_572_list.getD i.1 false
theorem j_572_force_checked : ObeliskDictionary.evalForce fw_572 0 fq_572 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_573_list : List Nat := [0]
def fw_573 (i : Fin 1) : Nat := fw_573_list.getD i.1 0
def fq_573_list : List Bool := [false]
def fq_573 (i : Fin 1) : Bool := fq_573_list.getD i.1 false
theorem j_573_force_checked : ObeliskDictionary.evalForce fw_573 0 fq_573 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_574_list : List Nat := [0]
def fw_574 (i : Fin 1) : Nat := fw_574_list.getD i.1 0
def fq_574_list : List Bool := [true]
def fq_574 (i : Fin 1) : Bool := fq_574_list.getD i.1 false
theorem j_574_force_checked : ObeliskDictionary.evalForce fw_574 0 fq_574 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
def fq_577_list : List Bool := [true]
def fq_577 (i : Fin 1) : Bool := fq_577_list.getD i.1 false
theorem j_577_force_checked : ObeliskDictionary.evalForce fw_577 0 fq_577 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_578_list : List Nat := [0]
def fw_578 (i : Fin 1) : Nat := fw_578_list.getD i.1 0
def fq_578_list : List Bool := [true]
def fq_578 (i : Fin 1) : Bool := fq_578_list.getD i.1 false
theorem j_578_force_checked : ObeliskDictionary.evalForce fw_578 0 fq_578 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_579_list : List Nat := [0]
def fw_579 (i : Fin 1) : Nat := fw_579_list.getD i.1 0
def fq_579_list : List Bool := [true]
def fq_579 (i : Fin 1) : Bool := fq_579_list.getD i.1 false
theorem j_579_force_checked : ObeliskDictionary.evalForce fw_579 0 fq_579 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_580_list : List Nat := [0]
def fw_580 (i : Fin 1) : Nat := fw_580_list.getD i.1 0
def fq_580_list : List Bool := [true]
def fq_580 (i : Fin 1) : Bool := fq_580_list.getD i.1 false
theorem j_580_force_checked : ObeliskDictionary.evalForce fw_580 0 fq_580 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_581_list : List Nat := [0]
def fw_581 (i : Fin 1) : Nat := fw_581_list.getD i.1 0
def fq_581_list : List Bool := [true]
def fq_581 (i : Fin 1) : Bool := fq_581_list.getD i.1 false
theorem j_581_force_checked : ObeliskDictionary.evalForce fw_581 0 fq_581 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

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
#print axioms alg_s0000_0a_verified
#print axioms alg_s0000_0b_verified
#print axioms alg_s0000_0c_verified
#print axioms alg_sp0000_0_verified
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
#print axioms alg_x_V0011_Ut_verified
#print axioms alg_x_V0011_U_verified
#print axioms alg_x_U0011t_verified
#print axioms alg_x_U0011_verified
#print axioms alg_x_U0011_Vt_verified
#print axioms alg_x_U0011_V_verified
#print axioms alg_q0011_x_verified
#print axioms alg_z0100_verified
#print axioms alg_w0100_verified
#print axioms alg_lz0100_verified
#print axioms alg_z0101_verified
#print axioms alg_w0101_verified
#print axioms alg_lz0101_verified
#print axioms alg_x_V0101t_verified
#print axioms alg_x_V0101_verified
#print axioms alg_x_V0101_Ut_verified
#print axioms alg_x_V0101_U_verified
#print axioms alg_x_U0101t_verified
#print axioms alg_x_U0101_verified
#print axioms alg_x_U0101_Vt_verified
#print axioms alg_x_U0101_V_verified
#print axioms alg_q0101_x_verified
#print axioms alg_z0110_verified
#print axioms alg_w0110_verified
#print axioms alg_lz0110_verified
#print axioms alg_d0110_verified
#print axioms alg_o0110_verified
#print axioms alg_x_V0110t_verified
#print axioms alg_x_V0110_verified
#print axioms alg_x_V0110_Ut_verified
#print axioms alg_x_V0110_U_verified
#print axioms alg_x_U0110t_verified
#print axioms alg_x_U0110_verified
#print axioms alg_x_U0110_Vt_verified
#print axioms alg_x_U0110_V_verified
#print axioms alg_q0110_x_verified
#print axioms alg_y_V0110t_verified
#print axioms alg_y_V0110_verified
#print axioms alg_y_V0110_Ut_verified
#print axioms alg_y_V0110_U_verified
#print axioms alg_y_U0110t_verified
#print axioms alg_y_U0110_verified
#print axioms alg_y_U0110_Vt_verified
#print axioms alg_y_U0110_V_verified
#print axioms alg_q0110_y_verified
#print axioms alg_z0110_V0110t_verified
#print axioms alg_z0110_V0110_verified
#print axioms alg_z0110_V0110_Ut_verified
#print axioms alg_z0110_V0110_U_verified
#print axioms alg_z0110_U0110t_verified
#print axioms alg_z0110_U0110_verified
#print axioms alg_z0110_U0110_Vt_verified
#print axioms alg_z0110_U0110_V_verified
#print axioms alg_q0110_z0110_verified
#print axioms alg_w0110_V0110t_verified
#print axioms alg_w0110_V0110_verified
#print axioms alg_w0110_V0110_Ut_verified
#print axioms alg_w0110_V0110_U_verified
#print axioms alg_w0110_U0110t_verified
#print axioms alg_w0110_U0110_verified
#print axioms alg_w0110_U0110_Vt_verified
#print axioms alg_w0110_U0110_V_verified
#print axioms alg_q0110_w0110_verified
#print axioms alg_o0110_V0110t_verified
#print axioms alg_o0110_V0110_verified
#print axioms alg_o0110_V0110_Ut_verified
#print axioms alg_o0110_V0110_U_verified
#print axioms alg_o0110_U0110t_verified
#print axioms alg_o0110_U0110_verified
#print axioms alg_o0110_U0110_Vt_verified
#print axioms alg_o0110_U0110_V_verified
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
#print axioms alg_x_V1001_Ut_verified
#print axioms alg_x_V1001_U_verified
#print axioms alg_x_U1001t_verified
#print axioms alg_x_U1001_verified
#print axioms alg_x_U1001_Vt_verified
#print axioms alg_x_U1001_V_verified
#print axioms alg_q1001_x_verified
#print axioms alg_y_V1001t_verified
#print axioms alg_y_V1001_verified
#print axioms alg_y_V1001_Ut_verified
#print axioms alg_y_V1001_U_verified
#print axioms alg_y_U1001t_verified
#print axioms alg_y_U1001_verified
#print axioms alg_y_U1001_Vt_verified
#print axioms alg_y_U1001_V_verified
#print axioms alg_q1001_y_verified
#print axioms alg_z1001_V1001t_verified
#print axioms alg_z1001_V1001_verified
#print axioms alg_z1001_V1001_Ut_verified
#print axioms alg_z1001_V1001_U_verified
#print axioms alg_z1001_U1001t_verified
#print axioms alg_z1001_U1001_verified
#print axioms alg_z1001_U1001_Vt_verified
#print axioms alg_z1001_U1001_V_verified
#print axioms alg_q1001_z1001_verified
#print axioms alg_w1001_V1001t_verified
#print axioms alg_w1001_V1001_verified
#print axioms alg_w1001_V1001_Ut_verified
#print axioms alg_w1001_V1001_U_verified
#print axioms alg_w1001_U1001t_verified
#print axioms alg_w1001_U1001_verified
#print axioms alg_w1001_U1001_Vt_verified
#print axioms alg_w1001_U1001_V_verified
#print axioms alg_q1001_w1001_verified
#print axioms alg_o1001_V1001t_verified
#print axioms alg_o1001_V1001_verified
#print axioms alg_o1001_V1001_Ut_verified
#print axioms alg_o1001_V1001_U_verified
#print axioms alg_o1001_U1001t_verified
#print axioms alg_o1001_U1001_verified
#print axioms alg_o1001_U1001_Vt_verified
#print axioms alg_o1001_U1001_V_verified
#print axioms alg_q1001_o1001_verified
#print axioms alg_z1010_verified
#print axioms alg_w1010_verified
#print axioms alg_lz1010_verified
#print axioms alg_x_V1010t_verified
#print axioms alg_x_V1010_verified
#print axioms alg_x_V1010_Ut_verified
#print axioms alg_x_V1010_U_verified
#print axioms alg_x_U1010t_verified
#print axioms alg_x_U1010_verified
#print axioms alg_x_U1010_Vt_verified
#print axioms alg_x_U1010_V_verified
#print axioms alg_q1010_x_verified
#print axioms alg_z1011_verified
#print axioms alg_w1011_verified
#print axioms alg_lz1011_verified
#print axioms alg_z1100_verified
#print axioms alg_w1100_verified
#print axioms alg_lz1100_verified
#print axioms alg_x_V1100t_verified
#print axioms alg_x_V1100_verified
#print axioms alg_x_V1100_Ut_verified
#print axioms alg_x_V1100_U_verified
#print axioms alg_x_U1100t_verified
#print axioms alg_x_U1100_verified
#print axioms alg_x_U1100_Vt_verified
#print axioms alg_x_U1100_V_verified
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
#print axioms alg_r1111_0a_verified
#print axioms alg_r1111_0b_verified
#print axioms alg_r1111_0c_verified
#print axioms alg_e1111_0_verified
#print axioms alg_p1111_0_verified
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
#print axioms alg_s1111_0a_verified
#print axioms alg_s1111_0b_verified
#print axioms alg_s1111_0c_verified
#print axioms alg_sp1111_0_verified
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
end Cert_Contact
