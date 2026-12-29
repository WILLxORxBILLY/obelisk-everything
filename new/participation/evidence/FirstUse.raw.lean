import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_FirstUse
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, false, false], [true, false, false, true], [true, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [true, true, true, true] := by decide

def alg_yc : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_yc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yc) = [false, true, true, false] := by decide

def alg_yd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_yd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yd) = [false, true, false, true] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [true, true, true, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [true, true, false, true] := by decide

def alg_rc : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ac)
theorem alg_rc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rc) = [false, true, true, false] := by decide

def alg_rd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ad)
theorem alg_rd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rd) = [false, true, false, true] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [false, false, false, true] := by decide

def case_outputs : List (Fin 4 → Bool) := [alg_yc, alg_yd, alg_q, alg_ac, alg_ad, alg_cd, (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))]

def case_firstOperand : List (Fin 4 → Bool) := [alg_q, alg_q, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_q, alg_q]

def case_end : List (Fin 4 → Bool) := [alg_yc, alg_rc, alg_yd, alg_rd]

def case_start : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def case_middle : List (Fin 4 → Bool) := [alg_ac, alg_ac, alg_ad, alg_ad]

def case_both : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_yc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_yd]

def read_ra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outputs)

def read_rb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outputs)

def read_rcBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outputs)

def read_rdBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outputs)

def read_hasQ : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_outputs)

def read_target : List Nat := (ObeliskDictionary.changeNatLists read_hasQ (ObeliskDictionary.otherNatLists read_rcBit read_rdBit))

def read_oneOfTwo : List Nat := (ObeliskDictionary.changeNatLists read_rb read_target)

def read_wantC : List Nat := (ObeliskDictionary.changeNatLists read_oneOfTwo read_rcBit)

def read_wantD : List Nat := (ObeliskDictionary.changeNatLists read_oneOfTwo read_rdBit)

def read_usedQ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_firstOperand) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD alg_q case_firstOperand) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_firstOperand)))

def read_final : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_end), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_end)] 4)

def read_original : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_start), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_start), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_start), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_start)] 4)

def read_class : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD alg_q case_start), (ObeliskDictionary.compareProfileCases modelD alg_cd case_start), (ObeliskDictionary.compareProfileCases modelD alg_bc case_start)] 4)

def read_one : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_start)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_one read_one)

def read_local : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD alg_q case_both), (ObeliskDictionary.compareProfileCases modelD alg_cd case_both), (ObeliskDictionary.compareProfileCases modelD alg_bc case_both)] 4)

def read_firstA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_both)

def read_firstB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_both)

def read_active : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_both)

def fw_0_list : List Nat := read_oneOfTwo
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_usedQ
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_usedQ
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_oneOfTwo
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 6 0) := by decide

def fw_2_list : List Nat := read_wantC
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_wantD
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_wantD
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_wantC
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_4_list : List Nat := read_oneOfTwo
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_wantC read_wantD)
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_oneOfTwo
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_wantC
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_one
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_start)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_start)
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_middle)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_middle)
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_end)
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_12_list : List Nat := read_original
def r_12 (i : Fin 4) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_final
def q_12 (i : Fin 4) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := read_final
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_original
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def r_14_list : List Nat := read_class
def r_14 (i : Fin 4) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_final
def q_14 (i : Fin 4) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def fw_15_list : List Nat := read_active
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstA read_firstB)
def fq_15 (i : Fin 4) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_16_list : List Nat := read_local
def r_16 (i : Fin 4) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_firstA
def q_16 (i : Fin 4) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := read_local
def r_17 (i : Fin 4) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_firstB
def q_17 (i : Fin 4) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_local, read_firstA] 4)
def r_18 (i : Fin 4) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_firstA, read_firstB] 4)
def q_18 (i : Fin 4) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def ccls_19_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))])
def ccls_19 (i : Fin 4) : Nat := ccls_19_list.getD i.1 0
def cview_19_list : List Nat := read_local
def cview_19 (i : Fin 4) : Nat := cview_19_list.getD i.1 0
def en_fns_cm_19 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_19 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_19 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_19.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_19.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_19_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_19 (i : Fin 4) : Nat := rec_cm_19_list.getD i.1 0
def lab_cm_19_list : List Nat := [0, 1]
def lab_cm_19 (i : Fin 2) : Nat := lab_cm_19_list.getD i.1 0
theorem j_19_compile_checked : ObeliskDictionary.countDistinctNat ccls_19_list = 2 ∧ ObeliskUnified.Covers ccls_19 cview_19 ∧ Reusable mach_cm_19 rec_cm_19 lab_cm_19 :=
  ⟨by decide, ⟨(fibre_iff ccls_19 cview_19).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_20_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 (ObeliskDictionary.packJointReadings [read_local, read_firstA] 4) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))])
def ccls_20 (i : Fin 4) : Nat := ccls_20_list.getD i.1 0
def cview_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_local, read_firstA] 4)
def cview_20 (i : Fin 4) : Nat := cview_20_list.getD i.1 0
def en_fns_cm_20 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_20 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_20 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_20.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_20.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_20_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 (ObeliskDictionary.packJointReadings [read_local, read_firstA] 4) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.turnProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_both (ObeliskDictionary.produceProfile modelD alg_q (case_both.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_20 (i : Fin 4) : Nat := rec_cm_20_list.getD i.1 0
def lab_cm_20_list : List Nat := [0, 1]
def lab_cm_20 (i : Fin 2) : Nat := lab_cm_20_list.getD i.1 0
theorem j_20_compile_checked : ObeliskDictionary.countDistinctNat ccls_20_list = 4 ∧ ObeliskUnified.Covers ccls_20 cview_20 ∧ Reusable mach_cm_20 rec_cm_20 lab_cm_20 :=
  ⟨by decide, ⟨(fibre_iff ccls_20 cview_20).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_q_verified
#print axioms alg_yc_verified
#print axioms alg_yd_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_rc_verified
#print axioms alg_rd_verified
#print axioms alg_cd_verified
#print axioms alg_bc_verified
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
#print axioms j_12_covers_proved
#print axioms j_13_covers_proved
#print axioms j_14_covers_proved
#print axioms j_15_force_checked
#print axioms j_16_covers_refuted
#print axioms j_17_covers_refuted
#print axioms j_18_covers_proved
#print axioms j_19_compile_checked
#print axioms j_20_compile_checked
end Cert_FirstUse
