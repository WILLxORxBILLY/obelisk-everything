import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Compact
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false]
def fq_0 (i : Fin 3) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0]
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false]
def fq_1 (i : Fin 3) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0]
def fw_2 (i : Fin 3) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false]
def fq_2 (i : Fin 3) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0]
def fw_3 (i : Fin 3) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, false, false]
def fq_3 (i : Fin 3) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_4_list : List Nat := [0, 0, 0]
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, false]
def fq_4 (i : Fin 3) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_5_list : List Nat := [1, 0, 0]
def fw_5 (i : Fin 3) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, false]
def fq_5 (i : Fin 3) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 1, 0]
def fw_6 (i : Fin 3) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false, false]
def fq_6 (i : Fin 3) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_7_list : List Nat := [0, 0, 0]
def fw_7 (i : Fin 3) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, true]
def fq_7 (i : Fin 3) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 3, fw_7 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_7 1 fq_7).mp (by decide)⟩

def r_8_list : List Nat := [0, 1, 0]
def r_8 (i : Fin 3) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 2]
def q_8 (i : Fin 3) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 0, 1]
def r_9 (i : Fin 3) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 2]
def q_9 (i : Fin 3) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 2]
def r_10 (i : Fin 3) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 1, 2]
def q_10 (i : Fin 3) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def w_11_0_list : List Bool := [true, true, true]
def w_11_0 (i : Fin 3) : Bool := w_11_0_list.getD i.1 false
def w_11_1_list : List Bool := [false, true, false]
def w_11_1 (i : Fin 3) : Bool := w_11_1_list.getD i.1 false
def w_11_2_list : List Bool := [false, false, true]
def w_11_2 (i : Fin 3) : Bool := w_11_2_list.getD i.1 false
def tgt_11_0_list : List Bool := [true, false, false]
def tgt_11_0 (i : Fin 3) : Bool := tgt_11_0_list.getD i.1 false
def out_11_0 (x : Fin 3) : Bool := (xor (xor true (w_11_1 x)) (w_11_2 x))
theorem j_11_build_target_0 : out_11_0 = tgt_11_0 := checkBoolEq_sound rfl

def tgt_11_1_list : List Bool := [false, true, false]
def tgt_11_1 (i : Fin 3) : Bool := tgt_11_1_list.getD i.1 false
def out_11_1 (x : Fin 3) : Bool := (xor false (w_11_1 x))
theorem j_11_build_target_1 : out_11_1 = tgt_11_1 := checkBoolEq_sound rfl

def tgt_11_2_list : List Bool := [false, false, true]
def tgt_11_2 (i : Fin 3) : Bool := tgt_11_2_list.getD i.1 false
def out_11_2 (x : Fin 3) : Bool := (xor false (w_11_2 x))
theorem j_11_build_target_2 : out_11_2 = tgt_11_2 := checkBoolEq_sound rfl

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_proved
#print axioms j_11_build_target_0
#print axioms j_11_build_target_1
#print axioms j_11_build_target_2
end Cert_Compact
