import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Both
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_u : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [false, true, false, true] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, false, true] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_v)
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p alg_p)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_du : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u)
theorem alg_du_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_du) = [false, true, true, true] := by decide

def alg_dv : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v)
theorem alg_dv_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dv) = [true, false, true, true] := by decide

def case_orbit : List (Fin 4 → Bool) := [alg_u, alg_v, alg_du, alg_dv]

def case_afterD : List (Fin 4 → Bool) := [alg_du, alg_dv, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_du), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dv)]

def case_afterP : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p alg_u), (ObeliskDictionary.produceProfile modelD alg_p alg_v), (ObeliskDictionary.produceProfile modelD alg_p alg_du), (ObeliskDictionary.produceProfile modelD alg_p alg_dv)]

def case_parents : List (Fin 4 → Bool) := [alg_u, alg_v]

def case_plain1 : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_u alg_u), (ObeliskDictionary.produceProfile modelD alg_u alg_v)]

def case_plain2 : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_u (ObeliskDictionary.produceProfile modelD alg_u alg_u)), (ObeliskDictionary.produceProfile modelD alg_u (ObeliskDictionary.produceProfile modelD alg_u alg_v))]

def case_delayed1 : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_u alg_du), (ObeliskDictionary.produceProfile modelD alg_u alg_dv)]

def case_delayed2 : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_u (ObeliskDictionary.produceProfile modelD alg_u alg_du)), (ObeliskDictionary.produceProfile modelD alg_u (ObeliskDictionary.produceProfile modelD alg_u alg_dv))]

def case_pool : List (Fin 4 → Bool) := [alg_z, alg_p, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_u, alg_v, alg_du, alg_dv]

def read_always : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_orbit)

def read_both : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_orbit)

def read_phase : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_orbit)

def read_test : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_orbit)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_test read_test)

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_parents)

def read_mark : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_parents)

def read_readP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_pool)

def read_readU : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_pool)

def read_readC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_pool)

def read_classes : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_readP [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))])

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_both
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_always
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_phase, read_test] 4)
def pr_2 (i : Fin 4) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 4) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_always [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))])
def ccls_3 (i : Fin 4) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_always
def cview_3 (i : Fin 4) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_3 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_always [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_3 (i : Fin 4) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0, 1]
def lab_cm_3 (i : Fin 2) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 1 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 (ObeliskDictionary.packJointReadings [read_phase, read_test] 4) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))])
def ccls_4 (i : Fin 4) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_phase, read_test] 4)
def cview_4 (i : Fin 4) : Nat := cview_4_list.getD i.1 0
def en_fns_cm_4 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_4 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 (ObeliskDictionary.packJointReadings [read_phase, read_test] 4) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_orbit.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_orbit (ObeliskDictionary.produceProfile modelD alg_p (case_orbit.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_4 (i : Fin 4) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0, 1]
def lab_cm_4 (i : Fin 2) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 4 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_afterD) read_phase)
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_u case_afterD) read_test)
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_p case_afterD) read_always)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_u case_afterD) (ObeliskDictionary.compareProfileCases modelD alg_u case_afterP))
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_afterD) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_afterP))
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := read_initial
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_mark
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_11_list : List Nat := read_initial
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_plain1)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_initial
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_delayed1)
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_initial
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_p case_plain2) read_mark)
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_initial
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_p case_delayed2) read_mark)
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def ccls_15_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_readP [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false)))))])
def ccls_15 (i : Fin 7) : Nat := ccls_15_list.getD i.1 0
def cview_15_list : List Nat := read_readP
def cview_15 (i : Fin 7) : Nat := cview_15_list.getD i.1 0
def en_fns_cm_15 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_15 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_15 : Machine (Fin 7) (Fin 2) where
  enabled s a := (en_fns_cm_15.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_15.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_cm_15_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_readP [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_15 (i : Fin 7) : Nat := rec_cm_15_list.getD i.1 0
def lab_cm_15_list : List Nat := [0, 1]
def lab_cm_15 (i : Fin 2) : Nat := lab_cm_15_list.getD i.1 0
theorem j_15_compile_checked : ObeliskDictionary.countDistinctNat ccls_15_list = 2 ∧ ObeliskUnified.Covers ccls_15 cview_15 ∧ Reusable mach_cm_15 rec_cm_15 lab_cm_15 :=
  ⟨by decide, ⟨(fibre_iff ccls_15 cview_15).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_16_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_readP [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))])
def ccls_16 (i : Fin 7) : Nat := ccls_16_list.getD i.1 0
def cview_16_list : List Nat := read_readP
def cview_16 (i : Fin 7) : Nat := cview_16_list.getD i.1 0
def en_fns_cm_16 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_16 : Machine (Fin 7) (Fin 3) where
  enabled s a := (en_fns_cm_16.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_16.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_cm_16_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_readP [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_16 (i : Fin 7) : Nat := rec_cm_16_list.getD i.1 0
def lab_cm_16_list : List Nat := [0, 1, 2]
def lab_cm_16 (i : Fin 3) : Nat := lab_cm_16_list.getD i.1 0
theorem j_16_compile_checked : ObeliskDictionary.countDistinctNat ccls_16_list = 4 ∧ ObeliskUnified.Covers ccls_16 cview_16 ∧ Reusable mach_cm_16 rec_cm_16 lab_cm_16 :=
  ⟨by decide, ⟨(fibre_iff ccls_16 cview_16).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_readP, read_readU] 7)
def r_17 (i : Fin 7) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_classes
def q_17 (i : Fin 7) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_proved : ObeliskUnified.Covers r_17 q_17 := (fibre_iff r_17 q_17).mp (checkFibre_sound rfl)

def r_18_list : List Nat := read_classes
def r_18 (i : Fin 7) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_readP, read_readU] 7)
def q_18 (i : Fin 7) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := read_classes
def r_19 (i : Fin 7) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_readC
def q_19 (i : Fin 7) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 7)) (y := (⟨2, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def en_fns_20 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_20 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))]
def mach_20 : Machine (Fin 7) (Fin 3) where
  enabled s a := (en_fns_20.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_20.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_20_list : List Nat := read_readP
def rec_20 (i : Fin 7) : Nat := rec_20_list.getD i.1 0
def lab_20_list : List Nat := [0, 1, 2]
def lab_20 (i : Fin 3) : Nat := lab_20_list.getD i.1 0
theorem j_20_reuse_refuted : ¬ Reusable mach_20 rec_20 lab_20 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ rfl rfl rfl

def en_fns_21 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_21 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_p (case_pool.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pool (ObeliskDictionary.produceProfile modelD alg_u (case_pool.getD s (fun (_ : Fin 4) => false)))))]
def mach_21 : Machine (Fin 7) (Fin 3) where
  enabled s a := (en_fns_21.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_21.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_21_list : List Nat := (ObeliskDictionary.packJointReadings [read_readP, read_readU] 7)
def rec_21 (i : Fin 7) : Nat := rec_21_list.getD i.1 0
def lab_21_list : List Nat := [0, 1, 2]
def lab_21 (i : Fin 3) : Nat := lab_21_list.getD i.1 0
theorem j_21_reuse_proved : Reusable mach_21 rec_21 lab_21 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_p_verified
#print axioms alg_z_verified
#print axioms alg_du_verified
#print axioms alg_dv_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_perp_checked
#print axioms j_3_compile_checked
#print axioms j_4_compile_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_compile_checked
#print axioms j_16_compile_checked
#print axioms j_17_covers_proved
#print axioms j_18_covers_proved
#print axioms j_19_covers_refuted
#print axioms j_20_reuse_refuted
#print axioms j_21_reuse_proved
end Cert_Both
