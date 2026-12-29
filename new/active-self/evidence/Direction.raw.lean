import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Direction
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_first : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_second : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_moved : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_origin : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_partner : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_lhs : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_rhs : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)

def read_w : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_moved)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_u read_u)

def read_full : List Nat := (ObeliskDictionary.packJointReadings [read_u, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first), read_v, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)] 6)

def read_one : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_u read_v) (ObeliskDictionary.changeNatLists read_u read_v))

def read_image : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_lhs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_lhs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rhs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rhs)] 12)

def read_acted : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_lhs))

def read_actedB : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_origin) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_lhs))

def read_changed : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_acted read_actedB) (ObeliskDictionary.changeNatLists read_acted read_actedB))

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_u read_v) read_w)
def fq_0 (i : Fin 6) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_u
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_v
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_u
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_v
def fq_2 (i : Fin 6) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_3_list : List Nat := read_u
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_w] 6)
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_w
def r_5 (i : Fin 6) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_5 (i : Fin 6) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_w, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_moved), read_v, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)] 6)
def r_6 (i : Fin 6) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_full
def q_6 (i : Fin 6) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first), read_w, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_moved)] 6)
def r_7 (i : Fin 6) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_full
def q_7 (i : Fin 6) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 1, 1, 1, 1, 0]
def r_8 (i : Fin 6) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_8 (i : Fin 6) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_9 (i : Fin 6) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_9 (i : Fin 6) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 1, 1, 1, 1, 0]
def r_10 (i : Fin 6) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_10 (i : Fin 6) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_11 (i : Fin 6) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_11 (i : Fin 6) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := read_image
def r_12 (i : Fin 12) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin)
def q_12 (i : Fin 12) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨7, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := read_image
def r_13 (i : Fin 12) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_origin)
def q_13 (i : Fin 12) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 12)) (y := (⟨8, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := read_image
def r_14 (i : Fin 12) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_origin)
def q_14 (i : Fin 12) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨7, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_image, read_changed] 12)
def r_15 (i : Fin 12) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_origin), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_partner), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_partner)] 12)
def q_15 (i : Fin 12) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := read_image
def r_16 (i : Fin 12) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := [0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1]
def q_16 (i : Fin 12) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def r_17_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin)
def r_17 (i : Fin 12) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := [0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1]
def q_17 (i : Fin 12) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨5, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_18 (i : Fin 6) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_u
def q_18 (i : Fin 6) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := [0, 1, 0, 1, 0, 0]
def r_19 (i : Fin 6) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_u
def q_19 (i : Fin 6) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def r_20_list : List Nat := [0, 0, 1, 0, 1, 0]
def r_20 (i : Fin 6) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_u
def q_20 (i : Fin 6) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def r_21_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_21 (i : Fin 6) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_u
def q_21 (i : Fin 6) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_22 (i : Fin 6) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_22 (i : Fin 6) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

def r_23_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_23 (i : Fin 6) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_23 (i : Fin 6) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_proved : ObeliskUnified.Covers r_23 q_23 := (fibre_iff r_23 q_23).mp (checkFibre_sound rfl)

def fw_24_list : List Nat := read_zero
def fw_24 (i : Fin 6) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false]
def fq_24 (i : Fin 6) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := read_zero
def fw_25 (i : Fin 6) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false]
def fq_25 (i : Fin 6) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := read_zero
def fw_26 (i : Fin 6) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [true, true, true, true, true, true]
def fq_26 (i : Fin 6) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_27_list : List Nat := read_zero
def fw_27 (i : Fin 6) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, false, false]
def fq_27 (i : Fin 6) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := read_zero
def fw_28 (i : Fin 6) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false]
def fq_28 (i : Fin 6) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_29_list : List Nat := [1, 1, 0, 1, 0, 1]
def r_29 (i : Fin 6) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := read_u
def q_29 (i : Fin 6) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_30 (i : Fin 6) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := read_u
def q_30 (i : Fin 6) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_proved : ObeliskUnified.Covers r_30 q_30 := (fibre_iff r_30 q_30).mp (checkFibre_sound rfl)

def r_31_list : List Nat := [0, 1, 0, 1, 0, 0]
def r_31 (i : Fin 6) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := read_u
def q_31 (i : Fin 6) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_refuted : ¬ ObeliskUnified.Covers r_31 q_31 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_31 q_31).mpr h)

def r_32_list : List Nat := [0, 0, 1, 0, 1, 0]
def r_32 (i : Fin 6) : Nat := r_32_list.getD i.1 0
def q_32_list : List Nat := read_u
def q_32 (i : Fin 6) : Nat := q_32_list.getD i.1 0
theorem j_32_covers_refuted : ¬ ObeliskUnified.Covers r_32 q_32 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_32 q_32).mpr h)

def r_33_list : List Nat := [0, 1, 0, 1, 0, 0]
def r_33 (i : Fin 6) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := read_u
def q_33 (i : Fin 6) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def r_34_list : List Nat := [0, 0, 1, 0, 1, 0]
def r_34 (i : Fin 6) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := read_u
def q_34 (i : Fin 6) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_refuted : ¬ ObeliskUnified.Covers r_34 q_34 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_34 q_34).mpr h)

def r_35_list : List Nat := (ObeliskDictionary.packJointReadings [read_w, read_u] 6)
def r_35 (i : Fin 6) : Nat := r_35_list.getD i.1 0
def q_35_list : List Nat := read_u
def q_35 (i : Fin 6) : Nat := q_35_list.getD i.1 0
theorem j_35_covers_proved : ObeliskUnified.Covers r_35 q_35 := (fibre_iff r_35 q_35).mp (checkFibre_sound rfl)

def r_36_list : List Nat := (ObeliskDictionary.packJointReadings [read_w, read_u] 6)
def r_36 (i : Fin 6) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_36 (i : Fin 6) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_proved : ObeliskUnified.Covers r_36 q_36 := (fibre_iff r_36 q_36).mp (checkFibre_sound rfl)

def fw_37_list : List Nat := read_zero
def fw_37 (i : Fin 6) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [true, true, true, true, true, true]
def fq_37 (i : Fin 6) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_38_list : List Nat := [1, 1, 1, 1, 1, 1]
def r_38 (i : Fin 6) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := read_u
def q_38 (i : Fin 6) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_refuted : ¬ ObeliskUnified.Covers r_38 q_38 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_38 q_38).mpr h)

def r_39_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_39 (i : Fin 6) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 6)
def q_39 (i : Fin 6) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_proved : ObeliskUnified.Covers r_39 q_39 := (fibre_iff r_39 q_39).mp (checkFibre_sound rfl)

def r_40_list : List Nat := [0, 1, 0, 1, 0, 0]
def r_40 (i : Fin 6) : Nat := r_40_list.getD i.1 0
def q_40_list : List Nat := read_u
def q_40 (i : Fin 6) : Nat := q_40_list.getD i.1 0
theorem j_40_covers_refuted : ¬ ObeliskUnified.Covers r_40 q_40 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_40 q_40).mpr h)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_covers_refuted
#print axioms j_15_covers_proved
#print axioms j_16_covers_proved
#print axioms j_17_covers_refuted
#print axioms j_18_covers_proved
#print axioms j_19_covers_refuted
#print axioms j_20_covers_refuted
#print axioms j_21_covers_proved
#print axioms j_22_covers_proved
#print axioms j_23_covers_proved
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_covers_refuted
#print axioms j_30_covers_proved
#print axioms j_31_covers_refuted
#print axioms j_32_covers_refuted
#print axioms j_33_covers_refuted
#print axioms j_34_covers_refuted
#print axioms j_35_covers_proved
#print axioms j_36_covers_proved
#print axioms j_37_force_checked
#print axioms j_38_covers_refuted
#print axioms j_39_covers_proved
#print axioms j_40_covers_refuted
end Cert_Direction
