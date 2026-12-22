import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Profile
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q0 : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_q0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q0) = [false, false] := by decide

def alg_qAB : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_qAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qAB) = [true, true] := by decide

def case_points : List (Fin 2 → Bool) := [alg_q0, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_qAB]

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_points)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_points)

def read_joint : List Nat := (ObeliskDictionary.changeNatLists read_x read_y)

def read_turnedY : List Nat := (ObeliskDictionary.otherNatLists read_x read_y)

def read_nextJoint : List Nat := (ObeliskDictionary.changeNatLists read_x read_turnedY)

def read_recovered : List Nat := (ObeliskDictionary.otherNatLists read_joint read_nextJoint)

def read_delta : List Nat := (ObeliskDictionary.otherNatLists read_recovered read_x)

def read_future : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))])

def fw_0_list : List Nat := [1, 1, 1, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_delta
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := read_joint
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_nextJoint
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_joint, read_x] 4)
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_nextJoint
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))]
def mach_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_joint
def rec_3 (i : Fin 4) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_refuted : ¬ Reusable mach_3 rec_3 lab_3 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def ccls_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))])
def ccls_4 (i : Fin 4) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := read_joint
def cview_4 (i : Fin 4) : Nat := cview_4_list.getD i.1 0
def en_fns_cm_4 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_4 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_4 (i : Fin 4) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0]
def lab_cm_4 (i : Fin 1) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 3 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def rw_5_list : List Nat := read_future
def rw_5 (i : Fin 4) : Nat := rw_5_list.getD i.1 0
def rview_5_list : List Nat := read_joint
def rview_5 (i : Fin 4) : Nat := rview_5_list.getD i.1 0
def rtr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_points (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_points.getD s (fun (_ : Fin 2) => false)))))]
def rstep_5 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_5_reversible_proved : ObeliskUnified.Covers rw_5 (ObeliskUnified.futureView rstep_5 rview_5) ∧ (∀ act x y, ObeliskUnified.Covers rw_5 (fun h => rw_5 (rstep_5 h act)) ∧ (rw_5 (rstep_5 x act) = rw_5 (rstep_5 y act) → rw_5 x = rw_5 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_5 rview_5 rw_5).mpr (by unfold ObeliskUnified.Covers; decide)

def w_6_0_list : List Bool := [false, false, true, true]
def w_6_0 (i : Fin 4) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, true, false, true]
def w_6_1 (i : Fin 4) : Bool := w_6_1_list.getD i.1 false
def w_6_2 (x : Fin 4) : Bool := (xor true (w_6_0 x)) && (xor true (w_6_1 x))
def tgt_6_0_list : List Bool := [false, false, false, true]
def tgt_6_0 (i : Fin 4) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_6_0 x)) (w_6_1 x)) (w_6_2 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def tgt_6_1_list : List Bool := [false, false, true, false]
def tgt_6_1 (i : Fin 4) : Bool := tgt_6_1_list.getD i.1 false
def out_6_1 (x : Fin 4) : Bool := (xor (xor true (w_6_1 x)) (w_6_2 x))
theorem j_6_build_target_1 : out_6_1 = tgt_6_1 := checkBoolEq_sound rfl

def bw_7_0_list : List Bool := [false, false, true, true]
def bw_7_0 (i : Fin 4) : Bool := bw_7_0_list.getD i.1 false
def bw_7_1_list : List Bool := [false, true, false, true]
def bw_7_1 (i : Fin 4) : Bool := bw_7_1_list.getD i.1 false
def ftgt_7_list : List Bool := [false, false, false, true]
def ftgt_7 (i : Fin 4) : Bool := ftgt_7_list.getD i.1 false
inductive Bank_7 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_7 bw_7_0
  | w1 : Bank_7 bw_7_1
def cancelS_7 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_7_build0_refuted : ¬ InAffine Bank_7 ftgt_7 := by
  apply cancellation_refutes_free_build cancelS_7 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

#print axioms modelD_valid
#print axioms alg_q0_verified
#print axioms alg_qAB_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_reuse_refuted
#print axioms j_4_compile_checked
#print axioms j_5_reversible_proved
#print axioms j_6_build_target_0
#print axioms j_6_build_target_1
#print axioms j_7_build0_refuted
end Cert_Profile
