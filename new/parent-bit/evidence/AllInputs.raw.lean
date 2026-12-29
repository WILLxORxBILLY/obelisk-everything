import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_AllInputs
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_base : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_base_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_base) = [true, true, false, false] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, false, false, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, true, true, true] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [false, true, true, false] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_base)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, true] := by decide

def alg_k : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_x)
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [true, true, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_k)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, false] := by decide

def alg_l : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_q)
theorem alg_l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l) = [true, true, false, false] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_l)
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, true, true] := by decide

def alg_m : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_u)
theorem alg_m_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m) = [true, true, false, false] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_m)
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, true, false] := by decide

def alg_n : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_v)
theorem alg_n_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n) = [true, true, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, true] := by decide

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u alg_v)
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [false, false, false, true] := by decide

def alg_nilp : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_nilp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nilp) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_abc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_base (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, true, false, true] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_abd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_base (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abd) = [true, true, true, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_bcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, false, true, true] := by decide

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, true, true, true] := by decide

def alg_h0 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_nilp (ObeliskDictionary.produceProfile modelD alg_nilp alg_x)) (ObeliskDictionary.produceProfile modelD alg_nilp (ObeliskDictionary.produceProfile modelD alg_nilp alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_nilp)))
theorem alg_h0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h0) = [false, false, false, false] := by decide

def alg_j0 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_nilp (ObeliskDictionary.produceProfile modelD alg_nilp alg_u)) (ObeliskDictionary.produceProfile modelD alg_nilp (ObeliskDictionary.produceProfile modelD alg_nilp alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_nilp)))
theorem alg_j0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j0) = [false, false, false, false] := by decide

def alg_h1 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_h1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h1) = [false, false, false, false] := by decide

def alg_j1 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_u)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_j1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j1) = [false, false, false, true] := by decide

def alg_h2 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))
theorem alg_h2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h2) = [false, false, false, true] := by decide

def alg_j2 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_u)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))
theorem alg_j2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j2) = [false, false, false, false] := by decide

def alg_h3 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_base (ObeliskDictionary.produceProfile modelD alg_base alg_x)) (ObeliskDictionary.produceProfile modelD alg_base (ObeliskDictionary.produceProfile modelD alg_base alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_base)))
theorem alg_h3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h3) = [false, false, false, true] := by decide

def alg_j3 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_base (ObeliskDictionary.produceProfile modelD alg_base alg_u)) (ObeliskDictionary.produceProfile modelD alg_base (ObeliskDictionary.produceProfile modelD alg_base alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_base)))
theorem alg_j3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j3) = [false, false, false, true] := by decide

def alg_h4 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))
theorem alg_h4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h4) = [false, false, false, false] := by decide

def alg_j4 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_u)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))
theorem alg_j4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j4) = [false, false, false, true] := by decide

def alg_h5 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD alg_ac alg_x)) (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD alg_ac alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_ac)))
theorem alg_h5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h5) = [false, false, false, false] := by decide

def alg_j5 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD alg_ac alg_u)) (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD alg_ac alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_ac)))
theorem alg_j5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j5) = [false, false, false, false] := by decide

def alg_h6 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.produceProfile modelD alg_p alg_x)) (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.produceProfile modelD alg_p alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_p)))
theorem alg_h6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h6) = [false, false, false, true] := by decide

def alg_j6 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.produceProfile modelD alg_p alg_u)) (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.produceProfile modelD alg_p alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_p)))
theorem alg_j6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j6) = [false, false, false, true] := by decide

def alg_h7 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.produceProfile modelD alg_abc alg_x)) (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.produceProfile modelD alg_abc alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_abc)))
theorem alg_h7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h7) = [false, false, false, true] := by decide

def alg_j7 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.produceProfile modelD alg_abc alg_u)) (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.produceProfile modelD alg_abc alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_abc)))
theorem alg_j7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j7) = [false, false, false, false] := by decide

def alg_h8 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_h8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h8) = [false, true, false, true] := by decide

def alg_j8 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_j8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j8) = [true, false, false, true] := by decide

def alg_h9 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_t (ObeliskDictionary.produceProfile modelD alg_t alg_x)) (ObeliskDictionary.produceProfile modelD alg_t (ObeliskDictionary.produceProfile modelD alg_t alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_t)))
theorem alg_h9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h9) = [false, true, false, true] := by decide

def alg_j9 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_t (ObeliskDictionary.produceProfile modelD alg_t alg_u)) (ObeliskDictionary.produceProfile modelD alg_t (ObeliskDictionary.produceProfile modelD alg_t alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_t)))
theorem alg_j9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j9) = [true, true, false, false] := by decide

def alg_h10 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.produceProfile modelD alg_bd alg_x)) (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.produceProfile modelD alg_bd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_bd)))
theorem alg_h10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h10) = [false, true, false, false] := by decide

def alg_j10 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.produceProfile modelD alg_bd alg_u)) (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.produceProfile modelD alg_bd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_bd)))
theorem alg_j10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j10) = [false, false, false, true] := by decide

def alg_h11 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abd (ObeliskDictionary.produceProfile modelD alg_abd alg_x)) (ObeliskDictionary.produceProfile modelD alg_abd (ObeliskDictionary.produceProfile modelD alg_abd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_abd)))
theorem alg_h11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h11) = [false, true, false, false] := by decide

def alg_j11 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abd (ObeliskDictionary.produceProfile modelD alg_abd alg_u)) (ObeliskDictionary.produceProfile modelD alg_abd (ObeliskDictionary.produceProfile modelD alg_abd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_abd)))
theorem alg_j11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j11) = [false, true, false, false] := by decide

def alg_h12 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.produceProfile modelD alg_cd alg_x)) (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.produceProfile modelD alg_cd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_cd)))
theorem alg_h12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h12) = [false, true, false, true] := by decide

def alg_j12 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.produceProfile modelD alg_cd alg_u)) (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.produceProfile modelD alg_cd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_cd)))
theorem alg_j12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j12) = [true, false, false, true] := by decide

def alg_h13 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_acd (ObeliskDictionary.produceProfile modelD alg_acd alg_x)) (ObeliskDictionary.produceProfile modelD alg_acd (ObeliskDictionary.produceProfile modelD alg_acd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_acd)))
theorem alg_h13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h13) = [false, true, false, true] := by decide

def alg_j13 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_acd (ObeliskDictionary.produceProfile modelD alg_acd alg_u)) (ObeliskDictionary.produceProfile modelD alg_acd (ObeliskDictionary.produceProfile modelD alg_acd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_acd)))
theorem alg_j13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j13) = [true, true, false, false] := by decide

def alg_h14 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_bcd (ObeliskDictionary.produceProfile modelD alg_bcd alg_x)) (ObeliskDictionary.produceProfile modelD alg_bcd (ObeliskDictionary.produceProfile modelD alg_bcd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_bcd)))
theorem alg_h14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h14) = [false, true, false, false] := by decide

def alg_j14 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_bcd (ObeliskDictionary.produceProfile modelD alg_bcd alg_u)) (ObeliskDictionary.produceProfile modelD alg_bcd (ObeliskDictionary.produceProfile modelD alg_bcd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_bcd)))
theorem alg_j14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j14) = [false, false, false, true] := by decide

def alg_h15 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abcd (ObeliskDictionary.produceProfile modelD alg_abcd alg_x)) (ObeliskDictionary.produceProfile modelD alg_abcd (ObeliskDictionary.produceProfile modelD alg_abcd alg_q))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_x alg_q) alg_abcd)))
theorem alg_h15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h15) = [false, true, false, false] := by decide

def alg_j15 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_abcd (ObeliskDictionary.produceProfile modelD alg_abcd alg_u)) (ObeliskDictionary.produceProfile modelD alg_abcd (ObeliskDictionary.produceProfile modelD alg_abcd alg_v))) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.produceProfile modelD alg_u alg_v) alg_abcd)))
theorem alg_j15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j15) = [false, true, false, false] := by decide

def case_targets : List (Fin 4 → Bool) := [alg_nilp, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_base, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_p, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_t, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_leftPath : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_h0 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h0 alg_nilp))), (ObeliskDictionary.turnProfile modelD alg_h1 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h1 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_h2 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h2 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_h3 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h3 alg_base))), (ObeliskDictionary.turnProfile modelD alg_h4 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h4 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_h5 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h5 alg_ac))), (ObeliskDictionary.turnProfile modelD alg_h6 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h6 alg_p))), (ObeliskDictionary.turnProfile modelD alg_h7 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h7 alg_abc))), (ObeliskDictionary.turnProfile modelD alg_h8 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h8 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_h9 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h9 alg_t))), (ObeliskDictionary.turnProfile modelD alg_h10 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h10 alg_bd))), (ObeliskDictionary.turnProfile modelD alg_h11 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h11 alg_abd))), (ObeliskDictionary.turnProfile modelD alg_h12 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h12 alg_cd))), (ObeliskDictionary.turnProfile modelD alg_h13 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h13 alg_acd))), (ObeliskDictionary.turnProfile modelD alg_h14 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h14 alg_bcd))), (ObeliskDictionary.turnProfile modelD alg_h15 (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_h15 alg_abcd)))]

def case_rightPath : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_j0 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j0 alg_nilp))), (ObeliskDictionary.turnProfile modelD alg_j1 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j1 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_j2 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j2 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_j3 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j3 alg_base))), (ObeliskDictionary.turnProfile modelD alg_j4 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j4 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_j5 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j5 alg_ac))), (ObeliskDictionary.turnProfile modelD alg_j6 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j6 alg_p))), (ObeliskDictionary.turnProfile modelD alg_j7 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j7 alg_abc))), (ObeliskDictionary.turnProfile modelD alg_j8 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j8 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD alg_j9 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j9 alg_t))), (ObeliskDictionary.turnProfile modelD alg_j10 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j10 alg_bd))), (ObeliskDictionary.turnProfile modelD alg_j11 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j11 alg_abd))), (ObeliskDictionary.turnProfile modelD alg_j12 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j12 alg_cd))), (ObeliskDictionary.turnProfile modelD alg_j13 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j13 alg_acd))), (ObeliskDictionary.turnProfile modelD alg_j14 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j14 alg_bcd))), (ObeliskDictionary.turnProfile modelD alg_j15 (ObeliskDictionary.turnProfile modelD alg_zz (ObeliskDictionary.turnProfile modelD alg_j15 alg_abcd)))]

def case_plain : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_nilp), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_base), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_t), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_cd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_acd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bcd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abcd)]

def read_hit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_targets)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_hit read_hit)

def read_viewD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_targets)

def read_table : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_targets), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_targets), read_hit, read_viewD] 16)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_leftPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_plain))
def fq_0 (i : Fin 16) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_nilBit
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_rightPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_plain))
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_leftPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_plain))
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_nilBit
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_rightPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_plain))
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_nilBit
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_leftPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_plain))
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_nilBit
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_rightPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_plain))
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_nilBit
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_leftPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_plain))
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_nilBit
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_rightPath) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_plain))
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_viewD [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def ccls_8 (i : Fin 16) : Nat := ccls_8_list.getD i.1 0
def cview_8_list : List Nat := read_viewD
def cview_8 (i : Fin 16) : Nat := cview_8_list.getD i.1 0
def en_fns_cm_8 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_8 : Machine (Fin 16) (Fin 1) where
  enabled s a := (en_fns_cm_8.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_8.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_viewD [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_8 (i : Fin 16) : Nat := rec_cm_8_list.getD i.1 0
def lab_cm_8_list : List Nat := [0]
def lab_cm_8 (i : Fin 1) : Nat := lab_cm_8_list.getD i.1 0
theorem j_8_compile_checked : ObeliskDictionary.countDistinctNat ccls_8_list = 4 ∧ ObeliskUnified.Covers ccls_8 cview_8 ∧ Reusable mach_cm_8 rec_cm_8 lab_cm_8 :=
  ⟨by decide, ⟨(fibre_iff ccls_8 cview_8).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_viewD [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def ccls_9 (i : Fin 16) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := read_viewD
def cview_9 (i : Fin 16) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_9 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_viewD [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_9 (i : Fin 16) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0, 1]
def lab_cm_9 (i : Fin 2) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 4 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))]
def mach_10 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_10.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_10_list : List Nat := read_viewD
def rec_10 (i : Fin 16) : Nat := rec_10_list.getD i.1 0
def lab_10_list : List Nat := [0, 1]
def lab_10 (i : Fin 2) : Nat := lab_10_list.getD i.1 0
theorem j_10_reuse_refuted : ¬ Reusable mach_10 rec_10 lab_10 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨8, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))]
def mach_11 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_11.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_hit, read_viewD] 16)
def rec_11 (i : Fin 16) : Nat := rec_11_list.getD i.1 0
def lab_11_list : List Nat := [0, 1]
def lab_11 (i : Fin 2) : Nat := lab_11_list.getD i.1 0
theorem j_11_reuse_proved : Reusable mach_11 rec_11 lab_11 := checkReusable_sound rfl

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_table [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def ccls_12 (i : Fin 16) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_table
def cview_12 (i : Fin 16) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_12 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_table [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_z (case_targets.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_zz (case_targets.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_12 (i : Fin 16) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0, 1]
def lab_cm_12 (i : Fin 2) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 16 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_base_verified
#print axioms alg_p_verified
#print axioms alg_r_verified
#print axioms alg_t_verified
#print axioms alg_x_verified
#print axioms alg_k_verified
#print axioms alg_q_verified
#print axioms alg_l_verified
#print axioms alg_u_verified
#print axioms alg_m_verified
#print axioms alg_v_verified
#print axioms alg_n_verified
#print axioms alg_z_verified
#print axioms alg_zz_verified
#print axioms alg_nilp_verified
#print axioms alg_ac_verified
#print axioms alg_abc_verified
#print axioms alg_bd_verified
#print axioms alg_abd_verified
#print axioms alg_cd_verified
#print axioms alg_acd_verified
#print axioms alg_bcd_verified
#print axioms alg_abcd_verified
#print axioms alg_h0_verified
#print axioms alg_j0_verified
#print axioms alg_h1_verified
#print axioms alg_j1_verified
#print axioms alg_h2_verified
#print axioms alg_j2_verified
#print axioms alg_h3_verified
#print axioms alg_j3_verified
#print axioms alg_h4_verified
#print axioms alg_j4_verified
#print axioms alg_h5_verified
#print axioms alg_j5_verified
#print axioms alg_h6_verified
#print axioms alg_j6_verified
#print axioms alg_h7_verified
#print axioms alg_j7_verified
#print axioms alg_h8_verified
#print axioms alg_j8_verified
#print axioms alg_h9_verified
#print axioms alg_j9_verified
#print axioms alg_h10_verified
#print axioms alg_j10_verified
#print axioms alg_h11_verified
#print axioms alg_j11_verified
#print axioms alg_h12_verified
#print axioms alg_j12_verified
#print axioms alg_h13_verified
#print axioms alg_j13_verified
#print axioms alg_h14_verified
#print axioms alg_j14_verified
#print axioms alg_h15_verified
#print axioms alg_j15_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_compile_checked
#print axioms j_9_compile_checked
#print axioms j_10_reuse_refuted
#print axioms j_11_reuse_proved
#print axioms j_12_compile_checked
end Cert_AllInputs
