import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Being
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, false, true] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, true, false] := by decide

def alg_w : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_w_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w) = [true, false, true, true] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_u)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [true, true, false, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_v)
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [true, true, true, false] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_w)
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, true, true, true] := by decide

def case_space : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_u, alg_v, alg_w, alg_p, alg_q, alg_r, alg_s]

def case_acted : List (Fin 4 → Bool) := [alg_z, alg_p, alg_q, alg_r, alg_s, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_q), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_r), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_s)]

def case_ctest : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_w), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_q), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_r), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_s)]

def case_dtest : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_w), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_q), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_r), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_s)]

def read_h : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_space)

def read_j : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_space)

def read_k : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_space)

def read_exact : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_j, read_k] 9)

def read_classes : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])

def read_next : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_acted)

def read_onC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ctest)

def read_onD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_dtest)

def read_trace : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_next] 9)

def read_nextState : List Nat := (ObeliskDictionary.packJointReadings [read_next, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_acted), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_acted)] 9)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_h read_h)

def read_localClass : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def ccls_0 (i : Fin 9) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_h
def cview_0 (i : Fin 9) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 9) (Fin 3) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_0 (i : Fin 9) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1, 2]
def lab_cm_0 (i : Fin 3) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 5 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_1_list : List Nat := read_exact
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_classes
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_classes
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_exact
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_h
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_classes
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨2, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def en_fns_4 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_4 : Machine (Fin 9) (Fin 3) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := read_h
def rec_4 (i : Fin 9) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0, 1, 2]
def lab_4 (i : Fin 3) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_refuted : ¬ Reusable mach_4 rec_4 lab_4 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ rfl rfl rfl

def en_fns_5 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_5 : Machine (Fin 9) (Fin 3) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := read_exact
def rec_5 (i : Fin 9) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0, 1, 2]
def lab_5 (i : Fin 3) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_proved : Reusable mach_5 rec_5 lab_5 := checkReusable_sound rfl

def fw_6_list : List Nat := read_h
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_j
def fq_6 (i : Fin 9) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_7_list : List Nat := read_h
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_k
def fq_7 (i : Fin 9) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 9) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_next read_h)
def fq_8 (i : Fin 9) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 9) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_acted) read_j)
def fq_9 (i : Fin 9) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 9) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_acted) read_k)
def fq_10 (i : Fin 9) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_11_list : List Nat := read_classes
def r_11 (i : Fin 9) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_nextState
def q_11 (i : Fin 9) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := read_nextState
def r_12 (i : Fin 9) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_classes
def q_12 (i : Fin 9) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := read_trace
def r_13 (i : Fin 9) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_classes
def q_13 (i : Fin 9) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨2, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 9) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_onC read_j)
def fq_14 (i : Fin 9) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 9) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_onD read_k)
def fq_15 (i : Fin 9) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_onC, read_onD] 9)
def r_16 (i : Fin 9) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_classes
def q_16 (i : Fin 9) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def r_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_onC] 9)
def r_17 (i : Fin 9) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_classes
def q_17 (i : Fin 9) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨2, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_onD] 9)
def r_18 (i : Fin 9) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_classes
def q_18 (i : Fin 9) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_refuted : ¬ ObeliskUnified.Covers r_18 q_18 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_18 q_18).mpr h)

def ccls_19_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def ccls_19 (i : Fin 9) : Nat := ccls_19_list.getD i.1 0
def cview_19_list : List Nat := read_h
def cview_19 (i : Fin 9) : Nat := cview_19_list.getD i.1 0
def en_fns_cm_19 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_19 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_19 : Machine (Fin 9) (Fin 1) where
  enabled s a := (en_fns_cm_19.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_19.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_cm_19_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_19 (i : Fin 9) : Nat := rec_cm_19_list.getD i.1 0
def lab_cm_19_list : List Nat := [0]
def lab_cm_19 (i : Fin 1) : Nat := lab_cm_19_list.getD i.1 0
theorem j_19_compile_checked : ObeliskDictionary.countDistinctNat ccls_19_list = 2 ∧ ObeliskUnified.Covers ccls_19 cview_19 ∧ Reusable mach_cm_19 rec_cm_19 lab_cm_19 :=
  ⟨by decide, ⟨(fibre_iff ccls_19 cview_19).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_20_list : List Nat := read_h
def r_20 (i : Fin 9) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_localClass
def q_20 (i : Fin 9) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def r_21_list : List Nat := read_localClass
def r_21 (i : Fin 9) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_classes
def q_21 (i : Fin 9) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_refuted : ¬ ObeliskUnified.Covers r_21 q_21 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨2, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_21 q_21).mpr h)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_w_verified
#print axioms alg_p_verified
#print axioms alg_q_verified
#print axioms alg_r_verified
#print axioms alg_s_verified
#print axioms j_0_compile_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_reuse_refuted
#print axioms j_5_reuse_proved
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_covers_proved
#print axioms j_12_covers_proved
#print axioms j_13_covers_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_covers_proved
#print axioms j_17_covers_refuted
#print axioms j_18_covers_refuted
#print axioms j_19_compile_checked
#print axioms j_20_covers_proved
#print axioms j_21_covers_refuted
end Cert_Being
