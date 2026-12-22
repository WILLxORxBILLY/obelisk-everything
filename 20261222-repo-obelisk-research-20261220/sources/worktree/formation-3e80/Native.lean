import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Formation
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_a : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z)
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [false, true] := by decide

def alg_b : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z)
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_a)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def case_all : List (Fin 2 → Bool) := [alg_z, alg_a, alg_b, alg_c]

def read_raw : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_b case_all)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_a case_all)

def read_afterA : List Nat := (ObeliskDictionary.otherNatLists read_raw read_y)

def read_gap : List Nat := (ObeliskDictionary.otherNatLists read_raw read_afterA)

def fw_0_list : List Nat := read_gap
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_y
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_gap
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_y
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def ccls_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_raw [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_a (case_all.getD s (fun (_ : Fin 2) => false)))))])
def ccls_2 (i : Fin 4) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := read_raw
def cview_2 (i : Fin 4) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_a (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_2 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_raw [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_a (case_all.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_2 (i : Fin 4) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0]
def lab_cm_2 (i : Fin 1) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 4 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_all (ObeliskDictionary.turnProfile modelD alg_a (case_all.getD s (fun (_ : Fin 2) => false)))))]
def mach_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_raw, read_afterA] 4)
def rec_3 (i : Fin 4) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def r_4_list : List Nat := read_raw
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_afterA
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def fw_5_list : List Nat := [0, 0]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_6_list : List Nat := [0, 0]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_7_list : List Nat := [1, 1]
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1]
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 0]
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1]
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def dreads_mat_9 : List (List Bool) := [[false], [true]]
def dreads_9 (x : Fin 2) (r : Fin 1) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_list : List Bool := [false, true]
def dtgt_9 (i : Fin 2) : Bool := dtgt_9_list.getD i.1 false
def dform_9 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_9_derive_proved : ∀ x : Fin 2, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

def fw_10_list : List Nat := [1, 1]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true, false]
def fq_10 (i : Fin 2) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_11_list : List Nat := [1, 1]
def r_11 (i : Fin 2) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [1, 0]
def q_11 (i : Fin 2) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [1, 0]
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [1, 0]
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_compile_checked
#print axioms j_3_reuse_proved
#print axioms j_4_covers_refuted
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_derive_proved
#print axioms j_10_force_checked
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
end Cert_Formation
