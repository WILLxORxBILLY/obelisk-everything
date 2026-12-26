import ForceDictionary
set_option autoImplicit false
namespace Cert_Ask
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def r_3_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def r_6_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_6 (i : Fin 16) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def q_6 (i : Fin 16) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_7 (i : Fin 16) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0]
def q_7 (i : Fin 16) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0]
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_9 (i : Fin 16) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 10) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 8 10) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 4 5) := by decide

def fw_13_list : List Nat := [1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0]
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def fq_13 (i : Fin 16) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_14_list : List Nat := [1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_15_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_15_0 (i : Fin 16) : Bool := w_15_0_list.getD i.1 false
def w_15_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_15_1 (i : Fin 16) : Bool := w_15_1_list.getD i.1 false
def tgt_15_0_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def tgt_15_0 (i : Fin 16) : Bool := tgt_15_0_list.getD i.1 false
def out_15_0 (x : Fin 16) : Bool := (xor (xor false (w_15_0 x)) (w_15_1 x))
theorem j_15_build_target_0 : out_15_0 = tgt_15_0 := checkBoolEq_sound rfl

def bw_16_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def bw_16_0 (i : Fin 16) : Bool := bw_16_0_list.getD i.1 false
def bw_16_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def bw_16_1 (i : Fin 16) : Bool := bw_16_1_list.getD i.1 false
def ftgt_16_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def ftgt_16 (i : Fin 16) : Bool := ftgt_16_list.getD i.1 false
inductive Bank_16 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_16 bw_16_0
  | w1 : Bank_16 bw_16_1
def cancelS_16 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨1, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨3, by decide⟩ : Fin 16)]
theorem j_16_build0_refuted : ¬ InAffine Bank_16 ftgt_16 := by
  apply cancellation_refutes_free_build cancelS_16 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_17_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_17_0 (i : Fin 16) : Bool := w_17_0_list.getD i.1 false
def w_17_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_17_1 (i : Fin 16) : Bool := w_17_1_list.getD i.1 false
def w_17_2 (x : Fin 16) : Bool := (xor true (w_17_0 x)) && (xor true (w_17_1 x))
def tgt_17_0_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def tgt_17_0 (i : Fin 16) : Bool := tgt_17_0_list.getD i.1 false
def out_17_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_17_0 x)) (w_17_1 x)) (w_17_2 x))
theorem j_17_build_target_0 : out_17_0 = tgt_17_0 := checkBoolEq_sound rfl

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_proved
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_proved
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_build_target_0
#print axioms j_16_build0_refuted
#print axioms j_17_build_target_0
end Cert_Ask
