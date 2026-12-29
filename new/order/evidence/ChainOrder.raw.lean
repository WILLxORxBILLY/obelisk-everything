import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ChainOrder
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, true, false], [false, true, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, true, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, false, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, true, true, true] := by decide

def alg_abc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, false, true, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, false, false] := by decide

def alg_abd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abd) = [true, true, false, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, true, true, true] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, false, true, true] := by decide

def alg_bcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, true, false, true] := by decide

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, false, false, true] := by decide

def case_liftsF : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_changeF : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_o)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))), (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ab)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))), (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)))), (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bc)))), (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abc)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))), (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ad)))), (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bd)))), (ObeliskDictionary.otherProfile alg_abd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abd)))), (ObeliskDictionary.otherProfile alg_cd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_cd)))), (ObeliskDictionary.otherProfile alg_acd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_acd)))), (ObeliskDictionary.otherProfile alg_bcd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bcd)))), (ObeliskDictionary.otherProfile alg_abcd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abcd))))]

def case_outA : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))]

def case_outB : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))]

def case_outC : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))]

def case_outD : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))]

def read_AF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_liftsF)

def read_VAF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_changeF)

def read_BF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_liftsF)

def read_VBF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_changeF)

def read_CF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_liftsF)

def read_VCF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_changeF)

def read_DF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_liftsF)

def read_VDF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_changeF)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_AF read_AF)

def read_displacement : List Nat := (ObeliskDictionary.packJointReadings [read_VAF, read_VBF, read_VCF, read_VDF] 16)

def read_X : List Nat := (ObeliskDictionary.otherNatLists read_VBF read_VDF)

def read_Y : List Nat := read_VAF

def read_Z : List Nat := read_VDF

def read_radicalHit : List Nat := (ObeliskDictionary.changeNatLists read_X (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_Y read_Z) read_Z))

def read_bitB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outA)

def read_bitD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outA)

def read_blank : List Nat := (ObeliskDictionary.otherNatLists read_bitB read_bitB)

def read_probePair : List Nat := (ObeliskDictionary.packJointReadings [read_bitB, read_bitD] 6)

def read_fullmap : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outB), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outB), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outB), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outB), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outC), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outC), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outC), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outC), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outD), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outD), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outD), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outD)] 6)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_AF, read_BF, read_CF, read_DF] 16)
def pr_0 (i : Fin 16) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 16) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_VAF read_VCF)
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_X, read_Y, read_Z, read_DF] 16)
def pr_2 (i : Fin 16) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 16) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_displacement
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_X, read_Y, read_Z] 16)
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_X, read_Y, read_Z] 16)
def r_4 (i : Fin 16) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_displacement
def q_4 (i : Fin 16) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_AF read_X)
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_BF (ObeliskDictionary.otherNatLists read_X read_Y))
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_CF (ObeliskDictionary.otherNatLists read_Y read_Z))
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_8_list : List Nat := read_displacement
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_AF, read_BF, read_CF] 16)
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_AF, read_BF, read_CF] 16)
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_displacement
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_VAF, read_VBF, read_VCF] 16)
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_Z
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_VAF, read_VBF, read_VCF] 16)
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_AF, read_BF, read_CF] 16)
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_VAF, read_VBF, read_VCF] 16)
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ac case_liftsF)
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def fw_13_list : List Nat := read_radicalHit
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_AF (ObeliskDictionary.changeNatLists read_BF read_CF))
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_14_list : List Nat := read_radicalHit
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_VAF (ObeliskDictionary.otherNatLists read_VBF read_VCF))
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_15_list : List Nat := read_radicalHit
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_DF
def fq_15 (i : Fin 16) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.free 3 6) := by decide

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_VAF, read_VBF, read_VCF, read_VDF] 16)
def r_16 (i : Fin 16) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ac case_liftsF)
def q_16 (i : Fin 16) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def r_17_list : List Nat := read_displacement
def r_17 (i : Fin 16) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_liftsF)
def q_17 (i : Fin 16) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_proved : ObeliskUnified.Covers r_17 q_17 := (fibre_iff r_17 q_17).mp (checkFibre_sound rfl)

def r_18_list : List Nat := read_displacement
def r_18 (i : Fin 16) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_liftsF)
def q_18 (i : Fin 16) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := read_displacement
def r_19 (i : Fin 16) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ab case_liftsF)
def q_19 (i : Fin 16) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := read_displacement
def r_20 (i : Fin 16) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_liftsF)
def q_20 (i : Fin 16) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def r_21_list : List Nat := read_displacement
def r_21 (i : Fin 16) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ac case_liftsF)
def q_21 (i : Fin 16) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := read_displacement
def r_22 (i : Fin 16) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_bc case_liftsF)
def q_22 (i : Fin 16) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

def r_23_list : List Nat := read_displacement
def r_23 (i : Fin 16) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_abc case_liftsF)
def q_23 (i : Fin 16) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_proved : ObeliskUnified.Covers r_23 q_23 := (fibre_iff r_23 q_23).mp (checkFibre_sound rfl)

def r_24_list : List Nat := read_displacement
def r_24 (i : Fin 16) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_liftsF)
def q_24 (i : Fin 16) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_refuted : ¬ ObeliskUnified.Covers r_24 q_24 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_24 q_24).mpr h)

def r_25_list : List Nat := read_displacement
def r_25 (i : Fin 16) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ad case_liftsF)
def q_25 (i : Fin 16) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

def r_26_list : List Nat := read_displacement
def r_26 (i : Fin 16) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_bd case_liftsF)
def q_26 (i : Fin 16) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := read_displacement
def r_27 (i : Fin 16) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_abd case_liftsF)
def q_27 (i : Fin 16) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := read_displacement
def r_28 (i : Fin 16) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_cd case_liftsF)
def q_28 (i : Fin 16) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_refuted : ¬ ObeliskUnified.Covers r_28 q_28 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_28 q_28).mpr h)

def r_29_list : List Nat := read_displacement
def r_29 (i : Fin 16) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_acd case_liftsF)
def q_29 (i : Fin 16) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := read_displacement
def r_30 (i : Fin 16) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_bcd case_liftsF)
def q_30 (i : Fin 16) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_refuted : ¬ ObeliskUnified.Covers r_30 q_30 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_30 q_30).mpr h)

def r_31_list : List Nat := read_displacement
def r_31 (i : Fin 16) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_abcd case_liftsF)
def q_31 (i : Fin 16) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_refuted : ¬ ObeliskUnified.Covers r_31 q_31 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_31 q_31).mpr h)

def fw_32_list : List Nat := read_blank
def fw_32 (i : Fin 6) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false]
def fq_32 (i : Fin 6) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := read_blank
def fw_33 (i : Fin 6) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false]
def fq_33 (i : Fin 6) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_34_list : List Nat := read_probePair
def r_34 (i : Fin 6) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := read_fullmap
def q_34 (i : Fin 6) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_proved : ObeliskUnified.Covers r_34 q_34 := (fibre_iff r_34 q_34).mp (checkFibre_sound rfl)

def r_35_list : List Nat := [0, 1, 2, 2, 1, 3]
def r_35 (i : Fin 6) : Nat := r_35_list.getD i.1 0
def q_35_list : List Nat := read_fullmap
def q_35 (i : Fin 6) : Nat := q_35_list.getD i.1 0
theorem j_35_covers_proved : ObeliskUnified.Covers r_35 q_35 := (fibre_iff r_35 q_35).mp (checkFibre_sound rfl)

def r_36_list : List Nat := read_fullmap
def r_36 (i : Fin 6) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := [0, 1, 2, 2, 1, 3]
def q_36 (i : Fin 6) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_proved : ObeliskUnified.Covers r_36 q_36 := (fibre_iff r_36 q_36).mp (checkFibre_sound rfl)

def r_37_list : List Nat := read_bitB
def r_37 (i : Fin 6) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := read_fullmap
def q_37 (i : Fin 6) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_refuted : ¬ ObeliskUnified.Covers r_37 q_37 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_37 q_37).mpr h)

def r_38_list : List Nat := read_bitD
def r_38 (i : Fin 6) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := read_fullmap
def q_38 (i : Fin 6) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_refuted : ¬ ObeliskUnified.Covers r_38 q_38 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_38 q_38).mpr h)

def r_39_list : List Nat := read_fullmap
def r_39 (i : Fin 6) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := [1, 1, 1, 0, 0, 0]
def q_39 (i : Fin 6) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_refuted : ¬ ObeliskUnified.Covers r_39 q_39 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨4, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_39 q_39).mpr h)

def fw_40_list : List Nat := [1, 0, 0, 0, 0, 0]
def fw_40 (i : Fin 6) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [true, true, true, false, false, false]
def fq_40 (i : Fin 6) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_41_list : List Nat := [0, 1, 0, 0, 1, 0]
def fw_41 (i : Fin 6) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [true, true, true, false, false, false]
def fq_41 (i : Fin 6) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = (ObeliskDictionary.ForceVal.free 4 1) := by decide

def fw_42_list : List Nat := [0, 0, 1, 1, 0, 0]
def fw_42 (i : Fin 6) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [true, true, true, false, false, false]
def fq_42 (i : Fin 6) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 1 fq_42 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_ab_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_abc_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_abd_verified
#print axioms alg_cd_verified
#print axioms alg_acd_verified
#print axioms alg_bcd_verified
#print axioms alg_abcd_verified
#print axioms j_0_perp_checked
#print axioms j_1_force_checked
#print axioms j_2_perp_checked
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_covers_proved
#print axioms j_17_covers_proved
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
#print axioms j_20_covers_proved
#print axioms j_21_covers_proved
#print axioms j_22_covers_proved
#print axioms j_23_covers_proved
#print axioms j_24_covers_refuted
#print axioms j_25_covers_refuted
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_refuted
#print axioms j_29_covers_refuted
#print axioms j_30_covers_refuted
#print axioms j_31_covers_refuted
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_covers_proved
#print axioms j_35_covers_proved
#print axioms j_36_covers_proved
#print axioms j_37_covers_refuted
#print axioms j_38_covers_refuted
#print axioms j_39_covers_refuted
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
end Cert_ChainOrder
