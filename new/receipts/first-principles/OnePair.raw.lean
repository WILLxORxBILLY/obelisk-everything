import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OnePair
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_plane : List (Fin 2 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_live : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_plane)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_plane)

def read_d : List Nat := (ObeliskDictionary.otherNatLists read_u read_v)

def read_j : List Nat := (ObeliskDictionary.changeNatLists read_u read_v)

def read_r : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live)

def read_s : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_live)

def fw_0_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_zero case_plane)
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_d (ObeliskDictionary.compareProfileCases modelD alg_p case_plane))
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := read_d
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_j
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := read_d
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_j
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_3_list : List Nat := read_d
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_j
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_j
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_d, read_u] 4)
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_j
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def dreads_cols_6 : List (List Nat) := [read_u, read_v]
def dreads_6 (x : Fin 4) (r : Fin 2) : Bool := ((dreads_cols_6.getD r.1 []).getD x.1 0) != 0
def dtgt_6_nat_list : List Nat := read_j
def dtgt_6 (i : Fin 4) : Bool := (dtgt_6_nat_list.getD i.1 0) != 0
def dform_6 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.bit false))))
theorem j_6_derive_proved : ∀ x : Fin 4, dform_6.eval (dreads_6 x) = dtgt_6 x := by decide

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

def w_8_0_list : List Bool := [false, false, true, true]
def w_8_0 (i : Fin 4) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, true, false, true]
def w_8_1 (i : Fin 4) : Bool := w_8_1_list.getD i.1 false
def w_8_2 (x : Fin 4) : Bool := (xor true (w_8_0 x)) && (xor true (w_8_1 x))
def tgt_8_0_list : List Bool := [false, false, false, true]
def tgt_8_0 (i : Fin 4) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_8_0 x)) (w_8_1 x)) (w_8_2 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def w_9_0_list : List Bool := [false, false, true, true]
def w_9_0 (i : Fin 4) : Bool := w_9_0_list.getD i.1 false
def w_9_1_list : List Bool := [false, true, false, true]
def w_9_1 (i : Fin 4) : Bool := w_9_1_list.getD i.1 false
def w_9_2 (x : Fin 4) : Bool := (xor true (w_9_0 x)) && (xor true (w_9_1 x))
def tgt_9_0_list : List Bool := [true, true, true, false]
def tgt_9_0 (i : Fin 4) : Bool := tgt_9_0_list.getD i.1 false
def out_9_0 (x : Fin 4) : Bool := (xor (xor (xor false (w_9_0 x)) (w_9_1 x)) (w_9_2 x))
theorem j_9_build_target_0 : out_9_0 = tgt_9_0 := checkBoolEq_sound rfl

def epanel_9_list : List Nat := [1, 1, 1, 0]
def epanel_9 (i : Fin 4) : Nat := epanel_9_list.getD i.1 0
def etgt_9_list : List Nat := [0, 0, 0, 1]
def etgt_9 (i : Fin 4) : Nat := etgt_9_list.getD i.1 0
theorem j_9_encode_covers : ObeliskUnified.Covers epanel_9 etgt_9 := (fibre_iff epanel_9 etgt_9).mp (checkFibre_sound rfl)

def w_10_0_list : List Bool := [false, false, true, true]
def w_10_0 (i : Fin 4) : Bool := w_10_0_list.getD i.1 false
def w_10_1_list : List Bool := [false, true, false, true]
def w_10_1 (i : Fin 4) : Bool := w_10_1_list.getD i.1 false
def tgt_10_0_list : List Bool := [true, true, false, false]
def tgt_10_0 (i : Fin 4) : Bool := tgt_10_0_list.getD i.1 false
def out_10_0 (x : Fin 4) : Bool := (xor true (w_10_0 x))
theorem j_10_build_target_0 : out_10_0 = tgt_10_0 := checkBoolEq_sound rfl

def tgt_10_1_list : List Bool := [true, false, true, false]
def tgt_10_1 (i : Fin 4) : Bool := tgt_10_1_list.getD i.1 false
def out_10_1 (x : Fin 4) : Bool := (xor true (w_10_1 x))
theorem j_10_build_target_1 : out_10_1 = tgt_10_1 := checkBoolEq_sound rfl

def epanel_10_list : List Nat := [3, 1, 2, 0]
def epanel_10 (i : Fin 4) : Nat := epanel_10_list.getD i.1 0
def etgt_10_list : List Nat := [0, 0, 0, 1]
def etgt_10 (i : Fin 4) : Nat := etgt_10_list.getD i.1 0
theorem j_10_encode_covers : ObeliskUnified.Covers epanel_10 etgt_10 := (fibre_iff epanel_10 etgt_10).mp (checkFibre_sound rfl)

def ccls_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))])
def ccls_11 (i : Fin 4) : Nat := ccls_11_list.getD i.1 0
def cview_11_list : List Nat := read_u
def cview_11 (i : Fin 4) : Nat := cview_11_list.getD i.1 0
def en_fns_cm_11 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_11 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_11.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_11 (i : Fin 4) : Nat := rec_cm_11_list.getD i.1 0
def lab_cm_11_list : List Nat := [0]
def lab_cm_11 (i : Fin 1) : Nat := lab_cm_11_list.getD i.1 0
theorem j_11_compile_checked : ObeliskDictionary.countDistinctNat ccls_11_list = 2 ∧ ObeliskUnified.Covers ccls_11 cview_11 ∧ Reusable mach_cm_11 rec_cm_11 lab_cm_11 :=
  ⟨by decide, ⟨(fibre_iff ccls_11 cview_11).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_12 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))]
def mach_12 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_12.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_12_list : List Nat := read_u
def rec_12 (i : Fin 4) : Nat := rec_12_list.getD i.1 0
def lab_12_list : List Nat := [0]
def lab_12 (i : Fin 1) : Nat := lab_12_list.getD i.1 0
theorem j_12_reuse_proved : Reusable mach_12 rec_12 lab_12 := checkReusable_sound rfl

def ccls_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))])
def ccls_13 (i : Fin 4) : Nat := ccls_13_list.getD i.1 0
def cview_13_list : List Nat := read_u
def cview_13 (i : Fin 4) : Nat := cview_13_list.getD i.1 0
def en_fns_cm_13 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_13 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_cm_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_13.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_13_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_13 (i : Fin 4) : Nat := rec_cm_13_list.getD i.1 0
def lab_cm_13_list : List Nat := [0, 1]
def lab_cm_13 (i : Fin 2) : Nat := lab_cm_13_list.getD i.1 0
theorem j_13_compile_checked : ObeliskDictionary.countDistinctNat ccls_13_list = 4 ∧ ObeliskUnified.Covers ccls_13 cview_13 ∧ Reusable mach_cm_13 rec_cm_13 lab_cm_13 :=
  ⟨by decide, ⟨(fibre_iff ccls_13 cview_13).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_14 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))]
def mach_14 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_14.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_14_list : List Nat := read_u
def rec_14 (i : Fin 4) : Nat := rec_14_list.getD i.1 0
def lab_14_list : List Nat := [0, 1]
def lab_14 (i : Fin 2) : Nat := lab_14_list.getD i.1 0
theorem j_14_reuse_refuted : ¬ Reusable mach_14 rec_14 lab_14 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def en_fns_15 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_15 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_plane (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_plane.getD s (fun (_ : Fin 2) => false)))))]
def mach_15 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_15.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_15.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def rec_15 (i : Fin 4) : Nat := rec_15_list.getD i.1 0
def lab_15_list : List Nat := [0, 1]
def lab_15 (i : Fin 2) : Nat := lab_15_list.getD i.1 0
theorem j_15_reuse_proved : Reusable mach_15 rec_15 lab_15 := checkReusable_sound rfl

def w_16_0_list : List Bool := [false, true, true]
def w_16_0 (i : Fin 3) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [true, false, true]
def w_16_1 (i : Fin 3) : Bool := w_16_1_list.getD i.1 false
def tgt_16_0_list : List Bool := [false, false, true]
def tgt_16_0 (i : Fin 3) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 3) : Bool := (xor (xor true (w_16_0 x)) (w_16_1 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def ccls_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_r [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_17 (i : Fin 3) : Nat := ccls_17_list.getD i.1 0
def cview_17_list : List Nat := read_r
def cview_17 (i : Fin 3) : Nat := cview_17_list.getD i.1 0
def en_fns_cm_17 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_17 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_17 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_17.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_17.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_r [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_17 (i : Fin 3) : Nat := rec_cm_17_list.getD i.1 0
def lab_cm_17_list : List Nat := [0, 1]
def lab_cm_17 (i : Fin 2) : Nat := lab_cm_17_list.getD i.1 0
theorem j_17_compile_checked : ObeliskDictionary.countDistinctNat ccls_17_list = 3 ∧ ObeliskUnified.Covers ccls_17 cview_17 ∧ Reusable mach_cm_17 rec_cm_17 lab_cm_17 :=
  ⟨by decide, ⟨(fibre_iff ccls_17 cview_17).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_p_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_derive_proved
#print axioms j_7_build0_refuted
#print axioms j_8_build_target_0
#print axioms j_9_build_target_0
#print axioms j_9_encode_covers
#print axioms j_10_build_target_0
#print axioms j_10_build_target_1
#print axioms j_10_encode_covers
#print axioms j_11_compile_checked
#print axioms j_12_reuse_proved
#print axioms j_13_compile_checked
#print axioms j_14_reuse_refuted
#print axioms j_15_reuse_proved
#print axioms j_16_build_target_0
#print axioms j_17_compile_checked
end Cert_OnePair
