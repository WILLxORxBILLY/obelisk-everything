import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SameBit
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, false, true] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_p)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, false] := by decide

def alg_mid : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_x)
theorem alg_mid_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mid) = [true, false, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_mid)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, true] := by decide

def alg_one : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_one_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_one) = [false, false, true, true] := by decide

def alg_halfway : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_halfway_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_halfway) = [false, false, true, false] := by decide

def alg_two : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_q alg_halfway)
theorem alg_two_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_two) = [false, true, true, true] := by decide

def alg_recovered : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_z alg_x)
theorem alg_recovered_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_recovered) = [false, true, false, true] := by decide

def alg_rebuilt : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_recovered alg_halfway)
theorem alg_rebuilt_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rebuilt) = [false, true, true, true] := by decide

def alg_reverse : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_reverse_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reverse) = [false, true, true, true] := by decide

def case_sums : List (Fin 4 → Bool) := [alg_z, alg_z, alg_z]

def case_firsts : List (Fin 4 → Bool) := [alg_x, alg_x, alg_x]

def case_seconds : List (Fin 4 → Bool) := [alg_q, alg_q, alg_q]

def case_target : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_one, alg_two]

def case_results : List (Fin 4 → Bool) := [alg_one, alg_rebuilt, alg_two, alg_reverse]

def case_follow : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_one), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_rebuilt), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_two), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_reverse)]

def read_held : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_firsts), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seconds)] 3)

def read_selfBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_target)

def read_separator : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_target)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_selfBit read_selfBit)

def read_observed : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_results)

def read_retained : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_results)

def read_sourceX : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_results)

def read_sourceQ : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_results)

def read_diff : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_follow)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_selfBit
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_1_list : List Nat := read_held
def r_1 (i : Fin 3) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_selfBit
def q_1 (i : Fin 3) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_held, read_selfBit] 3)
def r_2 (i : Fin 3) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_separator
def q_2 (i : Fin 3) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def dreads_cols_3 : List (List Nat) := [read_held, read_selfBit]
def dreads_3 (x : Fin 3) (r : Fin 2) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_nat_list : List Nat := read_separator
def dtgt_3 (i : Fin 3) : Bool := (dtgt_3_nat_list.getD i.1 0) != 0
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨1, by decide⟩ r = dreads_3 ⟨2, by decide⟩ r) ∧ dtgt_3 ⟨1, by decide⟩ ≠ dtgt_3 ⟨2, by decide⟩ := by decide

def fw_4_list : List Nat := read_selfBit
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_separator
def fq_4 (i : Fin 3) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_5_list : List Nat := read_selfBit
def fw_5 (i : Fin 3) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_separator
def fq_5 (i : Fin 3) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := (ObeliskDictionary.otherNatLists read_observed read_observed)
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_observed
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_observed
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_sourceX
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_observed
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_sourceQ
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_observed, read_sourceX, read_sourceQ] 4)
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_retained
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := read_observed
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_diff
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := read_retained
def r_11 (i : Fin 4) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_diff
def q_11 (i : Fin 4) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def fw_12_list : List Nat := read_observed
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_retained read_diff)
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_t_verified
#print axioms alg_x_verified
#print axioms alg_mid_verified
#print axioms alg_q_verified
#print axioms alg_z_verified
#print axioms alg_one_verified
#print axioms alg_halfway_verified
#print axioms alg_two_verified
#print axioms alg_recovered_verified
#print axioms alg_rebuilt_verified
#print axioms alg_reverse_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_force_checked
end Cert_SameBit
