import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Child
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, true], [true, true, false, true], [true, true, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [true, false, true, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [true, false, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [false, true, false, true] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def case_pts : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ab, alg_ac, alg_ad, alg_bc, alg_bd, alg_cd]

def read_hot : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_pts)

def read_hb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_pts)

def read_hc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_pts)

def read_hd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_pts)

def read_panel : List Nat := (ObeliskDictionary.packJointReadings [read_hot, read_hb, read_hc, read_hd] 10)

def read_afterB : List Nat := (ObeliskDictionary.otherNatLists read_hot read_hb)

def read_joint : List Nat := (ObeliskDictionary.changeNatLists read_hot read_hb)

def read_quot : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_hot [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))])

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_hot [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))])
def ccls_0 (i : Fin 10) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_hot
def cview_0 (i : Fin 10) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 10) (Fin 4) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 10, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_hot [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_0 (i : Fin 10) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1, 2, 3]
def lab_cm_0 (i : Fin 4) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 10 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_hot [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))])
def ccls_1 (i : Fin 10) : Nat := ccls_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list ≠ 9 := by decide

def en_fns_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))]
def mach_2 : Machine (Fin 10) (Fin 1) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 10, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := read_hot
def rec_2 (i : Fin 10) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0]
def lab_2 (i : Fin 1) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨9, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))]
def mach_3 : Machine (Fin 10) (Fin 4) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 10, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_quot
def rec_3 (i : Fin 10) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0, 1, 2, 3]
def lab_3 (i : Fin 4) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def rw_4_list : List Nat := read_quot
def rw_4 (i : Fin 10) : Nat := rw_4_list.getD i.1 0
def rview_4_list : List Nat := read_hot
def rview_4 (i : Fin 10) : Nat := rview_4_list.getD i.1 0
def rtr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pts (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pts.getD s (fun (_ : Fin 4) => false)))))]
def rstep_4 (s : Fin 10) (a : Fin 4) : Fin 10 := ⟨((rtr_fns_4.getD a.1 (fun x => x)) s.1) % 10, Nat.mod_lt _ (by decide)⟩
theorem j_4_reversible_proved : ObeliskUnified.Covers rw_4 (ObeliskUnified.futureView rstep_4 rview_4) ∧ (∀ act x y, ObeliskUnified.Covers rw_4 (fun h => rw_4 (rstep_4 h act)) ∧ (rw_4 (rstep_4 x act) = rw_4 (rstep_4 y act) → rw_4 x = rw_4 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_4 rview_4 rw_4).mpr (by unfold ObeliskUnified.Covers; decide)

def r_5_list : List Nat := read_hot
def r_5 (i : Fin 10) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_afterB
def q_5 (i : Fin 10) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨9, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def dreads_cols_6 : List (List Nat) := [read_hot]
def dreads_6 (x : Fin 10) (r : Fin 1) : Bool := ((dreads_cols_6.getD r.1 []).getD x.1 0) != 0
def dtgt_6_nat_list : List Nat := read_afterB
def dtgt_6 (i : Fin 10) : Bool := (dtgt_6_nat_list.getD i.1 0) != 0
theorem j_6_derive_refuted : (∀ r : Fin 1, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨9, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨9, by decide⟩ := by decide

def dreads_cols_7 : List (List Nat) := [read_hot, read_hb]
def dreads_7 (x : Fin 10) (r : Fin 2) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := read_afterB
def dtgt_7 (i : Fin 10) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_7_derive_proved : ∀ x : Fin 10, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def fw_8_list : List Nat := read_hot
def fw_8 (i : Fin 10) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_afterB
def fq_8 (i : Fin 10) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def fw_9_list : List Nat := read_hot
def fw_9 (i : Fin 10) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_hb
def fq_9 (i : Fin 10) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 9 fq_9 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 10, fw_9 i ≠ 9) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_9 9 fq_9).mp (by decide)⟩

def fw_10_list : List Nat := read_hot
def fw_10 (i : Fin 10) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_joint
def fq_10 (i : Fin 10) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_joint
def fw_11 (i : Fin 10) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_hot
def fq_11 (i : Fin 10) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def pr_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_hot, read_hb, read_hc, read_hd] 10)
def pr_12 (i : Fin 10) : Nat := pr_12_list.getD i.1 0
def pid_12 (i : Fin 10) : Nat := i.1
theorem j_12_perp_checked : ObeliskUnified.Covers pr_12 pid_12 := (fibre_iff pr_12 pid_12).mp (checkFibre_sound rfl)

def pr_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_hot, read_hb, read_hc] 10)
def pr_13 (i : Fin 10) : Nat := pr_13_list.getD i.1 0
def pid_13 (i : Fin 10) : Nat := i.1
theorem j_13_perp_checked : ¬ ObeliskUnified.Covers pr_13 pid_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨7, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff pr_13 pid_13).mpr h)

#print axioms modelD_valid
#print axioms alg_ab_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_bc_verified
#print axioms alg_bd_verified
#print axioms alg_cd_verified
#print axioms j_0_compile_checked
#print axioms j_1_compile_checked
#print axioms j_2_reuse_refuted
#print axioms j_3_reuse_proved
#print axioms j_4_reversible_proved
#print axioms j_5_covers_refuted
#print axioms j_6_derive_refuted
#print axioms j_7_derive_proved
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_perp_checked
#print axioms j_13_perp_checked
end Cert_Child
