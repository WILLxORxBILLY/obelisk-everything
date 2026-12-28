import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Window
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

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

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab alg_cd)
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, true, true, true] := by decide

def case_start : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_firstS : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_bd alg_z), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_bd alg_ab), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_bd alg_ac), (ObeliskDictionary.turnProfile modelD alg_bd alg_bc), (ObeliskDictionary.turnProfile modelD alg_bd alg_abc), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_bd alg_ad), (ObeliskDictionary.turnProfile modelD alg_bd alg_bd), (ObeliskDictionary.turnProfile modelD alg_bd alg_abd), (ObeliskDictionary.turnProfile modelD alg_bd alg_cd), (ObeliskDictionary.turnProfile modelD alg_bd alg_acd), (ObeliskDictionary.turnProfile modelD alg_bd alg_bcd), (ObeliskDictionary.turnProfile modelD alg_bd alg_abcd)]

def case_firstT : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_abcd alg_z), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_abcd alg_ab), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_abcd alg_ac), (ObeliskDictionary.turnProfile modelD alg_abcd alg_bc), (ObeliskDictionary.turnProfile modelD alg_abcd alg_abc), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_abcd alg_ad), (ObeliskDictionary.turnProfile modelD alg_abcd alg_bd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_abd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_cd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_acd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_bcd), (ObeliskDictionary.turnProfile modelD alg_abcd alg_abcd)]

def case_repeatS : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_z)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_bd alg_abcd))]

def case_forward : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_z)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.turnProfile modelD alg_bd alg_abcd))]

def case_reverse : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_z)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.turnProfile modelD alg_abcd alg_abcd))]

def case_alternate : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_z)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.turnProfile modelD alg_abd alg_abcd))]

def case_backwards : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_z)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bcd alg_abcd))]

def case_miss : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_z)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_ab)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_ac)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_bc)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_abc)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_ad)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_bd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_abd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_cd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_acd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_abd (ObeliskDictionary.turnProfile modelD alg_bd alg_abcd))]

def case_pathS : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_pathT : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.turnProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def read_out : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_start)

def read_need : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_start)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_out read_out)

def read_plain : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false)))))])

def read_one : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false)))))])

def read_pair : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_abcd (case_start.getD s (fun (_ : Fin 4) => false)))))])

def read_s1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_firstS)

def read_t1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_firstT)

def read_quiet : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_pathS) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_pathS))

def r_0_list : List Nat := read_out
def r_0 (i : Fin 16) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_need
def q_0 (i : Fin 16) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def fw_1_list : List Nat := read_out
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_need
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def fw_2_list : List Nat := read_out
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_need
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 2 10) := by decide

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false)))))])
def ccls_3 (i : Fin 16) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_out
def cview_3 (i : Fin 16) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_3 : Machine (Fin 16) (Fin 3) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_3 (i : Fin 16) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0, 1, 2]
def lab_cm_3 (i : Fin 3) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 2 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false)))))])
def ccls_4 (i : Fin 16) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := read_out
def cview_4 (i : Fin 16) : Nat := cview_4_list.getD i.1 0
def en_fns_cm_4 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_4 : Machine (Fin 16) (Fin 1) where
  enabled s a := (en_fns_cm_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_4.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_4 (i : Fin 16) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0]
def lab_cm_4 (i : Fin 1) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 4 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_abcd (case_start.getD s (fun (_ : Fin 4) => false)))))])
def ccls_5 (i : Fin 16) : Nat := ccls_5_list.getD i.1 0
def cview_5_list : List Nat := read_out
def cview_5 (i : Fin 16) : Nat := cview_5_list.getD i.1 0
def en_fns_cm_5 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_abcd (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_5 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_cm_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_5.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_out [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_abcd (case_start.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_5 (i : Fin 16) : Nat := rec_cm_5_list.getD i.1 0
def lab_cm_5_list : List Nat := [0, 1]
def lab_cm_5 (i : Fin 2) : Nat := lab_cm_5_list.getD i.1 0
theorem j_5_compile_checked : ObeliskDictionary.countDistinctNat ccls_5_list = 8 ∧ ObeliskUnified.Covers ccls_5 cview_5 ∧ Reusable mach_cm_5 rec_cm_5 lab_cm_5 :=
  ⟨by decide, ⟨(fibre_iff ccls_5 cview_5).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_6 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_6 : Machine (Fin 16) (Fin 3) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := read_out
def rec_6 (i : Fin 16) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0, 1, 2]
def lab_6 (i : Fin 3) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_proved : Reusable mach_6 rec_6 lab_6 := checkReusable_sound rfl

def en_fns_7 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_7 : Machine (Fin 16) (Fin 1) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := read_out
def rec_7 (i : Fin 16) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0]
def lab_7 (i : Fin 1) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_refuted : ¬ Reusable mach_7 rec_7 lab_7 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def r_8_list : List Nat := read_plain
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_need
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := read_one
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_need
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := read_pair
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_need
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := read_pair
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_start)
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def en_fns_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_bd (case_start.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_start (ObeliskDictionary.turnProfile modelD alg_abcd (case_start.getD s (fun (_ : Fin 4) => false)))))]
def mach_12 : Machine (Fin 16) (Fin 2) where
  enabled s a := (en_fns_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_12.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_12_list : List Nat := read_pair
def rec_12 (i : Fin 16) : Nat := rec_12_list.getD i.1 0
def lab_12_list : List Nat := [0, 1]
def lab_12 (i : Fin 2) : Nat := lab_12_list.getD i.1 0
theorem j_12_reuse_proved : Reusable mach_12 rec_12 lab_12 := checkReusable_sound rfl

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_out, read_s1] 16)
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_need
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_out, read_t1] 16)
def r_14 (i : Fin 16) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_need
def q_14 (i : Fin 16) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨9, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_out, read_s1, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_repeatS)] 16)
def r_15 (i : Fin 16) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_need
def q_15 (i : Fin 16) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_miss)
def r_16 (i : Fin 16) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_need
def q_16 (i : Fin 16) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_forward)
def r_17 (i : Fin 16) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_need
def q_17 (i : Fin 16) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_proved : ObeliskUnified.Covers r_17 q_17 := (fibre_iff r_17 q_17).mp (checkFibre_sound rfl)

def r_18_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_reverse)
def r_18 (i : Fin 16) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_need
def q_18 (i : Fin 16) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_alternate)
def r_19 (i : Fin 16) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_need
def q_19 (i : Fin 16) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_backwards)
def r_20 (i : Fin 16) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_need
def q_20 (i : Fin 16) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def fw_21_list : List Nat := read_zero
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_forward) read_need)
def fq_21 (i : Fin 16) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_zero
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_reverse) read_need)
def fq_22 (i : Fin 16) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_zero
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_alternate) read_need)
def fq_23 (i : Fin 16) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := read_zero
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_backwards) read_need)
def fq_24 (i : Fin 16) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := read_zero
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_s1 read_t1)
def fq_25 (i : Fin 16) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_26_list : List Nat := read_zero
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_s1 read_t1) (ObeliskDictionary.otherNatLists read_out read_need))
def fq_26 (i : Fin 16) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := read_quiet
def fw_27 (i : Fin 2) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [true, true]
def fq_27 (i : Fin 2) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_28_list : List Nat := read_quiet
def fw_28 (i : Fin 2) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [true, true]
def fq_28 (i : Fin 2) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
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
#print axioms j_0_covers_refuted
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_compile_checked
#print axioms j_4_compile_checked
#print axioms j_5_compile_checked
#print axioms j_6_reuse_proved
#print axioms j_7_reuse_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_reuse_proved
#print axioms j_13_covers_refuted
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
#print axioms j_16_covers_refuted
#print axioms j_17_covers_proved
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
#print axioms j_20_covers_proved
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
end Cert_Window
