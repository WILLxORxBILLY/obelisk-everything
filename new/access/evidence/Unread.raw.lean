import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Unread
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def case_all : List (Fin 2 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_one : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_two : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z)), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p))]

def case_parents : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_acted : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def case_repeated : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def case_turned : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def read_view : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_all)

def read_exactA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_all)

def read_exactB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_all)

def read_gated : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])

def read_soon : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_one)

def read_later : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_two)

def read_nil : List Nat := (ObeliskDictionary.otherNatLists read_view read_view)

def read_start : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_parents)

def read_wanted : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_parents)

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_acted)

def read_second : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_repeated)

def read_moved : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_turned)

def en_fns_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_0 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_view
def rec_0 (i : Fin 4) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0]
def lab_0 (i : Fin 1) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_refuted : ¬ Reusable mach_0 rec_0 lab_0 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_1 (i : Fin 4) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_view
def cview_1 (i : Fin 4) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_1 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_1 (i : Fin 4) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0]
def lab_cm_1 (i : Fin 1) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 4 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_2_list : List Nat := read_gated
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_exactA, read_exactB] 4)
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_exactA, read_exactB] 4)
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_gated
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def rw_4_list : List Nat := read_gated
def rw_4 (i : Fin 4) : Nat := rw_4_list.getD i.1 0
def rview_4_list : List Nat := read_view
def rview_4 (i : Fin 4) : Nat := rview_4_list.getD i.1 0
def rtr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def rstep_4 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_4_reversible_refuted : ¬ (ObeliskUnified.Covers rw_4 rview_4 ∧ ∀ act x y, rw_4 x = rw_4 y ↔ rw_4 (rstep_4 x act) = rw_4 (rstep_4 y act)) := by
  unfold ObeliskUnified.Covers; decide

def ccls_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_5 (i : Fin 4) : Nat := ccls_5_list.getD i.1 0
def cview_5_list : List Nat := read_view
def cview_5 (i : Fin 4) : Nat := cview_5_list.getD i.1 0
def en_fns_cm_5 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_5 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_5 (i : Fin 4) : Nat := rec_cm_5_list.getD i.1 0
def lab_cm_5_list : List Nat := [0]
def lab_cm_5 (i : Fin 1) : Nat := lab_cm_5_list.getD i.1 0
theorem j_5_compile_checked : ObeliskDictionary.countDistinctNat ccls_5_list = 2 ∧ ObeliskUnified.Covers ccls_5 cview_5 ∧ Reusable mach_cm_5 rec_cm_5 lab_cm_5 :=
  ⟨by decide, ⟨(fibre_iff ccls_5 cview_5).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_6 (i : Fin 4) : Nat := ccls_6_list.getD i.1 0
def cview_6_list : List Nat := read_view
def cview_6 (i : Fin 4) : Nat := cview_6_list.getD i.1 0
def en_fns_cm_6 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_6 : Machine (Fin 4) (Fin 3) where
  enabled s a := (en_fns_cm_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_6.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD alg_p (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_6 (i : Fin 4) : Nat := rec_cm_6_list.getD i.1 0
def lab_cm_6_list : List Nat := [0, 1, 2]
def lab_cm_6 (i : Fin 3) : Nat := lab_cm_6_list.getD i.1 0
theorem j_6_compile_checked : ObeliskDictionary.countDistinctNat ccls_6_list = 4 ∧ ObeliskUnified.Covers ccls_6 cview_6 ∧ Reusable mach_cm_6 rec_cm_6 lab_cm_6 :=
  ⟨by decide, ⟨(fibre_iff ccls_6 cview_6).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_7 (i : Fin 4) : Nat := ccls_7_list.getD i.1 0
def cview_7_list : List Nat := read_view
def cview_7 (i : Fin 4) : Nat := cview_7_list.getD i.1 0
def en_fns_cm_7 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_7 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_7.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_view [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_7 (i : Fin 4) : Nat := rec_cm_7_list.getD i.1 0
def lab_cm_7_list : List Nat := [0]
def lab_cm_7 (i : Fin 1) : Nat := lab_cm_7_list.getD i.1 0
theorem j_7_compile_checked : ObeliskDictionary.countDistinctNat ccls_7_list = 4 ∧ ObeliskUnified.Covers ccls_7 cview_7 ∧ Reusable mach_cm_7 rec_cm_7 lab_cm_7 :=
  ⟨by decide, ⟨(fibre_iff ccls_7 cview_7).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def rw_8_list : List Nat := read_gated
def rw_8 (i : Fin 4) : Nat := rw_8_list.getD i.1 0
def rview_8_list : List Nat := read_view
def rview_8 (i : Fin 4) : Nat := rview_8_list.getD i.1 0
def rtr_fns_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_all.getD s (fun (_ : Fin 2) => false)))))]
def rstep_8 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_8.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_8_reversible_proved : ObeliskUnified.Covers rw_8 (ObeliskUnified.futureView rstep_8 rview_8) ∧ (∀ act x y, ObeliskUnified.Covers rw_8 (fun h => rw_8 (rstep_8 h act)) ∧ (rw_8 (rstep_8 x act) = rw_8 (rstep_8 y act) → rw_8 x = rw_8 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_8 rview_8 rw_8).mpr (by unfold ObeliskUnified.Covers; decide)

def fw_9_list : List Nat := read_nil
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_soon (ObeliskDictionary.changeNatLists read_exactA read_exactB))
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_view, read_soon] 4)
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_gated
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_view, read_soon, read_later] 4)
def r_11 (i : Fin 4) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_gated
def q_11 (i : Fin 4) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_view, read_later] 4)
def r_12 (i : Fin 4) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_gated
def q_12 (i : Fin 4) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_two), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_two)] 4)
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_gated
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def fw_14_list : List Nat := read_start
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_wanted
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_15_list : List Nat := read_start
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_first
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_start
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_second read_wanted)
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_start
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_moved read_wanted)
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_start, read_second] 2)
def r_18 (i : Fin 2) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_wanted
def q_18 (i : Fin 2) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_start, read_first] 2)
def r_19 (i : Fin 2) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_wanted
def q_19 (i : Fin 2) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def r_20_list : List Nat := read_moved
def r_20 (i : Fin 2) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_wanted
def q_20 (i : Fin 2) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def fw_21_list : List Nat := read_wanted
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_acted)
def fq_21 (i : Fin 2) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_wanted
def fw_22 (i : Fin 2) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_acted)
def fq_22 (i : Fin 2) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_wanted
def fw_23 (i : Fin 2) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_acted)
def fq_23 (i : Fin 2) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_24_list : List Nat := read_wanted
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_acted)
def fq_24 (i : Fin 2) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_25_list : List Nat := read_start
def fw_25 (i : Fin 2) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_turned)
def fq_25 (i : Fin 2) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_z_verified
#print axioms j_0_reuse_refuted
#print axioms j_1_compile_checked
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_reversible_refuted
#print axioms j_5_compile_checked
#print axioms j_6_compile_checked
#print axioms j_7_compile_checked
#print axioms j_8_reversible_proved
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_covers_proved
#print axioms j_19_covers_refuted
#print axioms j_20_covers_proved
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
end Cert_Unread
