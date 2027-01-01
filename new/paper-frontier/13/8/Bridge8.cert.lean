import ForceDictionary
set_option autoImplicit false
namespace Cert_Bridge8
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false, false, false] := by decide

def alg_xx : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))
theorem alg_xx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx) = [false, true, true, false, true, true, true, false] := by decide

def alg_yy : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_xx)
theorem alg_yy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yy) = [false, false, true, false, false, true, true, true] := by decide

def alg_d0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x0 alg_xx))
theorem alg_k0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x1 alg_xx))
theorem alg_k0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_k0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x2 alg_xx))
theorem alg_k0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_d0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x3 alg_xx))
theorem alg_k0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_k0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x4 alg_xx))
theorem alg_k0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_d0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_k0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x5 alg_xx))
theorem alg_k0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_d0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_k0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x6 alg_xx))
theorem alg_k0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_d0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_k0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d0x7 alg_xx))
theorem alg_k0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k0x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x0 alg_d0x1) (ObeliskDictionary.otherProfile alg_d0x2 alg_d0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d0x4 alg_d0x5) (ObeliskDictionary.otherProfile alg_d0x6 alg_d0x7)))
theorem alg_t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t0) = [true, true, true, false, false, true, false, false] := by decide

def alg_z0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x0 alg_k0x1) (ObeliskDictionary.otherProfile alg_k0x2 alg_k0x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k0x4 alg_k0x5) (ObeliskDictionary.otherProfile alg_k0x6 alg_k0x7)))
theorem alg_z0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z0) = [true, true, true, true, false, false, true, false] := by decide

def alg_l0 : Fin 8 → Bool := alg_t0
theorem alg_l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l0) = [true, true, true, false, false, true, false, false] := by decide

def alg_m0 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_l0)
theorem alg_m0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0) = [true, false, true, false, true, true, false, true] := by decide

def alg_r0 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_l0 alg_xx)
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0) = [true, false, false, false, true, false, true, false] := by decide

def alg_s0 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_r0)
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s0) = [true, false, true, false, false, false, true, true] := by decide

def alg_a0 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_l0 alg_m0)
theorem alg_a0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a0) = [false, true, false, false, true, false, false, true] := by decide

def alg_c0 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_r0 alg_s0)
theorem alg_c0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c0) = [false, false, true, false, true, false, false, true] := by decide

def alg_first0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_a0 alg_xx)
theorem alg_first0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first0) = [false, false, true, false, false, true, true, true] := by decide

def alg_second0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 alg_xx)
theorem alg_second0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second0) = [false, true, false, false, false, true, true, true] := by decide

def alg_end0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 alg_first0)
theorem alg_end0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_end0) = [false, false, false, false, true, true, true, false] := by decide

def alg_back0 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_end0))
theorem alg_back0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back0) = [false, true, true, false, true, true, true, false] := by decide

def alg_n0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx alg_yy)
theorem alg_n0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n0x0) = [false, true, false, false, true, false, false, true] := by decide

def alg_un0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n0x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un0x0) = [false, true, false, false, true, false, false, true] := by decide

def alg_wn0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un0x0 (ObeliskDictionary.turnProfile modelD alg_xx alg_un0x0)))
theorem alg_wn0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn0x0) = [true, true, false, true, true, false, true, true] := by decide

def alg_dn0x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t0 alg_yy))
theorem alg_sn0x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t0 alg_wn0x0))
theorem alg_rn0x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t1) = [true, false, false, true, false, true, false, false] := by decide

def alg_sn0x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t1 alg_yy))
theorem alg_sn0x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t1 alg_wn0x0))
theorem alg_rn0x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t2) = [true, false, false, true, false, false, true, false] := by decide

def alg_sn0x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t2 alg_yy))
theorem alg_sn0x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t2) = [true, false, false, true, false, false, true, false] := by decide

def alg_rn0x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t2 alg_wn0x0))
theorem alg_rn0x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t3 alg_yy))
theorem alg_sn0x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t3 alg_wn0x0))
theorem alg_rn0x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t4) = [true, false, false, false, false, true, true, false] := by decide

def alg_sn0x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t4 alg_yy))
theorem alg_sn0x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t4 alg_wn0x0))
theorem alg_rn0x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn0x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t5 alg_yy))
theorem alg_sn0x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn0x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t5 alg_wn0x0))
theorem alg_rn0x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t5) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn0x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t6 alg_yy))
theorem alg_sn0x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn0x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t6 alg_wn0x0))
theorem alg_rn0x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_dn0x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn0x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn0x0t7 alg_yy))
theorem alg_sn0x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x0 (ObeliskDictionary.turnProfile modelD alg_sn0x0t7 alg_wn0x0))
theorem alg_rn0x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x0t0 alg_rn0x0t1) (ObeliskDictionary.otherProfile alg_rn0x0t2 alg_rn0x0t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x0t4 alg_rn0x0t5) (ObeliskDictionary.otherProfile alg_rn0x0t6 alg_rn0x0t7))))
theorem alg_live0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live0x0) = [false, false, false, false, true, true, true, false] := by decide

def alg_n0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy alg_live0x0)
theorem alg_n0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n0x1) = [false, false, true, false, true, false, false, true] := by decide

def alg_un0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n0x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un0x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_wn0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un0x1 (ObeliskDictionary.turnProfile modelD alg_yy alg_un0x1)))
theorem alg_wn0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn0x1) = [true, false, true, true, false, true, false, true] := by decide

def alg_dn0x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t0 alg_live0x0))
theorem alg_sn0x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t0 alg_wn0x1))
theorem alg_rn0x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t1 alg_live0x0))
theorem alg_sn0x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t1 alg_wn0x1))
theorem alg_rn0x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t2) = [true, false, false, true, false, false, true, false] := by decide

def alg_sn0x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t2 alg_live0x0))
theorem alg_sn0x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t2 alg_wn0x1))
theorem alg_rn0x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t3 alg_live0x0))
theorem alg_sn0x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t3 alg_wn0x1))
theorem alg_rn0x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t4 alg_live0x0))
theorem alg_sn0x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t4 alg_wn0x1))
theorem alg_rn0x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn0x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t5 alg_live0x0))
theorem alg_sn0x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn0x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t5 alg_wn0x1))
theorem alg_rn0x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_dn0x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn0x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t6 alg_live0x0))
theorem alg_sn0x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn0x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t6 alg_wn0x1))
theorem alg_rn0x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t6) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn0x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x1t7) = [false, false, false, true, false, true, true, false] := by decide

def alg_sn0x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD alg_dn0x1t7 alg_live0x0))
theorem alg_sn0x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x1t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x1 (ObeliskDictionary.turnProfile modelD alg_sn0x1t7 alg_wn0x1))
theorem alg_rn0x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x1t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x1t0 alg_rn0x1t1) (ObeliskDictionary.otherProfile alg_rn0x1t2 alg_rn0x1t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x1t4 alg_rn0x1t5) (ObeliskDictionary.otherProfile alg_rn0x1t6 alg_rn0x1t7))))
theorem alg_live0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live0x1) = [false, true, false, false, false, true, true, true] := by decide

def alg_n0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 alg_live0x1)
theorem alg_n0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n0x2) = [false, true, false, false, true, false, false, true] := by decide

def alg_un0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n0x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un0x2) = [false, true, false, false, true, false, false, true] := by decide

def alg_wn0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un0x2 (ObeliskDictionary.turnProfile modelD alg_live0x0 alg_un0x2)))
theorem alg_wn0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn0x2) = [true, false, true, true, true, false, true, true] := by decide

def alg_dn0x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t0 alg_live0x1))
theorem alg_sn0x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t0 alg_wn0x2))
theorem alg_rn0x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t1 alg_live0x1))
theorem alg_sn0x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t1 alg_wn0x2))
theorem alg_rn0x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t2 alg_live0x1))
theorem alg_sn0x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t2 alg_wn0x2))
theorem alg_rn0x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t3 alg_live0x1))
theorem alg_sn0x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t3 alg_wn0x2))
theorem alg_rn0x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t4) = [true, false, false, false, false, true, true, false] := by decide

def alg_sn0x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t4 alg_live0x1))
theorem alg_sn0x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t4 alg_wn0x2))
theorem alg_rn0x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn0x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t5 alg_live0x1))
theorem alg_sn0x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn0x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t5 alg_wn0x2))
theorem alg_rn0x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t5) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn0x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t6 alg_live0x1))
theorem alg_sn0x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn0x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t6 alg_wn0x2))
theorem alg_rn0x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_dn0x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_live0x0))
theorem alg_dn0x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD alg_dn0x2t7 alg_live0x1))
theorem alg_sn0x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x2 (ObeliskDictionary.turnProfile modelD alg_sn0x2t7 alg_wn0x2))
theorem alg_rn0x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x2t0 alg_rn0x2t1) (ObeliskDictionary.otherProfile alg_rn0x2t2 alg_rn0x2t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x2t4 alg_rn0x2t5) (ObeliskDictionary.otherProfile alg_rn0x2t6 alg_rn0x2t7))))
theorem alg_live0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live0x2) = [false, true, true, false, true, true, true, false] := by decide

def alg_n0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 alg_live0x2)
theorem alg_n0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n0x3) = [false, false, true, false, true, false, false, true] := by decide

def alg_un0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n0x3 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un0x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_wn0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un0x3 (ObeliskDictionary.turnProfile modelD alg_live0x1 alg_un0x3)))
theorem alg_wn0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn0x3) = [true, false, true, true, false, true, false, true] := by decide

def alg_dn0x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t0 alg_live0x2))
theorem alg_sn0x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t0 alg_wn0x3))
theorem alg_rn0x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t1) = [true, false, false, true, false, true, false, false] := by decide

def alg_sn0x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t1 alg_live0x2))
theorem alg_sn0x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t1) = [true, false, false, true, false, true, false, false] := by decide

def alg_rn0x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t1 alg_wn0x3))
theorem alg_rn0x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t2 alg_live0x2))
theorem alg_sn0x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t2 alg_wn0x3))
theorem alg_rn0x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t3 alg_live0x2))
theorem alg_sn0x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t3 alg_wn0x3))
theorem alg_rn0x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn0x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t4 alg_live0x2))
theorem alg_sn0x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t4 alg_wn0x3))
theorem alg_rn0x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn0x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t5 alg_live0x2))
theorem alg_sn0x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn0x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t5 alg_wn0x3))
theorem alg_rn0x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_dn0x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn0x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t6 alg_live0x2))
theorem alg_sn0x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn0x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t6 alg_wn0x3))
theorem alg_rn0x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t6) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn0x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_live0x1))
theorem alg_dn0x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn0x3t7) = [false, false, false, true, false, true, true, false] := by decide

def alg_sn0x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.turnProfile modelD alg_dn0x3t7 alg_live0x2))
theorem alg_sn0x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn0x3t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn0x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn0x3 (ObeliskDictionary.turnProfile modelD alg_sn0x3t7 alg_wn0x3))
theorem alg_rn0x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn0x3t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x3t0 alg_rn0x3t1) (ObeliskDictionary.otherProfile alg_rn0x3t2 alg_rn0x3t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn0x3t4 alg_rn0x3t5) (ObeliskDictionary.otherProfile alg_rn0x3t6 alg_rn0x3t7))))
theorem alg_live0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live0x3) = [false, false, true, false, false, true, true, true] := by decide

def alg_d1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_d1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x0) = [false, true, true, false, false, true, true, true] := by decide

def alg_k1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x0 alg_xx))
theorem alg_k1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x0) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_d1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_k1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x1 alg_xx))
theorem alg_k1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x1) = [true, false, false, true, true, false, true, true] := by decide

def alg_d1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_d1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x2) = [false, false, false, false, false, false, false, false] := by decide

def alg_k1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x2 alg_xx))
theorem alg_k1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x2) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_d1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x3) = [false, true, true, false, true, true, true, false] := by decide

def alg_k1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x3 alg_xx))
theorem alg_k1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_k1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x4 alg_xx))
theorem alg_k1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x4) = [false, false, false, false, false, false, false, false] := by decide

def alg_d1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_k1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x5 alg_xx))
theorem alg_k1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_d1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_k1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x6 alg_xx))
theorem alg_k1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x6) = [false, false, true, false, true, false, false, true] := by decide

def alg_d1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_d1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_k1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD alg_d1x7 alg_xx))
theorem alg_k1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k1x7) = [false, false, false, false, false, false, false, false] := by decide

def alg_t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x0 alg_d1x1) (ObeliskDictionary.otherProfile alg_d1x2 alg_d1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_d1x4 alg_d1x5) (ObeliskDictionary.otherProfile alg_d1x6 alg_d1x7)))
theorem alg_t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t1) = [true, true, true, false, false, true, false, false] := by decide

def alg_z1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x0 alg_k1x1) (ObeliskDictionary.otherProfile alg_k1x2 alg_k1x3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_k1x4 alg_k1x5) (ObeliskDictionary.otherProfile alg_k1x6 alg_k1x7)))
theorem alg_z1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z1) = [true, true, true, true, true, false, true, true] := by decide

def alg_l1 : Fin 8 → Bool := alg_t1
theorem alg_l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l1) = [true, true, true, false, false, true, false, false] := by decide

def alg_m1 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_l1)
theorem alg_m1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1) = [true, false, true, false, true, true, false, true] := by decide

def alg_r1 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_l1 alg_xx)
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1) = [true, false, false, false, true, false, true, false] := by decide

def alg_s1 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_r1)
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s1) = [true, false, true, false, false, false, true, true] := by decide

def alg_a1 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_l1 alg_m1)
theorem alg_a1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1) = [false, true, false, false, true, false, false, true] := by decide

def alg_c1 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_r1 alg_s1)
theorem alg_c1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c1) = [false, false, true, false, true, false, false, true] := by decide

def alg_first1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1 alg_xx)
theorem alg_first1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first1) = [false, false, true, false, false, true, true, true] := by decide

def alg_second1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 alg_xx)
theorem alg_second1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second1) = [false, true, false, false, false, true, true, true] := by decide

def alg_end1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 alg_first1)
theorem alg_end1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_end1) = [false, false, false, false, true, true, true, false] := by decide

def alg_back1 : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD alg_c1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_end1))
theorem alg_back1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back1) = [false, true, true, false, true, true, true, false] := by decide

def alg_n1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx alg_yy)
theorem alg_n1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n1x0) = [false, true, false, false, true, false, false, true] := by decide

def alg_un1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n1x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un1x0) = [false, true, false, false, true, false, false, true] := by decide

def alg_wn1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un1x0 (ObeliskDictionary.turnProfile modelD alg_xx alg_un1x0)))
theorem alg_wn1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn1x0) = [true, true, false, true, true, false, true, true] := by decide

def alg_dn1x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_xx))
theorem alg_dn1x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t0 alg_yy))
theorem alg_sn1x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x0t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t0 alg_wn1x0))
theorem alg_rn1x0t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_xx))
theorem alg_dn1x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t1) = [true, false, false, true, true, false, true, true] := by decide

def alg_sn1x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t1 alg_yy))
theorem alg_sn1x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t1) = [true, false, false, true, true, false, true, true] := by decide

def alg_rn1x0t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t1 alg_wn1x0))
theorem alg_rn1x0t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_xx))
theorem alg_dn1x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t2) = [true, false, false, true, true, true, false, true] := by decide

def alg_sn1x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t2 alg_yy))
theorem alg_sn1x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x0t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t2 alg_wn1x0))
theorem alg_rn1x0t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_xx))
theorem alg_dn1x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t3 alg_yy))
theorem alg_sn1x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x0t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t3 alg_wn1x0))
theorem alg_rn1x0t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn1x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t4) = [true, false, false, false, false, true, true, false] := by decide

def alg_sn1x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t4 alg_yy))
theorem alg_sn1x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x0t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t4 alg_wn1x0))
theorem alg_rn1x0t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn1x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn1x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t5 alg_yy))
theorem alg_sn1x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn1x0t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t5 alg_wn1x0))
theorem alg_rn1x0t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t5) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn1x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn1x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t6 alg_yy))
theorem alg_sn1x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn1x0t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t6 alg_wn1x0))
theorem alg_rn1x0t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_dn1x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_xx))
theorem alg_dn1x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD alg_dn1x0t7 alg_yy))
theorem alg_sn1x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x0t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x0 (ObeliskDictionary.turnProfile modelD alg_sn1x0t7 alg_wn1x0))
theorem alg_rn1x0t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x0t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x0t0 alg_rn1x0t1) (ObeliskDictionary.otherProfile alg_rn1x0t2 alg_rn1x0t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x0t4 alg_rn1x0t5) (ObeliskDictionary.otherProfile alg_rn1x0t6 alg_rn1x0t7))))
theorem alg_live1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live1x0) = [false, false, false, false, true, true, true, false] := by decide

def alg_n1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy alg_live1x0)
theorem alg_n1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n1x1) = [false, false, true, false, true, false, false, true] := by decide

def alg_un1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n1x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un1x1) = [false, false, false, false, false, false, false, false] := by decide

def alg_wn1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un1x1 (ObeliskDictionary.turnProfile modelD alg_yy alg_un1x1)))
theorem alg_wn1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn1x1) = [true, false, true, true, false, true, false, true] := by decide

def alg_dn1x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_dn1x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t0) = [false, true, true, false, false, true, true, true] := by decide

def alg_sn1x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t0 alg_live1x0))
theorem alg_sn1x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t0 alg_wn1x1))
theorem alg_rn1x1t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_dn1x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t1) = [true, false, false, true, true, false, true, true] := by decide

def alg_sn1x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t1 alg_live1x0))
theorem alg_sn1x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t1 alg_wn1x1))
theorem alg_rn1x1t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_dn1x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t2 alg_live1x0))
theorem alg_sn1x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t2 alg_wn1x1))
theorem alg_rn1x1t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_yy))
theorem alg_dn1x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t3) = [false, true, true, false, true, true, true, false] := by decide

def alg_sn1x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t3 alg_live1x0))
theorem alg_sn1x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t3 alg_wn1x1))
theorem alg_rn1x1t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn1x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t4 alg_live1x0))
theorem alg_sn1x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t4 alg_wn1x1))
theorem alg_rn1x1t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn1x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn1x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t5 alg_live1x0))
theorem alg_sn1x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn1x1t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t5 alg_wn1x1))
theorem alg_rn1x1t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_dn1x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn1x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn1x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t6 alg_live1x0))
theorem alg_sn1x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn1x1t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t6 alg_wn1x1))
theorem alg_rn1x1t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t6) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_yy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_yy))
theorem alg_dn1x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x1t7) = [false, false, false, true, false, true, true, false] := by decide

def alg_sn1x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD alg_dn1x1t7 alg_live1x0))
theorem alg_sn1x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x1t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x1t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x1 (ObeliskDictionary.turnProfile modelD alg_sn1x1t7 alg_wn1x1))
theorem alg_rn1x1t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x1t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x1t0 alg_rn1x1t1) (ObeliskDictionary.otherProfile alg_rn1x1t2 alg_rn1x1t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x1t4 alg_rn1x1t5) (ObeliskDictionary.otherProfile alg_rn1x1t6 alg_rn1x1t7))))
theorem alg_live1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live1x1) = [false, true, false, false, false, true, true, true] := by decide

def alg_n1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 alg_live1x1)
theorem alg_n1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n1x2) = [false, true, false, false, true, false, false, true] := by decide

def alg_un1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n1x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un1x2) = [false, true, false, false, true, false, false, true] := by decide

def alg_wn1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un1x2 (ObeliskDictionary.turnProfile modelD alg_live1x0 alg_un1x2)))
theorem alg_wn1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn1x2) = [true, false, true, true, true, false, true, true] := by decide

def alg_dn1x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x0))
theorem alg_dn1x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t0 alg_live1x1))
theorem alg_sn1x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t0 alg_wn1x2))
theorem alg_rn1x2t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x0))
theorem alg_dn1x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t1 alg_live1x1))
theorem alg_sn1x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t1 alg_wn1x2))
theorem alg_rn1x2t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x0))
theorem alg_dn1x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t2 alg_live1x1))
theorem alg_sn1x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t2 alg_wn1x2))
theorem alg_rn1x2t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_live1x0))
theorem alg_dn1x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t3 alg_live1x1))
theorem alg_sn1x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t3 alg_wn1x2))
theorem alg_rn1x2t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_live1x0))
theorem alg_dn1x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t4) = [true, false, false, false, false, true, true, false] := by decide

def alg_sn1x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t4 alg_live1x1))
theorem alg_sn1x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t4 alg_wn1x2))
theorem alg_rn1x2t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_live1x0))
theorem alg_dn1x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn1x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t5 alg_live1x1))
theorem alg_sn1x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn1x2t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t5 alg_wn1x2))
theorem alg_rn1x2t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t5) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_live1x0))
theorem alg_dn1x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn1x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t6 alg_live1x1))
theorem alg_sn1x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn1x2t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t6 alg_wn1x2))
theorem alg_rn1x2t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_dn1x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_live1x0))
theorem alg_dn1x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD alg_dn1x2t7 alg_live1x1))
theorem alg_sn1x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x2t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x2 (ObeliskDictionary.turnProfile modelD alg_sn1x2t7 alg_wn1x2))
theorem alg_rn1x2t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x2t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x2t0 alg_rn1x2t1) (ObeliskDictionary.otherProfile alg_rn1x2t2 alg_rn1x2t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x2t4 alg_rn1x2t5) (ObeliskDictionary.otherProfile alg_rn1x2t6 alg_rn1x2t7))))
theorem alg_live1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live1x2) = [false, true, true, false, true, true, true, false] := by decide

def alg_n1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 alg_live1x2)
theorem alg_n1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n1x3) = [false, false, true, false, true, false, false, true] := by decide

def alg_un1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.turnProfile modelD alg_n1x3 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))) alg_zero)
theorem alg_un1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_un1x3) = [false, false, false, false, false, false, false, false] := by decide

def alg_wn1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_un1x3 (ObeliskDictionary.turnProfile modelD alg_live1x1 alg_un1x3)))
theorem alg_wn1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wn1x3) = [true, false, true, true, false, true, false, true] := by decide

def alg_dn1x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x1))
theorem alg_dn1x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t0) = [false, true, true, false, false, true, true, true] := by decide

def alg_sn1x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t0 alg_live1x2))
theorem alg_sn1x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x3t0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t0 alg_wn1x3))
theorem alg_rn1x3t0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t0) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x1))
theorem alg_dn1x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t1 alg_live1x2))
theorem alg_sn1x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x3t1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t1 alg_wn1x3))
theorem alg_rn1x3t1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t1) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_live1x1))
theorem alg_dn1x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t2) = [true, false, false, true, true, true, false, true] := by decide

def alg_sn1x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t2 alg_live1x2))
theorem alg_sn1x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t2) = [true, false, false, true, true, true, false, true] := by decide

def alg_rn1x3t2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t2 alg_wn1x3))
theorem alg_rn1x3t2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t2) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_live1x1))
theorem alg_dn1x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t3) = [false, true, true, false, true, true, true, false] := by decide

def alg_sn1x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t3 alg_live1x2))
theorem alg_sn1x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x3t3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t3 alg_wn1x3))
theorem alg_rn1x3t3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t3) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_live1x1))
theorem alg_dn1x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_sn1x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t4 alg_live1x2))
theorem alg_sn1x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x3t4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t4 alg_wn1x3))
theorem alg_rn1x3t4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t4) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_live1x1))
theorem alg_dn1x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_sn1x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t5 alg_live1x2))
theorem alg_sn1x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_rn1x3t5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t5 alg_wn1x3))
theorem alg_rn1x3t5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t5) = [false, true, false, false, true, false, false, true] := by decide

def alg_dn1x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_live1x1))
theorem alg_dn1x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_sn1x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t6 alg_live1x2))
theorem alg_sn1x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t6) = [false, false, true, false, true, false, false, true] := by decide

def alg_rn1x3t6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t6 alg_wn1x3))
theorem alg_rn1x3t6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t6) = [false, false, false, false, false, false, false, false] := by decide

def alg_dn1x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_live1x1))
theorem alg_dn1x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dn1x3t7) = [false, false, false, true, false, true, true, false] := by decide

def alg_sn1x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.turnProfile modelD alg_dn1x3t7 alg_live1x2))
theorem alg_sn1x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sn1x3t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_rn1x3t7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_wn1x3 (ObeliskDictionary.turnProfile modelD alg_sn1x3t7 alg_wn1x3))
theorem alg_rn1x3t7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rn1x3t7) = [false, false, false, false, false, false, false, false] := by decide

def alg_live1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x3t0 alg_rn1x3t1) (ObeliskDictionary.otherProfile alg_rn1x3t2 alg_rn1x3t3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_rn1x3t4 alg_rn1x3t5) (ObeliskDictionary.otherProfile alg_rn1x3t6 alg_rn1x3t7))))
theorem alg_live1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_live1x3) = [false, false, true, false, false, true, true, true] := by decide

def case_flag : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t0 (ObeliskDictionary.turnProfile modelD alg_z0 alg_t0)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1)), (ObeliskDictionary.otherProfile alg_t1 (ObeliskDictionary.turnProfile modelD alg_z1 alg_t1))]

def case_final : List (Fin 8 → Bool) := [alg_end0, (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0), alg_end0, alg_xx, alg_end1, (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1), alg_end1, alg_xx]

def case_middle : List (Fin 8 → Bool) := [alg_first0, alg_second0, alg_first0, alg_xx, alg_first1, alg_second1, alg_first1, alg_xx]

def case_square : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_back0 alg_xx), (ObeliskDictionary.otherProfile alg_back0 alg_xx), (ObeliskDictionary.otherProfile alg_back0 alg_xx), alg_zero, (ObeliskDictionary.otherProfile alg_back1 alg_xx), (ObeliskDictionary.otherProfile alg_back1 alg_xx), (ObeliskDictionary.otherProfile alg_back1 alg_xx), alg_zero]

def case_actors : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_c0 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_a0 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_c0 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_a0 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_c1 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_a1 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_c1 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_a1 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))]

def case_vector : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_l1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))]

def case_endpoint : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end0 (ObeliskDictionary.turnProfile modelD alg_a0 alg_second0)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1)), (ObeliskDictionary.otherProfile alg_end1 (ObeliskDictionary.turnProfile modelD alg_a1 alg_second1))]

def case_selected : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_live0x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile alg_live0x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_live0x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_live0x3 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_live1x0 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile alg_live1x1 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_live1x2 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile alg_live1x3 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))]

def case_path : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_first0) alg_first0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_second0) alg_second0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_first0) alg_first0), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l0 alg_xx) alg_xx), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_first1) alg_first1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_second1) alg_second1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_first1) alg_first1), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_l1 alg_xx) alg_xx)]

def case_cross0 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))]

def case_cross1 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))]

def case_cross2 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))]

def case_cross3 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))) alg_zero), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))]

def read_vote : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_flag)

def read_out0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_final)

def read_out1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_final)

def read_out2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_final)

def read_out3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_final)

def read_out4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_final)

def read_out5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_final)

def read_out6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_final)

def read_out7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_final)

def read_squareb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_square)

def read_squareb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_square)

def read_squareb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_square)

def read_squareb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_square)

def read_squareb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_square)

def read_squareb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_square)

def read_squareb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_square)

def read_squareb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_square)

def read_actorsb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_actors)

def read_actorsb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_actors)

def read_actorsb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_actors)

def read_actorsb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_actors)

def read_actorsb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_actors)

def read_actorsb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_actors)

def read_actorsb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_actors)

def read_actorsb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_actors)

def read_vectorb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_vector)

def read_vectorb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_vector)

def read_vectorb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_vector)

def read_vectorb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_vector)

def read_vectorb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_vector)

def read_vectorb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_vector)

def read_vectorb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_vector)

def read_vectorb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_vector)

def read_endpointb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_endpoint)

def read_endpointb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_endpoint)

def read_selectedb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_selected)

def read_selectedb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_selected)

def read_selectedb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_selected)

def read_selectedb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_selected)

def read_selectedb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_selected)

def read_selectedb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_selected)

def read_selectedb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_selected)

def read_selectedb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_selected)

def read_tap : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_path)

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

def dreads_cols_2 : List (List Nat) := [read_vote, read_out0, read_out1, read_out2, read_out3, read_out4, read_out5, read_out6, read_out7]
def dreads_2 (x : Fin 8) (r : Fin 9) : Bool := ((dreads_cols_2.getD r.1 []).getD x.1 0) != 0
def dtgt_2_list : List Bool := [false, true, false, false, false, true, false, false]
def dtgt_2 (i : Fin 8) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 9, dreads_2 ⟨0, by decide⟩ r = dreads_2 ⟨1, by decide⟩ r) ∧ dtgt_2 ⟨0, by decide⟩ ≠ dtgt_2 ⟨1, by decide⟩ := by decide

def dreads_cols_3 : List (List Nat) := [read_vote, read_tap, read_out0, read_out1, read_out2, read_out3, read_out4, read_out5, read_out6, read_out7]
def dreads_3 (x : Fin 8) (r : Fin 10) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_list : List Bool := [true, true, false, false, true, true, false, false]
def dtgt_3 (i : Fin 8) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 10, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨2, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨2, by decide⟩ := by decide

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
#print axioms alg_d0x6_verified
#print axioms alg_k0x6_verified
#print axioms alg_d0x7_verified
#print axioms alg_k0x7_verified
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
#print axioms alg_n0x0_verified
#print axioms alg_un0x0_verified
#print axioms alg_wn0x0_verified
#print axioms alg_dn0x0t0_verified
#print axioms alg_sn0x0t0_verified
#print axioms alg_rn0x0t0_verified
#print axioms alg_dn0x0t1_verified
#print axioms alg_sn0x0t1_verified
#print axioms alg_rn0x0t1_verified
#print axioms alg_dn0x0t2_verified
#print axioms alg_sn0x0t2_verified
#print axioms alg_rn0x0t2_verified
#print axioms alg_dn0x0t3_verified
#print axioms alg_sn0x0t3_verified
#print axioms alg_rn0x0t3_verified
#print axioms alg_dn0x0t4_verified
#print axioms alg_sn0x0t4_verified
#print axioms alg_rn0x0t4_verified
#print axioms alg_dn0x0t5_verified
#print axioms alg_sn0x0t5_verified
#print axioms alg_rn0x0t5_verified
#print axioms alg_dn0x0t6_verified
#print axioms alg_sn0x0t6_verified
#print axioms alg_rn0x0t6_verified
#print axioms alg_dn0x0t7_verified
#print axioms alg_sn0x0t7_verified
#print axioms alg_rn0x0t7_verified
#print axioms alg_live0x0_verified
#print axioms alg_n0x1_verified
#print axioms alg_un0x1_verified
#print axioms alg_wn0x1_verified
#print axioms alg_dn0x1t0_verified
#print axioms alg_sn0x1t0_verified
#print axioms alg_rn0x1t0_verified
#print axioms alg_dn0x1t1_verified
#print axioms alg_sn0x1t1_verified
#print axioms alg_rn0x1t1_verified
#print axioms alg_dn0x1t2_verified
#print axioms alg_sn0x1t2_verified
#print axioms alg_rn0x1t2_verified
#print axioms alg_dn0x1t3_verified
#print axioms alg_sn0x1t3_verified
#print axioms alg_rn0x1t3_verified
#print axioms alg_dn0x1t4_verified
#print axioms alg_sn0x1t4_verified
#print axioms alg_rn0x1t4_verified
#print axioms alg_dn0x1t5_verified
#print axioms alg_sn0x1t5_verified
#print axioms alg_rn0x1t5_verified
#print axioms alg_dn0x1t6_verified
#print axioms alg_sn0x1t6_verified
#print axioms alg_rn0x1t6_verified
#print axioms alg_dn0x1t7_verified
#print axioms alg_sn0x1t7_verified
#print axioms alg_rn0x1t7_verified
#print axioms alg_live0x1_verified
#print axioms alg_n0x2_verified
#print axioms alg_un0x2_verified
#print axioms alg_wn0x2_verified
#print axioms alg_dn0x2t0_verified
#print axioms alg_sn0x2t0_verified
#print axioms alg_rn0x2t0_verified
#print axioms alg_dn0x2t1_verified
#print axioms alg_sn0x2t1_verified
#print axioms alg_rn0x2t1_verified
#print axioms alg_dn0x2t2_verified
#print axioms alg_sn0x2t2_verified
#print axioms alg_rn0x2t2_verified
#print axioms alg_dn0x2t3_verified
#print axioms alg_sn0x2t3_verified
#print axioms alg_rn0x2t3_verified
#print axioms alg_dn0x2t4_verified
#print axioms alg_sn0x2t4_verified
#print axioms alg_rn0x2t4_verified
#print axioms alg_dn0x2t5_verified
#print axioms alg_sn0x2t5_verified
#print axioms alg_rn0x2t5_verified
#print axioms alg_dn0x2t6_verified
#print axioms alg_sn0x2t6_verified
#print axioms alg_rn0x2t6_verified
#print axioms alg_dn0x2t7_verified
#print axioms alg_sn0x2t7_verified
#print axioms alg_rn0x2t7_verified
#print axioms alg_live0x2_verified
#print axioms alg_n0x3_verified
#print axioms alg_un0x3_verified
#print axioms alg_wn0x3_verified
#print axioms alg_dn0x3t0_verified
#print axioms alg_sn0x3t0_verified
#print axioms alg_rn0x3t0_verified
#print axioms alg_dn0x3t1_verified
#print axioms alg_sn0x3t1_verified
#print axioms alg_rn0x3t1_verified
#print axioms alg_dn0x3t2_verified
#print axioms alg_sn0x3t2_verified
#print axioms alg_rn0x3t2_verified
#print axioms alg_dn0x3t3_verified
#print axioms alg_sn0x3t3_verified
#print axioms alg_rn0x3t3_verified
#print axioms alg_dn0x3t4_verified
#print axioms alg_sn0x3t4_verified
#print axioms alg_rn0x3t4_verified
#print axioms alg_dn0x3t5_verified
#print axioms alg_sn0x3t5_verified
#print axioms alg_rn0x3t5_verified
#print axioms alg_dn0x3t6_verified
#print axioms alg_sn0x3t6_verified
#print axioms alg_rn0x3t6_verified
#print axioms alg_dn0x3t7_verified
#print axioms alg_sn0x3t7_verified
#print axioms alg_rn0x3t7_verified
#print axioms alg_live0x3_verified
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
#print axioms alg_n1x0_verified
#print axioms alg_un1x0_verified
#print axioms alg_wn1x0_verified
#print axioms alg_dn1x0t0_verified
#print axioms alg_sn1x0t0_verified
#print axioms alg_rn1x0t0_verified
#print axioms alg_dn1x0t1_verified
#print axioms alg_sn1x0t1_verified
#print axioms alg_rn1x0t1_verified
#print axioms alg_dn1x0t2_verified
#print axioms alg_sn1x0t2_verified
#print axioms alg_rn1x0t2_verified
#print axioms alg_dn1x0t3_verified
#print axioms alg_sn1x0t3_verified
#print axioms alg_rn1x0t3_verified
#print axioms alg_dn1x0t4_verified
#print axioms alg_sn1x0t4_verified
#print axioms alg_rn1x0t4_verified
#print axioms alg_dn1x0t5_verified
#print axioms alg_sn1x0t5_verified
#print axioms alg_rn1x0t5_verified
#print axioms alg_dn1x0t6_verified
#print axioms alg_sn1x0t6_verified
#print axioms alg_rn1x0t6_verified
#print axioms alg_dn1x0t7_verified
#print axioms alg_sn1x0t7_verified
#print axioms alg_rn1x0t7_verified
#print axioms alg_live1x0_verified
#print axioms alg_n1x1_verified
#print axioms alg_un1x1_verified
#print axioms alg_wn1x1_verified
#print axioms alg_dn1x1t0_verified
#print axioms alg_sn1x1t0_verified
#print axioms alg_rn1x1t0_verified
#print axioms alg_dn1x1t1_verified
#print axioms alg_sn1x1t1_verified
#print axioms alg_rn1x1t1_verified
#print axioms alg_dn1x1t2_verified
#print axioms alg_sn1x1t2_verified
#print axioms alg_rn1x1t2_verified
#print axioms alg_dn1x1t3_verified
#print axioms alg_sn1x1t3_verified
#print axioms alg_rn1x1t3_verified
#print axioms alg_dn1x1t4_verified
#print axioms alg_sn1x1t4_verified
#print axioms alg_rn1x1t4_verified
#print axioms alg_dn1x1t5_verified
#print axioms alg_sn1x1t5_verified
#print axioms alg_rn1x1t5_verified
#print axioms alg_dn1x1t6_verified
#print axioms alg_sn1x1t6_verified
#print axioms alg_rn1x1t6_verified
#print axioms alg_dn1x1t7_verified
#print axioms alg_sn1x1t7_verified
#print axioms alg_rn1x1t7_verified
#print axioms alg_live1x1_verified
#print axioms alg_n1x2_verified
#print axioms alg_un1x2_verified
#print axioms alg_wn1x2_verified
#print axioms alg_dn1x2t0_verified
#print axioms alg_sn1x2t0_verified
#print axioms alg_rn1x2t0_verified
#print axioms alg_dn1x2t1_verified
#print axioms alg_sn1x2t1_verified
#print axioms alg_rn1x2t1_verified
#print axioms alg_dn1x2t2_verified
#print axioms alg_sn1x2t2_verified
#print axioms alg_rn1x2t2_verified
#print axioms alg_dn1x2t3_verified
#print axioms alg_sn1x2t3_verified
#print axioms alg_rn1x2t3_verified
#print axioms alg_dn1x2t4_verified
#print axioms alg_sn1x2t4_verified
#print axioms alg_rn1x2t4_verified
#print axioms alg_dn1x2t5_verified
#print axioms alg_sn1x2t5_verified
#print axioms alg_rn1x2t5_verified
#print axioms alg_dn1x2t6_verified
#print axioms alg_sn1x2t6_verified
#print axioms alg_rn1x2t6_verified
#print axioms alg_dn1x2t7_verified
#print axioms alg_sn1x2t7_verified
#print axioms alg_rn1x2t7_verified
#print axioms alg_live1x2_verified
#print axioms alg_n1x3_verified
#print axioms alg_un1x3_verified
#print axioms alg_wn1x3_verified
#print axioms alg_dn1x3t0_verified
#print axioms alg_sn1x3t0_verified
#print axioms alg_rn1x3t0_verified
#print axioms alg_dn1x3t1_verified
#print axioms alg_sn1x3t1_verified
#print axioms alg_rn1x3t1_verified
#print axioms alg_dn1x3t2_verified
#print axioms alg_sn1x3t2_verified
#print axioms alg_rn1x3t2_verified
#print axioms alg_dn1x3t3_verified
#print axioms alg_sn1x3t3_verified
#print axioms alg_rn1x3t3_verified
#print axioms alg_dn1x3t4_verified
#print axioms alg_sn1x3t4_verified
#print axioms alg_rn1x3t4_verified
#print axioms alg_dn1x3t5_verified
#print axioms alg_sn1x3t5_verified
#print axioms alg_rn1x3t5_verified
#print axioms alg_dn1x3t6_verified
#print axioms alg_sn1x3t6_verified
#print axioms alg_rn1x3t6_verified
#print axioms alg_dn1x3t7_verified
#print axioms alg_sn1x3t7_verified
#print axioms alg_rn1x3t7_verified
#print axioms alg_live1x3_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_derive_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_derive_refuted
#print axioms j_5_force_checked
end Cert_Bridge8
