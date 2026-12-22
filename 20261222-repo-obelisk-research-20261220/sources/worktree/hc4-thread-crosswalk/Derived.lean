import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Derived
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, true, false, false, false, false], [false, false, false, false, true, true, false, true], [false, false, false, true, true, false, true, true], [true, false, true, false, false, true, true, true], [false, true, true, false, false, true, true, true], [false, true, false, true, true, false, true, true], [false, false, true, true, true, true, false, true], [false, true, true, true, true, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_delta : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))
theorem alg_delta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_delta) = [false, false, false, false, false, false, false, true] := by decide

def alg_derived : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_delta)
theorem alg_derived_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_derived) = [false, false, false, true, false, false, false, true] := by decide

def case_roster : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)), alg_derived]

def read_silent : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8))) case_roster)

def read_rowA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_roster)

def read_rowB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_roster)

def read_rowC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_roster)

def read_rowD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_roster)

def read_rowE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_roster)

def read_rowF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_roster)

def read_rowG : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_roster)

def read_rowH : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_roster)

def read_rowderived : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_derived case_roster)

def read_lapRead : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_delta case_roster)

def r_0_list : List Nat := read_silent
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_silent
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_silent
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_silent
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := read_silent
def r_4 (i : Fin 9) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_4 (i : Fin 9) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_silent
def r_5 (i : Fin 9) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_5 (i : Fin 9) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := read_silent
def r_6 (i : Fin 9) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_6 (i : Fin 9) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := read_silent
def r_7 (i : Fin 9) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_7 (i : Fin 9) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := read_silent
def r_8 (i : Fin 9) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_8 (i : Fin 9) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := read_silent
def r_9 (i : Fin 9) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_lapRead
def q_9 (i : Fin 9) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨7, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

#print axioms modelD_valid
#print axioms alg_delta_verified
#print axioms alg_derived_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
end Cert_Derived
