import ForceDictionary
set_option autoImplicit false
namespace Cert_Bridge6
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, true], [false, false, true, false, true, false], [true, true, false, true, false, false], [false, false, true, false, false, false], [false, true, false, false, false, false], [true, false, false, false, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false] := by decide

def alg_xx : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))
theorem alg_xx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx) = [true, true, false, true, true, true] := by decide

def alg_yy : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_xx)
theorem alg_yy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yy) = [false, true, false, true, true, true] := by decide

def alg_d0x0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x0) = [false, false, false, false, false, false] := by decide

def alg_k0x0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x0 alg_xx))
theorem alg_k0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x0) = [false, false, false, false, false, false] := by decide

def alg_d0x1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x1) = [false, false, true, false, true, false] := by decide

def alg_k0x1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x1 alg_xx))
theorem alg_k0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x1) = [false, false, true, false, true, false] := by decide

def alg_d0x2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x2) = [false, false, false, false, false, false] := by decide

def alg_k0x2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x2 alg_xx))
theorem alg_k0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x2) = [false, false, false, false, false, false] := by decide

def alg_d0x3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x3) = [false, false, true, false, false, false] := by decide

def alg_k0x3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x3 alg_xx))
theorem alg_k0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x3) = [false, false, true, false, false, false] := by decide

def alg_d0x4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x4) = [false, true, false, false, false, false] := by decide

def alg_k0x4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x4 alg_xx))
theorem alg_k0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x4) = [false, true, false, false, false, false] := by decide

def alg_d0x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x5) = [true, false, false, false, false, false] := by decide

def alg_k0x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x5 alg_xx))
theorem alg_k0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x5) = [true, false, false, false, false, false] := by decide

def alg_t0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 (ObeliskDictionary.otherProfile alg_d0x1 alg_d0x2)) (ObeliskDictionary.otherProfile alg_d0x3 (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5)))
theorem alg_t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t0) = [true, true, false, false, true, false] := by decide

def alg_z0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 (ObeliskDictionary.otherProfile alg_k0x1 alg_k0x2)) (ObeliskDictionary.otherProfile alg_k0x3 (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5)))
theorem alg_z0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z0) = [true, true, false, false, true, false] := by decide

def alg_l0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xx (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_t0))
theorem alg_l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l0) = [false, true, false, true, false, true] := by decide

def alg_m0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_l0)
theorem alg_m0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0) = [true, true, false, true, false, true] := by decide

def alg_r0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_l0 alg_xx)
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0) = [true, false, false, false, true, false] := by decide

def alg_s0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_r0)
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s0) = [true, true, false, false, true, false] := by decide

def alg_a0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_l0 alg_m0)
theorem alg_a0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a0) = [true, false, false, false, false, false] := by decide

def alg_c0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_r0 alg_s0)
theorem alg_c0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c0) = [false, true, false, false, false, false] := by decide

def alg_first0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_a0 alg_xx)
theorem alg_first0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first0) = [false, true, false, true, true, true] := by decide

def alg_second0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 alg_xx)
theorem alg_second0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second0) = [true, false, false, true, true, true] := by decide

def alg_end0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 alg_first0)
theorem alg_end0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_end0) = [false, false, false, true, true, true] := by decide

def alg_back0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_end0))
theorem alg_back0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back0) = [true, true, false, true, true, true] := by decide

def alg_d1x0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_yy))
theorem alg_d1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x0) = [false, false, false, false, false, false] := by decide

def alg_k1x0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x0 alg_xx))
theorem alg_k1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x0) = [false, false, false, false, false, false] := by decide

def alg_d1x1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_yy))
theorem alg_d1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x1) = [true, true, false, true, false, true] := by decide

def alg_k1x1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x1 alg_xx))
theorem alg_k1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x1) = [false, false, false, false, false, false] := by decide

def alg_d1x2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_yy))
theorem alg_d1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x2) = [false, false, false, false, false, false] := by decide

def alg_k1x2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x2 alg_xx))
theorem alg_k1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x2) = [false, false, false, false, false, false] := by decide

def alg_d1x3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) alg_yy))
theorem alg_d1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x3) = [true, true, false, true, true, true] := by decide

def alg_k1x3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x3 alg_xx))
theorem alg_k1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x3) = [false, false, false, false, false, false] := by decide

def alg_d1x4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x4) = [false, true, false, false, false, false] := by decide

def alg_k1x4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x4 alg_xx))
theorem alg_k1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x4) = [false, true, false, false, false, false] := by decide

def alg_d1x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_yy))
theorem alg_d1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x5) = [true, false, false, false, false, false] := by decide

def alg_k1x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x5 alg_xx))
theorem alg_k1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x5) = [true, false, false, false, false, false] := by decide

def alg_t1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 (ObeliskDictionary.otherProfile alg_d1x1 alg_d1x2)) (ObeliskDictionary.otherProfile alg_d1x3 (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5)))
theorem alg_t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t1) = [true, true, false, false, true, false] := by decide

def alg_z1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 (ObeliskDictionary.otherProfile alg_k1x1 alg_k1x2)) (ObeliskDictionary.otherProfile alg_k1x3 (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5)))
theorem alg_z1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z1) = [true, true, false, false, false, false] := by decide

def alg_l1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xx (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_t1))
theorem alg_l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l1) = [false, true, false, true, false, true] := by decide

def alg_m1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_l1)
theorem alg_m1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1) = [true, true, false, true, false, true] := by decide

def alg_r1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_l1 alg_xx)
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1) = [true, false, false, false, true, false] := by decide

def alg_s1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_r1)
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s1) = [true, true, false, false, true, false] := by decide

def alg_a1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_l1 alg_m1)
theorem alg_a1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1) = [true, false, false, false, false, false] := by decide

def alg_c1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_r1 alg_s1)
theorem alg_c1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c1) = [false, true, false, false, false, false] := by decide

def alg_first1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1 alg_xx)
theorem alg_first1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first1) = [false, true, false, true, true, true] := by decide

def alg_second1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 alg_xx)
theorem alg_second1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second1) = [true, false, false, true, true, true] := by decide

def alg_end1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 alg_first1)
theorem alg_end1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_end1) = [false, false, false, true, true, true] := by decide

def alg_back1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_end1))
theorem alg_back1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back1) = [true, true, false, true, true, true] := by decide

def case_flag : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1))]

def case_final : List (Fin 6 → Bool) := [alg_end0, (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0), alg_end0, alg_xx, alg_end1, (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1), alg_end1, alg_xx]

def case_middle : List (Fin 6 → Bool) := [alg_first0, alg_second0, alg_first0, alg_xx, alg_first1, alg_second1, alg_first1, alg_xx]

def case_square : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile alg_back0 alg_xx), (ObeliskDictionary.otherProfile alg_back0 alg_xx), (ObeliskDictionary.otherProfile alg_back0 alg_xx), alg_zero, (ObeliskDictionary.otherProfile alg_back1 alg_xx), (ObeliskDictionary.otherProfile alg_back1 alg_xx), (ObeliskDictionary.otherProfile alg_back1 alg_xx), alg_zero]

def case_actors : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile alg_c0 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_a0 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_c0 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_a0 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_c1 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_a1 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_c1 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_a1 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))]

def case_vector : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))]

def case_endpoint : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1))]

def case_path : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_first0) alg_first0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_second0) alg_second0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_first0) alg_first0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_xx) alg_xx), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_first1) alg_first1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_second1) alg_second1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_first1) alg_first1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_xx) alg_xx)]

def case_cross0 : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))]

def case_cross1 : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))))]

def case_cross2 : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))]

def case_cross3 : List (Fin 6 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))))]

def read_vote : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_flag)

def read_out0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_final)

def read_out1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_final)

def read_out2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_final)

def read_out3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_final)

def read_out4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_final)

def read_out5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_final)

def read_squareb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_square)

def read_squareb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_square)

def read_squareb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_square)

def read_squareb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_square)

def read_squareb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_square)

def read_squareb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_square)

def read_actorsb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_actors)

def read_actorsb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_actors)

def read_actorsb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_actors)

def read_actorsb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_actors)

def read_actorsb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_actors)

def read_actorsb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_actors)

def read_vectorb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_vector)

def read_vectorb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_vector)

def read_vectorb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_vector)

def read_vectorb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_vector)

def read_vectorb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_vector)

def read_vectorb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_vector)

def read_endpointb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_endpoint)

def read_endpointb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_endpoint)

def read_endpointb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_endpoint)

def read_endpointb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_endpoint)

def read_endpointb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_endpoint)

def read_endpointb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_endpoint)

def read_tap : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_path)

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_cols_2 : List (List Nat) := [read_vote, read_out0, read_out1, read_out2, read_out3, read_out4, read_out5]
def dreads_2 (x : Fin 8) (r : Fin 7) : Bool := ((dreads_cols_2.getD r.1 []).getD x.1 0) != 0
def dtgt_2_list : List Bool := [false, true, false, false, false, true, false, false]
def dtgt_2 (i : Fin 8) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 7, dreads_2 ⟨0, by decide⟩ r = dreads_2 ⟨1, by decide⟩ r) ∧ dtgt_2 ⟨0, by decide⟩ ≠ dtgt_2 ⟨1, by decide⟩ := by decide

def dreads_cols_3 : List (List Nat) := [read_vote, read_tap, read_out0, read_out1, read_out2, read_out3, read_out4, read_out5]
def dreads_3 (x : Fin 8) (r : Fin 8) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_list : List Bool := [true, true, false, false, true, true, false, false]
def dtgt_3 (i : Fin 8) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 8, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨2, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨2, by decide⟩ := by decide

def dreads_mat_4 : List (List Bool) := [[false, true], [false, true], [false, true], [false, true], [true, true], [true, true], [true, true], [true, true]]
def dreads_4 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [true, true, true, false, true, true, true, false]
def dtgt_4 (i : Fin 8) : Bool := dtgt_4_list.getD i.1 false
theorem j_4_derive_refuted : (∀ r : Fin 2, dreads_4 ⟨0, by decide⟩ r = dreads_4 ⟨3, by decide⟩ r) ∧ dtgt_4 ⟨0, by decide⟩ ≠ dtgt_4 ⟨3, by decide⟩ := by decide

def fw_5_list : List Nat := [1, 1, 1, 0, 1, 1, 1, 0]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, true, false, false, false, true]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_xx_verified
#print axioms alg_yy_verified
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
#print axioms alg_t0_verified
#print axioms alg_z0_verified
#print axioms alg_l0_verified
#print axioms alg_m0_verified
#print axioms alg_r0_verified
#print axioms alg_s0_verified
#print axioms alg_a0_verified
#print axioms alg_c0_verified
#print axioms alg_first0_verified
#print axioms alg_second0_verified
#print axioms alg_end0_verified
#print axioms alg_back0_verified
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
#print axioms alg_t1_verified
#print axioms alg_z1_verified
#print axioms alg_l1_verified
#print axioms alg_m1_verified
#print axioms alg_r1_verified
#print axioms alg_s1_verified
#print axioms alg_a1_verified
#print axioms alg_c1_verified
#print axioms alg_first1_verified
#print axioms alg_second1_verified
#print axioms alg_end1_verified
#print axioms alg_back1_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_derive_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_derive_refuted
#print axioms j_5_force_checked
end Cert_Bridge6
