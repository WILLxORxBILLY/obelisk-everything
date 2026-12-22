import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SovereignQuotients
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, false], [false, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q0 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_q0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q0) = [false, false, false, false] := by decide

def alg_q_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_q_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_ab) = [true, true, false, false] := by decide

def case_profiles : List (Fin 4 → Bool) := [alg_q0, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_q_ab]

def read_r_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_profiles)

def read_r_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_profiles)

def read_v_both : List Nat := (ObeliskDictionary.changeNatLists read_r_a read_r_b)

def read_q_turn_a : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_q_prod_a : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_r_b [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])

def read_full : List Nat := (ObeliskDictionary.packJointReadings [read_r_a, read_r_b] 4)

def read_complement : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q_ab case_profiles)

def read_mixed : List Nat := (ObeliskDictionary.otherNatLists read_v_both read_r_a)

def r_0_list : List Nat := read_r_a
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_r_a
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_1 (i : Fin 4) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_v_both
def cview_1 (i : Fin 4) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_1 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_1 (i : Fin 4) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0]
def lab_cm_1 (i : Fin 1) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 3 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_2 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := read_v_both
def rec_2 (i : Fin 4) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0]
def lab_2 (i : Fin 1) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_q_turn_a
def rec_3 (i : Fin 4) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def rw_4_list : List Nat := read_q_prod_a
def rw_4 (i : Fin 4) : Nat := rw_4_list.getD i.1 0
def rview_4_list : List Nat := read_r_b
def rview_4 (i : Fin 4) : Nat := rview_4_list.getD i.1 0
def rtr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_4 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_4_reversible_refuted : ¬ (ObeliskUnified.Covers rw_4 rview_4 ∧ ∀ act x y, rw_4 x = rw_4 y ↔ rw_4 (rstep_4 x act) = rw_4 (rstep_4 y act)) := by
  unfold ObeliskUnified.Covers; decide

def rw_5_list : List Nat := read_q_turn_a
def rw_5 (i : Fin 4) : Nat := rw_5_list.getD i.1 0
def rview_5_list : List Nat := read_v_both
def rview_5 (i : Fin 4) : Nat := rview_5_list.getD i.1 0
def rtr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_5 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_5_reversible_proved : ObeliskUnified.Covers rw_5 (ObeliskUnified.futureView rstep_5 rview_5) ∧ (∀ act x y, ObeliskUnified.Covers rw_5 (fun h => rw_5 (rstep_5 h act)) ∧ (rw_5 (rstep_5 x act) = rw_5 (rstep_5 y act) → rw_5 x = rw_5 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_5 rview_5 rw_5).mpr (by unfold ObeliskUnified.Covers; decide)

def r_6_list : List Nat := read_q_turn_a
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_r_a
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := read_q_turn_a
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_r_b
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := read_q_turn_a
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_v_both
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def rw_9_list : List Nat := read_full
def rw_9 (i : Fin 4) : Nat := rw_9_list.getD i.1 0
def rview_9_list : List Nat := read_full
def rview_9 (i : Fin 4) : Nat := rview_9_list.getD i.1 0
def rtr_fns_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_9 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_9.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_9_reversible_proved : ObeliskUnified.Covers rw_9 (ObeliskUnified.futureView rstep_9 rview_9) ∧ (∀ act x y, ObeliskUnified.Covers rw_9 (fun h => rw_9 (rstep_9 h act)) ∧ (rw_9 (rstep_9 x act) = rw_9 (rstep_9 y act) → rw_9 x = rw_9 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_9 rview_9 rw_9).mpr (by unfold ObeliskUnified.Covers; decide)

def rw_10_list : List Nat := read_q_turn_a
def rw_10 (i : Fin 4) : Nat := rw_10_list.getD i.1 0
def rview_10_list : List Nat := read_full
def rview_10 (i : Fin 4) : Nat := rview_10_list.getD i.1 0
def rtr_fns_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def rstep_10 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_10.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_10_reversible_refuted : ¬ (ObeliskUnified.Covers rw_10 rview_10 ∧ ∀ act x y, rw_10 x = rw_10 y ↔ rw_10 (rstep_10 x act) = rw_10 (rstep_10 y act)) := by
  unfold ObeliskUnified.Covers; decide

def en_fns_11 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_11 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_11.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_11_list : List Nat := read_q_turn_a
def rec_11 (i : Fin 4) : Nat := rec_11_list.getD i.1 0
def lab_11_list : List Nat := [0]
def lab_11 (i : Fin 1) : Nat := lab_11_list.getD i.1 0
theorem j_11_reuse_refuted : ¬ Reusable mach_11 rec_11 lab_11 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_12 (i : Fin 4) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_v_both
def cview_12 (i : Fin 4) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_12 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_v_both [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_12 (i : Fin 4) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0, 1]
def lab_cm_12 (i : Fin 2) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 4 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_13_list : List Nat := read_complement
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_complement
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def en_fns_14 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_14 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_14.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_14_list : List Nat := read_complement
def rec_14 (i : Fin 4) : Nat := rec_14_list.getD i.1 0
def lab_14_list : List Nat := [0]
def lab_14 (i : Fin 1) : Nat := lab_14_list.getD i.1 0
theorem j_14_reuse_refuted : ¬ Reusable mach_14 rec_14 lab_14 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_15 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_15 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_15 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_15.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_15.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_15_list : List Nat := read_complement
def rec_15 (i : Fin 4) : Nat := rec_15_list.getD i.1 0
def lab_15_list : List Nat := [0]
def lab_15 (i : Fin 1) : Nat := lab_15_list.getD i.1 0
theorem j_15_reuse_refuted : ¬ Reusable mach_15 rec_15 lab_15 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def ccls_16_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_16 (i : Fin 4) : Nat := ccls_16_list.getD i.1 0
def cview_16_list : List Nat := read_complement
def cview_16 (i : Fin 4) : Nat := cview_16_list.getD i.1 0
def en_fns_cm_16 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_16 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_16.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_16.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_16_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_16 (i : Fin 4) : Nat := rec_cm_16_list.getD i.1 0
def lab_cm_16_list : List Nat := [0, 1]
def lab_cm_16 (i : Fin 2) : Nat := lab_cm_16_list.getD i.1 0
theorem j_16_compile_checked : ObeliskDictionary.countDistinctNat ccls_16_list = 4 ∧ ObeliskUnified.Covers ccls_16 cview_16 ∧ Reusable mach_cm_16 rec_cm_16 lab_cm_16 :=
  ⟨by decide, ⟨(fibre_iff ccls_16 cview_16).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_17 (i : Fin 4) : Nat := ccls_17_list.getD i.1 0
def cview_17_list : List Nat := read_complement
def cview_17 (i : Fin 4) : Nat := cview_17_list.getD i.1 0
def en_fns_cm_17 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_17 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_17 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_17.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_17.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_17 (i : Fin 4) : Nat := rec_cm_17_list.getD i.1 0
def lab_cm_17_list : List Nat := [0]
def lab_cm_17 (i : Fin 1) : Nat := lab_cm_17_list.getD i.1 0
theorem j_17_compile_checked : ObeliskDictionary.countDistinctNat ccls_17_list = 4 ∧ ObeliskUnified.Covers ccls_17 cview_17 ∧ Reusable mach_cm_17 rec_cm_17 lab_cm_17 :=
  ⟨by decide, ⟨(fibre_iff ccls_17 cview_17).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def ccls_18 (i : Fin 4) : Nat := ccls_18_list.getD i.1 0
def cview_18_list : List Nat := read_complement
def cview_18 (i : Fin 4) : Nat := cview_18_list.getD i.1 0
def en_fns_cm_18 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_18 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_18 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_18.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_18.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_18_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_complement [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_profiles.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_18 (i : Fin 4) : Nat := rec_cm_18_list.getD i.1 0
def lab_cm_18_list : List Nat := [0]
def lab_cm_18 (i : Fin 1) : Nat := lab_cm_18_list.getD i.1 0
theorem j_18_compile_checked : ObeliskDictionary.countDistinctNat ccls_18_list = 4 ∧ ObeliskUnified.Covers ccls_18 cview_18 ∧ Reusable mach_cm_18 rec_cm_18 lab_cm_18 :=
  ⟨by decide, ⟨(fibre_iff ccls_18 cview_18).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_19_list : List Nat := read_full
def r_19 (i : Fin 4) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_v_both
def q_19 (i : Fin 4) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def bw_20_0_list : List Bool := [false, false, true, true]
def bw_20_0 (i : Fin 4) : Bool := bw_20_0_list.getD i.1 false
def bw_20_1_list : List Bool := [false, true, false, true]
def bw_20_1 (i : Fin 4) : Bool := bw_20_1_list.getD i.1 false
def ftgt_20_list : List Bool := [false, false, false, true]
def ftgt_20 (i : Fin 4) : Bool := ftgt_20_list.getD i.1 false
inductive Bank_20 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_20 bw_20_0
  | w1 : Bank_20 bw_20_1
def cancelS_20 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_20_build0_refuted : ¬ InAffine Bank_20 ftgt_20 := by
  apply cancellation_refutes_free_build cancelS_20 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_21_0_list : List Bool := [false, false, true, true]
def w_21_0 (i : Fin 4) : Bool := w_21_0_list.getD i.1 false
def w_21_1_list : List Bool := [false, true, false, true]
def w_21_1 (i : Fin 4) : Bool := w_21_1_list.getD i.1 false
def w_21_2 (x : Fin 4) : Bool := (xor true (w_21_0 x)) && (xor true (w_21_1 x))
def tgt_21_0_list : List Bool := [false, false, false, true]
def tgt_21_0 (i : Fin 4) : Bool := tgt_21_0_list.getD i.1 false
def out_21_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_21_0 x)) (w_21_1 x)) (w_21_2 x))
theorem j_21_build_target_0 : out_21_0 = tgt_21_0 := checkBoolEq_sound rfl

def w_22_0_list : List Bool := [false, false, true, true]
def w_22_0 (i : Fin 4) : Bool := w_22_0_list.getD i.1 false
def w_22_1_list : List Bool := [false, true, false, true]
def w_22_1 (i : Fin 4) : Bool := w_22_1_list.getD i.1 false
def w_22_2 (x : Fin 4) : Bool := (xor true (w_22_0 x)) && (xor true (w_22_1 x))
def tgt_22_0_list : List Bool := [false, false, false, true]
def tgt_22_0 (i : Fin 4) : Bool := tgt_22_0_list.getD i.1 false
def out_22_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_22_0 x)) (w_22_1 x)) (w_22_2 x))
theorem j_22_build_target_0 : out_22_0 = tgt_22_0 := checkBoolEq_sound rfl

def tgt_22_1_list : List Bool := [false, false, false, true]
def tgt_22_1 (i : Fin 4) : Bool := tgt_22_1_list.getD i.1 false
def out_22_1 (x : Fin 4) : Bool := (xor (xor (xor true (w_22_0 x)) (w_22_1 x)) (w_22_2 x))
theorem j_22_build_target_1 : out_22_1 = tgt_22_1 := checkBoolEq_sound rfl

def r_23_list : List Nat := read_full
def r_23 (i : Fin 4) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := read_mixed
def q_23 (i : Fin 4) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_proved : ObeliskUnified.Covers r_23 q_23 := (fibre_iff r_23 q_23).mp (checkFibre_sound rfl)

def bw_24_0_list : List Bool := [false, false, true, true]
def bw_24_0 (i : Fin 4) : Bool := bw_24_0_list.getD i.1 false
def bw_24_1_list : List Bool := [false, true, false, true]
def bw_24_1 (i : Fin 4) : Bool := bw_24_1_list.getD i.1 false
def ftgt_24_list : List Bool := [false, false, false, true]
def ftgt_24 (i : Fin 4) : Bool := ftgt_24_list.getD i.1 false
inductive Bank_24 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_24 bw_24_0
  | w1 : Bank_24 bw_24_1
def cancelS_24 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_24_build0_refuted : ¬ InAffine Bank_24 ftgt_24 := by
  apply cancellation_refutes_free_build cancelS_24 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_25_0_list : List Bool := [false, false, true, true]
def w_25_0 (i : Fin 4) : Bool := w_25_0_list.getD i.1 false
def w_25_1_list : List Bool := [false, true, false, true]
def w_25_1 (i : Fin 4) : Bool := w_25_1_list.getD i.1 false
def w_25_2 (x : Fin 4) : Bool := (xor true (w_25_0 x)) && (xor true (w_25_1 x))
def tgt_25_0_list : List Bool := [false, false, false, true]
def tgt_25_0 (i : Fin 4) : Bool := tgt_25_0_list.getD i.1 false
def out_25_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_25_0 x)) (w_25_1 x)) (w_25_2 x))
theorem j_25_build_target_0 : out_25_0 = tgt_25_0 := checkBoolEq_sound rfl

def tgt_25_1_list : List Bool := [false, false, true, false]
def tgt_25_1 (i : Fin 4) : Bool := tgt_25_1_list.getD i.1 false
def out_25_1 (x : Fin 4) : Bool := (xor (xor true (w_25_1 x)) (w_25_2 x))
theorem j_25_build_target_1 : out_25_1 = tgt_25_1 := checkBoolEq_sound rfl

#print axioms modelD_valid
#print axioms alg_q0_verified
#print axioms alg_q_ab_verified
#print axioms j_0_covers_proved
#print axioms j_1_compile_checked
#print axioms j_2_reuse_refuted
#print axioms j_3_reuse_proved
#print axioms j_4_reversible_refuted
#print axioms j_5_reversible_proved
#print axioms j_6_covers_proved
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_reversible_proved
#print axioms j_10_reversible_refuted
#print axioms j_11_reuse_refuted
#print axioms j_12_compile_checked
#print axioms j_13_covers_proved
#print axioms j_14_reuse_refuted
#print axioms j_15_reuse_refuted
#print axioms j_16_compile_checked
#print axioms j_17_compile_checked
#print axioms j_18_compile_checked
#print axioms j_19_covers_proved
#print axioms j_20_build0_refuted
#print axioms j_21_build_target_0
#print axioms j_22_build_target_0
#print axioms j_22_build_target_1
#print axioms j_23_covers_proved
#print axioms j_24_build0_refuted
#print axioms j_25_build_target_0
#print axioms j_25_build_target_1
end Cert_SovereignQuotients
