import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OwnIdentity
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_r0 : List (Fin 2 → Bool) := [alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r0)) = [true, true] := by decide

def alg_r1 : List (Fin 2 → Bool) := [alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r1)) = [true, true] := by decide

def alg_r2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p]
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r2)) = [false, true] := by decide

def alg_s0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s0)) = [true, false] := by decide

def alg_s1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s1)) = [false, true] := by decide

def alg_s2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s2)) = [true, false] := by decide

def case_pairs : List (List (Fin 2 → Bool)) := [alg_r0, alg_r1, alg_r2, alg_s0, alg_s1, alg_s2]

def case_partner : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_right : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_live : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_moved : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def read_r0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_p), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_r1 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_p), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_r2 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_p)] 2)

def read_s0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_p)] 2)

def read_s1 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_s2 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_partner)

def read_nextV : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_right)

def read_tag : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_partner)

def read_h : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_live)

def read_audit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live)

def ccls_0_list : List Nat := [0, 0, 1, 1, 2, 2]
def ccls_0 (i : Fin 6) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [0, 0, 1, 1, 1, 1]
def cview_0 (i : Fin 6) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_0 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 0, 1, 1, 2, 2]
def rec_cm_0 (i : Fin 6) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0]
def lab_cm_0 (i : Fin 1) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 3 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_1_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1, 2, 2]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1, 2, 2]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [1, 1, 0, 0, 0, 0]
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := [1, 1, 0, 0, 0, 0]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_v
def fq_4 (i : Fin 6) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [1, 1, 0, 0, 0, 0]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_nextV)
def fq_5 (i : Fin 6) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false]
def fq_6 (i : Fin 6) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_7_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_7 (i : Fin 6) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_tag
def q_7 (i : Fin 6) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def fw_8_list : List Nat := [1, 1, 0, 0, 0, 0]
def fw_8 (i : Fin 6) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_tag
def fq_8 (i : Fin 6) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def ccls_9_list : List Nat := [0, 1, 2, 3, 4, 5]
def ccls_9 (i : Fin 6) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := [0, 0, 1, 2, 1, 2]
def cview_9 (i : Fin 6) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_9 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := [0, 1, 2, 3, 4, 5]
def rec_cm_9 (i : Fin 6) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0]
def lab_cm_9 (i : Fin 1) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 6 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_10_list : List Nat := read_h
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_audit (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_moved))
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_h
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_moved)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_12 (i : Fin 2) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_h
def cview_12 (i : Fin 2) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_12 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_12 (i : Fin 2) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0]
def lab_cm_12 (i : Fin 1) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 1 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_audit [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_13 (i : Fin 2) : Nat := ccls_13_list.getD i.1 0
def cview_13_list : List Nat := read_audit
def cview_13 (i : Fin 2) : Nat := cview_13_list.getD i.1 0
def en_fns_cm_13 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_13 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_13.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_audit [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_13 (i : Fin 2) : Nat := rec_cm_13_list.getD i.1 0
def lab_cm_13_list : List Nat := [0]
def lab_cm_13 (i : Fin 1) : Nat := lab_cm_13_list.getD i.1 0
theorem j_13_compile_checked : ObeliskDictionary.countDistinctNat ccls_13_list = 2 ∧ ObeliskUnified.Covers ccls_13 cview_13 ∧ Reusable mach_cm_13 rec_cm_13 lab_cm_13 :=
  ⟨by decide, ⟨(fibre_iff ccls_13 cview_13).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def rw_14_list : List Nat := read_h
def rw_14 (i : Fin 2) : Nat := rw_14_list.getD i.1 0
def rview_14_list : List Nat := read_audit
def rview_14 (i : Fin 2) : Nat := rview_14_list.getD i.1 0
def rtr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD alg_p (case_live.getD s (fun (_ : Fin 2) => false)))))]
def rstep_14 (s : Fin 2) (a : Fin 1) : Fin 2 := ⟨((rtr_fns_14.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
theorem j_14_reversible_refuted : ¬ (ObeliskUnified.Covers rw_14 rview_14 ∧ ∀ act x y, rw_14 x = rw_14 y ↔ rw_14 (rstep_14 x act) = rw_14 (rstep_14 y act)) := by
  unfold ObeliskUnified.Covers; decide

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
#print axioms j_3_covers_proved
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_force_checked
#print axioms j_9_compile_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_compile_checked
#print axioms j_13_compile_checked
#print axioms j_14_reversible_refuted
end Cert_OwnIdentity
