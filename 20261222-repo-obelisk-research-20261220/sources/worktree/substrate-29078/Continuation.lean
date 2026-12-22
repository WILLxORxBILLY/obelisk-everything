import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Continuation
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zeroAB : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_zeroAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zeroAB) = [false, false, false, false] := by decide

def alg_C : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_C_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_C) = [true, true, false, false] := by decide

def alg_RB : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_RB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_RB) = [true, false, false, true] := by decide

def alg_RA : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_RA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_RA) = [false, true, false, true] := by decide

def alg_RC : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_C)
theorem alg_RC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_RC) = [true, true, false, true] := by decide

def case_profiles : List (Fin 4 → Bool) := [alg_zeroAB, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_C, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_RB, alg_RA, alg_RC]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_profiles)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_profiles)

def read_route : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_profiles)

def read_direct : List Nat := (ObeliskDictionary.otherNatLists read_u read_v)

def read_need : List Nat := (ObeliskDictionary.changeNatLists read_u read_v)

def read_repair : List Nat := (ObeliskDictionary.changeNatLists read_route read_need)

def read_actual : List Nat := (ObeliskDictionary.otherNatLists read_direct read_repair)

def read_visible : List Nat := (ObeliskDictionary.packJointReadings [read_v, read_u, read_actual] 8)

def read_endpoint : List Nat := (ObeliskDictionary.packJointReadings [read_v, read_u] 8)

def read_nowQ : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD alg_C (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_localQ : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_bothQ : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_endpoint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_0 (i : Fin 8) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_endpoint
def cview_0 (i : Fin 8) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_endpoint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_0 (i : Fin 8) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1]
def lab_cm_0 (i : Fin 2) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 4 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD alg_C (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_1 (i : Fin 8) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_visible
def cview_1 (i : Fin 8) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD alg_C (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_1 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD alg_C (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_1 (i : Fin 8) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0]
def lab_cm_1 (i : Fin 1) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 5 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_2 (i : Fin 8) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := read_visible
def cview_2 (i : Fin 8) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_2 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_2 (i : Fin 8) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0]
def lab_cm_2 (i : Fin 1) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 6 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_3 (i : Fin 8) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_visible
def cview_3 (i : Fin 8) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_3 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_visible [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_3 (i : Fin 8) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0, 1]
def lab_cm_3 (i : Fin 2) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 7 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_4 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD alg_C (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_4 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := read_visible
def rec_4 (i : Fin 8) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0]
def lab_4 (i : Fin 1) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_proved : Reusable mach_4 rec_4 lab_4 := checkReusable_sound rfl

def en_fns_5 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_5 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := read_visible
def rec_5 (i : Fin 8) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0]
def lab_5 (i : Fin 1) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_refuted : ¬ Reusable mach_5 rec_5 lab_5 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨5, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_6 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_6 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := read_localQ
def rec_6 (i : Fin 8) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0]
def lab_6 (i : Fin 1) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_refuted : ¬ Reusable mach_6 rec_6 lab_6 :=
  reusable_not_of_witness ⟨2, by decide⟩ ⟨6, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_7 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_7 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := read_bothQ
def rec_7 (i : Fin 8) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0, 1]
def lab_7 (i : Fin 2) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_proved : Reusable mach_7 rec_7 lab_7 := checkReusable_sound rfl

def rw_8_list : List Nat := read_bothQ
def rw_8 (i : Fin 8) : Nat := rw_8_list.getD i.1 0
def rview_8_list : List Nat := read_visible
def rview_8 (i : Fin 8) : Nat := rview_8_list.getD i.1 0
def rtr_fns_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_8 (s : Fin 8) (a : Fin 2) : Fin 8 := ⟨((rtr_fns_8.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
theorem j_8_reversible_proved : ObeliskUnified.Covers rw_8 (ObeliskUnified.futureView rstep_8 rview_8) ∧ (∀ act x y, ObeliskUnified.Covers rw_8 (fun h => rw_8 (rstep_8 h act)) ∧ (rw_8 (rstep_8 x act) = rw_8 (rstep_8 y act) → rw_8 x = rw_8 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_8 rview_8 rw_8).mpr (by unfold ObeliskUnified.Covers; decide)

def r_9_list : List Nat := read_bothQ
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_route
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

#print axioms modelD_valid
#print axioms alg_zeroAB_verified
#print axioms alg_C_verified
#print axioms alg_RB_verified
#print axioms alg_RA_verified
#print axioms alg_RC_verified
#print axioms j_0_compile_checked
#print axioms j_1_compile_checked
#print axioms j_2_compile_checked
#print axioms j_3_compile_checked
#print axioms j_4_reuse_proved
#print axioms j_5_reuse_refuted
#print axioms j_6_reuse_refuted
#print axioms j_7_reuse_proved
#print axioms j_8_reversible_proved
#print axioms j_9_covers_refuted
end Cert_Continuation
