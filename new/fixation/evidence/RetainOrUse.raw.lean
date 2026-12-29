import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_RetainOrUse
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_qa : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_qa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qa) = [true, false] := by decide

def alg_qb : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_qb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qb) = [false, true] := by decide

def case_last : List (Fin 2 → Bool) := [alg_qb, alg_qa, alg_qb, alg_qa]

def case_inputRole : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_next : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_targets : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_step : List (Fin 2 → Bool) := [alg_qa, alg_qb]

def case_twice : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p alg_qa), (ObeliskDictionary.produceProfile modelD alg_p alg_qb)]

def read_live : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_last)

def read_hit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_inputRole)

def read_visible : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_next)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_live read_live)

def read_oldTag : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_last)

def read_usedTag : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_inputRole)

def read_newTag : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_next)

def read_changed : List Nat := (ObeliskDictionary.otherNatLists read_oldTag read_newTag)

def read_differentInput : List Nat := (ObeliskDictionary.otherNatLists read_oldTag read_usedTag)

def read_atStart : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_targets)

def read_local : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_targets)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_live
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_hit
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_visible
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_usedTag read_newTag)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_differentInput
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_changed
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_5_list : List Nat := read_differentInput
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_changed
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_live
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_changed
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_live, read_hit, read_visible] 4)
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_changed
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_live, read_hit, read_visible, read_changed] 4)
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_oldTag
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_live, read_hit, read_visible, read_changed] 4)
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_newTag
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_oldTag, read_changed] 4)
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_newTag
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_newTag, read_changed] 4)
def r_11 (i : Fin 4) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_oldTag
def q_11 (i : Fin 4) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))])
def ccls_12 (i : Fin 2) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_local
def cview_12 (i : Fin 2) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_12 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_12 (i : Fin 2) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0, 1]
def lab_cm_12 (i : Fin 2) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 1 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_atStart [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))])
def ccls_13 (i : Fin 2) : Nat := ccls_13_list.getD i.1 0
def cview_13_list : List Nat := read_atStart
def cview_13 (i : Fin 2) : Nat := cview_13_list.getD i.1 0
def en_fns_cm_13 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_13 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_13.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_atStart [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.produceProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_targets (ObeliskDictionary.turnProfile modelD alg_p (case_targets.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_13 (i : Fin 2) : Nat := rec_cm_13_list.getD i.1 0
def lab_cm_13_list : List Nat := [0, 1]
def lab_cm_13 (i : Fin 2) : Nat := lab_cm_13_list.getD i.1 0
theorem j_13_compile_checked : ObeliskDictionary.countDistinctNat ccls_13_list = 2 ∧ ObeliskUnified.Covers ccls_13 cview_13 ∧ Reusable mach_cm_13 rec_cm_13 lab_cm_13 :=
  ⟨by decide, ⟨(fibre_iff ccls_13 cview_13).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_14_list : List Nat := read_local
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_atStart (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_step))
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := read_local
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_atStart (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_twice))
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_local
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_twice)
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := read_local
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_step) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_twice))
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_qa_verified
#print axioms alg_qb_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_covers_proved
#print axioms j_12_compile_checked
#print axioms j_13_compile_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
end Cert_RetainOrUse
