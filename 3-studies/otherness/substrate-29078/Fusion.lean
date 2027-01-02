import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fusion
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_3_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 1]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, true, false, false, true, true, true]
def fq_4 (i : Fin 8) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 3 7) := by decide

def fw_5_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1]
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, true, false, false, true, true, true]
def fq_5 (i : Fin 8) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 3 7) := by decide

def fw_6_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, true, false, false, true, true, true]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 2 fq_6 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_6 i ≠ 2) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_6 2 fq_6).mp (by decide)⟩

def dreads_mat_7 : List (List Bool) := [[false, false, false], [false, true, false], [true, false, false], [true, true, false], [false, false, true], [false, true, true], [true, false, true], [true, true, true]]
def dreads_7 (x : Fin 8) (r : Fin 3) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, true, true, false, false, true, true, true]
def dtgt_7 (i : Fin 8) : Bool := dtgt_7_list.getD i.1 false
def dform_7 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit true)))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)))))
theorem j_7_derive_proved : ∀ x : Fin 8, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def dreads_mat_8 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true], [false, false], [false, true], [true, false], [true, true]]
def dreads_8 (x : Fin 8) (r : Fin 2) : Bool := (dreads_mat_8.getD x.1 []).getD r.1 false
def dtgt_8_list : List Bool := [false, true, true, false, false, true, true, true]
def dtgt_8 (i : Fin 8) : Bool := dtgt_8_list.getD i.1 false
theorem j_8_derive_refuted : (∀ r : Fin 2, dreads_8 ⟨3, by decide⟩ r = dreads_8 ⟨7, by decide⟩ r) ∧ dtgt_8 ⟨3, by decide⟩ ≠ dtgt_8 ⟨7, by decide⟩ := by decide

def fw_9_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 8) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_10_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 4]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 1]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 4]
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def cq_12_0_list : List Bool := [false, false, true, true, false, false, true, true]
def cq_12_0 (i : Fin 8) : Bool := cq_12_0_list.getD i.1 false
def cq_12_1_list : List Bool := [false, true, false, true, false, true, false, true]
def cq_12_1 (i : Fin 8) : Bool := cq_12_1_list.getD i.1 false
def cq_12_2_list : List Bool := [false, false, false, false, true, true, true, true]
def cq_12_2 (i : Fin 8) : Bool := cq_12_2_list.getD i.1 false
def csub_12 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8), (⟨6, by decide⟩ : Fin 8), (⟨7, by decide⟩ : Fin 8)]
theorem j_12_cancel_checked : (2 ≤ csub_12.length ∧ csub_12.length % 2 = 0) ∧ cancels csub_12 cq_12_0 = false ∧ cancels csub_12 cq_12_1 = false ∧ cancels csub_12 cq_12_2 = false := by decide

def cq_13_0_list : List Bool := [false, false, true, true, false, false, true, true]
def cq_13_0 (i : Fin 8) : Bool := cq_13_0_list.getD i.1 false
def cq_13_1_list : List Bool := [false, true, false, true, false, true, false, true]
def cq_13_1 (i : Fin 8) : Bool := cq_13_1_list.getD i.1 false
def cq_13_2_list : List Bool := [false, false, false, false, true, true, true, true]
def cq_13_2 (i : Fin 8) : Bool := cq_13_2_list.getD i.1 false
def cq_13_3_list : List Bool := [false, true, true, false, false, true, true, true]
def cq_13_3 (i : Fin 8) : Bool := cq_13_3_list.getD i.1 false
def csub_13 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8), (⟨6, by decide⟩ : Fin 8), (⟨7, by decide⟩ : Fin 8)]
theorem j_13_cancel_checked : ¬ ((2 ≤ csub_13.length ∧ csub_13.length % 2 = 0) ∧ cancels csub_13 cq_13_0 = false ∧ cancels csub_13 cq_13_1 = false ∧ cancels csub_13 cq_13_2 = false ∧ cancels csub_13 cq_13_3 = false) := by decide

def og_gens_14 : List Nat := [255, 204, 170, 240]
def og_aff_14 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_14.getD i 0) else acc) 0
def og_in_ext_14 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_14 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_14 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_14 a) &&& (og_aff_14 b); ([230] : List Nat).all (fun t => og_in_ext_14 g t)))
theorem j_14_build1_refuted : og_one_gate_feasible_14 = false := by decide

def w_15_0_list : List Bool := [false, false, true, true, false, false, true, true]
def w_15_0 (i : Fin 8) : Bool := w_15_0_list.getD i.1 false
def w_15_1_list : List Bool := [false, true, false, true, false, true, false, true]
def w_15_1 (i : Fin 8) : Bool := w_15_1_list.getD i.1 false
def w_15_2_list : List Bool := [false, false, false, false, true, true, true, true]
def w_15_2 (i : Fin 8) : Bool := w_15_2_list.getD i.1 false
def w_15_3 (x : Fin 8) : Bool := (xor true (w_15_2 x)) && (xor true (w_15_0 x))
def w_15_4 (x : Fin 8) : Bool := (xor (xor (xor false (w_15_0 x)) (w_15_2 x)) (w_15_3 x)) && (xor true (w_15_1 x))
def tgt_15_0_list : List Bool := [false, true, true, false, false, true, true, true]
def tgt_15_0 (i : Fin 8) : Bool := tgt_15_0_list.getD i.1 false
def out_15_0 (x : Fin 8) : Bool := (xor (xor (xor false (w_15_2 x)) (w_15_3 x)) (w_15_4 x))
theorem j_15_build_target_0 : out_15_0 = tgt_15_0 := checkBoolEq_sound rfl

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_derive_proved
#print axioms j_8_derive_refuted
#print axioms j_9_force_checked
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_cancel_checked
#print axioms j_13_cancel_checked
#print axioms j_14_build1_refuted
#print axioms j_15_build_target_0
end Cert_Fusion
