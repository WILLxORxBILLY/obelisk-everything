import ForceDictionary
set_option autoImplicit false
namespace Cert_Joint
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, true, false, false, false, false], [false, false, true, false, true, false, false, false, false, false], [true, true, false, true, false, false, false, false, false, false], [false, false, true, false, false, false, false, false, false, false], [false, true, false, false, false, false, false, false, false, false], [true, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, true, false, false], [false, false, false, false, false, false, true, false, false, false], [false, false, false, false, false, false, false, false, false, true], [false, false, false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 10) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_unit : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))))
theorem alg_unit_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_unit) = [false, false, true, true, true, true, false, false, false, false] := by decide

def alg_yy : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) alg_unit)))))
theorem alg_yy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yy) = [true, true, true, true, true, true, true, false, false, true] := by decide

def alg_before : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10))))
theorem alg_before_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_before) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_after : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_before)
theorem alg_after_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_after) = [false, true, false, true, true, true, false, false, false, false] := by decide

def alg_d0x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x0) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_k0x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x0 alg_after))
theorem alg_k0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d0x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x1) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_k0x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x1 alg_after))
theorem alg_k0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x1) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_d0x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_k0x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x2 alg_after))
theorem alg_k0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d0x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_k0x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x3 alg_after))
theorem alg_k0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_d0x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_k0x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x4 alg_after))
theorem alg_k0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_d0x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_before))
theorem alg_d0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_k0x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d0x5 alg_after))
theorem alg_k0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_d1x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_before))
theorem alg_d1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_k1x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x0 alg_after))
theorem alg_k1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d1x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_before))
theorem alg_d1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_k1x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x1 alg_after))
theorem alg_k1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d1x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_before))
theorem alg_d1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x2) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_k1x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x2 alg_after))
theorem alg_k1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d1x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_before))
theorem alg_d1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x3) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_k1x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x3 alg_after))
theorem alg_k1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x3) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_d1x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_before))
theorem alg_d1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_k1x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x4 alg_after))
theorem alg_k1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_d1x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_before (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_before))
theorem alg_d1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_k1x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_after (ObeliskDictionary.turnProfile modelD alg_d1x5 alg_after))
theorem alg_k1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_s0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5)))
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s0) = [true, true, true, false, true, true, false, false, false, false] := by decide

def alg_t0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5)))
theorem alg_t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t0) = [true, true, false, false, true, false, false, false, false, false] := by decide

def alg_s1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5)))
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s1) = [true, true, true, false, true, true, false, false, false, false] := by decide

def alg_t1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5)))
theorem alg_t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t1) = [true, true, false, false, false, false, false, false, false, false] := by decide

def alg_xx0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) alg_zero)))))
theorem alg_xx0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m0x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x0) = [true, true, false, true, true, false, true, false, false, true] := by decide

def alg_r0x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m0x0))
theorem alg_r0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x0) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_m0x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x1) = [true, true, false, true, false, true, true, false, false, true] := by decide

def alg_r0x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m0x1))
theorem alg_r0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x1) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_m0x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r0x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m0x2))
theorem alg_r0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m0x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r0x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m0x3))
theorem alg_r0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m0x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r0x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m0x4))
theorem alg_r0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m0x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r0x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m0x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m0x5))
theorem alg_r0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_zero alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r0x0 (ObeliskDictionary.otherProfile alg_r0x1 alg_r0x2)) (ObeliskDictionary.otherProfile alg_r0x3 (ObeliskDictionary.otherProfile alg_r0x4 alg_r0x5))))
theorem alg_ans0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_back0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_zero (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx0))))))
theorem alg_back0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))))))
theorem alg_xx1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx1) = [true, true, false, false, false, false, false, false, false, true] := by decide

def alg_m1x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x0) = [false, false, false, true, true, false, true, false, false, false] := by decide

def alg_r1x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m1x0))
theorem alg_r1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m1x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x1) = [false, false, false, true, false, true, true, false, false, false] := by decide

def alg_r1x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m1x1))
theorem alg_r1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m1x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r1x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m1x2))
theorem alg_r1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m1x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r1x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m1x3))
theorem alg_r1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m1x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r1x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m1x4))
theorem alg_r1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m1x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r1x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m1x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m1x5))
theorem alg_r1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_zero alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r1x0 (ObeliskDictionary.otherProfile alg_r1x1 alg_r1x2)) (ObeliskDictionary.otherProfile alg_r1x3 (ObeliskDictionary.otherProfile alg_r1x4 alg_r1x5))))
theorem alg_ans1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans1) = [false, false, false, false, true, true, false, false, false, false] := by decide

def alg_back1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx1))))))
theorem alg_back1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)))))))
theorem alg_xx2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx2) = [true, false, false, false, false, false, false, true, false, false] := by decide

def alg_m2x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x0) = [false, true, false, true, true, false, true, true, false, true] := by decide

def alg_r2x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m2x0))
theorem alg_r2x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m2x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x1) = [true, true, false, true, false, true, true, false, false, true] := by decide

def alg_r2x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m2x1))
theorem alg_r2x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x1) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_m2x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r2x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m2x2))
theorem alg_r2x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m2x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r2x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m2x3))
theorem alg_r2x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m2x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r2x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m2x4))
theorem alg_r2x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m2x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m2x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r2x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m2x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m2x5))
theorem alg_r2x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r2x0 (ObeliskDictionary.otherProfile alg_r2x1 alg_r2x2)) (ObeliskDictionary.otherProfile alg_r2x3 (ObeliskDictionary.otherProfile alg_r2x4 alg_r2x5))))
theorem alg_ans2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans2) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_back2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx2))))))
theorem alg_back2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))))))
theorem alg_xx3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx3) = [false, true, false, false, false, false, false, true, false, true] := by decide

def alg_m3x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x0) = [true, true, false, true, true, false, true, false, false, true] := by decide

def alg_r3x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m3x0))
theorem alg_r3x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x0) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_m3x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x1) = [true, false, false, true, false, true, true, true, false, false] := by decide

def alg_r3x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m3x1))
theorem alg_r3x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m3x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r3x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m3x2))
theorem alg_r3x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m3x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r3x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m3x3))
theorem alg_r3x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m3x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r3x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m3x4))
theorem alg_r3x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m3x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m3x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r3x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m3x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m3x5))
theorem alg_r3x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r3x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r3x0 (ObeliskDictionary.otherProfile alg_r3x1 alg_r3x2)) (ObeliskDictionary.otherProfile alg_r3x3 (ObeliskDictionary.otherProfile alg_r3x4 alg_r3x5))))
theorem alg_ans3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans3) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_back3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx3))))))
theorem alg_back3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back3) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))))))))
theorem alg_xx4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx4) = [true, true, false, false, true, true, false, false, false, false] := by decide

def alg_m4x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x0) = [false, false, false, true, false, true, true, false, false, true] := by decide

def alg_r4x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m4x0))
theorem alg_r4x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m4x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x1) = [false, false, false, true, true, false, true, false, false, true] := by decide

def alg_r4x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m4x1))
theorem alg_r4x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m4x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r4x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m4x2))
theorem alg_r4x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m4x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r4x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m4x3))
theorem alg_r4x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m4x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x4) = [false, true, true, true, false, false, true, false, false, true] := by decide

def alg_r4x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m4x4))
theorem alg_r4x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x4) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m4x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m4x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4x5) = [true, false, true, true, false, false, true, false, false, true] := by decide

def alg_r4x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m4x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m4x5))
theorem alg_r4x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r4x5) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r4x0 (ObeliskDictionary.otherProfile alg_r4x1 alg_r4x2)) (ObeliskDictionary.otherProfile alg_r4x3 (ObeliskDictionary.otherProfile alg_r4x4 alg_r4x5))))
theorem alg_ans4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans4) = [true, true, false, false, true, true, false, false, false, false] := by decide

def alg_back4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx4))))))
theorem alg_back4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back4) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))))))))
theorem alg_xx5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx5) = [false, false, false, false, true, true, false, false, false, true] := by decide

def alg_m5x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x0) = [true, true, false, true, true, false, true, false, false, true] := by decide

def alg_r5x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_m5x0))
theorem alg_r5x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x0) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_m5x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x1) = [true, true, false, true, false, true, true, false, false, true] := by decide

def alg_r5x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_m5x1))
theorem alg_r5x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x1) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_m5x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x2) = [false, false, true, false, true, true, true, false, false, true] := by decide

def alg_r5x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_m5x2))
theorem alg_r5x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_m5x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x3) = [true, true, false, true, true, true, true, false, false, true] := by decide

def alg_r5x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_m5x3))
theorem alg_r5x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x3) = [false, false, true, false, false, false, false, false, false, false] := by decide

def alg_m5x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x4) = [true, false, true, true, false, false, true, false, false, false] := by decide

def alg_r5x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m5x4))
theorem alg_r5x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x4) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m5x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m5x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5x5) = [false, true, true, true, false, false, true, false, false, false] := by decide

def alg_r5x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m5x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m5x5))
theorem alg_r5x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r5x5) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r5x0 (ObeliskDictionary.otherProfile alg_r5x1 alg_r5x2)) (ObeliskDictionary.otherProfile alg_r5x3 (ObeliskDictionary.otherProfile alg_r5x4 alg_r5x5))))
theorem alg_ans5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans5) = [true, true, false, false, false, false, false, false, false, false] := by decide

def alg_back5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx5))))))
theorem alg_back5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back5) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx6 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) alg_zero)))))
theorem alg_xx6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx6) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m6x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m6x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x0) = [false, false, true, false, false, true, true, false, false, true] := by decide

def alg_r6x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m6x0))
theorem alg_r6x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x0) = [true, true, false, true, true, false, false, false, false, false] := by decide

def alg_m6x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m6x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x1) = [false, false, true, false, true, false, true, false, false, true] := by decide

def alg_r6x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m6x1))
theorem alg_r6x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x1) = [true, true, false, true, false, true, false, false, false, false] := by decide

def alg_m6x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m6x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x2) = [true, true, false, true, false, false, true, false, false, true] := by decide

def alg_r6x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m6x2))
theorem alg_r6x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x2) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_m6x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m6x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x3) = [false, false, true, false, false, false, true, false, false, true] := by decide

def alg_r6x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m6x3))
theorem alg_r6x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x3) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_m6x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m6x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r6x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m6x4))
theorem alg_r6x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m6x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx6 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m6x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r6x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m6x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m6x5))
theorem alg_r6x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r6x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans6 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_zero alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r6x0 (ObeliskDictionary.otherProfile alg_r6x1 alg_r6x2)) (ObeliskDictionary.otherProfile alg_r6x3 (ObeliskDictionary.otherProfile alg_r6x4 alg_r6x5))))
theorem alg_ans6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans6) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_back6 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_zero (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx6))))))
theorem alg_back6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back6) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx7 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))))))
theorem alg_xx7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx7) = [true, true, false, false, false, false, false, false, false, true] := by decide

def alg_m7x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m7x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x0) = [true, true, true, false, false, true, true, false, false, false] := by decide

def alg_r7x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m7x0))
theorem alg_r7x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m7x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m7x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x1) = [true, true, true, false, true, false, true, false, false, false] := by decide

def alg_r7x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m7x1))
theorem alg_r7x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m7x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m7x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x2) = [true, true, false, true, false, false, true, false, false, true] := by decide

def alg_r7x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m7x2))
theorem alg_r7x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x2) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_m7x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m7x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x3) = [false, false, true, false, false, false, true, false, false, true] := by decide

def alg_r7x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m7x3))
theorem alg_r7x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x3) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_m7x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m7x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r7x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m7x4))
theorem alg_r7x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m7x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx7 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m7x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m7x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r7x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m7x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m7x5))
theorem alg_r7x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r7x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans7 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_zero alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r7x0 (ObeliskDictionary.otherProfile alg_r7x1 alg_r7x2)) (ObeliskDictionary.otherProfile alg_r7x3 (ObeliskDictionary.otherProfile alg_r7x4 alg_r7x5))))
theorem alg_ans7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans7) = [false, false, false, false, true, true, false, false, false, false] := by decide

def alg_back7 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx7))))))
theorem alg_back7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back7) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx8 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)))))))
theorem alg_xx8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx8) = [true, false, false, false, false, false, false, true, false, false] := by decide

def alg_m8x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m8x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x0) = [false, false, true, false, false, true, true, false, false, true] := by decide

def alg_r8x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m8x0))
theorem alg_r8x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x0) = [true, true, false, true, true, false, false, false, false, false] := by decide

def alg_m8x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m8x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x1) = [true, false, true, false, true, false, true, true, false, true] := by decide

def alg_r8x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m8x1))
theorem alg_r8x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m8x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m8x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x2) = [false, true, false, true, false, false, true, true, false, true] := by decide

def alg_r8x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m8x2))
theorem alg_r8x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m8x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m8x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x3) = [true, false, true, false, false, false, true, true, false, true] := by decide

def alg_r8x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m8x3))
theorem alg_r8x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x3) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m8x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m8x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r8x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m8x4))
theorem alg_r8x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m8x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx8 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m8x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m8x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r8x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m8x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m8x5))
theorem alg_r8x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r8x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans8 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r8x0 (ObeliskDictionary.otherProfile alg_r8x1 alg_r8x2)) (ObeliskDictionary.otherProfile alg_r8x3 (ObeliskDictionary.otherProfile alg_r8x4 alg_r8x5))))
theorem alg_ans8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans8) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_back8 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx8))))))
theorem alg_back8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back8) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx9 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))))))
theorem alg_xx9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx9) = [false, true, false, false, false, false, false, true, false, true] := by decide

def alg_m9x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m9x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x0) = [false, true, true, false, false, true, true, true, false, false] := by decide

def alg_r9x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m9x0))
theorem alg_r9x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m9x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m9x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x1) = [false, false, true, false, true, false, true, false, false, true] := by decide

def alg_r9x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m9x1))
theorem alg_r9x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x1) = [true, true, false, true, false, true, false, false, false, false] := by decide

def alg_m9x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m9x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x2) = [true, false, false, true, false, false, true, true, false, false] := by decide

def alg_r9x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m9x2))
theorem alg_r9x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x2) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m9x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m9x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x3) = [false, true, true, false, false, false, true, true, false, false] := by decide

def alg_r9x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m9x3))
theorem alg_r9x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x3) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m9x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m9x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x4) = [true, false, true, true, true, true, true, false, false, true] := by decide

def alg_r9x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m9x4))
theorem alg_r9x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x4) = [false, true, false, false, false, false, false, false, false, false] := by decide

def alg_m9x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx9 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m9x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m9x5) = [false, true, true, true, true, true, true, false, false, true] := by decide

def alg_r9x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m9x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m9x5))
theorem alg_r9x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r9x5) = [true, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans9 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r9x0 (ObeliskDictionary.otherProfile alg_r9x1 alg_r9x2)) (ObeliskDictionary.otherProfile alg_r9x3 (ObeliskDictionary.otherProfile alg_r9x4 alg_r9x5))))
theorem alg_ans9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans9) = [false, false, true, false, true, false, false, false, false, false] := by decide

def alg_back9 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx9))))))
theorem alg_back9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back9) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx10 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))))))))
theorem alg_xx10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx10) = [true, true, false, false, true, true, false, false, false, false] := by decide

def alg_m10x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m10x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x0) = [true, true, true, false, true, false, true, false, false, true] := by decide

def alg_r10x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m10x0))
theorem alg_r10x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x0) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m10x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m10x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x1) = [true, true, true, false, false, true, true, false, false, true] := by decide

def alg_r10x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m10x1))
theorem alg_r10x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x1) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m10x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m10x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x2) = [true, true, false, true, false, false, true, false, false, true] := by decide

def alg_r10x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m10x2))
theorem alg_r10x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x2) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_m10x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m10x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x3) = [false, false, true, false, false, false, true, false, false, true] := by decide

def alg_r10x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m10x3))
theorem alg_r10x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x3) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_m10x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m10x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x4) = [false, true, true, true, false, false, true, false, false, true] := by decide

def alg_r10x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m10x4))
theorem alg_r10x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x4) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m10x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx10 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m10x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m10x5) = [true, false, true, true, false, false, true, false, false, true] := by decide

def alg_r10x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m10x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m10x5))
theorem alg_r10x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r10x5) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans10 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r10x0 (ObeliskDictionary.otherProfile alg_r10x1 alg_r10x2)) (ObeliskDictionary.otherProfile alg_r10x3 (ObeliskDictionary.otherProfile alg_r10x4 alg_r10x5))))
theorem alg_ans10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans10) = [true, true, false, false, true, true, false, false, false, false] := by decide

def alg_back10 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx10))))))
theorem alg_back10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back10) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_xx11 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))))))))
theorem alg_xx11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx11) = [false, false, false, false, true, true, false, false, false, true] := by decide

def alg_m11x0 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m11x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x0) = [false, false, true, false, false, true, true, false, false, true] := by decide

def alg_r11x0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m11x0))
theorem alg_r11x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x0) = [true, true, false, true, true, false, false, false, false, false] := by decide

def alg_m11x1 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m11x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x1) = [false, false, true, false, true, false, true, false, false, true] := by decide

def alg_r11x1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m11x1))
theorem alg_r11x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x1) = [true, true, false, true, false, true, false, false, false, false] := by decide

def alg_m11x2 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m11x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x2) = [true, true, false, true, false, false, true, false, false, true] := by decide

def alg_r11x2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))) alg_m11x2))
theorem alg_r11x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x2) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_m11x3 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_yy))
theorem alg_m11x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x3) = [false, false, true, false, false, false, true, false, false, true] := by decide

def alg_r11x3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x3 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))) alg_m11x3))
theorem alg_r11x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x3) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_m11x4 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m11x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x4) = [true, false, true, true, false, false, true, false, false, false] := by decide

def alg_r11x4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_m11x4))
theorem alg_r11x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x4) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_m11x5 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_xx11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_yy))
theorem alg_m11x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m11x5) = [false, true, true, true, false, false, true, false, false, false] := by decide

def alg_r11x5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_m11x5 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_m11x5))
theorem alg_r11x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r11x5) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_ans11 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) alg_unit) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_r11x0 (ObeliskDictionary.otherProfile alg_r11x1 alg_r11x2)) (ObeliskDictionary.otherProfile alg_r11x3 (ObeliskDictionary.otherProfile alg_r11x4 alg_r11x5))))
theorem alg_ans11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ans11) = [true, true, false, false, false, false, false, false, false, false] := by decide

def alg_back11 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))))) alg_xx11))))))
theorem alg_back11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back11) = [false, false, false, false, false, false, false, false, false, false] := by decide

def case_pool : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5)))]

def case_second : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5)))]

def case_receipt : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s0 alg_t0) alg_t0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_s1 alg_t1) alg_t1)]

def case_ans : List (Fin 10 → Bool) := [alg_ans0, alg_ans1, alg_ans2, alg_ans3, alg_ans4, alg_ans5, alg_ans6, alg_ans7, alg_ans8, alg_ans9, alg_ans10, alg_ans11]

def case_back : List (Fin 10 → Bool) := [alg_back0, alg_back1, alg_back2, alg_back3, alg_back4, alg_back5, alg_back6, alg_back7, alg_back8, alg_back9, alg_back10, alg_back11]

def case_tap : List (Fin 10 → Bool) := [alg_zero, alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))), alg_zero, alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10))))]

def read_flag : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_before case_receipt)

def read_b0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_back)

def read_b1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_back)

def read_b2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) case_back)

def read_b3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_back)

def read_b4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_back)

def read_b5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_back)

def read_b6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) case_back)

def read_b7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_back)

def read_b8 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_back)

def read_b9 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) case_back)

def read_historic : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) case_ans)

def read_historicgoal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))) case_tap)

def read_old : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_ans)

def read_oldgoal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_tap)

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 12) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 12) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 12) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_historic read_historicgoal)
def fq_1 (i : Fin 12) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 12) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 12) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_cols_3 : List (List Nat) := [read_historic, read_old]
def dreads_3 (x : Fin 12) (r : Fin 2) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_list : List Bool := [true, true, true, true, true, true, false, false, false, false, false, false]
def dtgt_3 (i : Fin 12) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨6, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨6, by decide⟩ := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 12) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_old read_oldgoal)
def fq_4 (i : Fin 12) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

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
#print axioms alg_ans5_verified
#print axioms alg_back5_verified
#print axioms alg_xx6_verified
#print axioms alg_m6x0_verified
#print axioms alg_r6x0_verified
#print axioms alg_m6x1_verified
#print axioms alg_r6x1_verified
#print axioms alg_m6x2_verified
#print axioms alg_r6x2_verified
#print axioms alg_m6x3_verified
#print axioms alg_r6x3_verified
#print axioms alg_m6x4_verified
#print axioms alg_r6x4_verified
#print axioms alg_m6x5_verified
#print axioms alg_r6x5_verified
#print axioms alg_ans6_verified
#print axioms alg_back6_verified
#print axioms alg_xx7_verified
#print axioms alg_m7x0_verified
#print axioms alg_r7x0_verified
#print axioms alg_m7x1_verified
#print axioms alg_r7x1_verified
#print axioms alg_m7x2_verified
#print axioms alg_r7x2_verified
#print axioms alg_m7x3_verified
#print axioms alg_r7x3_verified
#print axioms alg_m7x4_verified
#print axioms alg_r7x4_verified
#print axioms alg_m7x5_verified
#print axioms alg_r7x5_verified
#print axioms alg_ans7_verified
#print axioms alg_back7_verified
#print axioms alg_xx8_verified
#print axioms alg_m8x0_verified
#print axioms alg_r8x0_verified
#print axioms alg_m8x1_verified
#print axioms alg_r8x1_verified
#print axioms alg_m8x2_verified
#print axioms alg_r8x2_verified
#print axioms alg_m8x3_verified
#print axioms alg_r8x3_verified
#print axioms alg_m8x4_verified
#print axioms alg_r8x4_verified
#print axioms alg_m8x5_verified
#print axioms alg_r8x5_verified
#print axioms alg_ans8_verified
#print axioms alg_back8_verified
#print axioms alg_xx9_verified
#print axioms alg_m9x0_verified
#print axioms alg_r9x0_verified
#print axioms alg_m9x1_verified
#print axioms alg_r9x1_verified
#print axioms alg_m9x2_verified
#print axioms alg_r9x2_verified
#print axioms alg_m9x3_verified
#print axioms alg_r9x3_verified
#print axioms alg_m9x4_verified
#print axioms alg_r9x4_verified
#print axioms alg_m9x5_verified
#print axioms alg_r9x5_verified
#print axioms alg_ans9_verified
#print axioms alg_back9_verified
#print axioms alg_xx10_verified
#print axioms alg_m10x0_verified
#print axioms alg_r10x0_verified
#print axioms alg_m10x1_verified
#print axioms alg_r10x1_verified
#print axioms alg_m10x2_verified
#print axioms alg_r10x2_verified
#print axioms alg_m10x3_verified
#print axioms alg_r10x3_verified
#print axioms alg_m10x4_verified
#print axioms alg_r10x4_verified
#print axioms alg_m10x5_verified
#print axioms alg_r10x5_verified
#print axioms alg_ans10_verified
#print axioms alg_back10_verified
#print axioms alg_xx11_verified
#print axioms alg_m11x0_verified
#print axioms alg_r11x0_verified
#print axioms alg_m11x1_verified
#print axioms alg_r11x1_verified
#print axioms alg_m11x2_verified
#print axioms alg_r11x2_verified
#print axioms alg_m11x3_verified
#print axioms alg_r11x3_verified
#print axioms alg_m11x4_verified
#print axioms alg_r11x4_verified
#print axioms alg_m11x5_verified
#print axioms alg_r11x5_verified
#print axioms alg_ans11_verified
#print axioms alg_back11_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_derive_refuted
#print axioms j_4_force_checked
end Cert_Joint
