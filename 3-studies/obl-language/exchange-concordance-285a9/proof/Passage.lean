import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Passage
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, false, false, false, false], [false, false, false, false, true, false], [false, false, false, false, false, true], [false, false, true, false, false, false], [false, false, false, true, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_C : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_C_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_C) = [true, true, false, false, false, false] := by decide

def case_histories : List (List (Fin 6 → Bool)) := [[(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), alg_C, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), alg_C, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [alg_C, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [alg_C, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), alg_C, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), alg_C, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))], [alg_C, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))], [alg_C, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))]]

def ccls_0_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def ccls_0 (i : Fin 12) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 2]
def cview_0 (i : Fin 12) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_cm_0 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def rec_cm_0 (i : Fin 12) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0]
def lab_cm_0 (i : Fin 1) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 6 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def ccls_1 (i : Fin 12) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]
def cview_1 (i : Fin 12) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_cm_1 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def rec_cm_1 (i : Fin 12) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0]
def lab_cm_1 (i : Fin 1) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 12 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_2_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def ccls_2 (i : Fin 12) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def cview_2 (i : Fin 12) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_cm_2 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def rec_cm_2 (i : Fin 12) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0]
def lab_cm_2 (i : Fin 1) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 2 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_3 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 2]
def rec_3 (i : Fin 12) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_refuted : ¬ Reusable mach_3 rec_3 lab_3 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_4 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_4 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]
def rec_4 (i : Fin 12) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0]
def lab_4 (i : Fin 1) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_refuted : ¬ Reusable mach_4 rec_4 lab_4 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_5 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_5 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def rec_5 (i : Fin 12) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0]
def lab_5 (i : Fin 1) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_proved : Reusable mach_5 rec_5 lab_5 := checkReusable_sound rfl

def en_fns_6 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def mach_6 : Machine (Fin 12) (Fin 1) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def rec_6 (i : Fin 12) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0]
def lab_6 (i : Fin 1) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_proved : Reusable mach_6 rec_6 lab_6 := checkReusable_sound rfl

def r_7_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def r_7 (i : Fin 12) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 1]
def q_7 (i : Fin 12) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def r_8 (i : Fin 12) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1]
def q_8 (i : Fin 12) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨6, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def r_9 (i : Fin 12) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_9 (i : Fin 12) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]
def r_10 (i : Fin 12) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_10 (i : Fin 12) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨1, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def r_11 (i : Fin 12) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [1, 2, 0, 2, 0, 1, 1, 2, 0, 2, 0, 1]
def q_11 (i : Fin 12) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def r_12 (i : Fin 12) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 1]
def q_12 (i : Fin 12) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def rw_13_list : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]
def rw_13 (i : Fin 12) : Nat := rw_13_list.getD i.1 0
def rview_13_list : List Nat := [0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 2]
def rview_13 (i : Fin 12) : Nat := rview_13_list.getD i.1 0
def rtr_fns_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def rstep_13 (s : Fin 12) (a : Fin 1) : Fin 12 := ⟨((rtr_fns_13.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
theorem j_13_reversible_proved : ObeliskUnified.Covers rw_13 (ObeliskUnified.futureView rstep_13 rview_13) ∧ (∀ act x y, ObeliskUnified.Covers rw_13 (fun h => rw_13 (rstep_13 h act)) ∧ (rw_13 (rstep_13 x act) = rw_13 (rstep_13 y act) → rw_13 x = rw_13 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_13 rview_13 rw_13).mpr (by unfold ObeliskUnified.Covers; decide)

def rw_14_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def rw_14 (i : Fin 12) : Nat := rw_14_list.getD i.1 0
def rview_14_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]
def rview_14 (i : Fin 12) : Nat := rview_14_list.getD i.1 0
def rtr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_histories (ObeliskDictionary.braidWord modelD (case_histories.getD s []) [0, 2])))]
def rstep_14 (s : Fin 12) (a : Fin 1) : Fin 12 := ⟨((rtr_fns_14.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
theorem j_14_reversible_proved : ObeliskUnified.Covers rw_14 (ObeliskUnified.futureView rstep_14 rview_14) ∧ (∀ act x y, ObeliskUnified.Covers rw_14 (fun h => rw_14 (rstep_14 h act)) ∧ (rw_14 (rstep_14 x act) = rw_14 (rstep_14 y act) → rw_14 x = rw_14 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_14 rview_14 rw_14).mpr (by unfold ObeliskUnified.Covers; decide)

#print axioms modelD_valid
#print axioms alg_C_verified
#print axioms j_0_compile_checked
#print axioms j_1_compile_checked
#print axioms j_2_compile_checked
#print axioms j_3_reuse_refuted
#print axioms j_4_reuse_refuted
#print axioms j_5_reuse_proved
#print axioms j_6_reuse_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_proved
#print axioms j_13_reversible_proved
#print axioms j_14_reversible_proved
end Cert_Passage
