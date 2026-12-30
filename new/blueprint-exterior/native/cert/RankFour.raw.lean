import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_RankFour
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_c : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true, false, false] := by decide

def alg_j : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [false, true, false, true] := by decide

def alg_k : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_c (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [true, true, false, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [true, false, true, false] := by decide

def case_front : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_c, alg_c]

def case_side : List (Fin 4 → Bool) := [alg_j, alg_k, alg_j, alg_k]

def case_public : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def case_x : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_j (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_k (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_j (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_c alg_z)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_k (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_c alg_z))))]

def case_y : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_j (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_k (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_j (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_c (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_k (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD alg_c (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))))]

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_front)

def read_one : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_public)

def read_r1 : List Nat := read_first

def read_r2 : List Nat := (ObeliskDictionary.otherNatLists read_one read_r1)

def read_third : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_side)

def read_mismatch : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_one read_r2) read_third)

def read_r3 : List Nat := (ObeliskDictionary.otherNatLists read_r2 read_mismatch)

def read_g : List Nat := read_mismatch

def read_h : List Nat := (ObeliskDictionary.otherNatLists read_one read_r3)

def read_recover3 : List Nat := (ObeliskDictionary.otherNatLists read_h read_one)

def read_recover2 : List Nat := (ObeliskDictionary.otherNatLists read_recover3 read_g)

def read_recover1 : List Nat := (ObeliskDictionary.otherNatLists read_recover2 read_one)

def read_recoverThird : List Nat := (ObeliskDictionary.otherNatLists read_g read_recover1)

def read_hitsX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_x)

def read_hitsY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_y)

def r_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_g, read_h] 4)
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_third] 4)
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_g
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_third] 4)
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := read_h
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_third] 4)
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_hitsX, read_hitsY] 4)
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_third] 4)
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := read_one
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_g read_hitsY)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_one
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_g read_hitsX)
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_one
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_recover1 read_first)
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_one
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_recover2 read_r2)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_one
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_recover3 read_r3)
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_one
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_recoverThird read_third)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_c_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms alg_z_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
end Cert_RankFour
