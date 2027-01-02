import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Seven
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, true, false, false, false], [false, false, false, false, true, true, false], [false, false, false, true, true, false, true], [true, false, true, false, false, true, true], [false, true, true, false, false, true, true], [false, true, false, true, true, false, true], [false, false, true, true, true, true, false]]
def modelD (i j : Fin 7) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_delta : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_delta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_delta) = [false, false, false, false, false, false, false] := by decide

def alg_first : Fin 7 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_first_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first) = [true, false, false, true, true, false, true] := by decide

def alg_second : Fin 7 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) alg_first)
theorem alg_second_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second) = [true, true, true, true, true, true, false] := by decide

def alg_third : Fin 7 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) alg_second)
theorem alg_third_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_third) = [true, false, true, false, false, true, true] := by decide

def alg_back : Fin 7 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) alg_third)))
theorem alg_back_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back) = [true, false, true, false, false, true, true] := by decide

def alg_finish : Fin 7 → Bool := alg_third
theorem alg_finish_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finish) = [true, false, true, false, false, true, true] := by decide

def alg_restored : Fin 7 → Bool := alg_back
theorem alg_restored_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_restored) = [true, false, true, false, false, true, true] := by decide

def alg_difference : Fin 7 → Bool := alg_delta
theorem alg_difference_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_difference) = [false, false, false, false, false, false, false] := by decide

def alg_silent : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_silent_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_silent) = [false, false, false, false, false, false, false] := by decide

def alg_gap : Fin 7 → Bool := (ObeliskDictionary.otherProfile alg_third (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_gap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gap) = [false, false, false, false, false, false, false] := by decide

def alg_fail : Fin 7 → Bool := (ObeliskDictionary.otherProfile alg_gap alg_delta)
theorem alg_fail_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_fail) = [false, false, false, false, false, false, false] := by decide

def alg_twice : Fin 7 → Bool := (ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_twice_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twice) = [false, false, false, false, false, false, false] := by decide

def read_initial : List Nat := (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))

def read_finish : List Nat := (ObeliskDictionary.profileToNatList modelD alg_third)

def read_restored : List Nat := (ObeliskDictionary.profileToNatList modelD alg_back)

def read_difference : List Nat := (ObeliskDictionary.profileToNatList modelD alg_delta)

def r_0_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_silent)
def r_0 (i : Fin 7) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_fail)
def q_0 (i : Fin 7) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_silent)
def r_1 (i : Fin 7) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_twice)
def q_1 (i : Fin 7) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_silent)
def r_2 (i : Fin 7) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_gap)
def q_2 (i : Fin 7) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_delta_verified
#print axioms alg_first_verified
#print axioms alg_second_verified
#print axioms alg_third_verified
#print axioms alg_back_verified
#print axioms alg_finish_verified
#print axioms alg_restored_verified
#print axioms alg_difference_verified
#print axioms alg_silent_verified
#print axioms alg_gap_verified
#print axioms alg_fail_verified
#print axioms alg_twice_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
end Cert_Seven
