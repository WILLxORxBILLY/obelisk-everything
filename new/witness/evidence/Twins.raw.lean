import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Twins
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_y : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_y) = [true, true, false, true] := by decide

def alg_start : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_p)
theorem alg_start_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_start) = [false, true, false, false] := by decide

def alg_middle : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_start)
theorem alg_middle_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_middle) = [true, false, false, false] := by decide

def alg_endA : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_middle)
theorem alg_endA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_endA) = [false, true, false, false] := by decide

def alg_endB : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_y alg_middle)
theorem alg_endB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_endB) = [false, true, false, true] := by decide

def alg_gapA : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_start alg_endA)
theorem alg_gapA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gapA) = [false, false, false, false] := by decide

def alg_gapB : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_start alg_endB)
theorem alg_gapB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gapB) = [false, false, false, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def case_label : List (Fin 4 → Bool) := [alg_p, alg_y]

def case_finish : List (Fin 4 → Bool) := [alg_endA, alg_endB]

def case_gaps : List (Fin 4 → Bool) := [alg_gapA, alg_gapB]

def case_begin : List (Fin 4 → Bool) := [alg_start, alg_start]

def case_born : List (Fin 4 → Bool) := [alg_p, alg_p]

def case_cross : List (Fin 4 → Bool) := [alg_middle, alg_middle]

def case_space : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bc, alg_p, alg_y]

def case_later : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p alg_z)), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p alg_ac)), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p alg_bc)), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p alg_p)), (ObeliskDictionary.turnProfile modelD alg_y (ObeliskDictionary.turnProfile modelD alg_p alg_y))]

def read_seedA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_label)

def read_seedB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_label)

def read_seedPair : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_cross)

def read_startHit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_born)

def read_secondHit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_begin)

def read_thirdHit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_middle case_label)

def read_finalA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_finish)

def read_finalB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_finish)

def read_finalT : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_y case_finish)

def read_finalP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_finish)

def read_remembered : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_start case_finish)

def read_quietA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_gaps)

def read_quietB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_gaps)

def read_quietT : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_y case_gaps)

def read_quietP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_gaps)

def read_internalBits : List Nat := (ObeliskDictionary.packJointReadings [read_seedA, read_seedB, read_secondHit, read_thirdHit, read_finalA, read_finalB, read_finalT, read_finalP, read_remembered, read_quietA, read_quietB, read_quietP, read_quietT] 2)

def read_reveal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_gaps)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_reveal read_reveal)

def read_old : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_space), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_space), (ObeliskDictionary.compareProfileCases modelD alg_y case_space)] 8)

def read_extra : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_space), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_space), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_space)] 8)

def read_moved : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_space) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_later))

def read_acted : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_space)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_seedA
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_seedB
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_seedPair
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_startHit
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_secondHit
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_thirdHit
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_remembered
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_quietA
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_quietB
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_quietT
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_quietP
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_quietT
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_reveal
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_12_list : List Nat := read_internalBits
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_reveal
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def dreads_mat_13 : List (List Bool) := [[true, true, true, true, false, true, true, true, false, false, false, false, false], [true, true, true, true, false, true, true, true, false, false, false, false, false]]
def dreads_13 (x : Fin 2) (r : Fin 13) : Bool := (dreads_mat_13.getD x.1 []).getD r.1 false
def dtgt_13_nat_list : List Nat := read_reveal
def dtgt_13 (i : Fin 2) : Bool := (dtgt_13_nat_list.getD i.1 0) != 0
theorem j_13_derive_refuted : (∀ r : Fin 13, dreads_13 ⟨0, by decide⟩ r = dreads_13 ⟨1, by decide⟩ r) ∧ dtgt_13 ⟨0, by decide⟩ ≠ dtgt_13 ⟨1, by decide⟩ := by decide

def r_14_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_finish)
def r_14 (i : Fin 2) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_reveal
def q_14 (i : Fin 2) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def dreads_cols_15 : List (List Nat) := [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_finish)]
def dreads_15 (x : Fin 2) (r : Fin 1) : Bool := ((dreads_cols_15.getD r.1 []).getD x.1 0) != 0
def dtgt_15_nat_list : List Nat := read_reveal
def dtgt_15 (i : Fin 2) : Bool := (dtgt_15_nat_list.getD i.1 0) != 0
def dform_15 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_15_derive_proved : ∀ x : Fin 2, dform_15.eval (dreads_15 x) = dtgt_15 x := by decide

def en_fns_16 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_16 : Machine (Fin 8) (Fin 6) where
  enabled s a := (en_fns_16.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_16.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_16_list : List Nat := read_old
def rec_16 (i : Fin 8) : Nat := rec_16_list.getD i.1 0
def lab_16_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_16 (i : Fin 6) : Nat := lab_16_list.getD i.1 0
theorem j_16_reuse_proved : Reusable mach_16 rec_16 lab_16 := checkReusable_sound rfl

def ccls_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_old [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))])
def ccls_17 (i : Fin 8) : Nat := ccls_17_list.getD i.1 0
def cview_17_list : List Nat := read_old
def cview_17 (i : Fin 8) : Nat := cview_17_list.getD i.1 0
def en_fns_cm_17 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_17 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_17 : Machine (Fin 8) (Fin 6) where
  enabled s a := (en_fns_cm_17.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_17.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_old [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_17 (i : Fin 8) : Nat := rec_cm_17_list.getD i.1 0
def lab_cm_17_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_cm_17 (i : Fin 6) : Nat := lab_cm_17_list.getD i.1 0
theorem j_17_compile_checked : ObeliskDictionary.countDistinctNat ccls_17_list = 4 ∧ ObeliskUnified.Covers ccls_17 cview_17 ∧ Reusable mach_cm_17 rec_cm_17 lab_cm_17 :=
  ⟨by decide, ⟨(fibre_iff ccls_17 cview_17).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_extra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))])
def ccls_18 (i : Fin 8) : Nat := ccls_18_list.getD i.1 0
def cview_18_list : List Nat := read_extra
def cview_18 (i : Fin 8) : Nat := cview_18_list.getD i.1 0
def en_fns_cm_18 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_18 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_18 : Machine (Fin 8) (Fin 6) where
  enabled s a := (en_fns_cm_18.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_18.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_extra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.turnProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_p (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD alg_y (case_space.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_18 (i : Fin 8) : Nat := rec_cm_18_list.getD i.1 0
def lab_cm_18_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_cm_18 (i : Fin 6) : Nat := lab_cm_18_list.getD i.1 0
theorem j_18_compile_checked : ObeliskDictionary.countDistinctNat ccls_18_list = 8 ∧ ObeliskUnified.Covers ccls_18 cview_18 ∧ Reusable mach_cm_18 rec_cm_18 lab_cm_18 :=
  ⟨by decide, ⟨(fibre_iff ccls_18 cview_18).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_19_list : List Nat := read_old
def r_19 (i : Fin 8) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_space)
def q_19 (i : Fin 8) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def fw_20_list : List Nat := read_acted
def fw_20 (i : Fin 8) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := read_moved
def fq_20 (i : Fin 8) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_acted
def fw_21 (i : Fin 8) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := read_moved
def fq_21 (i : Fin 8) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_22_list : List Nat := read_acted
def fw_22 (i : Fin 8) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_space) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_later))
def fq_22 (i : Fin 8) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_23_list : List Nat := read_acted
def fw_23 (i : Fin 8) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_space) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_later))
def fq_23 (i : Fin 8) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_y_verified
#print axioms alg_start_verified
#print axioms alg_middle_verified
#print axioms alg_endA_verified
#print axioms alg_endB_verified
#print axioms alg_gapA_verified
#print axioms alg_gapB_verified
#print axioms alg_z_verified
#print axioms alg_ac_verified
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
#print axioms j_12_covers_refuted
#print axioms j_13_derive_refuted
#print axioms j_14_covers_proved
#print axioms j_15_derive_proved
#print axioms j_16_reuse_proved
#print axioms j_17_compile_checked
#print axioms j_18_compile_checked
#print axioms j_19_covers_refuted
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
end Cert_Twins
