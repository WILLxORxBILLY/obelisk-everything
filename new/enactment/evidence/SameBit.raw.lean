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

def alg_reverse : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_reverse_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reverse) = [false, true, true, true] := by decide

def alg_m : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x)))
theorem alg_m_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m) = [false, false, true, false] := by decide

def alg_n : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_m (ObeliskDictionary.produceProfile modelD alg_m (ObeliskDictionary.produceProfile modelD alg_m alg_q)))
theorem alg_n_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n) = [false, true, true, true] := by decide

def case_results : List (Fin 4 → Bool) := [alg_one, alg_two]

def case_runs : List (Fin 4 → Bool) := [alg_two, alg_reverse, alg_n]

def case_steps : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_one, alg_two]

def case_doubles : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))]

def read_queryBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_results)

def read_parentBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_results)

def read_endX : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_results)

def read_endQ : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_results)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_queryBit read_queryBit)

def read_old : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_runs)

def read_seen : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_runs)

def read_afterBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_steps)

def read_sepBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_steps)

def read_picked : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))) case_steps)

def read_leftBit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_steps)

def read_rightBit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_steps)

def read_formedBit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_steps)

def read_beforeAfter : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_doubles)

def read_outside : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_doubles)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_queryBit
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_endX
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_endQ
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_queryBit
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_parentBit
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_queryBit, read_endX, read_endQ] 2)
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_parentBit
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def dreads_cols_5 : List (List Nat) := [read_queryBit, read_endX, read_endQ]
def dreads_5 (x : Fin 2) (r : Fin 3) : Bool := ((dreads_cols_5.getD r.1 []).getD x.1 0) != 0
def dtgt_5_nat_list : List Nat := read_parentBit
def dtgt_5 (i : Fin 2) : Bool := (dtgt_5_nat_list.getD i.1 0) != 0
theorem j_5_derive_refuted : (∀ r : Fin 3, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨1, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨1, by decide⟩ := by decide

def fw_6_list : List Nat := (ObeliskDictionary.otherNatLists read_old read_old)
def fw_6 (i : Fin 3) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_old
def fq_6 (i : Fin 3) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_old
def fw_7 (i : Fin 3) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_seen
def fq_7 (i : Fin 3) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := (ObeliskDictionary.otherNatLists read_leftBit read_leftBit)
def fw_8 (i : Fin 3) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_formedBit
def fq_8 (i : Fin 3) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := read_formedBit
def fw_9 (i : Fin 3) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_afterBit
def fq_9 (i : Fin 3) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_leftBit, read_rightBit, read_formedBit] 3)
def r_10 (i : Fin 3) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_afterBit
def q_10 (i : Fin 3) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := read_afterBit
def r_11 (i : Fin 3) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_sepBit
def q_11 (i : Fin 3) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_afterBit, read_sepBit] 3)
def r_12 (i : Fin 3) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_picked
def q_12 (i : Fin 3) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def dreads_cols_13 : List (List Nat) := [read_afterBit, read_sepBit]
def dreads_13 (x : Fin 3) (r : Fin 2) : Bool := ((dreads_cols_13.getD r.1 []).getD x.1 0) != 0
def dtgt_13_nat_list : List Nat := read_picked
def dtgt_13 (i : Fin 3) : Bool := (dtgt_13_nat_list.getD i.1 0) != 0
def dform_13 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.bit false))))
theorem j_13_derive_proved : ∀ x : Fin 3, dform_13.eval (dreads_13 x) = dtgt_13 x := by decide

def fw_14_list : List Nat := (ObeliskDictionary.otherNatLists read_outside read_outside)
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_beforeAfter
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_15_list : List Nat := read_beforeAfter
def r_15 (i : Fin 2) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_outside
def q_15 (i : Fin 2) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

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
#print axioms alg_reverse_verified
#print axioms alg_m_verified
#print axioms alg_n_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_derive_refuted
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
#print axioms j_13_derive_proved
#print axioms j_14_force_checked
#print axioms j_15_covers_refuted
end Cert_SameBit
