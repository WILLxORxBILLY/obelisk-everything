import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Parents
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_x : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, true] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_abc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := alg_x
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_abd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abd) = [true, true, true, false] := by decide

def alg_bcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, false, true, true] := by decide

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, true, true, true] := by decide

def case_u : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, alg_bc, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_cd, alg_acd]

def case_v : List (Fin 4 → Bool) := [alg_abc, alg_bc, alg_ab, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_acd, alg_cd, alg_ad, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def case_result : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_abc), (ObeliskDictionary.produceProfile modelD alg_ab alg_bc), (ObeliskDictionary.produceProfile modelD alg_bc alg_ab), (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_acd), (ObeliskDictionary.produceProfile modelD alg_ad alg_cd), (ObeliskDictionary.produceProfile modelD alg_cd alg_ad), (ObeliskDictionary.produceProfile modelD alg_acd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_turned : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_x alg_ab), (ObeliskDictionary.turnProfile modelD alg_x alg_bc), (ObeliskDictionary.turnProfile modelD alg_x alg_abc), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_x alg_ad), (ObeliskDictionary.turnProfile modelD alg_x alg_cd), (ObeliskDictionary.turnProfile modelD alg_x alg_acd)]

def case_space : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_probed : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_z)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_ab)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_ac)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_bc)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_abc)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_ad)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_bd)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_abd)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_cd)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_acd)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.turnProfile modelD alg_abc alg_abcd))]

def case_prepare : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), alg_x]

def case_once : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_ab (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def read_live : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_u)

def read_off : List Nat := (ObeliskDictionary.otherNatLists read_live read_live)

def read_full : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_result), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_result), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_result), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_result)] 8)

def read_arg : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_u), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_u), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_u), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_u)] 8)

def read_mate : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_v), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_v), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_v), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_v)] 8)

def read_family : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_u)

def read_offset : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_u) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_u))

def read_order : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_u)

def read_echo : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_probed)

def read_zed : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_space)

def fw_0_list : List Nat := read_off
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_live
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_off
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_v)
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_off
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_result)
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_off
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_result)
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_off
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_result)
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_off
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_result)
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_off
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_turned) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_v))
def fq_6 (i : Fin 8) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_off
def fw_7 (i : Fin 8) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_turned) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_v))
def fq_7 (i : Fin 8) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_off
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_turned) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_v))
def fq_8 (i : Fin 8) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_off
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_turned) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_v))
def fq_9 (i : Fin 8) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_10_list : List Nat := read_full
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_arg
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := read_full
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_mate
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := read_arg
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_mate
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := read_mate
def r_13 (i : Fin 8) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_arg
def q_13 (i : Fin 8) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def pr_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_family, read_offset, read_order] 8)
def pr_14 (i : Fin 8) : Nat := pr_14_list.getD i.1 0
def pid_14 (i : Fin 8) : Nat := i.1
theorem j_14_perp_checked : ObeliskUnified.Covers pr_14 pid_14 := (fibre_iff pr_14 pid_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_family, read_offset, read_order] 8)
def r_15 (i : Fin 8) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_arg
def q_15 (i : Fin 8) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_family, read_offset] 8)
def r_16 (i : Fin 8) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_arg
def q_16 (i : Fin 8) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := read_full
def r_17 (i : Fin 8) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_family, read_offset] 8)
def q_17 (i : Fin 8) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def ccls_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_order [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_u (ObeliskDictionary.turnProfile modelD alg_x (case_u.getD s (fun (_ : Fin 4) => false)))))])
def ccls_18 (i : Fin 8) : Nat := ccls_18_list.getD i.1 0
def cview_18_list : List Nat := read_order
def cview_18 (i : Fin 8) : Nat := cview_18_list.getD i.1 0
def en_fns_cm_18 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_18 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_u (ObeliskDictionary.turnProfile modelD alg_x (case_u.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_18 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_cm_18.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_18.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_order [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_u (ObeliskDictionary.turnProfile modelD alg_x (case_u.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_18 (i : Fin 8) : Nat := rec_cm_18_list.getD i.1 0
def lab_cm_18_list : List Nat := [0]
def lab_cm_18 (i : Fin 1) : Nat := lab_cm_18_list.getD i.1 0
theorem j_18_compile_checked : ObeliskDictionary.countDistinctNat ccls_18_list = 2 ∧ ObeliskUnified.Covers ccls_18 cview_18 ∧ Reusable mach_cm_18 rec_cm_18 lab_cm_18 :=
  ⟨by decide, ⟨(fibre_iff ccls_18 cview_18).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_19_list : List Nat := read_zed
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_echo (ObeliskDictionary.compareProfileCases modelD alg_x case_space))
def fq_19 (i : Fin 16) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_prepare)
def fw_20 (i : Fin 2) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_prepare)
def fq_20 (i : Fin 2) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_21_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_prepare)
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_prepare)
def fq_21 (i : Fin 2) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_22_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_once)
def fw_22 (i : Fin 4) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_once)
def fq_22 (i : Fin 4) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_x_verified
#print axioms alg_ab_verified
#print axioms alg_bc_verified
#print axioms alg_abc_verified
#print axioms alg_ad_verified
#print axioms alg_cd_verified
#print axioms alg_acd_verified
#print axioms alg_z_verified
#print axioms alg_ac_verified
#print axioms alg_bd_verified
#print axioms alg_abd_verified
#print axioms alg_bcd_verified
#print axioms alg_abcd_verified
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
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
#print axioms j_13_covers_proved
#print axioms j_14_perp_checked
#print axioms j_15_covers_proved
#print axioms j_16_covers_refuted
#print axioms j_17_covers_refuted
#print axioms j_18_compile_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
end Cert_Parents
