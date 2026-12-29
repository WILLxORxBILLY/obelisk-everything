import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Selecting
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def case_parents : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_returned : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_moved : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_all : List (Fin 2 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_left : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_right : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_second : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p))]

def read_target : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_parents)

def read_self : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_parents)

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_parents)

def read_view : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_all)

def read_aa : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_left)

def read_bb : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_right)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_self
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_self
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_target
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_2_list : List Nat := read_self
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_returned)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_3_list : List Nat := read_self
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_returned) read_target)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_self
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_moved) read_target)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_self
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_returned)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_self
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_moved)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def ccls_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_self [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))])
def ccls_7 (i : Fin 2) : Nat := ccls_7_list.getD i.1 0
def cview_7_list : List Nat := read_self
def cview_7 (i : Fin 2) : Nat := cview_7_list.getD i.1 0
def en_fns_cm_7 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_7 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_7.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_self [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_7 (i : Fin 2) : Nat := rec_cm_7_list.getD i.1 0
def lab_cm_7_list : List Nat := [0, 1]
def lab_cm_7 (i : Fin 2) : Nat := lab_cm_7_list.getD i.1 0
theorem j_7_compile_checked : ObeliskDictionary.countDistinctNat ccls_7_list = 1 ∧ ObeliskUnified.Covers ccls_7 cview_7 ∧ Reusable mach_cm_7 rec_cm_7 lab_cm_7 :=
  ⟨by decide, ⟨(fibre_iff ccls_7 cview_7).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_target [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))])
def ccls_8 (i : Fin 2) : Nat := ccls_8_list.getD i.1 0
def cview_8_list : List Nat := read_target
def cview_8 (i : Fin 2) : Nat := cview_8_list.getD i.1 0
def en_fns_cm_8 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_8 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_8.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_8.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_target [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_8 (i : Fin 2) : Nat := rec_cm_8_list.getD i.1 0
def lab_cm_8_list : List Nat := [0, 1]
def lab_cm_8 (i : Fin 2) : Nat := lab_cm_8_list.getD i.1 0
theorem j_8_compile_checked : ObeliskDictionary.countDistinctNat ccls_8_list = 2 ∧ ObeliskUnified.Covers ccls_8 cview_8 ∧ Reusable mach_cm_8 rec_cm_8 lab_cm_8 :=
  ⟨by decide, ⟨(fibre_iff ccls_8 cview_8).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_self [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.turnProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_parents (ObeliskDictionary.produceProfile modelD alg_p (case_parents.getD s (fun (_ : Fin 2) => false)))))])
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_target
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def ccls_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_10 (i : Fin 4) : Nat := ccls_10_list.getD i.1 0
def cview_10_list : List Nat := read_view
def cview_10 (i : Fin 4) : Nat := cview_10_list.getD i.1 0
def en_fns_cm_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_10 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_10.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_10 (i : Fin 4) : Nat := rec_cm_10_list.getD i.1 0
def lab_cm_10_list : List Nat := [0, 1]
def lab_cm_10 (i : Fin 2) : Nat := lab_cm_10_list.getD i.1 0
theorem j_10_compile_checked : ObeliskDictionary.countDistinctNat ccls_10_list = 2 ∧ ObeliskUnified.Covers ccls_10 cview_10 ∧ Reusable mach_cm_10 rec_cm_10 lab_cm_10 :=
  ⟨by decide, ⟨(fibre_iff ccls_10 cview_10).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_11 (i : Fin 4) : Nat := ccls_11_list.getD i.1 0
def cview_11_list : List Nat := read_view
def cview_11 (i : Fin 4) : Nat := cview_11_list.getD i.1 0
def en_fns_cm_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_11 : Machine (Fin 4) (Fin 4) where
  enabled s a := (en_fns_cm_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_11.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_z (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_11 (i : Fin 4) : Nat := rec_cm_11_list.getD i.1 0
def lab_cm_11_list : List Nat := [0, 1, 2, 3]
def lab_cm_11 (i : Fin 4) : Nat := lab_cm_11_list.getD i.1 0
theorem j_11_compile_checked : ObeliskDictionary.countDistinctNat ccls_11_list = 2 ∧ ObeliskUnified.Covers ccls_11 cview_11 ∧ Reusable mach_cm_11 rec_cm_11 lab_cm_11 :=
  ⟨by decide, ⟨(fibre_iff ccls_11 cview_11).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_12 (i : Fin 4) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_view
def cview_12 (i : Fin 4) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_12 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_12 (i : Fin 4) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0]
def lab_cm_12 (i : Fin 1) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 4 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_13 (i : Fin 4) : Nat := ccls_13_list.getD i.1 0
def cview_13_list : List Nat := read_view
def cview_13 (i : Fin 4) : Nat := cview_13_list.getD i.1 0
def en_fns_cm_13 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_13 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_13.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_13 (i : Fin 4) : Nat := rec_cm_13_list.getD i.1 0
def lab_cm_13_list : List Nat := [0]
def lab_cm_13 (i : Fin 1) : Nat := lab_cm_13_list.getD i.1 0
theorem j_13_compile_checked : ObeliskDictionary.countDistinctNat ccls_13_list = 4 ∧ ObeliskUnified.Covers ccls_13 cview_13 ∧ Reusable mach_cm_13 rec_cm_13 lab_cm_13 :=
  ⟨by decide, ⟨(fibre_iff ccls_13 cview_13).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_14_list : List Nat := read_self
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_aa read_bb)
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_15_list : List Nat := read_aa
def r_15 (i : Fin 2) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_target
def q_15 (i : Fin 2) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := read_bb
def r_16 (i : Fin 2) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_target
def q_16 (i : Fin 2) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def fw_17_list : List Nat := read_self
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_aa read_target)
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_18_list : List Nat := read_self
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_bb read_target)
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_self
def fw_19 (i : Fin 2) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)
def fq_19 (i : Fin 2) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_z_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_compile_checked
#print axioms j_8_compile_checked
#print axioms j_9_covers_refuted
#print axioms j_10_compile_checked
#print axioms j_11_compile_checked
#print axioms j_12_compile_checked
#print axioms j_13_compile_checked
#print axioms j_14_force_checked
#print axioms j_15_covers_proved
#print axioms j_16_covers_proved
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
end Cert_Selecting
