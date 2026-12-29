import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Outside
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_bs : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_cd)
theorem alg_bs_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bs) = [true, false, true, true] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_asum : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_cd)
theorem alg_asum_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_asum) = [false, true, true, true] := by decide

def case_partner : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bc, alg_bd, alg_bs, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, alg_ad, alg_asum]

def case_made : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD alg_p alg_bc), (ObeliskDictionary.produceProfile modelD alg_p alg_bd), (ObeliskDictionary.produceProfile modelD alg_p alg_bs), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD alg_p alg_ac), (ObeliskDictionary.produceProfile modelD alg_p alg_ad), (ObeliskDictionary.produceProfile modelD alg_p alg_asum)]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_partner)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_partner)

def read_hit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_partner)

def read_j : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_partner)

def read_k : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_partner)

def read_mix : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_cd case_partner)

def read_localBits : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 8)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_hit read_hit)

def read_outside : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_j read_k) (ObeliskDictionary.changeNatLists read_j read_k))

def read_uNext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_made)

def read_vNext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_made)

def read_pNext : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_made)

def read_jNext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_made)

def read_kNext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_made)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_hit
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_hit
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_outside
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_1 i ≠ 0) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_1 0 fq_1).mp (by decide)⟩

def fw_2_list : List Nat := read_hit
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_outside
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_3_list : List Nat := read_u
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_outside
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 4 5) := by decide

def fw_4_list : List Nat := read_u
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_outside
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_5_list : List Nat := read_localBits
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_outside
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def dreads_mat_6 : List (List Bool) := [[true, false], [true, false], [true, false], [true, false], [false, true], [false, true], [false, true], [false, true]]
def dreads_6 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_nat_list : List Nat := read_outside
def dtgt_6 (i : Fin 8) : Bool := (dtgt_6_nat_list.getD i.1 0) != 0
theorem j_6_derive_refuted : (∀ r : Fin 2, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨1, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨1, by decide⟩ := by decide

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_j] 8)
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_outside
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_k] 8)
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_outside
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_mix] 8)
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_outside
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_j, read_k] 8)
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_outside
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def dreads_cols_11 : List (List Nat) := [read_j, read_k]
def dreads_11 (x : Fin 8) (r : Fin 2) : Bool := ((dreads_cols_11.getD r.1 []).getD x.1 0) != 0
def dtgt_11_nat_list : List Nat := read_outside
def dtgt_11 (i : Fin 8) : Bool := (dtgt_11_nat_list.getD i.1 0) != 0
def dform_11 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_11_derive_proved : ∀ x : Fin 8, dform_11.eval (dreads_11 x) = dtgt_11 x := by decide

def fw_12_list : List Nat := read_j
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_outside
def fq_12 (i : Fin 8) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_13_list : List Nat := read_k
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_outside
def fq_13 (i : Fin 8) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_14_list : List Nat := read_mix
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_outside
def fq_14 (i : Fin 8) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_15_list : List Nat := read_hit
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_pNext
def fq_15 (i : Fin 8) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := read_hit
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_u read_uNext)
def fq_16 (i : Fin 8) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := read_hit
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_vNext)
def fq_17 (i : Fin 8) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_18_list : List Nat := read_hit
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_j read_jNext)
def fq_18 (i : Fin 8) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_hit
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_k read_kNext)
def fq_19 (i : Fin 8) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_hit, read_uNext, read_vNext, read_pNext] 8)
def r_20 (i : Fin 8) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_outside
def q_20 (i : Fin 8) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def r_21_list : List Nat := (ObeliskDictionary.packJointReadings [read_jNext, read_kNext] 8)
def r_21 (i : Fin 8) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_outside
def q_21 (i : Fin 8) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def ccls_22_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_localBits [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.produceProfile modelD alg_p (case_partner.getD s (fun (_ : Fin 4) => false)))))])
def ccls_22 (i : Fin 8) : Nat := ccls_22_list.getD i.1 0
def cview_22_list : List Nat := read_localBits
def cview_22 (i : Fin 8) : Nat := cview_22_list.getD i.1 0
def en_fns_cm_22 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_22 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.produceProfile modelD alg_p (case_partner.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_22 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_cm_22.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_22.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_22_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_localBits [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.produceProfile modelD alg_p (case_partner.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_22 (i : Fin 8) : Nat := rec_cm_22_list.getD i.1 0
def lab_cm_22_list : List Nat := [0]
def lab_cm_22 (i : Fin 1) : Nat := lab_cm_22_list.getD i.1 0
theorem j_22_compile_checked : ObeliskDictionary.countDistinctNat ccls_22_list = 2 ∧ ObeliskUnified.Covers ccls_22 cview_22 ∧ Reusable mach_cm_22 rec_cm_22 lab_cm_22 :=
  ⟨by decide, ⟨(fibre_iff ccls_22 cview_22).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_23 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_23 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.produceProfile modelD alg_p (case_partner.getD s (fun (_ : Fin 4) => false)))))]
def mach_23 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_23.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_23.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_23_list : List Nat := read_localBits
def rec_23 (i : Fin 8) : Nat := rec_23_list.getD i.1 0
def lab_23_list : List Nat := [0]
def lab_23 (i : Fin 1) : Nat := lab_23_list.getD i.1 0
theorem j_23_reuse_proved : Reusable mach_23 rec_23 lab_23 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_cd_verified
#print axioms alg_bc_verified
#print axioms alg_bd_verified
#print axioms alg_bs_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_asum_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_derive_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_derive_proved
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_covers_refuted
#print axioms j_21_covers_proved
#print axioms j_22_compile_checked
#print axioms j_23_reuse_proved
end Cert_Outside
