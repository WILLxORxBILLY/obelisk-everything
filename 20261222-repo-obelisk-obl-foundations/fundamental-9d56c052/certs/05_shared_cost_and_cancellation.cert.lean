import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SharedCostAndComplexity
open ObeliskFundamental

def cq_0_0_list : List Bool := [false, false, true, true]
def cq_0_0 (i : Fin 4) : Bool := cq_0_0_list.getD i.1 false
def cq_0_1_list : List Bool := [false, true, false, true]
def cq_0_1 (i : Fin 4) : Bool := cq_0_1_list.getD i.1 false
def csub_0 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_0_cancel_checked : (2 ≤ csub_0.length ∧ csub_0.length % 2 = 0) ∧ cancels csub_0 cq_0_0 = false ∧ cancels csub_0 cq_0_1 = false := by decide

def cq_1_0_list : List Bool := [false, false, true, true]
def cq_1_0 (i : Fin 4) : Bool := cq_1_0_list.getD i.1 false
def cq_1_1_list : List Bool := [false, true, false, true]
def cq_1_1 (i : Fin 4) : Bool := cq_1_1_list.getD i.1 false
def cq_1_2_list : List Bool := [false, false, false, true]
def cq_1_2 (i : Fin 4) : Bool := cq_1_2_list.getD i.1 false
def csub_1 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_1_cancel_checked : ¬ ((2 ≤ csub_1.length ∧ csub_1.length % 2 = 0) ∧ cancels csub_1 cq_1_0 = false ∧ cancels csub_1 cq_1_1 = false ∧ cancels csub_1 cq_1_2 = false) := by decide

def bw_2_0_list : List Bool := [false, false, true, true]
def bw_2_0 (i : Fin 4) : Bool := bw_2_0_list.getD i.1 false
def bw_2_1_list : List Bool := [false, true, false, true]
def bw_2_1 (i : Fin 4) : Bool := bw_2_1_list.getD i.1 false
def ftgt_2_list : List Bool := [false, false, false, true]
def ftgt_2 (i : Fin 4) : Bool := ftgt_2_list.getD i.1 false
inductive Bank_2 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_2 bw_2_0
  | w1 : Bank_2 bw_2_1
def cancelS_2 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_2_build0_refuted : ¬ InAffine Bank_2 ftgt_2 := by
  apply cancellation_refutes_free_build cancelS_2 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_3_0_list : List Bool := [false, false, true, true]
def w_3_0 (i : Fin 4) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, true, false, true]
def w_3_1 (i : Fin 4) : Bool := w_3_1_list.getD i.1 false
def w_3_2 (x : Fin 4) : Bool := (xor true (w_3_0 x)) && (xor true (w_3_1 x))
def tgt_3_0_list : List Bool := [false, false, false, true]
def tgt_3_0 (i : Fin 4) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_3_0 x)) (w_3_1 x)) (w_3_2 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_4_0 (i : Fin 8) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_4_1 (i : Fin 8) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_4_2 (i : Fin 8) : Bool := w_4_2_list.getD i.1 false
def w_4_3 (x : Fin 8) : Bool := (xor true (w_4_0 x)) && (xor true (w_4_1 x))
def tgt_4_0_list : List Bool := [false, false, false, false, false, false, true, true]
def tgt_4_0 (i : Fin 8) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_5_0 (i : Fin 8) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_5_1 (i : Fin 8) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_5_2 (i : Fin 8) : Bool := w_5_2_list.getD i.1 false
def w_5_3 (x : Fin 8) : Bool := (xor true (w_5_0 x)) && (xor true (w_5_2 x))
def tgt_5_0_list : List Bool := [false, false, false, false, false, true, false, true]
def tgt_5_0 (i : Fin 8) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_5_0 x)) (w_5_2 x)) (w_5_3 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def og_gens_6 : List Nat := [255, 240, 204, 170]
def og_aff_6 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_6.getD i 0) else acc) 0
def og_in_ext_6 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_6 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_6 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_6 a) &&& (og_aff_6 b); ([192, 160] : List Nat).all (fun t => og_in_ext_6 g t)))
theorem j_6_build1_refuted : og_one_gate_feasible_6 = false := by decide

def w_7_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_7_0 (i : Fin 8) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_7_1 (i : Fin 8) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_7_2 (i : Fin 8) : Bool := w_7_2_list.getD i.1 false
def w_7_3 (x : Fin 8) : Bool := (xor true (w_7_0 x)) && (xor true (w_7_1 x))
def w_7_4 (x : Fin 8) : Bool := (xor true (w_7_0 x)) && (xor true (w_7_2 x))
def tgt_7_0_list : List Bool := [false, false, false, false, false, false, true, true]
def tgt_7_0 (i : Fin 8) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 8) : Bool := (xor (xor (xor true (w_7_0 x)) (w_7_1 x)) (w_7_3 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def tgt_7_1_list : List Bool := [false, false, false, false, false, true, false, true]
def tgt_7_1 (i : Fin 8) : Bool := tgt_7_1_list.getD i.1 false
def out_7_1 (x : Fin 8) : Bool := (xor (xor (xor true (w_7_0 x)) (w_7_2 x)) (w_7_4 x))
theorem j_7_build_target_1 : out_7_1 = tgt_7_1 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_8_0 (i : Fin 8) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_8_1 (i : Fin 8) : Bool := w_8_1_list.getD i.1 false
def w_8_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_8_2 (i : Fin 8) : Bool := w_8_2_list.getD i.1 false
def tgt_8_0_list : List Bool := [true, true, true, true, false, false, false, false]
def tgt_8_0 (i : Fin 8) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 8) : Bool := (xor true (w_8_0 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def tgt_8_1_list : List Bool := [true, true, false, false, true, true, false, false]
def tgt_8_1 (i : Fin 8) : Bool := tgt_8_1_list.getD i.1 false
def out_8_1 (x : Fin 8) : Bool := (xor true (w_8_1 x))
theorem j_8_build_target_1 : out_8_1 = tgt_8_1 := checkBoolEq_sound rfl

def tgt_8_2_list : List Bool := [true, false, true, false, true, false, true, false]
def tgt_8_2 (i : Fin 8) : Bool := tgt_8_2_list.getD i.1 false
def out_8_2 (x : Fin 8) : Bool := (xor true (w_8_2 x))
theorem j_8_build_target_2 : out_8_2 = tgt_8_2 := checkBoolEq_sound rfl

def epanel_8_list : List Nat := [7, 3, 5, 1, 6, 2, 4, 0]
def epanel_8 (i : Fin 8) : Nat := epanel_8_list.getD i.1 0
def etgt_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def etgt_8 (i : Fin 8) : Nat := etgt_8_list.getD i.1 0
theorem j_8_encode_covers : ObeliskUnified.Covers epanel_8 etgt_8 := (fibre_iff epanel_8 etgt_8).mp (checkFibre_sound rfl)

def og_gens_9 : List Nat := [255, 240, 204, 170]
def og_aff_9 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_9.getD i 0) else acc) 0
def og_in_ext_9 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_9 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_9 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_9 a) &&& (og_aff_9 b); ([128] : List Nat).all (fun t => og_in_ext_9 g t)))
theorem j_9_encode_w1_b1_refuted : og_one_gate_feasible_9 = false := by decide

def w_10_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_10_0 (i : Fin 8) : Bool := w_10_0_list.getD i.1 false
def w_10_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_10_1 (i : Fin 8) : Bool := w_10_1_list.getD i.1 false
def w_10_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_10_2 (i : Fin 8) : Bool := w_10_2_list.getD i.1 false
def w_10_3 (x : Fin 8) : Bool := (xor true (w_10_0 x)) && (xor true (w_10_1 x))
def w_10_4 (x : Fin 8) : Bool := (xor (xor (xor false (w_10_0 x)) (w_10_1 x)) (w_10_3 x)) && (xor true (w_10_2 x))
def tgt_10_0_list : List Bool := [true, true, true, true, true, true, true, false]
def tgt_10_0 (i : Fin 8) : Bool := tgt_10_0_list.getD i.1 false
def out_10_0 (x : Fin 8) : Bool := (xor (xor (xor (xor (xor true (w_10_0 x)) (w_10_1 x)) (w_10_2 x)) (w_10_3 x)) (w_10_4 x))
theorem j_10_build_target_0 : out_10_0 = tgt_10_0 := checkBoolEq_sound rfl

def epanel_10_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 0]
def epanel_10 (i : Fin 8) : Nat := epanel_10_list.getD i.1 0
def etgt_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def etgt_10 (i : Fin 8) : Nat := etgt_10_list.getD i.1 0
theorem j_10_encode_covers : ObeliskUnified.Covers epanel_10 etgt_10 := (fibre_iff epanel_10 etgt_10).mp (checkFibre_sound rfl)

def sw_clauses_11 : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [((0, false), ((0, false), (0, false))), ((0, true), ((0, true), (0, true)))]
theorem j_11_switch_checked : ObeliskDictionary.evalSwitch 1 sw_clauses_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def sw_clauses_12 : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [((0, false), ((1, false), (1, false))), ((0, true), ((1, false), (1, false)))]
theorem j_12_switch_checked : ObeliskDictionary.evalSwitch 2 sw_clauses_12 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

theorem j_13_decide_checked : ObeliskStandardComplexity.parityDTM.decidesInTime (ObeliskStandardComplexity.polyBound 2 1) ObeliskStandardComplexity.evenOnes ∧ ObeliskStandardComplexity.evenOnes ∈ ObeliskStandardComplexity.ClassP ∧ ObeliskStandardComplexity.evenOnes [] = true ∧ ObeliskStandardComplexity.evenOnes [true] = false ∧ ObeliskStandardComplexity.evenOnes [true, true] = true ∧ ObeliskStandardComplexity.evenOnes [true, false, true] = true ∧ ObeliskStandardComplexity.evenOnes [true, true, true] = false :=
  ⟨ObeliskStandardComplexity.parityDTM_decides_evenOnes, ⟨ObeliskStandardComplexity.evenOnes_in_ClassP, ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, by decide⟩⟩⟩⟩⟩⟩

def pref_14 : List (ObeliskStandardComplexity.BitString × ObeliskStandardComplexity.BitString) := [([true], [false]), ([false, false], [true, true]), ([true, false, true], [false, true, true])]
theorem j_14_perp_inf_checked : Asymptotic.orth ObeliskStandardComplexity.evenOnes (ObeliskStandardComplexity.padEvenPairs pref_14) ∧ (Asymptotic.double ObeliskStandardComplexity.ClassP = ObeliskStandardComplexity.ClassP) :=
  ⟨ObeliskStandardComplexity.evenOnes_orth_padEvenPairs pref_14 1 (by decide), ObeliskStandardComplexity.ClassP_eq_double_annihilator⟩

theorem j_15_perp_inf_checked : (¬ ∃ panel : Nat → List ↥ObeliskStandardComplexity.NonuniformZeroGate, Asymptotic.Exhausts panel) ∧ (¬ ∃ panel : Nat → List ↥ObeliskStandardComplexity.ClassPpoly, Asymptotic.Exhausts panel) :=
  ⟨ObeliskStandardComplexity.nonuniform_zero_gate_not_exhaustible, ObeliskStandardComplexity.ClassPpoly_not_exhaustible⟩

#print axioms j_0_cancel_checked
#print axioms j_1_cancel_checked
#print axioms j_2_build0_refuted
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build1_refuted
#print axioms j_7_build_target_0
#print axioms j_7_build_target_1
#print axioms j_8_build_target_0
#print axioms j_8_build_target_1
#print axioms j_8_build_target_2
#print axioms j_8_encode_covers
#print axioms j_9_encode_w1_b1_refuted
#print axioms j_10_build_target_0
#print axioms j_10_encode_covers
#print axioms j_11_switch_checked
#print axioms j_12_switch_checked
#print axioms j_13_decide_checked
#print axioms j_14_perp_inf_checked
#print axioms j_15_perp_inf_checked
end Cert_SharedCostAndComplexity
