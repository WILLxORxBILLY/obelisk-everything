import ForceDictionary
set_option autoImplicit false
namespace Cert_Round
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false] := by decide

def alg_Z : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_Z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Z) = [true, true] := by decide

def alg_C : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_C_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_C) = [true, true] := by decide

def alg_L : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_C alg_Z)
theorem alg_L_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L) = [true, true] := by decide

def alg_XC : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_C (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_XC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_XC) = [true, false] := by decide

def alg_YC : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_C (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_YC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_YC) = [false, true] := by decide

def alg_R : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_YC alg_XC)
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [true, true] := by decide

def alg_back : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_back_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back) = [false, true] := by decide

def alg_returned : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_returned_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_returned) = [false, false] := by decide

def alg_rx : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))
theorem alg_rx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rx) = [true, false] := by decide

def alg_ry : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))
theorem alg_ry_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ry) = [true, true] := by decide

def alg_ru : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_XC))
theorem alg_ru_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ru) = [true, true] := by decide

def alg_uv3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_uv3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uv3) = [true, false] := by decide

def alg_c3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_c3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c3) = [true, true] := by decide

def alg_xc3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_c3)
theorem alg_xc3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xc3) = [false, true] := by decide

def alg_yc3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z alg_c3)
theorem alg_yc3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yc3) = [true, true] := by decide

def alg_checkZero : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_xc3 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_checkZero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_checkZero) = [false, false] := by decide

def alg_r3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_yc3)
theorem alg_r3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3) = [false, true] := by decide

def alg_back3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z alg_uv3)
theorem alg_back3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back3) = [false, true] := by decide

def alg_tagBack : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_back3 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_tagBack_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_tagBack) = [false, false] := by decide

def alg_unit : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_unit_verified : ObeliskDictionary.SignedWord.eqWord alg_unit (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_inc : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_inc_verified : ObeliskDictionary.SignedWord.eqWord alg_inc (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_uv4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_unit)
theorem alg_uv4_verified : ObeliskDictionary.SignedWord.eqWord alg_uv4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_c4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_unit) alg_inc)
theorem alg_c4_verified : ObeliskDictionary.SignedWord.eqWord alg_c4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xc4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_c4) alg_inc)
theorem alg_xc4_verified : ObeliskDictionary.SignedWord.eqWord alg_xc4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yc4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_c4)
theorem alg_yc4_verified : ObeliskDictionary.SignedWord.eqWord alg_yc4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_r4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_xc4 alg_yc4)) alg_inc)
theorem alg_r4_verified : ObeliskDictionary.SignedWord.eqWord alg_r4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_back4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_uv4)
theorem alg_back4_verified : ObeliskDictionary.SignedWord.eqWord alg_back4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qZ_verified : ObeliskDictionary.SignedWord.eqWord alg_qZ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xy : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qX alg_qY) (ObeliskDictionary.SignedWord.inv alg_qZ))
theorem alg_xy_verified : ObeliskDictionary.SignedWord.eqWord alg_xy (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qZ) (ObeliskDictionary.SignedWord.inv alg_qX))
theorem alg_yz_verified : ObeliskDictionary.SignedWord.eqWord alg_yz (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_zx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qZ alg_qX) (ObeliskDictionary.SignedWord.inv alg_qY))
theorem alg_zx_verified : ObeliskDictionary.SignedWord.eqWord alg_zx (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qX) (ObeliskDictionary.SignedWord.inv alg_qZ))
theorem alg_yx_verified : ObeliskDictionary.SignedWord.eqWord alg_yx (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_zy : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qZ alg_qY) (ObeliskDictionary.SignedWord.inv alg_qX))
theorem alg_zy_verified : ObeliskDictionary.SignedWord.eqWord alg_zy (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qX alg_qZ) (ObeliskDictionary.SignedWord.inv alg_qY))
theorem alg_xz_verified : ObeliskDictionary.SignedWord.eqWord alg_xz (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_p1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_p1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p1) = [true, true] := by decide

def alg_p2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p1)
theorem alg_p2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p2) = [false, true] := by decide

def alg_p3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p2)
theorem alg_p3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p3) = [true, true] := by decide

def alg_p4 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p3)
theorem alg_p4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p4) = [false, true] := by decide

def alg_p5 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p4)
theorem alg_p5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p5) = [true, true] := by decide

def alg_p6 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p5)
theorem alg_p6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p6) = [false, true] := by decide

def alg_p7 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p6)
theorem alg_p7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p7) = [true, true] := by decide

def alg_p8 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p7)
theorem alg_p8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p8) = [false, true] := by decide

def alg_t1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t1) = [true, false] := by decide

def alg_t2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_t1)
theorem alg_t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t2) = [true, false] := by decide

def alg_t3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z alg_t2)
theorem alg_t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t3) = [false, true] := by decide

def alg_t4 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_t3)
theorem alg_t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t4) = [true, true] := by decide

def alg_t5 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z alg_t4)
theorem alg_t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t5) = [true, true] := by decide

def alg_t6 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_t5)
theorem alg_t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t6) = [false, true] := by decide

def alg_home3 : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_t6 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_home3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_home3) = [false, false] := by decide

def alg_root3 : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_p6 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_root3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_root3) = [false, false] := by decide

def alg_f1 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_unit)
theorem alg_f1_verified : ObeliskDictionary.SignedWord.eqWord alg_f1 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f2 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f1) alg_inc)
theorem alg_f2_verified : ObeliskDictionary.SignedWord.eqWord alg_f2 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f3 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_f2)
theorem alg_f3_verified : ObeliskDictionary.SignedWord.eqWord alg_f3 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f4 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f3) alg_inc)
theorem alg_f4_verified : ObeliskDictionary.SignedWord.eqWord alg_f4 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f5 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_f4)
theorem alg_f5_verified : ObeliskDictionary.SignedWord.eqWord alg_f5 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f6 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f5) alg_inc)
theorem alg_f6_verified : ObeliskDictionary.SignedWord.eqWord alg_f6 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f7 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_f6)
theorem alg_f7_verified : ObeliskDictionary.SignedWord.eqWord alg_f7 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_f8 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_f7) alg_inc)
theorem alg_f8_verified : ObeliskDictionary.SignedWord.eqWord alg_f8 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_root4 : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_p8 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_root4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_root4) = [false, false] := by decide

def case_ends : List (Fin 2 → Bool) := [alg_L, alg_R]

def case_result3 : List (Fin 2 → Bool) := [alg_uv3, alg_r3]

def case_sites3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p1, alg_p2, alg_p3, alg_p4, alg_p5]

def case_tags3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_t1, alg_t2, alg_t3, alg_t4, alg_t5]

def case_sites4 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p1, alg_p2, alg_p3, alg_p4, alg_p5, alg_p6, alg_p7]

def case_tags4 : List (ObeliskDictionary.SignedWord 1) := [alg_unit, alg_f1, alg_f2, alg_f3, alg_f4, alg_f5, alg_f6, alg_f7]

def read_endX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_ends)

def read_endY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_ends)

def read_seen3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_result3)

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_endX
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_endY
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_returned)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true]
def fq_3 (i : Fin 6) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false]
def fq_4 (i : Fin 6) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false]
def fq_5 (i : Fin 1) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_checkZero)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_tagBack)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 1]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_seen3
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0, 1]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_seen3
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_endX, read_endY] 2)
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_seen3
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := [0, 1]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, true]
def fq_11 (i : Fin 2) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 1]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true]
def fq_12 (i : Fin 2) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_endX, read_endY] 2)
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 1]
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def fw_14_list : List Nat := [0, 0, 0, 1, 1, 1]
def fw_14 (i : Fin 6) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, true, true, true]
def fq_14 (i : Fin 6) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 1, 1, 1]
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, true, true, true]
def fq_15 (i : Fin 6) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def pr_16_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_sites3), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_tags3), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_tags3)] 6)
def pr_16 (i : Fin 6) : Nat := pr_16_list.getD i.1 0
def pid_16 (i : Fin 6) : Nat := i.1
theorem j_16_perp_checked : ObeliskUnified.Covers pr_16 pid_16 := (fibre_iff pr_16 pid_16).mp (checkFibre_sound rfl)

def fw_17_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_home3)
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_root3)
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_19_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def pr_19 (i : Fin 8) : Nat := pr_19_list.getD i.1 0
def pid_19 (i : Fin 8) : Nat := i.1
theorem j_19_perp_checked : ObeliskUnified.Covers pr_19 pid_19 := (fibre_iff pr_19 pid_19).mp (checkFibre_sound rfl)

def fw_20_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_20 (i : Fin 2) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_root4)
def fq_20 (i : Fin 2) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0]
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false]
def fq_21 (i : Fin 2) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_Z_verified
#print axioms alg_C_verified
#print axioms alg_L_verified
#print axioms alg_XC_verified
#print axioms alg_YC_verified
#print axioms alg_R_verified
#print axioms alg_back_verified
#print axioms alg_returned_verified
#print axioms alg_rx_verified
#print axioms alg_ry_verified
#print axioms alg_ru_verified
#print axioms alg_uv3_verified
#print axioms alg_c3_verified
#print axioms alg_xc3_verified
#print axioms alg_yc3_verified
#print axioms alg_checkZero_verified
#print axioms alg_r3_verified
#print axioms alg_back3_verified
#print axioms alg_tagBack_verified
#print axioms alg_unit_verified
#print axioms alg_inc_verified
#print axioms alg_uv4_verified
#print axioms alg_c4_verified
#print axioms alg_xc4_verified
#print axioms alg_yc4_verified
#print axioms alg_r4_verified
#print axioms alg_back4_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qZ_verified
#print axioms alg_xy_verified
#print axioms alg_yz_verified
#print axioms alg_zx_verified
#print axioms alg_yx_verified
#print axioms alg_zy_verified
#print axioms alg_xz_verified
#print axioms alg_p1_verified
#print axioms alg_p2_verified
#print axioms alg_p3_verified
#print axioms alg_p4_verified
#print axioms alg_p5_verified
#print axioms alg_p6_verified
#print axioms alg_p7_verified
#print axioms alg_p8_verified
#print axioms alg_t1_verified
#print axioms alg_t2_verified
#print axioms alg_t3_verified
#print axioms alg_t4_verified
#print axioms alg_t5_verified
#print axioms alg_t6_verified
#print axioms alg_home3_verified
#print axioms alg_root3_verified
#print axioms alg_f1_verified
#print axioms alg_f2_verified
#print axioms alg_f3_verified
#print axioms alg_f4_verified
#print axioms alg_f5_verified
#print axioms alg_f6_verified
#print axioms alg_f7_verified
#print axioms alg_f8_verified
#print axioms alg_root4_verified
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
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_perp_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_perp_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
end Cert_Round
