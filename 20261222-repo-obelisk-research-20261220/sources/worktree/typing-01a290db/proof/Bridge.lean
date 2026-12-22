import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Ports
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_both : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_both_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_both) = [true, true] := by decide

def alg_neutral : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_both alg_both)
theorem alg_neutral_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_neutral) = [false, false] := by decide

def alg_first : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_both)
theorem alg_first_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first) = [true, false] := by decide

def alg_second : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_both)
theorem alg_second_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_second) = [false, true] := by decide

def alg_one : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_first alg_neutral)
theorem alg_one_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_one) = [true, false] := by decide

def alg_two : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_second alg_neutral)
theorem alg_two_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_two) = [false, true] := by decide

def alg_e0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_neutral)
theorem alg_e0_verified : alg_e0 = false := by decide

def alg_e1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_one)
theorem alg_e1_verified : alg_e1 = true := by decide

def alg_e2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_two)
theorem alg_e2_verified : alg_e2 = false := by decide

def alg_e3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_both)
theorem alg_e3_verified : alg_e3 = true := by decide

def alg_m0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_neutral)
theorem alg_m0_verified : alg_m0 = false := by decide

def alg_m1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_one)
theorem alg_m1_verified : alg_m1 = false := by decide

def alg_m2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_two)
theorem alg_m2_verified : alg_m2 = true := by decide

def alg_m3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_both)
theorem alg_m3_verified : alg_m3 = true := by decide

def alg_y0 : Bool := (ObeliskDictionary.pairD modelD alg_one alg_two)
theorem alg_y0_verified : alg_y0 = true := by decide

def alg_y1 : Bool := (ObeliskDictionary.pairD modelD alg_two alg_one)
theorem alg_y1_verified : alg_y1 = true := by decide

def read_xors : List Nat := (ObeliskDictionary.otherNatLists [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_e2 then 1 else 0), (if alg_e3 then 1 else 0)] [(if alg_m0 then 1 else 0), (if alg_m1 then 1 else 0), (if alg_m2 then 1 else 0), (if alg_m3 then 1 else 0)])

def r_0_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_e2 then 1 else 0), (if alg_e3 then 1 else 0)]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_m0 then 1 else 0), (if alg_m1 then 1 else 0), (if alg_m2 then 1 else 0), (if alg_m3 then 1 else 0)]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_m0 then 1 else 0), (if alg_m1 then 1 else 0), (if alg_m2 then 1 else 0), (if alg_m3 then 1 else 0)]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_e2 then 1 else 0), (if alg_e3 then 1 else 0)]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := read_xors
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_e2 then 1 else 0), (if alg_e3 then 1 else 0)]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_m1 then 1 else 0), (if alg_m3 then 1 else 0)]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0), (if alg_e2 then 1 else 0), (if alg_e3 then 1 else 0)]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [(if alg_y0 then 1 else 0), (if alg_y1 then 1 else 0)]
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_e0 then 1 else 0), (if alg_e1 then 1 else 0)]
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

#print axioms modelD_valid
#print axioms alg_both_verified
#print axioms alg_neutral_verified
#print axioms alg_first_verified
#print axioms alg_second_verified
#print axioms alg_one_verified
#print axioms alg_two_verified
#print axioms alg_e0_verified
#print axioms alg_e1_verified
#print axioms alg_e2_verified
#print axioms alg_e3_verified
#print axioms alg_m0_verified
#print axioms alg_m1_verified
#print axioms alg_m2_verified
#print axioms alg_m3_verified
#print axioms alg_y0_verified
#print axioms alg_y1_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
end Cert_Ports
