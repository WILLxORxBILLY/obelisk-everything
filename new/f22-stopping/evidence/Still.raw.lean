import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Still
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_pair : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_moved : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_triple : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_tested : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def read_aSide : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pair)

def read_bSide : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_pair)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_aSide read_aSide)

def read_coarse : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_aSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])

def read_fine : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_bSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])

def read_show : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_triple)

def read_singleton : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])

def read_both : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_aSide
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_moved) read_bSide)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_moved) read_aSide)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_aSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])
def ccls_3 (i : Fin 2) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_aSide
def cview_3 (i : Fin 2) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_3 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_aSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_3 (i : Fin 2) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0]
def lab_cm_3 (i : Fin 1) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 1 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_bSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])
def ccls_4 (i : Fin 2) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := read_bSide
def cview_4 (i : Fin 2) : Nat := cview_4_list.getD i.1 0
def en_fns_cm_4 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_4 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_4.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_bSide [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_4 (i : Fin 2) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0]
def lab_cm_4 (i : Fin 1) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 2 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_5_list : List Nat := read_coarse
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_fine
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def rw_6_list : List Nat := read_coarse
def rw_6 (i : Fin 2) : Nat := rw_6_list.getD i.1 0
def rview_6_list : List Nat := read_aSide
def rview_6 (i : Fin 2) : Nat := rview_6_list.getD i.1 0
def rtr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))]
def rstep_6 (s : Fin 2) (a : Fin 1) : Fin 2 := ⟨((rtr_fns_6.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
theorem j_6_reversible_proved : ObeliskUnified.Covers rw_6 (ObeliskUnified.futureView rstep_6 rview_6) ∧ (∀ act x y, ObeliskUnified.Covers rw_6 (fun h => rw_6 (rstep_6 h act)) ∧ (rw_6 (rstep_6 x act) = rw_6 (rstep_6 y act) → rw_6 x = rw_6 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_6 rview_6 rw_6).mpr (by unfold ObeliskUnified.Covers; decide)

def rw_7_list : List Nat := read_fine
def rw_7 (i : Fin 2) : Nat := rw_7_list.getD i.1 0
def rview_7_list : List Nat := read_bSide
def rview_7 (i : Fin 2) : Nat := rview_7_list.getD i.1 0
def rtr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pair (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_pair.getD s (fun (_ : Fin 2) => false)))))]
def rstep_7 (s : Fin 2) (a : Fin 1) : Fin 2 := ⟨((rtr_fns_7.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
theorem j_7_reversible_proved : ObeliskUnified.Covers rw_7 (ObeliskUnified.futureView rstep_7 rview_7) ∧ (∀ act x y, ObeliskUnified.Covers rw_7 (fun h => rw_7 (rstep_7 h act)) ∧ (rw_7 (rstep_7 x act) = rw_7 (rstep_7 y act) → rw_7 x = rw_7 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_7 rview_7 rw_7).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])
def ccls_8 (i : Fin 3) : Nat := ccls_8_list.getD i.1 0
def cview_8_list : List Nat := read_show
def cview_8 (i : Fin 3) : Nat := cview_8_list.getD i.1 0
def en_fns_cm_8 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_8 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_cm_8.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_8.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_8 (i : Fin 3) : Nat := rec_cm_8_list.getD i.1 0
def lab_cm_8_list : List Nat := [0]
def lab_cm_8 (i : Fin 1) : Nat := lab_cm_8_list.getD i.1 0
theorem j_8_compile_checked : ObeliskDictionary.countDistinctNat ccls_8_list = 2 ∧ ObeliskUnified.Covers ccls_8 cview_8 ∧ Reusable mach_cm_8 rec_cm_8 lab_cm_8 :=
  ⟨by decide, ⟨(fibre_iff ccls_8 cview_8).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])
def ccls_9 (i : Fin 3) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := read_show
def cview_9 (i : Fin 3) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_9 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_show [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_9 (i : Fin 3) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0, 1]
def lab_cm_9 (i : Fin 2) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 3 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_10 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))]
def mach_10 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_10.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_10_list : List Nat := read_show
def rec_10 (i : Fin 3) : Nat := rec_10_list.getD i.1 0
def lab_10_list : List Nat := [0]
def lab_10 (i : Fin 1) : Nat := lab_10_list.getD i.1 0
theorem j_10_reuse_proved : Reusable mach_10 rec_10 lab_10 := checkReusable_sound rfl

def en_fns_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_triple (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_triple.getD s (fun (_ : Fin 2) => false)))))]
def mach_11 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_11.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_11_list : List Nat := read_show
def rec_11 (i : Fin 3) : Nat := rec_11_list.getD i.1 0
def lab_11_list : List Nat := [0, 1]
def lab_11 (i : Fin 2) : Nat := lab_11_list.getD i.1 0
theorem j_11_reuse_refuted : ¬ Reusable mach_11 rec_11 lab_11 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def r_12_list : List Nat := read_singleton
def r_12 (i : Fin 3) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_both
def q_12 (i : Fin 3) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_tested)
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_bSide
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_compile_checked
#print axioms j_4_compile_checked
#print axioms j_5_covers_refuted
#print axioms j_6_reversible_proved
#print axioms j_7_reversible_proved
#print axioms j_8_compile_checked
#print axioms j_9_compile_checked
#print axioms j_10_reuse_proved
#print axioms j_11_reuse_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_proved
end Cert_Still
