import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Reuse
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_idle : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_idle_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_idle) = [false, false] := by decide

def alg_w0 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_idle (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_w0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0) = [true, false] := by decide

def alg_w1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_w1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1) = [true, true] := by decide

def alg_r0 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_idle alg_w0)
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0) = [true, false] := by decide

def alg_r1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w1)
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1) = [true, false] := by decide

def case_actor : List (Fin 2 → Bool) := [alg_idle, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_start : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_write : List (Fin 2 → Bool) := [alg_w0, alg_w1]

def case_undo : List (Fin 2 → Bool) := [alg_r0, alg_r1]

def case_again : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_idle alg_r0), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_r1)]

def read_K : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_actor)

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_start)

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_write)

def read_returned : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_undo)

def read_anchor : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_undo)

def read_reused : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_again)

def fw_0_list : List Nat := read_initial
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_first (ObeliskDictionary.otherNatLists read_initial read_K))
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_initial
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_returned
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_initial
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_anchor
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_initial
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_reused (ObeliskDictionary.otherNatLists read_returned read_K))
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_returned
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_reused
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_returned, read_anchor] 2)
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_reused
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_returned, read_anchor, read_K] 2)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_reused
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_idle_verified
#print axioms alg_w0_verified
#print axioms alg_w1_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
end Cert_Reuse
