import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Hold
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_r0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r0)) = [false, true] := by decide

def alg_r1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r0 [0])
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r1)) = [true, true] := by decide

def alg_r2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r1 [0])
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r2)) = [true, false] := by decide

def alg_s0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s0)) = [true, false] := by decide

def alg_s1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s0 [0])
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s1)) = [true, true] := by decide

def alg_s2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s1 [0])
theorem alg_s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s2)) = [false, true] := by decide

def case_pairs : List (List (Fin 2 → Bool)) := [alg_r0, alg_r1, alg_r2, alg_s0, alg_s1, alg_s2]

def case_after : List (List (Fin 2 → Bool)) := [alg_r1, alg_r2, (ObeliskDictionary.braidWord modelD alg_r2 [0]), alg_s1, alg_s2, (ObeliskDictionary.braidWord modelD alg_s2 [0])]

def case_second : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def read_r0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_s0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)

def ccls_0_list : List Nat := [0, 1, 2, 1, 2, 0]
def ccls_0 (i : Fin 6) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [0, 1, 1, 1, 1, 0]
def cview_0 (i : Fin 6) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_0 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 1, 2, 1, 2, 0]
def rec_cm_0 (i : Fin 6) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0]
def lab_cm_0 (i : Fin 1) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 3 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_1_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 1, 1, 1, 1, 0]
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false]
def fq_4 (i : Fin 6) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false]
def fq_5 (i : Fin 6) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false]
def fq_6 (i : Fin 6) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, true, true, true, true]
def fq_7 (i : Fin 6) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_8_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_8 (i : Fin 6) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_8 (i : Fin 6) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def rw_9_list : List Nat := [0, 1, 2, 1, 2, 0]
def rw_9 (i : Fin 6) : Nat := rw_9_list.getD i.1 0
def rview_9_list : List Nat := [0, 1, 1, 1, 1, 0]
def rview_9 (i : Fin 6) : Nat := rview_9_list.getD i.1 0
def rtr_fns_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def rstep_9 (s : Fin 6) (a : Fin 1) : Fin 6 := ⟨((rtr_fns_9.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
theorem j_9_reversible_proved : ObeliskUnified.Covers rw_9 (ObeliskUnified.futureView rstep_9 rview_9) ∧ (∀ act x y, ObeliskUnified.Covers rw_9 (fun h => rw_9 (rstep_9 h act)) ∧ (rw_9 (rstep_9 x act) = rw_9 (rstep_9 y act) → rw_9 x = rw_9 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_9 rview_9 rw_9).mpr (by unfold ObeliskUnified.Covers; decide)

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 6) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true, false, true, false, true, true]
def fq_10 (i : Fin 6) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_11_list : List Nat := [1, 0, 1, 0, 1, 1]
def fw_11 (i : Fin 6) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, true, true, true, true, false]
def fq_11 (i : Fin 6) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_12_list : List Nat := [0, 1, 1, 1, 1, 0]
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, false, true, false, true, true]
def fq_12 (i : Fin 6) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [1, 0, 1, 0, 1, 1]
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, true, true, true, false]
def fq_13 (i : Fin 6) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def ccls_14_list : List Nat := [0, 1, 2, 3, 4, 5]
def ccls_14 (i : Fin 6) : Nat := ccls_14_list.getD i.1 0
def cview_14_list : List Nat := [0, 1, 2, 2, 1, 0]
def cview_14 (i : Fin 6) : Nat := cview_14_list.getD i.1 0
def en_fns_cm_14 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_14 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_14.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_14_list : List Nat := [0, 1, 2, 3, 4, 5]
def rec_cm_14 (i : Fin 6) : Nat := rec_cm_14_list.getD i.1 0
def lab_cm_14_list : List Nat := [0]
def lab_cm_14 (i : Fin 1) : Nat := lab_cm_14_list.getD i.1 0
theorem j_14_compile_checked : ObeliskDictionary.countDistinctNat ccls_14_list = 6 ∧ ObeliskUnified.Covers ccls_14 cview_14 ∧ Reusable mach_cm_14 rec_cm_14 lab_cm_14 :=
  ⟨by decide, ⟨(fibre_iff ccls_14 cview_14).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms alg_r2_verified
#print axioms alg_s0_verified
#print axioms alg_s1_verified
#print axioms alg_s2_verified
#print axioms j_0_compile_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_reversible_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_compile_checked
end Cert_Hold
