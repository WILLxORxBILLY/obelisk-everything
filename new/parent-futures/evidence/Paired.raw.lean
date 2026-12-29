import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Paired
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_base : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_base_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_base) = [true, true, false, false] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, false, false, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, true, true, true] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [false, true, true, false] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_base)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, true] := by decide

def alg_k : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_x)
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [true, true, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_k)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, false] := by decide

def alg_l : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_q)
theorem alg_l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l) = [true, true, false, false] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_l)
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, true, true] := by decide

def alg_m : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_u)
theorem alg_m_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m) = [true, true, false, false] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_m)
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, true, false] := by decide

def alg_n : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_v)
theorem alg_n_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n) = [true, true, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, true] := by decide

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u alg_v)
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [false, false, false, true] := by decide

def alg_sx : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_q))
theorem alg_sx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sx) = [false, true, true, true] := by decide

def alg_su : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v))
theorem alg_su_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_su) = [true, false, false, true] := by decide

def case_lefts : List (Fin 4 → Bool) := [alg_x, alg_u]

def case_rights : List (Fin 4 → Bool) := [alg_q, alg_v]

def case_kids : List (Fin 4 → Bool) := [alg_z, alg_zz]

def case_kept : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_base alg_x) (ObeliskDictionary.produceProfile modelD alg_base alg_q)), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_base alg_u) (ObeliskDictionary.produceProfile modelD alg_base alg_v))]

def case_rotated : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_q)), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v))]

def case_bitCheck : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_q)), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_u) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_v))]

def case_split : List (Fin 4 → Bool) := [alg_sx, alg_su]

def case_hits : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_sx), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_su)]

def case_misses : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_z (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_sx)), (ObeliskDictionary.otherProfile alg_zz (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_su))]

def read_parentBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_lefts)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_parentBit read_parentBit)

def read_given : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_kids), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_kids), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_kids), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_kids)] 2)

def read_both : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_kept), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_kept), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_kept), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_kept)] 2)

def read_turned : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_rotated), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_rotated), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_rotated), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_rotated)] 2)

def read_seen : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_bitCheck)

def read_splitView : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_split), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_split), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_split), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_split)] 2)

def read_original : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_lefts), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_lefts), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_lefts), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_lefts)] 2)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_parentBit
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := read_nilBit
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_kids)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_kept)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_3_list : List Nat := read_given
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_parentBit
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_given, read_both, read_turned] 2)
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_parentBit
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def dreads_cols_5 : List (List Nat) := [read_given, read_both, read_turned]
def dreads_5 (x : Fin 2) (r : Fin 3) : Bool := ((dreads_cols_5.getD r.1 []).getD x.1 0) != 0
def dtgt_5_nat_list : List Nat := read_parentBit
def dtgt_5 (i : Fin 2) : Bool := (dtgt_5_nat_list.getD i.1 0) != 0
theorem j_5_derive_refuted : (∀ r : Fin 3, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨1, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨1, by decide⟩ := by decide

def r_6_list : List Nat := read_seen
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_parentBit
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def dreads_cols_7 : List (List Nat) := [read_seen]
def dreads_7 (x : Fin 2) (r : Fin 1) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := read_parentBit
def dtgt_7 (i : Fin 2) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_7_derive_proved : ∀ x : Fin 2, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def fw_8_list : List Nat := read_nilBit
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_seen read_parentBit)
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := read_splitView
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_original
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := read_nilBit
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_hits)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_nilBit
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_misses)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_nilBit
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_hits) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_lefts))
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_nilBit
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_misses) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_rights))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_nilBit
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_hits) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_lefts))
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_nilBit
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_misses) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_rights))
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_nilBit
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_hits) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_lefts))
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_nilBit
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_misses) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_rights))
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_nilBit
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_hits) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_lefts))
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_nilBit
def fw_19 (i : Fin 2) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_misses) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_rights))
def fq_19 (i : Fin 2) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_base_verified
#print axioms alg_p_verified
#print axioms alg_r_verified
#print axioms alg_t_verified
#print axioms alg_x_verified
#print axioms alg_k_verified
#print axioms alg_q_verified
#print axioms alg_l_verified
#print axioms alg_u_verified
#print axioms alg_m_verified
#print axioms alg_v_verified
#print axioms alg_n_verified
#print axioms alg_z_verified
#print axioms alg_zz_verified
#print axioms alg_sx_verified
#print axioms alg_su_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_derive_refuted
#print axioms j_6_covers_proved
#print axioms j_7_derive_proved
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
end Cert_Paired
