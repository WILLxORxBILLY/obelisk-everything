import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Factors
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [false, false, false, true] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [false, false, false, false] := by decide

def case_sums : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_z (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.otherProfile alg_p alg_pc)]

def case_actions : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def case_fresh : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc)]

def case_ends : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def case_vanish : List (Fin 4 → Bool) := [alg_v, alg_z]

def case_projected : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def read_given : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums)] 4)

def read_selfRead : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_actions)

def read_seenA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_actions)

def read_seenB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_actions)

def read_pairBits : List Nat := (ObeliskDictionary.packJointReadings [read_seenA, read_seenB] 4)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_selfRead read_selfRead)

def read_same : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fresh), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_fresh), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_fresh), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_fresh)] 2)

def read_sharedBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends)

def read_old : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ends)

def read_zeroBits : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_vanish), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_vanish), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_vanish), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_vanish)] 2)

def read_ownRead : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_projected)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_selfRead
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_1_list : List Nat := read_given
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_seenA
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := read_given
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_seenB
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_given
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_pairBits
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_given, read_seenA] 4)
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_pairBits
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_given, read_seenB] 4)
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_pairBits
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := read_seenA
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_seenB
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_7_list : List Nat := read_seenA
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_seenB
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_same, read_sharedBit] 2)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_old
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := (ObeliskDictionary.otherNatLists read_ownRead read_ownRead)
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_ownRead
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_zeroBits, read_ownRead] 2)
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_projected)
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_p_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
end Cert_Factors
