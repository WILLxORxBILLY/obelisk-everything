import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Panel
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_q)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, true] := by decide

def alg_zero : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_qd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_qd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qd) = [false, true, true, true] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_sb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_sb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sb) = [true, false, false, false] := by decide

def alg_sd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_sd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sd) = [false, false, true, true] := by decide

def alg_sbd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z alg_bd)
theorem alg_sbd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sbd) = [true, false, true, true] := by decide

def alg_tb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))
theorem alg_tb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_tb) = [true, false, false, true] := by decide

def alg_td : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_td_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_td) = [false, true, true, true] := by decide

def alg_tbd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bd))
theorem alg_tbd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_tbd) = [true, true, true, false] := by decide

def case_localSpace : List (Fin 4 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_q, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_cd, alg_qd]

def case_before : List (Fin 4 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bd, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def case_afterA : List (Fin 4 → Bool) := [alg_zero, alg_sd, alg_sbd, alg_sb]

def case_afterC : List (Fin 4 → Bool) := [alg_zero, alg_td, alg_tbd, alg_tb]

def read_own : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_localSpace), (ObeliskDictionary.compareProfileCases modelD alg_q case_localSpace), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_localSpace)] 8)

def read_common : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_localSpace)

def read_l : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_before)

def read_h : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_before)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_l read_l)

def read_rowD : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_afterA) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_afterC))

def read_rowBD : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_bd case_afterA) (ObeliskDictionary.compareProfileCases modelD alg_bd case_afterC))

def read_rowB : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_afterA) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_afterC))

def en_fns_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))]
def mach_0 : Machine (Fin 8) (Fin 4) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_own
def rec_0 (i : Fin 8) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0, 1, 2, 3]
def lab_0 (i : Fin 4) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_proved : Reusable mach_0 rec_0 lab_0 := checkReusable_sound rfl

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_own [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))])
def ccls_1 (i : Fin 8) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_own
def cview_1 (i : Fin 8) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_1 : Machine (Fin 8) (Fin 4) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_own [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_1 (i : Fin 8) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0, 1, 2, 3]
def lab_cm_1 (i : Fin 4) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 4 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_2_list : List Nat := read_own
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_common
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 (ObeliskDictionary.packJointReadings [read_own, read_common] 8) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))])
def ccls_3 (i : Fin 8) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_own, read_common] 8)
def cview_3 (i : Fin 8) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_3 : Machine (Fin 8) (Fin 4) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 (ObeliskDictionary.packJointReadings [read_own, read_common] 8) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD alg_q (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_localSpace (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_localSpace.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_3 (i : Fin 8) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0, 1, 2, 3]
def lab_cm_3 (i : Fin 4) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 8 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_4_list : List Nat := read_nilBit
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l read_rowD)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_nilBit
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_h read_rowBD)
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_nilBit
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_l read_h) read_rowB)
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_rowB
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_before)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_8_list : List Nat := read_rowB
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_before)
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := read_rowB
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_rowD
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_rowB, read_rowD] 4)
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_l, read_h] 4)
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def dreads_cols_11 : List (List Nat) := [read_rowB, read_rowD]
def dreads_11 (x : Fin 4) (r : Fin 2) : Bool := ((dreads_cols_11.getD r.1 []).getD x.1 0) != 0
def dtgt_11_nat_list : List Nat := read_h
def dtgt_11 (i : Fin 4) : Bool := (dtgt_11_nat_list.getD i.1 0) != 0
def dform_11 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_11_derive_proved : ∀ x : Fin 4, dform_11.eval (dreads_11 x) = dtgt_11 x := by decide

#print axioms modelD_valid
#print axioms alg_q_verified
#print axioms alg_z_verified
#print axioms alg_zero_verified
#print axioms alg_ad_verified
#print axioms alg_cd_verified
#print axioms alg_qd_verified
#print axioms alg_bd_verified
#print axioms alg_sb_verified
#print axioms alg_sd_verified
#print axioms alg_sbd_verified
#print axioms alg_tb_verified
#print axioms alg_td_verified
#print axioms alg_tbd_verified
#print axioms j_0_reuse_proved
#print axioms j_1_compile_checked
#print axioms j_2_covers_refuted
#print axioms j_3_compile_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_derive_proved
end Cert_Panel
