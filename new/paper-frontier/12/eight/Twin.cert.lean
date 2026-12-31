import ForceDictionary
set_option autoImplicit false
namespace Cert_Twin
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false, false, false] := by decide

def alg_unit : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))
theorem alg_unit_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_unit) = [true, true, true, true, true, true, true, true] := by decide

def alg_yy : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) alg_unit))))
theorem alg_yy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yy) = [true, true, true, true, true, true, true, true] := by decide

def alg_before : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))
theorem alg_before_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_before) = [false, true, true, false, true, true, true, false] := by decide

def alg_after : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_before)
theorem alg_after_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_after) = [false, false, true, false, false, true, true, true] := by decide

def alg_d0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x0 alg_after))
theorem alg_k0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x1) = [true, false, false, true, false, true, false, false] := by decide

def alg_k0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x1 alg_after))
theorem alg_k0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_k0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x2 alg_after))
theorem alg_k0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_d0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x3 alg_after))
theorem alg_k0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_k0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x4 alg_after))
theorem alg_k0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_k0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x5 alg_after))
theorem alg_k0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_d0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_k0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x6 alg_after))
theorem alg_k0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_d0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_before))
theorem alg_d0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x7 alg_after))
theorem alg_k0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_before))
theorem alg_d1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_k1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x0 alg_after))
theorem alg_k1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_before))
theorem alg_d1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_k1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x1 alg_after))
theorem alg_k1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_d1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_before))
theorem alg_d1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x2) = [true, false, false, true, true, true, false, true] := by decide

def alg_k1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x2 alg_after))
theorem alg_k1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x2) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_before))
theorem alg_d1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_k1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x3 alg_after))
theorem alg_k1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_before))
theorem alg_d1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_k1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x4 alg_after))
theorem alg_k1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_before))
theorem alg_d1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_k1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x5 alg_after))
theorem alg_k1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_d1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_before))
theorem alg_d1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_k1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x6 alg_after))
theorem alg_k1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_d1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_before))
theorem alg_d1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_k1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x7 alg_after))
theorem alg_k1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_s0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 alg_d0x1) (ObeliskDictionary.otherProfile alg_d0x2 alg_d0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5) (ObeliskDictionary.otherProfile alg_d0x6 alg_d0x7)))
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s0) = [true, true, true, false, false, false, false, false] := by decide

def alg_t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 alg_k0x1) (ObeliskDictionary.otherProfile alg_k0x2 alg_k0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5) (ObeliskDictionary.otherProfile alg_k0x6 alg_k0x7)))
theorem alg_t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t0) = [true, true, true, true, false, false, true, false] := by decide

def alg_s1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 alg_d1x1) (ObeliskDictionary.otherProfile alg_d1x2 alg_d1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5) (ObeliskDictionary.otherProfile alg_d1x6 alg_d1x7)))
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s1) = [true, true, true, false, false, false, false, false] := by decide

def alg_t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 alg_k1x1) (ObeliskDictionary.otherProfile alg_k1x2 alg_k1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5) (ObeliskDictionary.otherProfile alg_k1x6 alg_k1x7)))
theorem alg_t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t1) = [true, true, true, true, true, false, true, true] := by decide

def alg_xx0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))))
theorem alg_xx0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx0) = [false, false, true, false, false, true, false, false] := by decide

def alg_m0x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x0) = [true, false, false, true, false, true, true, true] := by decide

def alg_r0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_m0x0))
theorem alg_r0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x0) = [false, true, true, false, true, false, false, false] := by decide

def alg_m0x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x1) = [false, true, true, false, true, false, true, true] := by decide

def alg_r0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_m0x1))
theorem alg_r0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x1) = [true, false, false, true, false, true, false, false] := by decide

def alg_m0x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x2) = [false, true, false, false, true, false, false, true] := by decide

def alg_r0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_m0x2))
theorem alg_r0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x2) = [false, false, false, false, false, false, false, false] := by decide

def alg_m0x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x3) = [true, false, false, true, true, true, true, false] := by decide

def alg_r0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_m0x3))
theorem alg_r0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x3) = [false, true, true, false, false, false, false, true] := by decide

def alg_m0x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x4) = [false, true, true, true, true, false, false, true] := by decide

def alg_r0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m0x4))
theorem alg_r0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_m0x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x5) = [true, false, false, true, false, false, true, false] := by decide

def alg_r0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m0x5))
theorem alg_r0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x5) = [false, false, false, false, false, false, false, false] := by decide

def alg_m0x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x6) = [true, true, false, true, false, true, true, false] := by decide

def alg_r0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m0x6))
theorem alg_r0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_m0x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m0x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m0x7))
theorem alg_r0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r0x0 alg_r0x1) (ObeliskDictionary.otherProfile alg_r0x2 alg_r0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r0x4 alg_r0x5) (ObeliskDictionary.otherProfile alg_r0x6 alg_r0x7))))
theorem alg_ans0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans0) = [true, true, false, true, true, false, true, true] := by decide

def alg_back0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx0)))))
theorem alg_back0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back0) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))))))
theorem alg_xx1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx1) = [false, true, false, false, true, true, true, false] := by decide

def alg_m1x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x0) = [true, false, false, true, false, true, true, true] := by decide

def alg_r1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_m1x0))
theorem alg_r1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x0) = [false, true, true, false, true, false, false, false] := by decide

def alg_m1x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x1) = [false, false, true, false, false, true, false, true] := by decide

def alg_r1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_m1x1))
theorem alg_r1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_m1x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x2) = [false, true, true, false, true, true, false, true] := by decide

def alg_r1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_m1x2))
theorem alg_r1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_m1x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x3) = [true, false, false, true, true, true, true, false] := by decide

def alg_r1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_m1x3))
theorem alg_r1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x3) = [false, true, true, false, false, false, false, true] := by decide

def alg_m1x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x4) = [false, false, true, true, false, true, true, true] := by decide

def alg_r1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m1x4))
theorem alg_r1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_m1x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x5) = [true, true, true, true, true, false, false, false] := by decide

def alg_r1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m1x5))
theorem alg_r1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x5) = [false, false, false, false, false, false, false, false] := by decide

def alg_m1x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x6) = [true, false, false, true, true, false, false, false] := by decide

def alg_r1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m1x6))
theorem alg_r1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x6) = [false, false, false, false, false, false, false, false] := by decide

def alg_m1x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m1x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m1x7))
theorem alg_r1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r1x0 alg_r1x1) (ObeliskDictionary.otherProfile alg_r1x2 alg_r1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r1x4 alg_r1x5) (ObeliskDictionary.otherProfile alg_r1x6 alg_r1x7))))
theorem alg_ans1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans1) = [false, true, true, true, false, false, true, false] := by decide

def alg_back1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx1)))))
theorem alg_back1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back1) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))))))
theorem alg_xx2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx2) = [true, false, false, true, false, false, false, true] := by decide

def alg_m2x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x0) = [true, false, false, true, false, true, true, true] := by decide

def alg_r2x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_m2x0))
theorem alg_r2x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x0) = [false, true, true, false, true, false, false, false] := by decide

def alg_m2x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x1) = [true, true, true, true, true, false, true, false] := by decide

def alg_r2x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_m2x1))
theorem alg_r2x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x1) = [true, false, false, true, false, true, false, false] := by decide

def alg_m2x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x2) = [true, true, true, true, true, true, false, false] := by decide

def alg_r2x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_m2x2))
theorem alg_r2x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_m2x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x3) = [true, false, false, true, true, true, true, false] := by decide

def alg_r2x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_m2x3))
theorem alg_r2x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x3) = [false, true, true, false, false, false, false, true] := by decide

def alg_m2x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x4) = [true, true, true, false, true, false, false, false] := by decide

def alg_r2x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m2x4))
theorem alg_r2x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_m2x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x5) = [false, false, true, false, false, true, true, true] := by decide

def alg_r2x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m2x5))
theorem alg_r2x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_m2x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x6) = [false, true, false, false, false, true, true, true] := by decide

def alg_r2x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m2x6))
theorem alg_r2x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_m2x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m2x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r2x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m2x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m2x7))
theorem alg_r2x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r2x0 alg_r2x1) (ObeliskDictionary.otherProfile alg_r2x2 alg_r2x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r2x4 alg_r2x5) (ObeliskDictionary.otherProfile alg_r2x6 alg_r2x7))))
theorem alg_ans2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans2) = [false, false, false, true, true, true, true, true] := by decide

def alg_back2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx2)))))
theorem alg_back2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back2) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))))
theorem alg_xx3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx3) = [false, false, true, false, false, true, false, false] := by decide

def alg_m3x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m3x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x0) = [true, false, true, true, true, true, false, false] := by decide

def alg_r3x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m3x0))
theorem alg_r3x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_m3x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m3x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x1) = [false, true, false, false, false, false, false, false] := by decide

def alg_r3x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m3x1))
theorem alg_r3x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_m3x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m3x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x2) = [false, true, true, false, false, false, true, false] := by decide

def alg_r3x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m3x2))
theorem alg_r3x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x2) = [true, false, false, true, true, true, false, true] := by decide

def alg_m3x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m3x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x3) = [true, false, true, true, false, true, false, true] := by decide

def alg_r3x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_m3x3))
theorem alg_r3x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_m3x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m3x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x4) = [false, true, true, true, true, false, false, true] := by decide

def alg_r3x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m3x4))
theorem alg_r3x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_m3x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m3x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x5) = [true, false, false, true, false, false, true, false] := by decide

def alg_r3x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m3x5))
theorem alg_r3x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x5) = [false, false, false, false, false, false, false, false] := by decide

def alg_m3x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m3x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x6) = [true, true, false, true, false, true, true, false] := by decide

def alg_r3x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m3x6))
theorem alg_r3x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_m3x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m3x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r3x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m3x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m3x7))
theorem alg_r3x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r3x0 alg_r3x1) (ObeliskDictionary.otherProfile alg_r3x2 alg_r3x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r3x4 alg_r3x5) (ObeliskDictionary.otherProfile alg_r3x6 alg_r3x7))))
theorem alg_ans3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans3) = [true, true, false, true, true, false, true, true] := by decide

def alg_back3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx3)))))
theorem alg_back3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back3) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))))))
theorem alg_xx4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx4) = [false, true, false, false, true, true, true, false] := by decide

def alg_m4x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m4x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x0) = [true, true, false, true, false, true, true, false] := by decide

def alg_r4x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m4x0))
theorem alg_r4x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m4x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x1) = [false, true, true, false, false, true, false, false] := by decide

def alg_r4x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m4x1))
theorem alg_r4x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_m4x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m4x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x2) = [false, false, true, false, true, true, false, false] := by decide

def alg_r4x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m4x2))
theorem alg_r4x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x2) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m4x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x3) = [true, true, false, true, true, true, true, true] := by decide

def alg_r4x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_m4x3))
theorem alg_r4x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m4x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x4) = [false, false, true, true, false, true, true, true] := by decide

def alg_r4x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m4x4))
theorem alg_r4x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m4x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x5) = [true, true, true, true, true, false, false, false] := by decide

def alg_r4x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m4x5))
theorem alg_r4x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x5) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m4x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x6) = [true, false, false, true, true, false, false, false] := by decide

def alg_r4x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m4x6))
theorem alg_r4x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x6) = [false, false, false, false, false, false, false, false] := by decide

def alg_m4x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m4x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r4x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m4x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m4x7))
theorem alg_r4x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r4x0 alg_r4x1) (ObeliskDictionary.otherProfile alg_r4x2 alg_r4x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r4x4 alg_r4x5) (ObeliskDictionary.otherProfile alg_r4x6 alg_r4x7))))
theorem alg_ans4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans4) = [false, true, true, true, false, false, true, false] := by decide

def alg_back4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx4)))))
theorem alg_back4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back4) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))))))
theorem alg_xx5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx5) = [true, false, false, true, false, false, false, true] := by decide

def alg_m5x0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m5x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x0) = [true, false, false, true, true, false, false, false] := by decide

def alg_r5x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m5x0))
theorem alg_r5x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x0) = [false, true, true, false, false, true, true, true] := by decide

def alg_m5x1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m5x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x1) = [true, true, true, true, false, true, false, true] := by decide

def alg_r5x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m5x1))
theorem alg_r5x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_m5x2 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m5x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x2) = [true, true, true, true, false, false, true, true] := by decide

def alg_r5x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_m5x2))
theorem alg_r5x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x2) = [true, false, false, true, true, true, false, true] := by decide

def alg_m5x3 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_m5x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x3) = [true, false, false, true, false, false, false, true] := by decide

def alg_r5x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_m5x3))
theorem alg_r5x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x3) = [false, true, true, false, true, true, true, false] := by decide

def alg_m5x4 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m5x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x4) = [true, true, true, false, true, false, false, false] := by decide

def alg_r5x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_m5x4))
theorem alg_r5x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_m5x5 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m5x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x5) = [false, false, true, false, false, true, true, true] := by decide

def alg_r5x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_m5x5))
theorem alg_r5x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_m5x6 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m5x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x6) = [false, true, false, false, false, true, true, true] := by decide

def alg_r5x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_m5x6))
theorem alg_r5x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_m5x7 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_m5x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x7) = [true, true, true, false, true, false, false, true] := by decide

def alg_r5x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_m5x7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_m5x7))
theorem alg_r5x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_ans5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r5x0 alg_r5x1) (ObeliskDictionary.otherProfile alg_r5x2 alg_r5x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r5x4 alg_r5x5) (ObeliskDictionary.otherProfile alg_r5x6 alg_r5x7))))
theorem alg_ans5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans5) = [false, false, false, true, true, true, true, true] := by decide

def alg_back5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) alg_xx5)))))
theorem alg_back5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back5) = [false, false, false, false, false, false, false, false] := by decide

def case_pool : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 alg_d0x1) (ObeliskDictionary.otherProfile alg_d0x2 alg_d0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5) (ObeliskDictionary.otherProfile alg_d0x6 alg_d0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 alg_d0x1) (ObeliskDictionary.otherProfile alg_d0x2 alg_d0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5) (ObeliskDictionary.otherProfile alg_d0x6 alg_d0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 alg_d0x1) (ObeliskDictionary.otherProfile alg_d0x2 alg_d0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5) (ObeliskDictionary.otherProfile alg_d0x6 alg_d0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 alg_d1x1) (ObeliskDictionary.otherProfile alg_d1x2 alg_d1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5) (ObeliskDictionary.otherProfile alg_d1x6 alg_d1x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 alg_d1x1) (ObeliskDictionary.otherProfile alg_d1x2 alg_d1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5) (ObeliskDictionary.otherProfile alg_d1x6 alg_d1x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 alg_d1x1) (ObeliskDictionary.otherProfile alg_d1x2 alg_d1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5) (ObeliskDictionary.otherProfile alg_d1x6 alg_d1x7)))]

def case_second : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 alg_k0x1) (ObeliskDictionary.otherProfile alg_k0x2 alg_k0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5) (ObeliskDictionary.otherProfile alg_k0x6 alg_k0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 alg_k0x1) (ObeliskDictionary.otherProfile alg_k0x2 alg_k0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5) (ObeliskDictionary.otherProfile alg_k0x6 alg_k0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 alg_k0x1) (ObeliskDictionary.otherProfile alg_k0x2 alg_k0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5) (ObeliskDictionary.otherProfile alg_k0x6 alg_k0x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 alg_k1x1) (ObeliskDictionary.otherProfile alg_k1x2 alg_k1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5) (ObeliskDictionary.otherProfile alg_k1x6 alg_k1x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 alg_k1x1) (ObeliskDictionary.otherProfile alg_k1x2 alg_k1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5) (ObeliskDictionary.otherProfile alg_k1x6 alg_k1x7))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 alg_k1x1) (ObeliskDictionary.otherProfile alg_k1x2 alg_k1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5) (ObeliskDictionary.otherProfile alg_k1x6 alg_k1x7)))]

def case_receipt : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1)]

def case_ans : List (Fin 8 → Bool) := [alg_ans0, alg_ans1, alg_ans2, alg_ans3, alg_ans4, alg_ans5]

def case_back : List (Fin 8 → Bool) := [alg_back0, alg_back1, alg_back2, alg_back3, alg_back4, alg_back5]

def case_tap : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))]

def read_flag : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_before case_receipt)

def read_b0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_back)

def read_b1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_back)

def read_b2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_back)

def read_b3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_back)

def read_b4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_back)

def read_b5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_back)

def read_b6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_back)

def read_b7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_back)

def read_historic : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) case_ans)

def read_historicgoal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))) case_tap)

def read_old : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) case_ans)

def read_oldgoal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))) case_tap)

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_historic read_historicgoal)
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, true]
def fq_2 (i : Fin 6) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_cols_3 : List (List Nat) := [read_historic, read_old]
def dreads_3 (x : Fin 6) (r : Fin 2) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_list : List Bool := [true, true, true, false, false, false]
def dtgt_3 (i : Fin 6) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨3, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨3, by decide⟩ := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_old read_oldgoal)
def fq_4 (i : Fin 6) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_unit_verified
#print axioms alg_yy_verified
#print axioms alg_before_verified
#print axioms alg_after_verified
#print axioms alg_d0x0_verified
#print axioms alg_k0x0_verified
#print axioms alg_d0x1_verified
#print axioms alg_k0x1_verified
#print axioms alg_d0x2_verified
#print axioms alg_k0x2_verified
#print axioms alg_d0x3_verified
#print axioms alg_k0x3_verified
#print axioms alg_d0x4_verified
#print axioms alg_k0x4_verified
#print axioms alg_d0x5_verified
#print axioms alg_k0x5_verified
#print axioms alg_d0x6_verified
#print axioms alg_k0x6_verified
#print axioms alg_d0x7_verified
#print axioms alg_k0x7_verified
#print axioms alg_d1x0_verified
#print axioms alg_k1x0_verified
#print axioms alg_d1x1_verified
#print axioms alg_k1x1_verified
#print axioms alg_d1x2_verified
#print axioms alg_k1x2_verified
#print axioms alg_d1x3_verified
#print axioms alg_k1x3_verified
#print axioms alg_d1x4_verified
#print axioms alg_k1x4_verified
#print axioms alg_d1x5_verified
#print axioms alg_k1x5_verified
#print axioms alg_d1x6_verified
#print axioms alg_k1x6_verified
#print axioms alg_d1x7_verified
#print axioms alg_k1x7_verified
#print axioms alg_s0_verified
#print axioms alg_t0_verified
#print axioms alg_s1_verified
#print axioms alg_t1_verified
#print axioms alg_xx0_verified
#print axioms alg_m0x0_verified
#print axioms alg_r0x0_verified
#print axioms alg_m0x1_verified
#print axioms alg_r0x1_verified
#print axioms alg_m0x2_verified
#print axioms alg_r0x2_verified
#print axioms alg_m0x3_verified
#print axioms alg_r0x3_verified
#print axioms alg_m0x4_verified
#print axioms alg_r0x4_verified
#print axioms alg_m0x5_verified
#print axioms alg_r0x5_verified
#print axioms alg_m0x6_verified
#print axioms alg_r0x6_verified
#print axioms alg_m0x7_verified
#print axioms alg_r0x7_verified
#print axioms alg_ans0_verified
#print axioms alg_back0_verified
#print axioms alg_xx1_verified
#print axioms alg_m1x0_verified
#print axioms alg_r1x0_verified
#print axioms alg_m1x1_verified
#print axioms alg_r1x1_verified
#print axioms alg_m1x2_verified
#print axioms alg_r1x2_verified
#print axioms alg_m1x3_verified
#print axioms alg_r1x3_verified
#print axioms alg_m1x4_verified
#print axioms alg_r1x4_verified
#print axioms alg_m1x5_verified
#print axioms alg_r1x5_verified
#print axioms alg_m1x6_verified
#print axioms alg_r1x6_verified
#print axioms alg_m1x7_verified
#print axioms alg_r1x7_verified
#print axioms alg_ans1_verified
#print axioms alg_back1_verified
#print axioms alg_xx2_verified
#print axioms alg_m2x0_verified
#print axioms alg_r2x0_verified
#print axioms alg_m2x1_verified
#print axioms alg_r2x1_verified
#print axioms alg_m2x2_verified
#print axioms alg_r2x2_verified
#print axioms alg_m2x3_verified
#print axioms alg_r2x3_verified
#print axioms alg_m2x4_verified
#print axioms alg_r2x4_verified
#print axioms alg_m2x5_verified
#print axioms alg_r2x5_verified
#print axioms alg_m2x6_verified
#print axioms alg_r2x6_verified
#print axioms alg_m2x7_verified
#print axioms alg_r2x7_verified
#print axioms alg_ans2_verified
#print axioms alg_back2_verified
#print axioms alg_xx3_verified
#print axioms alg_m3x0_verified
#print axioms alg_r3x0_verified
#print axioms alg_m3x1_verified
#print axioms alg_r3x1_verified
#print axioms alg_m3x2_verified
#print axioms alg_r3x2_verified
#print axioms alg_m3x3_verified
#print axioms alg_r3x3_verified
#print axioms alg_m3x4_verified
#print axioms alg_r3x4_verified
#print axioms alg_m3x5_verified
#print axioms alg_r3x5_verified
#print axioms alg_m3x6_verified
#print axioms alg_r3x6_verified
#print axioms alg_m3x7_verified
#print axioms alg_r3x7_verified
#print axioms alg_ans3_verified
#print axioms alg_back3_verified
#print axioms alg_xx4_verified
#print axioms alg_m4x0_verified
#print axioms alg_r4x0_verified
#print axioms alg_m4x1_verified
#print axioms alg_r4x1_verified
#print axioms alg_m4x2_verified
#print axioms alg_r4x2_verified
#print axioms alg_m4x3_verified
#print axioms alg_r4x3_verified
#print axioms alg_m4x4_verified
#print axioms alg_r4x4_verified
#print axioms alg_m4x5_verified
#print axioms alg_r4x5_verified
#print axioms alg_m4x6_verified
#print axioms alg_r4x6_verified
#print axioms alg_m4x7_verified
#print axioms alg_r4x7_verified
#print axioms alg_ans4_verified
#print axioms alg_back4_verified
#print axioms alg_xx5_verified
#print axioms alg_m5x0_verified
#print axioms alg_r5x0_verified
#print axioms alg_m5x1_verified
#print axioms alg_r5x1_verified
#print axioms alg_m5x2_verified
#print axioms alg_r5x2_verified
#print axioms alg_m5x3_verified
#print axioms alg_r5x3_verified
#print axioms alg_m5x4_verified
#print axioms alg_r5x4_verified
#print axioms alg_m5x5_verified
#print axioms alg_r5x5_verified
#print axioms alg_m5x6_verified
#print axioms alg_r5x6_verified
#print axioms alg_m5x7_verified
#print axioms alg_r5x7_verified
#print axioms alg_ans5_verified
#print axioms alg_back5_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_derive_refuted
#print axioms j_4_force_checked
end Cert_Twin
