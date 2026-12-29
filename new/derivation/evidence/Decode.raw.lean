import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Decode
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_ma : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_ma_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ma) = [false, true, true, true] := by decide

def alg_mb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_mb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mb) = [true, false, true, true] := by decide

def alg_mp : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_mp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mp) = [true, true, true, true] := by decide

def alg_ha : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ma)
theorem alg_ha_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ha) = [false, true, false, true] := by decide

def alg_hb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_mb)
theorem alg_hb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hb) = [true, false, false, true] := by decide

def alg_hp : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_mp)
theorem alg_hp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hp) = [true, true, false, true] := by decide

def case_hit : List (Fin 4 → Bool) := [alg_ha, alg_hb, alg_hp]

def case_miss : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ha), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_hb), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_hp)]

def case_left : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p]

def case_right : List (Fin 4 → Bool) := [alg_ac, alg_bc, alg_pc]

def case_uniform : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_exceptOne : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), alg_mb, alg_mp]

def case_exceptTwo : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), alg_mp]

def case_ordered : List (Fin 4 → Bool) := [alg_ma, (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), alg_mb, (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), alg_mp, (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def case_named : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bc, alg_p, alg_pc]

def read_h : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_hit), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_hit), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_hit), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_hit)] 3)

def read_m : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_miss), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_miss), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_miss), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_miss)] 3)

def read_expectedH : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_right), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_right), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_right), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_right)] 3)

def read_expectedM : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_left), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_left), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_left), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_left)] 3)

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_hit)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_hit)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_x read_x)

def read_common : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_uniform), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_uniform), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_uniform), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_uniform)] 3)

def read_outBits : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ordered), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ordered), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ordered), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ordered)] 6)

def read_orderBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_named)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_hit)
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_miss)
def fq_1 (i : Fin 3) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_2_list : List Nat := read_h
def r_2 (i : Fin 3) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_expectedH
def q_2 (i : Fin 3) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_m
def r_3 (i : Fin 3) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_expectedM
def q_3 (i : Fin 3) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 3)
def r_4 (i : Fin 3) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_4 (i : Fin 3) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_x
def r_5 (i : Fin 3) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_5 (i : Fin 3) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := read_y
def r_6 (i : Fin 3) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_6 (i : Fin 3) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := read_common
def r_7 (i : Fin 3) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_7 (i : Fin 3) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_exceptOne), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_exceptOne)] 3)
def r_8 (i : Fin 3) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_8 (i : Fin 3) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_exceptTwo), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_exceptTwo)] 3)
def r_9 (i : Fin 3) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_expectedH, read_expectedM] 3)
def q_9 (i : Fin 3) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := read_outBits
def r_10 (i : Fin 6) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_orderBit
def q_10 (i : Fin 6) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def dreads_mat_11 : List (List Bool) := [[false, true, true, true], [false, true, true, true], [true, false, true, true], [true, false, true, true], [true, true, true, true], [true, true, true, true]]
def dreads_11 (x : Fin 6) (r : Fin 4) : Bool := (dreads_mat_11.getD x.1 []).getD r.1 false
def dtgt_11_nat_list : List Nat := read_orderBit
def dtgt_11 (i : Fin 6) : Bool := (dtgt_11_nat_list.getD i.1 0) != 0
theorem j_11_derive_refuted : (∀ r : Fin 4, dreads_11 ⟨0, by decide⟩ r = dreads_11 ⟨1, by decide⟩ r) ∧ dtgt_11 ⟨0, by decide⟩ ≠ dtgt_11 ⟨1, by decide⟩ := by decide

def fw_12_list : List Nat := (ObeliskDictionary.otherNatLists read_orderBit read_orderBit)
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_orderBit
def fq_12 (i : Fin 6) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_ma_verified
#print axioms alg_mb_verified
#print axioms alg_mp_verified
#print axioms alg_ha_verified
#print axioms alg_hb_verified
#print axioms alg_hp_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_derive_refuted
#print axioms j_12_force_checked
end Cert_Decode
