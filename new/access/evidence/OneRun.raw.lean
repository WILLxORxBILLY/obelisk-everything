import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OneRun
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p alg_p)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [true, true, false, true] := by decide

def alg_c0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_c0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c0) = [false, false, false, false] := by decide

def alg_c1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ac)
theorem alg_c1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c1) = [false, false, false, false] := by decide

def alg_c2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ad)
theorem alg_c2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c2) = [false, true, true, true] := by decide

def alg_c3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_acd)
theorem alg_c3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c3) = [false, true, true, false] := by decide

def alg_d0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0) = [false, false, false, false] := by decide

def alg_d1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ac)
theorem alg_d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1) = [false, true, true, true] := by decide

def alg_d2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ad)
theorem alg_d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d2) = [false, false, false, false] := by decide

def alg_d3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_acd)
theorem alg_d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d3) = [false, true, false, true] := by decide

def alg_r0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0) = [true, false, false, true] := by decide

def alg_r1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_ac)
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1) = [true, false, false, false] := by decide

def alg_r2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_ad)
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2) = [false, false, false, false] := by decide

def alg_h0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_h0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h0) = [true, true, false, false] := by decide

def alg_h1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_h1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h1) = [false, false, false, false] := by decide

def alg_h2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ac)
theorem alg_h2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h2) = [true, true, false, true] := by decide

def alg_h3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ad)
theorem alg_h3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h3) = [true, true, true, false] := by decide

def alg_i0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_h0)
theorem alg_i0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i0) = [false, true, false, false] := by decide

def alg_i1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_h1)
theorem alg_i1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i1) = [false, false, false, false] := by decide

def alg_i2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_h2)
theorem alg_i2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i2) = [false, true, false, true] := by decide

def alg_i3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_h3)
theorem alg_i3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i3) = [false, true, true, false] := by decide

def alg_j0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_i0)
theorem alg_j0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j0) = [true, false, false, true] := by decide

def alg_j1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_i1)
theorem alg_j1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j1) = [false, false, false, false] := by decide

def alg_j2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_i2)
theorem alg_j2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j2) = [true, false, false, false] := by decide

def alg_j3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_i3)
theorem alg_j3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j3) = [false, false, false, false] := by decide

def case_square : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, alg_ad, alg_acd]

def case_cFirst : List (Fin 4 → Bool) := [alg_c0, alg_c1, alg_c2, alg_c3]

def case_dFirst : List (Fin 4 → Bool) := [alg_d0, alg_d1, alg_d2, alg_d3]

def case_cd : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c0), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c1), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c2), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c3)]

def case_dc : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_d0), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_d1), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_d2), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_d3)]

def case_closed : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, alg_ad, alg_acd]

def case_three : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_ac, alg_ad]

def case_step1 : List (Fin 4 → Bool) := [alg_r0, alg_r1, alg_r2]

def case_step2 : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_r0), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_r1), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_r2)]

def case_four : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ac, alg_ad]

def case_first : List (Fin 4 → Bool) := [alg_h0, alg_h1, alg_h2, alg_h3]

def case_second : List (Fin 4 → Bool) := [alg_i0, alg_i1, alg_i2, alg_i3]

def case_third : List (Fin 4 → Bool) := [alg_j0, alg_j1, alg_j2, alg_j3]

def case_fourth : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_j0), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_j1), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_j2), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_j3)]

def read_start : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_square)

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_square)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_square)

def read_quiet : List Nat := (ObeliskDictionary.otherNatLists read_x read_x)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_cFirst)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_dFirst)

def read_screen : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_closed)

def read_begin : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_three)

def read_mid : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_step1)

def read_last : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_step2)

def read_keyC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_three)

def read_keyD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_three)

def read_q0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_four)

def read_q1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_first)

def read_q2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_second)

def read_q3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_third)

def read_q4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_fourth)

def read_bMark : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_four)

def read_adMark : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_four)

def read_acMark : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_four)

def fw_0_list : List Nat := read_quiet
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_start
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def pr_1 (i : Fin 4) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 4) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := read_quiet
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_u read_x)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_quiet
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_y)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_start, read_u, (ObeliskDictionary.compareProfileCases modelD alg_p case_cd)] 4)
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_start, read_v, (ObeliskDictionary.compareProfileCases modelD alg_p case_dc)] 4)
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def ccls_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 5 read_screen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false)))))])
def ccls_7 (i : Fin 5) : Nat := ccls_7_list.getD i.1 0
def cview_7_list : List Nat := read_screen
def cview_7 (i : Fin 5) : Nat := cview_7_list.getD i.1 0
def en_fns_cm_7 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_7 : Machine (Fin 5) (Fin 2) where
  enabled s a := (en_fns_cm_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_7.getD a.1 (fun x => x)) s.1) % 5, Nat.mod_lt _ (by decide)⟩
def rec_cm_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 5 read_screen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_closed (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_closed.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_7 (i : Fin 5) : Nat := rec_cm_7_list.getD i.1 0
def lab_cm_7_list : List Nat := [0, 1]
def lab_cm_7 (i : Fin 2) : Nat := lab_cm_7_list.getD i.1 0
theorem j_7_compile_checked : ObeliskDictionary.countDistinctNat ccls_7_list = 5 ∧ ObeliskUnified.Covers ccls_7 cview_7 ∧ Reusable mach_cm_7 rec_cm_7 lab_cm_7 :=
  ⟨by decide, ⟨(fibre_iff ccls_7 cview_7).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_begin, read_mid] 3)
def r_8 (i : Fin 3) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_keyC, read_keyD] 3)
def q_8 (i : Fin 3) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_begin, read_last] 3)
def r_9 (i : Fin 3) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_keyC, read_keyD] 3)
def q_9 (i : Fin 3) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_begin, read_mid, read_last] 3)
def r_10 (i : Fin 3) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_keyC, read_keyD] 3)
def q_10 (i : Fin 3) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def fw_11_list : List Nat := (ObeliskDictionary.otherNatLists read_q0 read_q0)
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_q0
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := read_q0
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_q1
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_q0
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_q2 read_bMark)
def fq_13 (i : Fin 4) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := read_q0
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_q2 read_q3) read_adMark)
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_q0
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_q3 read_q4) read_acMark)
def fq_15 (i : Fin 4) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_q0, read_q1, read_q2, read_q3] 4)
def r_16 (i : Fin 4) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_bMark, read_adMark, read_acMark] 4)
def q_16 (i : Fin 4) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_q0, read_q1, read_q2, read_q3, read_q4] 4)
def r_17 (i : Fin 4) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_bMark, read_adMark, read_acMark] 4)
def q_17 (i : Fin 4) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_proved : ObeliskUnified.Covers r_17 q_17 := (fibre_iff r_17 q_17).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_z_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_acd_verified
#print axioms alg_r_verified
#print axioms alg_c0_verified
#print axioms alg_c1_verified
#print axioms alg_c2_verified
#print axioms alg_c3_verified
#print axioms alg_d0_verified
#print axioms alg_d1_verified
#print axioms alg_d2_verified
#print axioms alg_d3_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms alg_r2_verified
#print axioms alg_h0_verified
#print axioms alg_h1_verified
#print axioms alg_h2_verified
#print axioms alg_h3_verified
#print axioms alg_i0_verified
#print axioms alg_i1_verified
#print axioms alg_i2_verified
#print axioms alg_i3_verified
#print axioms alg_j0_verified
#print axioms alg_j1_verified
#print axioms alg_j2_verified
#print axioms alg_j3_verified
#print axioms j_0_force_checked
#print axioms j_1_perp_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_proved
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_compile_checked
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_covers_refuted
#print axioms j_17_covers_proved
end Cert_OneRun
