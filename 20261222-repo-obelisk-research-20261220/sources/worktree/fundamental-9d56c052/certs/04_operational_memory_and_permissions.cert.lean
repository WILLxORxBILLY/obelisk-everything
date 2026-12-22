import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SovereignQuotients
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, false], [false, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q0 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_q0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q0) = [false, false, false, false] := by decide

def alg_q_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_q_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_ab) = [true, true, false, false] := by decide

def case_profiles : List (Fin 4 → Bool) := [alg_q0, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_q_ab]

def case_lines : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨1, 2, by decide⟩, ⟨3, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 3, by decide⟩]

def read_r_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_profiles)

def read_r_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_profiles)

def read_v_both : List Nat := (ObeliskDictionary.changeNatLists read_r_a read_r_b)

def read_q_turn_a : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_q_prod_a : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_r_b [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_touches_c : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_lines)

def read_touches_s : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_lines)

def read_c_and_s : List Nat := (ObeliskDictionary.packJointReadings [read_touches_c, read_touches_s] 5)

def r_0_list : List Nat := read_r_a
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_r_a
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_1 (i : Fin 4) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_v_both
def cview_1 (i : Fin 4) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_1 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_1 (i : Fin 4) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0]
def lab_cm_1 (i : Fin 1) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 3 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_2 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := read_v_both
def rec_2 (i : Fin 4) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0]
def lab_2 (i : Fin 1) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_q_turn_a
def rec_3 (i : Fin 4) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def rw_4_list : List Nat := read_q_prod_a
def rw_4 (i : Fin 4) : Nat := rw_4_list.getD i.1 0
def rview_4_list : List Nat := read_r_b
def rview_4 (i : Fin 4) : Nat := rview_4_list.getD i.1 0
def rtr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_4 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_4_reversible_refuted : ¬ (ObeliskUnified.Covers rw_4 rview_4 ∧ ∀ act x y, rw_4 x = rw_4 y ↔ rw_4 (rstep_4 x act) = rw_4 (rstep_4 y act)) := by
  unfold ObeliskUnified.Covers; decide

def rw_5_list : List Nat := read_q_turn_a
def rw_5 (i : Fin 4) : Nat := rw_5_list.getD i.1 0
def rview_5_list : List Nat := read_v_both
def rview_5 (i : Fin 4) : Nat := rview_5_list.getD i.1 0
def rtr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_5 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_5_reversible_proved : ObeliskUnified.Covers rw_5 (ObeliskUnified.futureView rstep_5 rview_5) ∧ (∀ act x y, ObeliskUnified.Covers rw_5 (fun h => rw_5 (rstep_5 h act)) ∧ (rw_5 (rstep_5 x act) = rw_5 (rstep_5 y act) → rw_5 x = rw_5 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_5 rview_5 rw_5).mpr (by unfold ObeliskUnified.Covers; decide)

def en_fns_6 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_6 : Machine (Fin 5) (Fin 1) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 5, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := read_touches_c
def rec_6 (i : Fin 5) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0]
def lab_6 (i : Fin 1) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_refuted : ¬ Reusable mach_6 rec_6 lab_6 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_7 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_7 : Machine (Fin 5) (Fin 1) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 5, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := read_c_and_s
def rec_7 (i : Fin 5) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0]
def lab_7 (i : Fin 1) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_proved : Reusable mach_7 rec_7 lab_7 := checkReusable_sound rfl

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_r_a, read_r_b] 4)
def pr_8 (i : Fin 4) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 4) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_r_a] 4)
def pr_9 (i : Fin 4) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 4) : Nat := i.1
theorem j_9_perp_checked : ¬ ObeliskUnified.Covers pr_9 pid_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff pr_9 pid_9).mpr h)

def dreads_cols_10 : List (List Nat) := [read_r_a, read_r_b]
def dreads_10 (x : Fin 4) (r : Fin 2) : Bool := ((dreads_cols_10.getD r.1 []).getD x.1 0) != 0
def dtgt_10_nat_list : List Nat := read_v_both
def dtgt_10 (i : Fin 4) : Bool := (dtgt_10_nat_list.getD i.1 0) != 0
def dform_10 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_10_derive_proved : ∀ x : Fin 4, dform_10.eval (dreads_10 x) = dtgt_10 x := by decide

def dreads_cols_11 : List (List Nat) := [read_r_a]
def dreads_11 (x : Fin 4) (r : Fin 1) : Bool := ((dreads_cols_11.getD r.1 []).getD x.1 0) != 0
def dtgt_11_nat_list : List Nat := read_r_b
def dtgt_11 (i : Fin 4) : Bool := (dtgt_11_nat_list.getD i.1 0) != 0
theorem j_11_derive_refuted : (∀ r : Fin 1, dreads_11 ⟨0, by decide⟩ r = dreads_11 ⟨1, by decide⟩ r) ∧ dtgt_11 ⟨0, by decide⟩ ≠ dtgt_11 ⟨1, by decide⟩ := by decide

def fw_12_list : List Nat := read_r_a
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_r_b
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 9 fq_12 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_12 i ≠ 9) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_12 9 fq_12).mp (by decide)⟩

#print axioms modelD_valid
#print axioms alg_q0_verified
#print axioms alg_q_ab_verified
#print axioms j_0_covers_proved
#print axioms j_1_compile_checked
#print axioms j_2_reuse_refuted
#print axioms j_3_reuse_proved
#print axioms j_4_reversible_refuted
#print axioms j_5_reversible_proved
#print axioms j_6_reuse_refuted
#print axioms j_7_reuse_proved
#print axioms j_8_perp_checked
#print axioms j_9_perp_checked
#print axioms j_10_derive_proved
#print axioms j_11_derive_refuted
#print axioms j_12_force_checked
end Cert_SovereignQuotients
