import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Contact
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_w : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_w_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w) = [true, true] := by decide

def case_start : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_w, alg_w, alg_w, alg_w]

def case_inside : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w)]

def case_done : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w))]

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_start)

def read_mid : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_inside)

def read_endbit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_done)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_a read_a)

def read_one : List Nat := (ObeliskDictionary.otherNatLists read_mid read_a)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_one
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_a read_endbit)
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3]
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2]
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_w_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_covers_proved
end Cert_Contact
