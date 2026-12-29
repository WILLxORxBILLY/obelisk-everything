import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OrbitProbe
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_x : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_xd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_xd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xd) = [true, true, true, false] := by decide

def alg_ua : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_ua_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ua) = [true, false, false, true] := by decide

def alg_ub : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))
theorem alg_ub_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ub) = [false, true, false, false] := by decide

def alg_ux : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x)))
theorem alg_ux_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ux) = [true, true, false, true] := by decide

def alg_va : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ua)))
theorem alg_va_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_va) = [false, true, false, true] := by decide

def alg_vb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ub)))
theorem alg_vb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vb) = [true, false, false, true] := by decide

def alg_vx : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ux)))
theorem alg_vx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vx) = [true, true, false, false] := by decide

def alg_wa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_va)))
theorem alg_wa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wa) = [true, false, false, false] := by decide

def alg_wb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_vb)))
theorem alg_wb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wb) = [false, true, false, true] := by decide

def alg_ra : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_wa)))
theorem alg_ra_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ra) = [false, true, false, false] := by decide

def alg_rb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_wb)))
theorem alg_rb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rb) = [true, false, false, false] := by decide

def case_start : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def case_step1 : List (Fin 4 → Bool) := [alg_ua, alg_ub]

def case_step2 : List (Fin 4 → Bool) := [alg_va, alg_vb]

def case_step3 : List (Fin 4 → Bool) := [alg_wa, alg_wb]

def case_step4 : List (Fin 4 → Bool) := [alg_ra, alg_rb]

def case_orbit : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ua, alg_va, alg_wa, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ub, alg_vb, alg_wb, alg_x, alg_ux]

def case_xs : List (Fin 4 → Bool) := [alg_x, alg_ux, alg_vx]

def case_lifts : List (Fin 4 → Bool) := [alg_ad, alg_xd]

def case_changes : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ad)))), (ObeliskDictionary.otherProfile alg_xd (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_xd))))]

def read_tag : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_start)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_tag read_tag)

def read_silent : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_orbit)

def read_nilbit : List Nat := (ObeliskDictionary.otherNatLists read_silent read_silent)

def read_xx : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_xs)

def read_ex : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_start)

def read_ox : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_ux case_start)

def read_isB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_start)

def read_s1 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_tag (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_step1)) (ObeliskDictionary.changeNatLists read_isB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_step1)))

def read_s2 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_tag (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_step2)) (ObeliskDictionary.changeNatLists read_isB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_step2)))

def read_s3 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_tag (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_step3)) (ObeliskDictionary.changeNatLists read_isB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_step3)))

def read_s4 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_tag (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_step4)) (ObeliskDictionary.changeNatLists read_isB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_step4)))

def read_before : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_start)

def read_after : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_step1)

def read_half : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_tag (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_lifts)) (ObeliskDictionary.changeNatLists read_isB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_lifts)))

def fw_0_list : List Nat := read_nilbit
def fw_0 (i : Fin 10) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_silent
def fq_0 (i : Fin 10) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := (ObeliskDictionary.otherNatLists read_xx read_xx)
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_xx
def fq_1 (i : Fin 3) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_ex
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_ox
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_step1)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_step2)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_step3)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_step4)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_s1
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_s2
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_s3
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_s4
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_s1, read_s2, read_s3, read_s4, read_ex, read_ox] 2)
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_tag
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := read_before
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_tag
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := read_after
def r_14 (i : Fin 2) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_tag
def q_14 (i : Fin 2) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_tag read_after)
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_changes) read_tag)
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_changes) read_isB)
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_zero
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_changes)
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_zero
def fw_19 (i : Fin 2) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_changes)
def fq_19 (i : Fin 2) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_zero
def fw_20 (i : Fin 2) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_lifts)
def fq_20 (i : Fin 2) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_21_list : List Nat := read_zero
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_half read_after)
def fq_21 (i : Fin 2) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_22_list : List Nat := read_half
def r_22 (i : Fin 2) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := read_tag
def q_22 (i : Fin 2) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_x_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_xd_verified
#print axioms alg_ua_verified
#print axioms alg_ub_verified
#print axioms alg_ux_verified
#print axioms alg_va_verified
#print axioms alg_vb_verified
#print axioms alg_vx_verified
#print axioms alg_wa_verified
#print axioms alg_wb_verified
#print axioms alg_ra_verified
#print axioms alg_rb_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_covers_proved
end Cert_OrbitProbe
