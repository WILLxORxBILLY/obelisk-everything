import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Orientation
open ObeliskFundamental

def fw_0_list : List Nat := [0, 1, 2, 2]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, false, true]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 1, 2, 2]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_2_list : List Nat := [0, 1, 2, 2]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, false, true]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 2 fq_2 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def fw_3_list : List Nat := [0, 1, 2, 2]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, false, true]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 3 fq_3 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_3 i ≠ 3) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_3 3 fq_3).mp (by decide)⟩

def fw_4_list : List Nat := [0, 1, 1, 0]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, true, true]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_5_list : List Nat := [0, 1, 1, 0]
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, true, true]
def fq_5 (i : Fin 4) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_6_list : List Nat := [0, 1, 1, 0]
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 1, 1]
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 1, 2, 3]
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 1, 0, 1]
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def fw_8_list : List Nat := [1, 1, 1, 1]
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := [0, 0, 0, 0]
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [1, 1, 1, 1]
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := [1, 1, 1, 1]
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true, true, true, true]
def fq_10 (i : Fin 4) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_11_list : List Nat := [0, 1, 2, 3]
def pr_11 (i : Fin 4) : Nat := pr_11_list.getD i.1 0
def pid_11 (i : Fin 4) : Nat := i.1
theorem j_11_perp_checked : ObeliskUnified.Covers pr_11 pid_11 := (fibre_iff pr_11 pid_11).mp (checkFibre_sound rfl)

def cq_12_0_list : List Bool := [false, false, true, true]
def cq_12_0 (i : Fin 4) : Bool := cq_12_0_list.getD i.1 false
def cq_12_1_list : List Bool := [false, true, true, false]
def cq_12_1 (i : Fin 4) : Bool := cq_12_1_list.getD i.1 false
def csub_12 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_12_cancel_checked : (2 ≤ csub_12.length ∧ csub_12.length % 2 = 0) ∧ cancels csub_12 cq_12_0 = false ∧ cancels csub_12 cq_12_1 = false := by decide

def cq_13_0_list : List Bool := [false, false, true, true]
def cq_13_0 (i : Fin 4) : Bool := cq_13_0_list.getD i.1 false
def cq_13_1_list : List Bool := [false, true, true, false]
def cq_13_1 (i : Fin 4) : Bool := cq_13_1_list.getD i.1 false
def cq_13_2_list : List Bool := [false, false, false, true]
def cq_13_2 (i : Fin 4) : Bool := cq_13_2_list.getD i.1 false
def csub_13 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_13_cancel_checked : ¬ ((2 ≤ csub_13.length ∧ csub_13.length % 2 = 0) ∧ cancels csub_13 cq_13_0 = false ∧ cancels csub_13 cq_13_1 = false ∧ cancels csub_13 cq_13_2 = false) := by decide

def dreads_mat_14 : List (List Bool) := [[false, false], [false, true], [true, true], [true, false]]
def dreads_14 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_14.getD x.1 []).getD r.1 false
def dtgt_14_list : List Bool := [false, false, false, true]
def dtgt_14 (i : Fin 4) : Bool := dtgt_14_list.getD i.1 false
def dform_14 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.bit false))))
theorem j_14_derive_proved : ∀ x : Fin 4, dform_14.eval (dreads_14 x) = dtgt_14 x := by decide

def bw_15_0_list : List Bool := [false, false, true, true]
def bw_15_0 (i : Fin 4) : Bool := bw_15_0_list.getD i.1 false
def bw_15_1_list : List Bool := [false, true, true, false]
def bw_15_1 (i : Fin 4) : Bool := bw_15_1_list.getD i.1 false
def ftgt_15_list : List Bool := [false, false, false, true]
def ftgt_15 (i : Fin 4) : Bool := ftgt_15_list.getD i.1 false
inductive Bank_15 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_15 bw_15_0
  | w1 : Bank_15 bw_15_1
def cancelS_15 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_15_build0_refuted : ¬ InAffine Bank_15 ftgt_15 := by
  apply cancellation_refutes_free_build cancelS_15 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_16_0_list : List Bool := [false, false, true, true]
def w_16_0 (i : Fin 4) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [false, true, true, false]
def w_16_1 (i : Fin 4) : Bool := w_16_1_list.getD i.1 false
def w_16_2 (x : Fin 4) : Bool := (xor true (w_16_0 x)) && (xor (xor true (w_16_0 x)) (w_16_1 x))
def tgt_16_0_list : List Bool := [false, false, false, true]
def tgt_16_0 (i : Fin 4) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 4) : Bool := (xor (xor true (w_16_1 x)) (w_16_2 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def w_17_0_list : List Bool := [false, false, true, true]
def w_17_0 (i : Fin 4) : Bool := w_17_0_list.getD i.1 false
def w_17_1_list : List Bool := [false, true, true, false]
def w_17_1 (i : Fin 4) : Bool := w_17_1_list.getD i.1 false
def tgt_17_0_list : List Bool := [true, true, false, false]
def tgt_17_0 (i : Fin 4) : Bool := tgt_17_0_list.getD i.1 false
def out_17_0 (x : Fin 4) : Bool := (xor true (w_17_0 x))
theorem j_17_build_target_0 : out_17_0 = tgt_17_0 := checkBoolEq_sound rfl

def tgt_17_1_list : List Bool := [true, false, true, false]
def tgt_17_1 (i : Fin 4) : Bool := tgt_17_1_list.getD i.1 false
def out_17_1 (x : Fin 4) : Bool := (xor (xor true (w_17_0 x)) (w_17_1 x))
theorem j_17_build_target_1 : out_17_1 = tgt_17_1 := checkBoolEq_sound rfl

def epanel_17_list : List Nat := [3, 1, 2, 0]
def epanel_17 (i : Fin 4) : Nat := epanel_17_list.getD i.1 0
def etgt_17_list : List Nat := [0, 0, 0, 1]
def etgt_17 (i : Fin 4) : Nat := etgt_17_list.getD i.1 0
theorem j_17_encode_covers : ObeliskUnified.Covers epanel_17 etgt_17 := (fibre_iff epanel_17 etgt_17).mp (checkFibre_sound rfl)

def og_gens_18 : List Nat := [15, 12, 6]
def og_aff_18 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_18.getD i 0) else acc) 0
def og_in_ext_18 (g t : Nat) : Bool := (List.range 8).any (fun c => let base := og_aff_18 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_18 : Bool := (List.range 8).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_18 a) &&& (og_aff_18 b); ([8] : List Nat).all (fun t => og_in_ext_18 g t)))
theorem j_18_encode_w1_b1_refuted : og_one_gate_feasible_18 = false := by decide

def w_19_0_list : List Bool := [false, false, true, true]
def w_19_0 (i : Fin 4) : Bool := w_19_0_list.getD i.1 false
def w_19_1_list : List Bool := [false, true, true, false]
def w_19_1 (i : Fin 4) : Bool := w_19_1_list.getD i.1 false
def w_19_2 (x : Fin 4) : Bool := (xor true (w_19_0 x)) && (xor (xor true (w_19_0 x)) (w_19_1 x))
def tgt_19_0_list : List Bool := [true, true, true, false]
def tgt_19_0 (i : Fin 4) : Bool := tgt_19_0_list.getD i.1 false
def out_19_0 (x : Fin 4) : Bool := (xor (xor false (w_19_1 x)) (w_19_2 x))
theorem j_19_build_target_0 : out_19_0 = tgt_19_0 := checkBoolEq_sound rfl

def epanel_19_list : List Nat := [1, 1, 1, 0]
def epanel_19 (i : Fin 4) : Nat := epanel_19_list.getD i.1 0
def etgt_19_list : List Nat := [0, 0, 0, 1]
def etgt_19 (i : Fin 4) : Nat := etgt_19_list.getD i.1 0
theorem j_19_encode_covers : ObeliskUnified.Covers epanel_19 etgt_19 := (fibre_iff epanel_19 etgt_19).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_perp_checked
#print axioms j_12_cancel_checked
#print axioms j_13_cancel_checked
#print axioms j_14_derive_proved
#print axioms j_15_build0_refuted
#print axioms j_16_build_target_0
#print axioms j_17_build_target_0
#print axioms j_17_build_target_1
#print axioms j_17_encode_covers
#print axioms j_18_encode_w1_b1_refuted
#print axioms j_19_build_target_0
#print axioms j_19_encode_covers
end Cert_Orientation
