import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OneHit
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

def case_afterC : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_w), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_q), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_r), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_s)]

def read_h : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_space)

def read_j : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_space)

def read_futureClass : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])

def read_signal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_afterC)

def read_guardAfter : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_afterC)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_h read_h)

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def ccls_0 (i : Fin 9) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_h
def cview_0 (i : Fin 9) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 9) (Fin 2) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 9 read_h [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_space (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_space.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_0 (i : Fin 9) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1]
def lab_cm_0 (i : Fin 2) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 3 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_j] 9)
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_futureClass
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_futureClass
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_j] 9)
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_h
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_futureClass
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := read_h
def fw_4 (i : Fin 9) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_j
def fq_4 (i : Fin 9) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 9) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_signal read_j)
def fq_5 (i : Fin 9) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_guardAfter read_j)
def fq_6 (i : Fin 9) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_j
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_h read_signal)
def fq_7 (i : Fin 9) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_8_list : List Nat := read_j
def fw_8 (i : Fin 9) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_signal
def fq_8 (i : Fin 9) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_signal] 9)
def r_9 (i : Fin 9) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_futureClass
def q_9 (i : Fin 9) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := read_futureClass
def r_10 (i : Fin 9) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_h, read_signal] 9)
def q_10 (i : Fin 9) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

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
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
end Cert_OneHit
