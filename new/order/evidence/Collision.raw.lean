import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Collision
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_abc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_abd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abd) = [true, true, true, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_bcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, false, true, true] := by decide

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, true, true, true] := by decide

def alg_ga : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_ga_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ga) = [true, false, false, true] := by decide

def alg_gb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))
theorem alg_gb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gb) = [false, true, false, false] := by decide

def alg_gc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))
theorem alg_gc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gc) = [false, false, false, true] := by decide

def alg_gd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_gd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gd) = [false, true, true, true] := by decide

def case_actors : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_sources : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_abd, alg_ad, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, alg_cd, alg_bcd, alg_ac]

def case_priora : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ga), (ObeliskDictionary.turnProfile modelD alg_ad alg_ga), (ObeliskDictionary.turnProfile modelD alg_bd alg_ga), (ObeliskDictionary.turnProfile modelD alg_abd alg_ga), (ObeliskDictionary.turnProfile modelD alg_cd alg_ga), (ObeliskDictionary.turnProfile modelD alg_acd alg_ga), (ObeliskDictionary.turnProfile modelD alg_bcd alg_ga), (ObeliskDictionary.turnProfile modelD alg_abcd alg_ga)]

def case_seena : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ga)), (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.turnProfile modelD alg_ad alg_ga)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_ga)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_abd alg_ga)), (ObeliskDictionary.turnProfile modelD alg_cd (ObeliskDictionary.turnProfile modelD alg_cd alg_ga)), (ObeliskDictionary.turnProfile modelD alg_acd (ObeliskDictionary.turnProfile modelD alg_acd alg_ga)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_bcd alg_ga)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_abcd alg_ga))]

def case_fixeda : List (Fin 4 → Bool) := [alg_ga, alg_ga, alg_ga, alg_ga, alg_ga, alg_ga, alg_ga, alg_ga]

def case_priorb : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gb), (ObeliskDictionary.turnProfile modelD alg_ad alg_gb), (ObeliskDictionary.turnProfile modelD alg_bd alg_gb), (ObeliskDictionary.turnProfile modelD alg_abd alg_gb), (ObeliskDictionary.turnProfile modelD alg_cd alg_gb), (ObeliskDictionary.turnProfile modelD alg_acd alg_gb), (ObeliskDictionary.turnProfile modelD alg_bcd alg_gb), (ObeliskDictionary.turnProfile modelD alg_abcd alg_gb)]

def case_seenb : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gb)), (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.turnProfile modelD alg_ad alg_gb)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_gb)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_abd alg_gb)), (ObeliskDictionary.turnProfile modelD alg_cd (ObeliskDictionary.turnProfile modelD alg_cd alg_gb)), (ObeliskDictionary.turnProfile modelD alg_acd (ObeliskDictionary.turnProfile modelD alg_acd alg_gb)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_bcd alg_gb)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_abcd alg_gb))]

def case_fixedb : List (Fin 4 → Bool) := [alg_gb, alg_gb, alg_gb, alg_gb, alg_gb, alg_gb, alg_gb, alg_gb]

def case_priorc : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gc), (ObeliskDictionary.turnProfile modelD alg_ad alg_gc), (ObeliskDictionary.turnProfile modelD alg_bd alg_gc), (ObeliskDictionary.turnProfile modelD alg_abd alg_gc), (ObeliskDictionary.turnProfile modelD alg_cd alg_gc), (ObeliskDictionary.turnProfile modelD alg_acd alg_gc), (ObeliskDictionary.turnProfile modelD alg_bcd alg_gc), (ObeliskDictionary.turnProfile modelD alg_abcd alg_gc)]

def case_seenc : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gc)), (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.turnProfile modelD alg_ad alg_gc)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_gc)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_abd alg_gc)), (ObeliskDictionary.turnProfile modelD alg_cd (ObeliskDictionary.turnProfile modelD alg_cd alg_gc)), (ObeliskDictionary.turnProfile modelD alg_acd (ObeliskDictionary.turnProfile modelD alg_acd alg_gc)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_bcd alg_gc)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_abcd alg_gc))]

def case_fixedc : List (Fin 4 → Bool) := [alg_gc, alg_gc, alg_gc, alg_gc, alg_gc, alg_gc, alg_gc, alg_gc]

def case_priord : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gd), (ObeliskDictionary.turnProfile modelD alg_ad alg_gd), (ObeliskDictionary.turnProfile modelD alg_bd alg_gd), (ObeliskDictionary.turnProfile modelD alg_abd alg_gd), (ObeliskDictionary.turnProfile modelD alg_cd alg_gd), (ObeliskDictionary.turnProfile modelD alg_acd alg_gd), (ObeliskDictionary.turnProfile modelD alg_bcd alg_gd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_gd)]

def case_seend : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gd)), (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.turnProfile modelD alg_ad alg_gd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_gd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_abd alg_gd)), (ObeliskDictionary.turnProfile modelD alg_cd (ObeliskDictionary.turnProfile modelD alg_cd alg_gd)), (ObeliskDictionary.turnProfile modelD alg_acd (ObeliskDictionary.turnProfile modelD alg_acd alg_gd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_bcd alg_gd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_abcd alg_gd))]

def case_fixedd : List (Fin 4 → Bool) := [alg_gd, alg_gd, alg_gd, alg_gd, alg_gd, alg_gd, alg_gd, alg_gd]

def case_delta : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))))), (ObeliskDictionary.otherProfile alg_abd (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abd))))), (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ad))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))))), (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.turnProfile modelD alg_cd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ab))))), (ObeliskDictionary.otherProfile alg_cd (ObeliskDictionary.turnProfile modelD alg_acd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_cd))))), (ObeliskDictionary.otherProfile alg_bcd (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bcd))))), (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)))))]

def read_z : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sources) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sources))

def read_sc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sources)

def read_sac : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ac case_sources)

def read_sbc : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_bc case_sources)

def read_answers : List Nat := (ObeliskDictionary.packJointReadings [read_sc, read_sac, read_sbc] 8)

def read_seenAll : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seena), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seena), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seena), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seena), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seenb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seenb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seenb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seenb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seenc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seenc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seenc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seenc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seend), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seend), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seend), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seend)] 8)

def read_priorAll : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_priora), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_priora), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_priora), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_priora), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_priorb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_priorb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_priorb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_priorb), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_priorc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_priorc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_priorc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_priorc), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_priord), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_priord), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_priord), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_priord)] 8)

def fw_0_list : List Nat := read_z
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_actors)
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_z
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_delta)
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_z
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seena) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fixeda))
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_z
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seena) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_fixeda))
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_z
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seena) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_fixeda))
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_z
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seena) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_fixeda))
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_z
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_delta)
def fq_6 (i : Fin 8) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_z
def fw_7 (i : Fin 8) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seenb) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fixedb))
def fq_7 (i : Fin 8) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_z
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seenb) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_fixedb))
def fq_8 (i : Fin 8) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_z
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seenb) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_fixedb))
def fq_9 (i : Fin 8) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_z
def fw_10 (i : Fin 8) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seenb) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_fixedb))
def fq_10 (i : Fin 8) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_z
def fw_11 (i : Fin 8) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_delta)
def fq_11 (i : Fin 8) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := read_z
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seenc) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fixedc))
def fq_12 (i : Fin 8) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_z
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seenc) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_fixedc))
def fq_13 (i : Fin 8) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_z
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seenc) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_fixedc))
def fq_14 (i : Fin 8) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_z
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seenc) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_fixedc))
def fq_15 (i : Fin 8) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_z
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_delta)
def fq_16 (i : Fin 8) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_z
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seend) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fixedd))
def fq_17 (i : Fin 8) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_z
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seend) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_fixedd))
def fq_18 (i : Fin 8) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_z
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seend) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_fixedd))
def fq_19 (i : Fin 8) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_z
def fw_20 (i : Fin 8) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seend) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_fixedd))
def fq_20 (i : Fin 8) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_z
def fw_21 (i : Fin 8) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ac case_delta)
def fq_21 (i : Fin 8) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_22_list : List Nat := read_z
def fw_22 (i : Fin 8) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_bc case_delta)
def fq_22 (i : Fin 8) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_23_list : List Nat := (ObeliskDictionary.packJointReadings [read_sc, read_sac, read_sbc] 8)
def pr_23 (i : Fin 8) : Nat := pr_23_list.getD i.1 0
def pid_23 (i : Fin 8) : Nat := i.1
theorem j_23_perp_checked : ObeliskUnified.Covers pr_23 pid_23 := (fibre_iff pr_23 pid_23).mp (checkFibre_sound rfl)

def r_24_list : List Nat := read_answers
def r_24 (i : Fin 8) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := read_priorAll
def q_24 (i : Fin 8) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_proved : ObeliskUnified.Covers r_24 q_24 := (fibre_iff r_24 q_24).mp (checkFibre_sound rfl)

def r_25_list : List Nat := read_priorAll
def r_25 (i : Fin 8) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := read_answers
def q_25 (i : Fin 8) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_proved : ObeliskUnified.Covers r_25 q_25 := (fibre_iff r_25 q_25).mp (checkFibre_sound rfl)

def r_26_list : List Nat := read_seenAll
def r_26 (i : Fin 8) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := read_answers
def q_26 (i : Fin 8) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := (ObeliskDictionary.packJointReadings [read_seenAll, read_sc, read_sac] 8)
def r_27 (i : Fin 8) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := read_answers
def q_27 (i : Fin 8) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := (ObeliskDictionary.packJointReadings [read_seenAll, read_sc, read_sbc] 8)
def r_28 (i : Fin 8) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := read_answers
def q_28 (i : Fin 8) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_refuted : ¬ ObeliskUnified.Covers r_28 q_28 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_28 q_28).mpr h)

def r_29_list : List Nat := (ObeliskDictionary.packJointReadings [read_seenAll, read_sac, read_sbc] 8)
def r_29 (i : Fin 8) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := read_answers
def q_29 (i : Fin 8) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_actors), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_actors), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_actors)] 8)
def r_30 (i : Fin 8) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := read_answers
def q_30 (i : Fin 8) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_proved : ObeliskUnified.Covers r_30 q_30 := (fibre_iff r_30 q_30).mp (checkFibre_sound rfl)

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
#print axioms alg_ga_verified
#print axioms alg_gb_verified
#print axioms alg_gc_verified
#print axioms alg_gd_verified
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
#print axioms j_23_perp_checked
#print axioms j_24_covers_proved
#print axioms j_25_covers_proved
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_refuted
#print axioms j_29_covers_refuted
#print axioms j_30_covers_proved
end Cert_Collision
