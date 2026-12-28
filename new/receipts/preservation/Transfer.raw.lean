import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Transfer
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_input : List (Fin 2 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_zOut : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_zero alg_zero), (ObeliskDictionary.turnProfile modelD alg_zero (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_zero (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_zero alg_p)]

def case_aOut : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_zero), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_bOut : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_zero), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_pOut : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p alg_zero), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p alg_p)]

def case_two : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_zero)), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p))]

def case_pathStart : List (Fin 2 → Bool) := [alg_p, (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_origin : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_r100 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_r101 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_initial : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_success : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_twins : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_firstA : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_firstB : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_twice : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p))]

def case_pair0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_pool : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p))]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_input)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_input)

def read_need : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_input)

def read_empty : List Nat := (ObeliskDictionary.otherNatLists read_u read_u)

def read_n : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pathStart) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pathStart))

def read_old : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_origin)

def read_key : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_twins)

def r_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_need
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_u
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_need
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := read_u
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_need
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def r_3_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_zOut)
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_need
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_aOut)
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_need
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bOut)
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_need
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pOut)
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_need
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := read_empty
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bOut) read_need)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_8_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_two)
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_need
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := read_empty
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_two) read_need)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_10_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_two)
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_two)
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := read_n
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pathStart)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := read_n
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, true]
def fq_12 (i : Fin 2) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_13_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_r100)
def r_13 (i : Fin 3) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_old
def q_13 (i : Fin 3) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_r101)
def r_14 (i : Fin 3) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_old
def q_14 (i : Fin 3) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_r100)
def r_15 (i : Fin 3) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_old
def q_15 (i : Fin 3) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_r101)
def r_16 (i : Fin 3) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_old
def q_16 (i : Fin 3) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def r_17_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_r101), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_r101)] 3)
def r_17 (i : Fin 3) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin)
def q_17 (i : Fin 3) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_success)
def r_18 (i : Fin 9) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_initial)
def q_18 (i : Fin 9) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_twins)
def r_19 (i : Fin 2) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_key
def q_19 (i : Fin 2) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def r_20_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_firstA)
def r_20 (i : Fin 2) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_key
def q_20 (i : Fin 2) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def r_21_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_firstB)
def r_21 (i : Fin 2) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_key
def q_21 (i : Fin 2) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_twins) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_twins))
def r_22 (i : Fin 2) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := read_key
def q_22 (i : Fin 2) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

def r_23_list : List Nat := (ObeliskDictionary.otherNatLists read_u read_v)
def r_23 (i : Fin 4) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := read_need
def q_23 (i : Fin 4) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_proved : ObeliskUnified.Covers r_23 q_23 := (fibre_iff r_23 q_23).mp (checkFibre_sound rfl)

def r_24_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_twice)
def r_24 (i : Fin 2) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := read_key
def q_24 (i : Fin 2) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_proved : ObeliskUnified.Covers r_24 q_24 := (fibre_iff r_24 q_24).mp (checkFibre_sound rfl)

def r_25_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pool)
def r_25 (i : Fin 4) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_pair0)
def q_25 (i : Fin 4) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_p_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
#print axioms j_15_covers_proved
#print axioms j_16_covers_proved
#print axioms j_17_covers_refuted
#print axioms j_18_covers_proved
#print axioms j_19_covers_refuted
#print axioms j_20_covers_refuted
#print axioms j_21_covers_proved
#print axioms j_22_covers_proved
#print axioms j_23_covers_proved
#print axioms j_24_covers_proved
#print axioms j_25_covers_refuted
end Cert_Transfer
