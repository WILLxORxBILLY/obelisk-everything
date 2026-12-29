import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Records
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_dc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_dc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dc) = [false, false, true, true] := by decide

def alg_adc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_adc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_adc) = [false, true, true, true] := by decide

def alg_bdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bdc) = [true, false, true, true] := by decide

def alg_pdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pdc) = [true, true, true, true] := by decide

def alg_m0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0) = [false, true, true, true] := by decide

def alg_m1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc)) (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1) = [true, false, true, true] := by decide

def alg_m2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.produceProfile modelD alg_p alg_pc)) (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m2) = [true, true, true, true] := by decide

def alg_m3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_dc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc)) (ObeliskDictionary.turnProfile modelD alg_dc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m3) = [false, false, true, true] := by decide

def alg_m4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_adc (ObeliskDictionary.produceProfile modelD alg_ad alg_adc)) (ObeliskDictionary.turnProfile modelD alg_adc (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m4) = [false, false, true, true] := by decide

def alg_m5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bdc (ObeliskDictionary.produceProfile modelD alg_bd alg_bdc)) (ObeliskDictionary.turnProfile modelD alg_bdc (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m5) = [false, false, true, true] := by decide

def alg_m6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pdc (ObeliskDictionary.produceProfile modelD alg_pd alg_pdc)) (ObeliskDictionary.turnProfile modelD alg_pdc (ObeliskDictionary.turnProfile modelD alg_pd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_m6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m6) = [false, false, true, true] := by decide

def case_first : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_pd]

def case_sums : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.otherProfile alg_p alg_pc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc), (ObeliskDictionary.otherProfile alg_ad alg_adc), (ObeliskDictionary.otherProfile alg_bd alg_bdc), (ObeliskDictionary.otherProfile alg_pd alg_pdc)]

def case_singles : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_p alg_pc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_ad alg_adc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_bd alg_bdc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_pd alg_pdc) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_updates : List (Fin 4 → Bool) := [alg_m0, alg_m1, alg_m2, alg_m3, alg_m4, alg_m5, alg_m6]

def case_sacrifice : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), alg_m1, alg_m2, alg_m3, alg_m4, alg_m5, alg_m6]

def read_parent : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first)

def read_label : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums)] 7)

def read_plain : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_singles), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_singles), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_singles), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_singles)] 7)

def read_selfBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_updates)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_updates)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_updates)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_parent read_parent)

def read_decoded : List Nat := (ObeliskDictionary.otherNatLists read_selfBit (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_u read_v) (ObeliskDictionary.changeNatLists read_u read_v)))

def read_reduced : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sacrifice), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_sacrifice), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sacrifice), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sacrifice)] 7)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 7) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_selfBit
def fq_0 (i : Fin 7) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_selfBit
def fw_1 (i : Fin 7) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_parent
def fq_1 (i : Fin 7) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_label, read_plain] 7)
def r_2 (i : Fin 7) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_parent
def q_2 (i : Fin 7) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def dreads_cols_3 : List (List Nat) := [read_label, read_plain]
def dreads_3 (x : Fin 7) (r : Fin 2) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_nat_list : List Nat := read_parent
def dtgt_3 (i : Fin 7) : Bool := (dtgt_3_nat_list.getD i.1 0) != 0
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨3, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨3, by decide⟩ := by decide

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_label, read_selfBit, read_u] 7)
def r_4 (i : Fin 7) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_parent
def q_4 (i : Fin 7) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_label, read_selfBit, read_v] 7)
def r_5 (i : Fin 7) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_parent
def q_5 (i : Fin 7) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 7)
def r_6 (i : Fin 7) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_parent
def q_6 (i : Fin 7) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def dreads_cols_7 : List (List Nat) := [read_u, read_v, read_selfBit]
def dreads_7 (x : Fin 7) (r : Fin 3) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := read_parent
def dtgt_7 (i : Fin 7) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))))))
theorem j_7_derive_proved : ∀ x : Fin 7, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 7) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_decoded read_parent)
def fq_8 (i : Fin 7) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_u
def fw_9 (i : Fin 7) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_parent
def fq_9 (i : Fin 7) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_10_list : List Nat := read_v
def fw_10 (i : Fin 7) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_parent
def fq_10 (i : Fin 7) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_label, read_selfBit, read_u, read_v] 7)
def r_11 (i : Fin 7) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_first)
def q_11 (i : Fin 7) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 7)) (y := (⟨5, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := read_reduced
def r_12 (i : Fin 7) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_parent
def q_12 (i : Fin 7) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 7)
def r_13 (i : Fin 7) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_reduced
def q_13 (i : Fin 7) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_label, read_plain, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first)] 7)
def r_14 (i : Fin 7) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_parent
def q_14 (i : Fin 7) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_pd_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_dc_verified
#print axioms alg_adc_verified
#print axioms alg_bdc_verified
#print axioms alg_pdc_verified
#print axioms alg_m0_verified
#print axioms alg_m1_verified
#print axioms alg_m2_verified
#print axioms alg_m3_verified
#print axioms alg_m4_verified
#print axioms alg_m5_verified
#print axioms alg_m6_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
#print axioms j_3_derive_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_derive_proved
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_proved
#print axioms j_14_covers_proved
end Cert_Records
