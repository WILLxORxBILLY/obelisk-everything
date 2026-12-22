import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Reduced
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_3_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, true, false, true, false, false, false]
def fq_3 (i : Fin 8) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def fw_4_list : List Nat := [0, 0, 1, 0, 1, 0, 0, 0]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, true, false, true, false, false, true]
def fq_4 (i : Fin 8) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_5_list : List Nat := [0, 0, 0, 1, 0, 1, 0, 0]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, true, false, true, false, false, true]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_6 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_6 1 fq_6).mp (by decide)⟩

def w_7_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_7_0 (i : Fin 8) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_7_1 (i : Fin 8) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_7_2 (i : Fin 8) : Bool := w_7_2_list.getD i.1 false
def tgt_7_0_list : List Bool := [false, false, true, true, true, true, false, false]
def tgt_7_0 (i : Fin 8) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 8) : Bool := (xor (xor false (w_7_0 x)) (w_7_1 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def tgt_7_1_list : List Bool := [false, true, false, true, false, true, false, true]
def tgt_7_1 (i : Fin 8) : Bool := tgt_7_1_list.getD i.1 false
def out_7_1 (x : Fin 8) : Bool := (xor false (w_7_2 x))
theorem j_7_build_target_1 : out_7_1 = tgt_7_1 := checkBoolEq_sound rfl

def bw_8_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_8_0 (i : Fin 8) : Bool := bw_8_0_list.getD i.1 false
def bw_8_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_8_1 (i : Fin 8) : Bool := bw_8_1_list.getD i.1 false
def bw_8_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_8_2 (i : Fin 8) : Bool := bw_8_2_list.getD i.1 false
def ftgt_8_list : List Bool := [false, false, true, false, true, false, false, false]
def ftgt_8 (i : Fin 8) : Bool := ftgt_8_list.getD i.1 false
inductive Bank_8 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_8 bw_8_0
  | w1 : Bank_8 bw_8_1
  | w2 : Bank_8 bw_8_2
def cancelS_8 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_8_build0_refuted : ¬ InAffine Bank_8 ftgt_8 := by
  apply cancellation_refutes_free_build cancelS_8 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_9_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_9_0 (i : Fin 8) : Bool := w_9_0_list.getD i.1 false
def w_9_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_9_1 (i : Fin 8) : Bool := w_9_1_list.getD i.1 false
def w_9_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_9_2 (i : Fin 8) : Bool := w_9_2_list.getD i.1 false
def w_9_3 (x : Fin 8) : Bool := (xor (xor false (w_9_0 x)) (w_9_1 x)) && (xor true (w_9_2 x))
def tgt_9_0_list : List Bool := [false, false, true, false, true, false, false, false]
def tgt_9_0 (i : Fin 8) : Bool := tgt_9_0_list.getD i.1 false
def out_9_0 (x : Fin 8) : Bool := (xor false (w_9_3 x))
theorem j_9_build_target_0 : out_9_0 = tgt_9_0 := checkBoolEq_sound rfl

def tgt_9_1_list : List Bool := [false, false, false, true, false, true, false, false]
def tgt_9_1 (i : Fin 8) : Bool := tgt_9_1_list.getD i.1 false
def out_9_1 (x : Fin 8) : Bool := (xor (xor (xor false (w_9_0 x)) (w_9_1 x)) (w_9_3 x))
theorem j_9_build_target_1 : out_9_1 = tgt_9_1 := checkBoolEq_sound rfl

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_build_target_0
#print axioms j_7_build_target_1
#print axioms j_8_build0_refuted
#print axioms j_9_build_target_0
#print axioms j_9_build_target_1
end Cert_Reduced
