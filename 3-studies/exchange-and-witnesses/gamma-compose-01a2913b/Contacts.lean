import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Contacts
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_v0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v0)) = [false, true] := by decide

def alg_v1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v1)) = [false, true] := by decide

def alg_v2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v2)) = [true, false] := by decide

def alg_v3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c]
theorem alg_v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v3)) = [false, true] := by decide

def alg_v4 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v4)) = [true, true] := by decide

def alg_v5 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c]
theorem alg_v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v5)) = [true, true] := by decide

def alg_v6 : List (Fin 2 → Bool) := [alg_c, alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v6)) = [true, true] := by decide

def alg_v7 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, alg_c]
theorem alg_v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v7)) = [true, false] := by decide

def alg_lv0 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v0 [0])
theorem alg_lv0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv0)) = [false, true] := by decide

def alg_hv0 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v0 [1, 0])
theorem alg_hv0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv0)) = [true, false] := by decide

def alg_av0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v0) (ObeliskDictionary.headProfile alg_lv0))
theorem alg_av0_verified : alg_av0 = false := by decide

def alg_bv0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv0) (ObeliskDictionary.headProfile alg_hv0))
theorem alg_bv0_verified : alg_bv0 = true := by decide

def alg_kv0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v0))
theorem alg_kv0_verified : alg_kv0 = false := by decide

def alg_lv1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v1 [0])
theorem alg_lv1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv1)) = [true, false] := by decide

def alg_hv1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v1 [1, 0])
theorem alg_hv1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv1)) = [true, true] := by decide

def alg_av1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v1) (ObeliskDictionary.headProfile alg_lv1))
theorem alg_av1_verified : alg_av1 = true := by decide

def alg_bv1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv1) (ObeliskDictionary.headProfile alg_hv1))
theorem alg_bv1_verified : alg_bv1 = true := by decide

def alg_kv1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v1))
theorem alg_kv1_verified : alg_kv1 = false := by decide

def alg_lv2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v2 [0])
theorem alg_lv2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv2)) = [true, true] := by decide

def alg_hv2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v2 [1, 0])
theorem alg_hv2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv2)) = [true, true] := by decide

def alg_av2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v2) (ObeliskDictionary.headProfile alg_lv2))
theorem alg_av2_verified : alg_av2 = true := by decide

def alg_bv2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv2) (ObeliskDictionary.headProfile alg_hv2))
theorem alg_bv2_verified : alg_bv2 = false := by decide

def alg_kv2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v2))
theorem alg_kv2_verified : alg_kv2 = true := by decide

def alg_lv3 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v3 [0])
theorem alg_lv3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv3)) = [true, true] := by decide

def alg_hv3 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v3 [1, 0])
theorem alg_hv3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv3)) = [false, true] := by decide

def alg_av3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v3) (ObeliskDictionary.headProfile alg_lv3))
theorem alg_av3_verified : alg_av3 = true := by decide

def alg_bv3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv3) (ObeliskDictionary.headProfile alg_hv3))
theorem alg_bv3_verified : alg_bv3 = true := by decide

def alg_kv3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v3))
theorem alg_kv3_verified : alg_kv3 = false := by decide

def alg_lv4 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v4 [0])
theorem alg_lv4_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv4)) = [false, true] := by decide

def alg_hv4 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v4 [1, 0])
theorem alg_hv4_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv4)) = [true, true] := by decide

def alg_av4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v4) (ObeliskDictionary.headProfile alg_lv4))
theorem alg_av4_verified : alg_av4 = true := by decide

def alg_bv4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv4) (ObeliskDictionary.headProfile alg_hv4))
theorem alg_bv4_verified : alg_bv4 = true := by decide

def alg_kv4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v4))
theorem alg_kv4_verified : alg_kv4 = true := by decide

def alg_lv5 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v5 [0])
theorem alg_lv5_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv5)) = [true, false] := by decide

def alg_hv5 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v5 [1, 0])
theorem alg_hv5_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv5)) = [false, true] := by decide

def alg_av5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v5) (ObeliskDictionary.headProfile alg_lv5))
theorem alg_av5_verified : alg_av5 = true := by decide

def alg_bv5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv5) (ObeliskDictionary.headProfile alg_hv5))
theorem alg_bv5_verified : alg_bv5 = true := by decide

def alg_kv5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v5))
theorem alg_kv5_verified : alg_kv5 = true := by decide

def alg_lv6 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v6 [0])
theorem alg_lv6_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv6)) = [true, true] := by decide

def alg_hv6 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v6 [1, 0])
theorem alg_hv6_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv6)) = [true, false] := by decide

def alg_av6 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v6) (ObeliskDictionary.headProfile alg_lv6))
theorem alg_av6_verified : alg_av6 = false := by decide

def alg_bv6 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv6) (ObeliskDictionary.headProfile alg_hv6))
theorem alg_bv6_verified : alg_bv6 = true := by decide

def alg_kv6 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v6))
theorem alg_kv6_verified : alg_kv6 = true := by decide

def alg_lv7 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v7 [0])
theorem alg_lv7_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv7)) = [false, true] := by decide

def alg_hv7 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v7 [1, 0])
theorem alg_hv7_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv7)) = [false, true] := by decide

def alg_av7 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v7) (ObeliskDictionary.headProfile alg_lv7))
theorem alg_av7_verified : alg_av7 = true := by decide

def alg_bv7 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv7) (ObeliskDictionary.headProfile alg_hv7))
theorem alg_bv7_verified : alg_bv7 = false := by decide

def alg_kv7 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v7))
theorem alg_kv7_verified : alg_kv7 = true := by decide

def alg_v8 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z]
theorem alg_v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v8)) = [false, true] := by decide

def alg_v9 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v9)) = [false, true] := by decide

def alg_v10 : List (Fin 2 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v10)) = [false, false] := by decide

def alg_lv8 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v8 [0])
theorem alg_lv8_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv8)) = [false, true] := by decide

def alg_hv8 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v8 [1, 0])
theorem alg_hv8_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv8)) = [false, false] := by decide

def alg_av8 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v8) (ObeliskDictionary.headProfile alg_lv8))
theorem alg_av8_verified : alg_av8 = false := by decide

def alg_bv8 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv8) (ObeliskDictionary.headProfile alg_hv8))
theorem alg_bv8_verified : alg_bv8 = false := by decide

def alg_kv8 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v8))
theorem alg_kv8_verified : alg_kv8 = true := by decide

def alg_lv9 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v9 [0])
theorem alg_lv9_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv9)) = [false, false] := by decide

def alg_hv9 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v9 [1, 0])
theorem alg_hv9_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv9)) = [false, true] := by decide

def alg_av9 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v9) (ObeliskDictionary.headProfile alg_lv9))
theorem alg_av9_verified : alg_av9 = false := by decide

def alg_bv9 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv9) (ObeliskDictionary.headProfile alg_hv9))
theorem alg_bv9_verified : alg_bv9 = false := by decide

def alg_kv9 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v9))
theorem alg_kv9_verified : alg_kv9 = true := by decide

def alg_lv10 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v10 [0])
theorem alg_lv10_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lv10)) = [false, true] := by decide

def alg_hv10 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v10 [1, 0])
theorem alg_hv10_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hv10)) = [false, true] := by decide

def alg_av10 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_v10) (ObeliskDictionary.headProfile alg_lv10))
theorem alg_av10_verified : alg_av10 = false := by decide

def alg_bv10 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lv10) (ObeliskDictionary.headProfile alg_hv10))
theorem alg_bv10_verified : alg_bv10 = false := by decide

def alg_kv10 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_v10))
theorem alg_kv10_verified : alg_kv10 = false := by decide

def alg_xy : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v0 [0, 0, 1, 1])
theorem alg_xy_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_xy)) = [false, true] := by decide

def alg_lxy : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_xy [0])
theorem alg_lxy_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lxy)) = [true, true] := by decide

def alg_hxy : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_xy [1, 0])
theorem alg_hxy_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hxy)) = [false, true] := by decide

def alg_axy : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_xy) (ObeliskDictionary.headProfile alg_lxy))
theorem alg_axy_verified : alg_axy = true := by decide

def alg_bxy : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lxy) (ObeliskDictionary.headProfile alg_hxy))
theorem alg_bxy_verified : alg_bxy = true := by decide

def alg_kxy : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_xy))
theorem alg_kxy_verified : alg_kxy = false := by decide

def alg_yx : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v0 [1, 1, 0, 0])
theorem alg_yx_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_yx)) = [true, false] := by decide

def alg_lyx : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_yx [0])
theorem alg_lyx_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lyx)) = [false, true] := by decide

def alg_hyx : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_yx [1, 0])
theorem alg_hyx_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hyx)) = [false, true] := by decide

def alg_ayx : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_yx) (ObeliskDictionary.headProfile alg_lyx))
theorem alg_ayx_verified : alg_ayx = true := by decide

def alg_byx : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lyx) (ObeliskDictionary.headProfile alg_hyx))
theorem alg_byx_verified : alg_byx = false := by decide

def alg_kyx : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_yx))
theorem alg_kyx_verified : alg_kyx = true := by decide

def alg_central : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_v0 [0, 1, 1, 0, 1, 1])
theorem alg_central_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_central)) = [true, true] := by decide

def alg_lcentral : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_central [0])
theorem alg_lcentral_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_lcentral)) = [true, true] := by decide

def alg_hcentral : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_central [1, 0])
theorem alg_hcentral_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_hcentral)) = [true, false] := by decide

def alg_acentral : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_central) (ObeliskDictionary.headProfile alg_lcentral))
theorem alg_acentral_verified : alg_acentral = false := by decide

def alg_bcentral : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.headProfile alg_lcentral) (ObeliskDictionary.headProfile alg_hcentral))
theorem alg_bcentral_verified : alg_bcentral = true := by decide

def alg_kcentral : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_central))
theorem alg_kcentral_verified : alg_kcentral = true := by decide

def case_active : List (List (Fin 2 → Bool)) := [alg_v0, alg_v1, alg_v2, alg_v3, alg_v4, alg_v5, alg_v6, alg_v7]

def case_silent : List (List (Fin 2 → Bool)) := [alg_v8, alg_v9, alg_v10]

def read_v0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_v1 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v2 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v3 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_v4 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v5 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_v6 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_v7 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_qliveactive : List Nat := (ObeliskDictionary.compileNerodeClasses 8 [(if alg_kv0 then 1 else 0), (if alg_kv1 then 1 else 0), (if alg_kv2 then 1 else 0), (if alg_kv3 then 1 else 0), (if alg_kv4 then 1 else 0), (if alg_kv5 then 1 else 0), (if alg_kv6 then 1 else 0), (if alg_kv7 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))])

def read_v8 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_z)] 2)

def read_v9 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_z), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v10 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_z), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_qlivesilent : List Nat := (ObeliskDictionary.compileNerodeClasses 3 [(if alg_kv8 then 1 else 0), (if alg_kv9 then 1 else 0), (if alg_kv10 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))])

def ccls_0_list : List Nat := [0, 1, 2, 3, 3, 1, 0, 2]
def ccls_0 (i : Fin 8) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1]
def cview_0 (i : Fin 8) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_cm_0 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 1, 2, 3, 3, 1, 0, 2]
def rec_cm_0 (i : Fin 8) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1]
def lab_cm_0 (i : Fin 2) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 4 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_1 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_1 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := [0, 1, 2, 3, 3, 1, 0, 2]
def rec_1 (i : Fin 8) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0, 1]
def lab_1 (i : Fin 2) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_proved : Reusable mach_1 rec_1 lab_1 := checkReusable_sound rfl

def rw_2_list : List Nat := [0, 1, 2, 3, 3, 1, 0, 2]
def rw_2 (i : Fin 8) : Nat := rw_2_list.getD i.1 0
def rview_2_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1]
def rview_2 (i : Fin 8) : Nat := rview_2_list.getD i.1 0
def rtr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def rstep_2 (s : Fin 8) (a : Fin 2) : Fin 8 := ⟨((rtr_fns_2.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
theorem j_2_reversible_proved : ObeliskUnified.Covers rw_2 (ObeliskUnified.futureView rstep_2 rview_2) ∧ (∀ act x y, ObeliskUnified.Covers rw_2 (fun h => rw_2 (rstep_2 h act)) ∧ (rw_2 (rstep_2 x act) = rw_2 (rstep_2 y act) → rw_2 x = rw_2 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_2 rview_2 rw_2).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 [(if alg_kv0 then 1 else 0), (if alg_kv1 then 1 else 0), (if alg_kv2 then 1 else 0), (if alg_kv3 then 1 else 0), (if alg_kv4 then 1 else 0), (if alg_kv5 then 1 else 0), (if alg_kv6 then 1 else 0), (if alg_kv7 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))])
def ccls_3 (i : Fin 8) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := [(if alg_kv0 then 1 else 0), (if alg_kv1 then 1 else 0), (if alg_kv2 then 1 else 0), (if alg_kv3 then 1 else 0), (if alg_kv4 then 1 else 0), (if alg_kv5 then 1 else 0), (if alg_kv6 then 1 else 0), (if alg_kv7 then 1 else 0)]
def cview_3 (i : Fin 8) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_cm_3 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 [(if alg_kv0 then 1 else 0), (if alg_kv1 then 1 else 0), (if alg_kv2 then 1 else 0), (if alg_kv3 then 1 else 0), (if alg_kv4 then 1 else 0), (if alg_kv5 then 1 else 0), (if alg_kv6 then 1 else 0), (if alg_kv7 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))])
def rec_cm_3 (i : Fin 8) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0, 1]
def lab_cm_3 (i : Fin 2) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 8 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_4 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_4 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := read_qliveactive
def rec_4 (i : Fin 8) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0, 1]
def lab_4 (i : Fin 2) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_proved : Reusable mach_4 rec_4 lab_4 := checkReusable_sound rfl

def rw_5_list : List Nat := read_qliveactive
def rw_5 (i : Fin 8) : Nat := rw_5_list.getD i.1 0
def rview_5_list : List Nat := [(if alg_kv0 then 1 else 0), (if alg_kv1 then 1 else 0), (if alg_kv2 then 1 else 0), (if alg_kv3 then 1 else 0), (if alg_kv4 then 1 else 0), (if alg_kv5 then 1 else 0), (if alg_kv6 then 1 else 0), (if alg_kv7 then 1 else 0)]
def rview_5 (i : Fin 8) : Nat := rview_5_list.getD i.1 0
def rtr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def rstep_5 (s : Fin 8) (a : Fin 2) : Fin 8 := ⟨((rtr_fns_5.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
theorem j_5_reversible_proved : ObeliskUnified.Covers rw_5 (ObeliskUnified.futureView rstep_5 rview_5) ∧ (∀ act x y, ObeliskUnified.Covers rw_5 (fun h => rw_5 (rstep_5 h act)) ∧ (rw_5 (rstep_5 x act) = rw_5 (rstep_5 y act) → rw_5 x = rw_5 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_5 rview_5 rw_5).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_6_list : List Nat := [0, 0, 0]
def ccls_6 (i : Fin 3) : Nat := ccls_6_list.getD i.1 0
def cview_6_list : List Nat := [0, 0, 0]
def cview_6 (i : Fin 3) : Nat := cview_6_list.getD i.1 0
def en_fns_cm_6 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def mach_cm_6 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_6.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_6_list : List Nat := [0, 0, 0]
def rec_cm_6 (i : Fin 3) : Nat := rec_cm_6_list.getD i.1 0
def lab_cm_6_list : List Nat := [0, 1]
def lab_cm_6 (i : Fin 2) : Nat := lab_cm_6_list.getD i.1 0
theorem j_6_compile_checked : ObeliskDictionary.countDistinctNat ccls_6_list = 1 ∧ ObeliskUnified.Covers ccls_6 cview_6 ∧ Reusable mach_cm_6 rec_cm_6 lab_cm_6 :=
  ⟨by decide, ⟨(fibre_iff ccls_6 cview_6).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_7 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def mach_7 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := [0, 0, 0]
def rec_7 (i : Fin 3) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0, 1]
def lab_7 (i : Fin 2) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_proved : Reusable mach_7 rec_7 lab_7 := checkReusable_sound rfl

def rw_8_list : List Nat := [0, 0, 0]
def rw_8 (i : Fin 3) : Nat := rw_8_list.getD i.1 0
def rview_8_list : List Nat := [0, 0, 0]
def rview_8 (i : Fin 3) : Nat := rview_8_list.getD i.1 0
def rtr_fns_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def rstep_8 (s : Fin 3) (a : Fin 2) : Fin 3 := ⟨((rtr_fns_8.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
theorem j_8_reversible_proved : ObeliskUnified.Covers rw_8 (ObeliskUnified.futureView rstep_8 rview_8) ∧ (∀ act x y, ObeliskUnified.Covers rw_8 (fun h => rw_8 (rstep_8 h act)) ∧ (rw_8 (rstep_8 x act) = rw_8 (rstep_8 y act) → rw_8 x = rw_8 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_8 rview_8 rw_8).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 [(if alg_kv8 then 1 else 0), (if alg_kv9 then 1 else 0), (if alg_kv10 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))])
def ccls_9 (i : Fin 3) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := [(if alg_kv8 then 1 else 0), (if alg_kv9 then 1 else 0), (if alg_kv10 then 1 else 0)]
def cview_9 (i : Fin 3) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def mach_cm_9 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 [(if alg_kv8 then 1 else 0), (if alg_kv9 then 1 else 0), (if alg_kv10 then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))])
def rec_cm_9 (i : Fin 3) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0, 1]
def lab_cm_9 (i : Fin 2) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 3 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def mach_10 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_10.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_10_list : List Nat := read_qlivesilent
def rec_10 (i : Fin 3) : Nat := rec_10_list.getD i.1 0
def lab_10_list : List Nat := [0, 1]
def lab_10 (i : Fin 2) : Nat := lab_10_list.getD i.1 0
theorem j_10_reuse_proved : Reusable mach_10 rec_10 lab_10 := checkReusable_sound rfl

def rw_11_list : List Nat := read_qlivesilent
def rw_11 (i : Fin 3) : Nat := rw_11_list.getD i.1 0
def rview_11_list : List Nat := [(if alg_kv8 then 1 else 0), (if alg_kv9 then 1 else 0), (if alg_kv10 then 1 else 0)]
def rview_11 (i : Fin 3) : Nat := rview_11_list.getD i.1 0
def rtr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_silent (ObeliskDictionary.braidWord modelD (case_silent.getD s []) [1])))]
def rstep_11 (s : Fin 3) (a : Fin 2) : Fin 3 := ⟨((rtr_fns_11.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
theorem j_11_reversible_proved : ObeliskUnified.Covers rw_11 (ObeliskUnified.futureView rstep_11 rview_11) ∧ (∀ act x y, ObeliskUnified.Covers rw_11 (fun h => rw_11 (rstep_11 h act)) ∧ (rw_11 (rstep_11 x act) = rw_11 (rstep_11 y act) → rw_11 x = rw_11 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_11 rview_11 rw_11).mpr (by unfold ObeliskUnified.Covers; decide)

def r_12_list : List Nat := [0, 1]
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 1]
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := [1, 1]
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 1]
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := [(if alg_kv0 then 1 else 0), (if alg_kcentral then 1 else 0)]
def r_14 (i : Fin 2) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 1]
def q_14 (i : Fin 2) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_c_verified
#print axioms alg_z_verified
#print axioms alg_v0_verified
#print axioms alg_v1_verified
#print axioms alg_v2_verified
#print axioms alg_v3_verified
#print axioms alg_v4_verified
#print axioms alg_v5_verified
#print axioms alg_v6_verified
#print axioms alg_v7_verified
#print axioms alg_lv0_verified
#print axioms alg_hv0_verified
#print axioms alg_av0_verified
#print axioms alg_bv0_verified
#print axioms alg_kv0_verified
#print axioms alg_lv1_verified
#print axioms alg_hv1_verified
#print axioms alg_av1_verified
#print axioms alg_bv1_verified
#print axioms alg_kv1_verified
#print axioms alg_lv2_verified
#print axioms alg_hv2_verified
#print axioms alg_av2_verified
#print axioms alg_bv2_verified
#print axioms alg_kv2_verified
#print axioms alg_lv3_verified
#print axioms alg_hv3_verified
#print axioms alg_av3_verified
#print axioms alg_bv3_verified
#print axioms alg_kv3_verified
#print axioms alg_lv4_verified
#print axioms alg_hv4_verified
#print axioms alg_av4_verified
#print axioms alg_bv4_verified
#print axioms alg_kv4_verified
#print axioms alg_lv5_verified
#print axioms alg_hv5_verified
#print axioms alg_av5_verified
#print axioms alg_bv5_verified
#print axioms alg_kv5_verified
#print axioms alg_lv6_verified
#print axioms alg_hv6_verified
#print axioms alg_av6_verified
#print axioms alg_bv6_verified
#print axioms alg_kv6_verified
#print axioms alg_lv7_verified
#print axioms alg_hv7_verified
#print axioms alg_av7_verified
#print axioms alg_bv7_verified
#print axioms alg_kv7_verified
#print axioms alg_v8_verified
#print axioms alg_v9_verified
#print axioms alg_v10_verified
#print axioms alg_lv8_verified
#print axioms alg_hv8_verified
#print axioms alg_av8_verified
#print axioms alg_bv8_verified
#print axioms alg_kv8_verified
#print axioms alg_lv9_verified
#print axioms alg_hv9_verified
#print axioms alg_av9_verified
#print axioms alg_bv9_verified
#print axioms alg_kv9_verified
#print axioms alg_lv10_verified
#print axioms alg_hv10_verified
#print axioms alg_av10_verified
#print axioms alg_bv10_verified
#print axioms alg_kv10_verified
#print axioms alg_xy_verified
#print axioms alg_lxy_verified
#print axioms alg_hxy_verified
#print axioms alg_axy_verified
#print axioms alg_bxy_verified
#print axioms alg_kxy_verified
#print axioms alg_yx_verified
#print axioms alg_lyx_verified
#print axioms alg_hyx_verified
#print axioms alg_ayx_verified
#print axioms alg_byx_verified
#print axioms alg_kyx_verified
#print axioms alg_central_verified
#print axioms alg_lcentral_verified
#print axioms alg_hcentral_verified
#print axioms alg_acentral_verified
#print axioms alg_bcentral_verified
#print axioms alg_kcentral_verified
#print axioms j_0_compile_checked
#print axioms j_1_reuse_proved
#print axioms j_2_reversible_proved
#print axioms j_3_compile_checked
#print axioms j_4_reuse_proved
#print axioms j_5_reversible_proved
#print axioms j_6_compile_checked
#print axioms j_7_reuse_proved
#print axioms j_8_reversible_proved
#print axioms j_9_compile_checked
#print axioms j_10_reuse_proved
#print axioms j_11_reversible_proved
#print axioms j_12_covers_proved
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
end Cert_Contacts
