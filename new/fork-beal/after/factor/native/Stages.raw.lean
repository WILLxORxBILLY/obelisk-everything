import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Stages
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_0_0 (i : Fin 16) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_1 (i : Fin 16) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_0_2 (i : Fin 16) : Bool := w_0_2_list.getD i.1 false
def w_0_3 (x : Fin 16) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_0_0 (i : Fin 16) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_0_0 x)) (w_0_1 x)) (w_0_3 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def bw_1_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def bw_1_0 (i : Fin 16) : Bool := bw_1_0_list.getD i.1 false
def bw_1_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def bw_1_1 (i : Fin 16) : Bool := bw_1_1_list.getD i.1 false
def bw_1_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_1_2 (i : Fin 16) : Bool := bw_1_2_list.getD i.1 false
def ftgt_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def ftgt_1 (i : Fin 16) : Bool := ftgt_1_list.getD i.1 false
inductive Bank_1 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_1 bw_1_0
  | w1 : Bank_1 bw_1_1
  | w2 : Bank_1 bw_1_2
def cancelS_1 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨4, by decide⟩ : Fin 16), (⟨8, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16)]
theorem j_1_build0_refuted : ¬ InAffine Bank_1 ftgt_1 := by
  apply cancellation_refutes_free_build cancelS_1 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_2_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_2_2 (i : Fin 16) : Bool := w_2_2_list.getD i.1 false
def w_2_3 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor true (w_2_1 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_2_0 x)) (w_2_1 x)) (w_2_3 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def bw_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def bw_3_0 (i : Fin 16) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def bw_3_1 (i : Fin 16) : Bool := bw_3_1_list.getD i.1 false
def bw_3_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_3_2 (i : Fin 16) : Bool := bw_3_2_list.getD i.1 false
def ftgt_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def ftgt_3 (i : Fin 16) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
  | w2 : Bank_3 bw_3_2
def cancelS_3 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16), (⟨14, by decide⟩ : Fin 16)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_4_2 (i : Fin 16) : Bool := w_4_2_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def tgt_4_0 (i : Fin 16) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 16) : Bool := (xor (xor false (w_4_0 x)) (w_4_1 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_5_0 (i : Fin 16) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_5_1 (i : Fin 16) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_5_2 (i : Fin 16) : Bool := w_5_2_list.getD i.1 false
def w_5_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_5_3 (i : Fin 16) : Bool := w_5_3_list.getD i.1 false
def w_5_4_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_5_4 (i : Fin 16) : Bool := w_5_4_list.getD i.1 false
def w_5_5 (x : Fin 16) : Bool := (xor true (w_5_0 x)) && (xor true (w_5_1 x))
def w_5_6 (x : Fin 16) : Bool := (xor (xor (xor false (w_5_0 x)) (w_5_1 x)) (w_5_5 x)) && (xor true (w_5_2 x))
def tgt_5_0_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def tgt_5_0 (i : Fin 16) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor (xor false (w_5_0 x)) (w_5_1 x)) (w_5_2 x)) (w_5_3 x)) (w_5_5 x)) (w_5_6 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def og_gens_6 : List Nat := [65535, 65280, 61680, 52428]
def og_aff_6 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_6.getD i 0) else acc) 0
def og_in_ext_6 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_6 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_6 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_6 a) &&& (og_aff_6 b); ([49152] : List Nat).all (fun t => og_in_ext_6 g t)))
theorem j_6_build1_refuted : og_one_gate_feasible_6 = false := by decide

def fw_7_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 14 1) := by decide

def fw_9_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_9 (i : Fin 16) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 1 14) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def r_13_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 2, 2, 3, 3]
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def r_14_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3]
def r_14 (i : Fin 16) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_14 (i : Fin 16) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3]
def r_15 (i : Fin 16) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def q_15 (i : Fin 16) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 4, 5]
def r_16 (i : Fin 16) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_16 (i : Fin 16) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 4, 5]
def r_17 (i : Fin 16) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_17 (i : Fin 16) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 4, 5]
def r_18 (i : Fin 16) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_18 (i : Fin 16) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_refuted : ¬ ObeliskUnified.Covers r_18 q_18 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_18 q_18).mpr h)

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_19 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_19 1 fq_19).mp (by decide)⟩

def fw_20_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 1 9) := by decide

def fw_21_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.free 1 5) := by decide

def fw_22_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_23_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 13) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 13) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 13) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_27 (i : Fin 16) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = (ObeliskDictionary.ForceVal.forcedTrue 13) := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_28 (i : Fin 16) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_29 (i : Fin 16) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_29 (i : Fin 16) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_30 (i : Fin 16) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_30 (i : Fin 16) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]
def fw_31 (i : Fin 16) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_31 (i : Fin 16) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 14) := by decide

def fw_32_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_32 (i : Fin 16) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 16) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_33 (i : Fin 16) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_33 (i : Fin 16) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 1 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_34 (i : Fin 16) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [true, false, true, false, true, false, true, false, true, false, true, false, true, false, false, true]
def fq_34 (i : Fin 16) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 1 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_35_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_35 (i : Fin 16) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_35 (i : Fin 16) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def w_36_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def w_36_0 (i : Fin 16) : Bool := w_36_0_list.getD i.1 false
def w_36_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def w_36_1 (i : Fin 16) : Bool := w_36_1_list.getD i.1 false
def w_36_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_36_2 (i : Fin 16) : Bool := w_36_2_list.getD i.1 false
def tgt_36_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false]
def tgt_36_0 (i : Fin 16) : Bool := tgt_36_0_list.getD i.1 false
def out_36_0 (x : Fin 16) : Bool := (xor true (w_36_1 x))
theorem j_36_build_target_0 : out_36_0 = tgt_36_0 := checkBoolEq_sound rfl

def r_37_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2]
def r_37 (i : Fin 16) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def q_37 (i : Fin 16) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_proved : ObeliskUnified.Covers r_37 q_37 := (fibre_iff r_37 q_37).mp (checkFibre_sound rfl)

def r_38_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2]
def r_38 (i : Fin 16) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_38 (i : Fin 16) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_refuted : ¬ ObeliskUnified.Covers r_38 q_38 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_38 q_38).mpr h)

def fw_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_39 (i : Fin 16) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_39 (i : Fin 16) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 1 fq_39 = (ObeliskDictionary.ForceVal.forcedTrue 12) := by decide

def fw_40_list : List Nat := [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0]
def fw_40 (i : Fin 16) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_40 (i : Fin 16) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 1 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_41_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_41 (i : Fin 16) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def fq_41 (i : Fin 16) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_41 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_41 1 fq_41).mp (by decide)⟩

def fw_42_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_42 (i : Fin 16) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_42 (i : Fin 16) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 1 fq_42 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_43_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def fw_43 (i : Fin 16) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_43 (i : Fin 16) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 1 fq_43 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def r_44_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 2, 2, 3, 3]
def r_44 (i : Fin 16) : Nat := r_44_list.getD i.1 0
def q_44_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]
def q_44 (i : Fin 16) : Nat := q_44_list.getD i.1 0
theorem j_44_covers_proved : ObeliskUnified.Covers r_44 q_44 := (fibre_iff r_44 q_44).mp (checkFibre_sound rfl)

def r_45_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 2, 2, 3, 3]
def r_45 (i : Fin 16) : Nat := r_45_list.getD i.1 0
def q_45_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_45 (i : Fin 16) : Nat := q_45_list.getD i.1 0
theorem j_45_covers_refuted : ¬ ObeliskUnified.Covers r_45 q_45 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_45 q_45).mpr h)

def fw_46_list : List Nat := [1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_46 (i : Fin 16) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_46 (i : Fin 16) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 1 fq_46 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def w_47_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def w_47_0 (i : Fin 16) : Bool := w_47_0_list.getD i.1 false
def w_47_1_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def w_47_1 (i : Fin 16) : Bool := w_47_1_list.getD i.1 false
def w_47_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_47_2 (i : Fin 16) : Bool := w_47_2_list.getD i.1 false
def w_47_3 (x : Fin 16) : Bool := (xor true (w_47_0 x)) && (xor (xor false (w_47_0 x)) (w_47_1 x))
def tgt_47_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def tgt_47_0 (i : Fin 16) : Bool := tgt_47_0_list.getD i.1 false
def out_47_0 (x : Fin 16) : Bool := (xor (xor false (w_47_1 x)) (w_47_3 x))
theorem j_47_build_target_0 : out_47_0 = tgt_47_0 := checkBoolEq_sound rfl

def bw_48_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def bw_48_0 (i : Fin 16) : Bool := bw_48_0_list.getD i.1 false
def bw_48_1_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def bw_48_1 (i : Fin 16) : Bool := bw_48_1_list.getD i.1 false
def bw_48_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_48_2 (i : Fin 16) : Bool := bw_48_2_list.getD i.1 false
def ftgt_48_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def ftgt_48 (i : Fin 16) : Bool := ftgt_48_list.getD i.1 false
inductive Bank_48 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_48 bw_48_0
  | w1 : Bank_48 bw_48_1
  | w2 : Bank_48 bw_48_2
def cancelS_48 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨6, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16), (⟨14, by decide⟩ : Fin 16)]
theorem j_48_build0_refuted : ¬ InAffine Bank_48 ftgt_48 := by
  apply cancellation_refutes_free_build cancelS_48 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

#print axioms j_0_build_target_0
#print axioms j_1_build0_refuted
#print axioms j_2_build_target_0
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build1_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_proved
#print axioms j_14_covers_proved
#print axioms j_15_covers_refuted
#print axioms j_16_covers_refuted
#print axioms j_17_covers_refuted
#print axioms j_18_covers_refuted
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_build_target_0
#print axioms j_37_covers_proved
#print axioms j_38_covers_refuted
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_covers_proved
#print axioms j_45_covers_refuted
#print axioms j_46_force_checked
#print axioms j_47_build_target_0
#print axioms j_48_build0_refuted
end Cert_Stages
