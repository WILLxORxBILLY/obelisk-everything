import ForceDictionary
set_option autoImplicit false
namespace Cert_When
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true, true, true, false, false, false], [true, false, true, true, true, false, false, true, true, false], [true, true, false, true, false, true, false, true, false, true], [true, true, true, false, false, false, true, false, true, true], [true, true, false, false, false, true, true, true, true, false], [true, false, true, false, true, false, true, true, false, true], [true, false, false, true, true, true, false, false, true, true], [false, true, true, false, true, true, false, false, true, true], [false, true, false, true, true, false, true, true, false, true], [false, false, true, true, false, true, true, true, true, false]]
def modelD (i j : Fin 10) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_lines : List (Fin 10 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))]

def case_after : List (Fin 10 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))]

def case_composed_to : List (Fin 10 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))]

def read_is_other : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_lines)

def read_d_ac : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_lines))

def read_d_bc : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_lines))

def read_d_cd : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_lines))

def read_d_ce : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_lines))

theorem j_0_compose_checked : (ObeliskDictionary.mkLine 10 10).isSome = false := by decide

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 11 12).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 11 13).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 11 14).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 10 12).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

def cp_5 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_5 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_5 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_5_compose_checked : (ObeliskDictionary.mkLine 10 13).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_5 cr_5 * (Obelisk.ExteriorField.form ⟨cp_5, cq_5⟩ w * Obelisk.ExteriorField.form ⟨cq_5, cr_5⟩ w) = Obelisk.SharedPorts.cross ⟨cp_5, cq_5⟩ ⟨cq_5, cr_5⟩ w * Obelisk.ExteriorField.form ⟨cp_5, cr_5⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_5 cq_5 cr_5⟩

def cp_6 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_6 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_6 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
theorem j_6_compose_checked : (ObeliskDictionary.mkLine 10 14).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_6 cr_6 * (Obelisk.ExteriorField.form ⟨cp_6, cq_6⟩ w * Obelisk.ExteriorField.form ⟨cq_6, cr_6⟩ w) = Obelisk.SharedPorts.cross ⟨cp_6, cq_6⟩ ⟨cq_6, cr_6⟩ w * Obelisk.ExteriorField.form ⟨cp_6, cr_6⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_6 cq_6 cr_6⟩

theorem j_7_compose_checked : (11 : Nat) ≠ 12 := by decide

theorem j_8_compose_checked : (11 : Nat) ≠ 12 := by decide

theorem j_9_compose_checked : (11 : Nat) ≠ 13 := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 10) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 10) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_is_other
def fw_11 (i : Fin 10) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_d_ac
def fq_11 (i : Fin 10) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_is_other
def fw_12 (i : Fin 10) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_d_bc
def fq_12 (i : Fin 10) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_is_other
def fw_13 (i : Fin 10) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_d_cd
def fq_13 (i : Fin 10) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_is_other
def fw_14 (i : Fin 10) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_d_ce
def fq_14 (i : Fin 10) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_d_ac, read_d_bc, read_d_cd, read_d_ce] 10)
def r_15 (i : Fin 10) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_is_other
def q_15 (i : Fin 10) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 10) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_composed_to))
def fq_16 (i : Fin 10) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 10) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_composed_to))
def fq_17 (i : Fin 10) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 10) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) case_composed_to))
def fq_18 (i : Fin 10) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 10) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_composed_to))
def fq_19 (i : Fin 10) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 10) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_composed_to))
def fq_20 (i : Fin 10) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 10) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_composed_to))
def fq_21 (i : Fin 10) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 10) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) case_composed_to))
def fq_22 (i : Fin 10) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 10) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_composed_to))
def fq_23 (i : Fin 10) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 10) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_composed_to))
def fq_24 (i : Fin 10) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 10) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) case_after) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) case_composed_to))
def fq_25 (i : Fin 10) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_compose_checked
#print axioms j_6_compose_checked
#print axioms j_7_compose_checked
#print axioms j_8_compose_checked
#print axioms j_9_compose_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_covers_proved
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
end Cert_When
