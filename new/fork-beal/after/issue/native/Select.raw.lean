import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Select
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_2_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_3 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_3 1 fq_3).mp (by decide)⟩

def fw_4_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_5_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def fw_6_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, true, true, false, false, true, true, false, false, false, true, false, false, false, false]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 4 1) := by decide

def fw_7_list : List Nat := [1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_8_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true, true, true, false, true, true, true, false, true, true, true, false, true, true, true]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def r_9_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := [0, 1, 2, 2, 0, 0, 2, 2, 3, 3, 4, 5, 3, 3, 4, 4]
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0]
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def w_14_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_14_0 (i : Fin 16) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_14_1 (i : Fin 16) : Bool := w_14_1_list.getD i.1 false
def w_14_2_list : List Bool := [false, true, true, true, false, false, true, true, false, false, false, true, false, false, false, false]
def w_14_2 (i : Fin 16) : Bool := w_14_2_list.getD i.1 false
def w_14_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_14_3 (i : Fin 16) : Bool := w_14_3_list.getD i.1 false
def w_14_4 (x : Fin 16) : Bool := (xor true (w_14_0 x)) && (xor true (w_14_1 x))
def tgt_14_0_list : List Bool := [true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false]
def tgt_14_0 (i : Fin 16) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 16) : Bool := (xor false (w_14_4 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

def bw_15_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def bw_15_0 (i : Fin 16) : Bool := bw_15_0_list.getD i.1 false
def bw_15_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def bw_15_1 (i : Fin 16) : Bool := bw_15_1_list.getD i.1 false
def bw_15_2_list : List Bool := [false, true, true, true, false, false, true, true, false, false, false, true, false, false, false, false]
def bw_15_2 (i : Fin 16) : Bool := bw_15_2_list.getD i.1 false
def bw_15_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_15_3 (i : Fin 16) : Bool := bw_15_3_list.getD i.1 false
def ftgt_15_list : List Bool := [true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false]
def ftgt_15 (i : Fin 16) : Bool := ftgt_15_list.getD i.1 false
inductive Bank_15 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_15 bw_15_0
  | w1 : Bank_15 bw_15_1
  | w2 : Bank_15 bw_15_2
  | w3 : Bank_15 bw_15_3
def cancelS_15 : List (Fin 16) := [(⟨1, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨8, by decide⟩ : Fin 16), (⟨10, by decide⟩ : Fin 16)]
theorem j_15_build0_refuted : ¬ InAffine Bank_15 ftgt_15 := by
  apply cancellation_refutes_free_build cancelS_15 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_16_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def w_16_0 (i : Fin 16) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [false, true, false, true, true, true, false, true, false, false, false, true, true, true, true, true]
def w_16_1 (i : Fin 16) : Bool := w_16_1_list.getD i.1 false
def w_16_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_16_2 (i : Fin 16) : Bool := w_16_2_list.getD i.1 false
def w_16_3 (x : Fin 16) : Bool := (xor true (w_16_0 x)) && (xor true (w_16_1 x))
def tgt_16_0_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def tgt_16_0 (i : Fin 16) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 16) : Bool := (xor true (w_16_3 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def bw_17_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, true, true, true, true, true, true]
def bw_17_0 (i : Fin 16) : Bool := bw_17_0_list.getD i.1 false
def bw_17_1_list : List Bool := [false, true, false, true, true, true, false, true, false, false, false, true, true, true, true, true]
def bw_17_1 (i : Fin 16) : Bool := bw_17_1_list.getD i.1 false
def bw_17_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_17_2 (i : Fin 16) : Bool := bw_17_2_list.getD i.1 false
def ftgt_17_list : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def ftgt_17 (i : Fin 16) : Bool := ftgt_17_list.getD i.1 false
inductive Bank_17 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_17 bw_17_0
  | w1 : Bank_17 bw_17_1
  | w2 : Bank_17 bw_17_2
def cancelS_17 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨1, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨3, by decide⟩ : Fin 16)]
theorem j_17_build0_refuted : ¬ InAffine Bank_17 ftgt_17 := by
  apply cancellation_refutes_free_build cancelS_17 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_build_target_0
#print axioms j_15_build0_refuted
#print axioms j_16_build_target_0
#print axioms j_17_build0_refuted
end Cert_Select
