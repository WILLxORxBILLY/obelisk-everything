import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Exchange
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 1, 2, 2, 0]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 1, 2, 2, 0]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [2, 2, 0, 0, 1, 1]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 1, 2, 2, 0]
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 1, 2, 2, 0]
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 0, 1, 1, 2, 2]
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [2, 2, 0, 0, 1, 1]
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def dreads_mat_5 : List (List Bool) := [[true, false], [false, true], [false, true], [false, false], [false, false], [true, false]]
def dreads_5 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, false, false, true, true, false]
def dtgt_5 (i : Fin 6) : Bool := dtgt_5_list.getD i.1 false
def dform_5 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))))))
theorem j_5_derive_proved : ∀ x : Fin 6, dform_5.eval (dreads_5 x) = dtgt_5 x := by decide

def w_6_0_list : List Bool := [true, true, true, true, true, true]
def w_6_0 (i : Fin 6) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, true, true, false, false]
def w_6_1 (i : Fin 6) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, false, false, false, true, true]
def w_6_2 (i : Fin 6) : Bool := w_6_2_list.getD i.1 false
def w_6_3_list : List Bool := [true, false, false, false, false, true]
def w_6_3 (i : Fin 6) : Bool := w_6_3_list.getD i.1 false
def w_6_4_list : List Bool := [false, true, true, false, false, false]
def w_6_4 (i : Fin 6) : Bool := w_6_4_list.getD i.1 false
def tgt_6_0_list : List Bool := [false, true, true, false, false, false]
def tgt_6_0 (i : Fin 6) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 6) : Bool := (xor false (w_6_4 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def tgt_6_1_list : List Bool := [false, false, false, true, true, false]
def tgt_6_1 (i : Fin 6) : Bool := tgt_6_1_list.getD i.1 false
def out_6_1 (x : Fin 6) : Bool := (xor (xor true (w_6_3 x)) (w_6_4 x))
theorem j_6_build_target_1 : out_6_1 = tgt_6_1 := checkBoolEq_sound rfl

def tgt_6_2_list : List Bool := [false, false, false, false, true, true]
def tgt_6_2 (i : Fin 6) : Bool := tgt_6_2_list.getD i.1 false
def out_6_2 (x : Fin 6) : Bool := (xor false (w_6_2 x))
theorem j_6_build_target_2 : out_6_2 = tgt_6_2 := checkBoolEq_sound rfl

def tgt_6_3_list : List Bool := [true, true, false, false, false, false]
def tgt_6_3 (i : Fin 6) : Bool := tgt_6_3_list.getD i.1 false
def out_6_3 (x : Fin 6) : Bool := (xor (xor true (w_6_1 x)) (w_6_2 x))
theorem j_6_build_target_3 : out_6_3 = tgt_6_3 := checkBoolEq_sound rfl

def cq_7_0_list : List Bool := [true, true, true, true, true, true]
def cq_7_0 (i : Fin 6) : Bool := cq_7_0_list.getD i.1 false
def cq_7_1_list : List Bool := [false, false, true, true, false, false]
def cq_7_1 (i : Fin 6) : Bool := cq_7_1_list.getD i.1 false
def cq_7_2_list : List Bool := [false, false, false, false, true, true]
def cq_7_2 (i : Fin 6) : Bool := cq_7_2_list.getD i.1 false
def cq_7_3_list : List Bool := [true, false, false, false, false, true]
def cq_7_3 (i : Fin 6) : Bool := cq_7_3_list.getD i.1 false
def cq_7_4_list : List Bool := [false, true, true, false, false, false]
def cq_7_4 (i : Fin 6) : Bool := cq_7_4_list.getD i.1 false
def csub_7 : List (Fin 6) := [(⟨0, by decide⟩ : Fin 6), (⟨1, by decide⟩ : Fin 6), (⟨2, by decide⟩ : Fin 6), (⟨3, by decide⟩ : Fin 6), (⟨4, by decide⟩ : Fin 6), (⟨5, by decide⟩ : Fin 6)]
theorem j_7_cancel_checked : (2 ≤ csub_7.length ∧ csub_7.length % 2 = 0) ∧ cancels csub_7 cq_7_0 = false ∧ cancels csub_7 cq_7_1 = false ∧ cancels csub_7 cq_7_2 = false ∧ cancels csub_7 cq_7_3 = false ∧ cancels csub_7 cq_7_4 = false := by decide

def cq_8_0_list : List Bool := [true, true, true, true, true, true]
def cq_8_0 (i : Fin 6) : Bool := cq_8_0_list.getD i.1 false
def cq_8_1_list : List Bool := [false, false, true, true, false, false]
def cq_8_1 (i : Fin 6) : Bool := cq_8_1_list.getD i.1 false
def cq_8_2_list : List Bool := [false, false, false, false, true, true]
def cq_8_2 (i : Fin 6) : Bool := cq_8_2_list.getD i.1 false
def cq_8_3_list : List Bool := [true, false, false, false, false, true]
def cq_8_3 (i : Fin 6) : Bool := cq_8_3_list.getD i.1 false
def cq_8_4_list : List Bool := [false, true, true, false, false, false]
def cq_8_4 (i : Fin 6) : Bool := cq_8_4_list.getD i.1 false
def cq_8_5_list : List Bool := [false, true, false, true, false, true]
def cq_8_5 (i : Fin 6) : Bool := cq_8_5_list.getD i.1 false
def csub_8 : List (Fin 6) := [(⟨0, by decide⟩ : Fin 6), (⟨1, by decide⟩ : Fin 6), (⟨2, by decide⟩ : Fin 6), (⟨3, by decide⟩ : Fin 6), (⟨4, by decide⟩ : Fin 6), (⟨5, by decide⟩ : Fin 6)]
theorem j_8_cancel_checked : ¬ ((2 ≤ csub_8.length ∧ csub_8.length % 2 = 0) ∧ cancels csub_8 cq_8_0 = false ∧ cancels csub_8 cq_8_1 = false ∧ cancels csub_8 cq_8_2 = false ∧ cancels csub_8 cq_8_3 = false ∧ cancels csub_8 cq_8_4 = false ∧ cancels csub_8 cq_8_5 = false) := by decide

def bw_9_0_list : List Bool := [true, true, true, true, true, true]
def bw_9_0 (i : Fin 6) : Bool := bw_9_0_list.getD i.1 false
def bw_9_1_list : List Bool := [false, false, true, true, false, false]
def bw_9_1 (i : Fin 6) : Bool := bw_9_1_list.getD i.1 false
def bw_9_2_list : List Bool := [false, false, false, false, true, true]
def bw_9_2 (i : Fin 6) : Bool := bw_9_2_list.getD i.1 false
def bw_9_3_list : List Bool := [true, false, false, false, false, true]
def bw_9_3 (i : Fin 6) : Bool := bw_9_3_list.getD i.1 false
def bw_9_4_list : List Bool := [false, true, true, false, false, false]
def bw_9_4 (i : Fin 6) : Bool := bw_9_4_list.getD i.1 false
def ftgt_9_list : List Bool := [false, true, false, true, false, true]
def ftgt_9 (i : Fin 6) : Bool := ftgt_9_list.getD i.1 false
inductive Bank_9 : (Fin 6 → Bool) → Prop where
  | w0 : Bank_9 bw_9_0
  | w1 : Bank_9 bw_9_1
  | w2 : Bank_9 bw_9_2
  | w3 : Bank_9 bw_9_3
  | w4 : Bank_9 bw_9_4
def cancelS_9 : List (Fin 6) := [(⟨0, by decide⟩ : Fin 6), (⟨1, by decide⟩ : Fin 6), (⟨2, by decide⟩ : Fin 6), (⟨3, by decide⟩ : Fin 6), (⟨4, by decide⟩ : Fin 6), (⟨5, by decide⟩ : Fin 6)]
theorem j_9_build0_refuted : ¬ InAffine Bank_9 ftgt_9 := by
  apply cancellation_refutes_free_build cancelS_9 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_10_0_list : List Bool := [true, true, true, true, true, true]
def w_10_0 (i : Fin 6) : Bool := w_10_0_list.getD i.1 false
def w_10_1_list : List Bool := [false, false, true, true, false, false]
def w_10_1 (i : Fin 6) : Bool := w_10_1_list.getD i.1 false
def w_10_2_list : List Bool := [false, false, false, false, true, true]
def w_10_2 (i : Fin 6) : Bool := w_10_2_list.getD i.1 false
def w_10_3_list : List Bool := [true, false, false, false, false, true]
def w_10_3 (i : Fin 6) : Bool := w_10_3_list.getD i.1 false
def w_10_4_list : List Bool := [false, true, true, false, false, false]
def w_10_4 (i : Fin 6) : Bool := w_10_4_list.getD i.1 false
def w_10_5 (x : Fin 6) : Bool := (xor (xor true (w_10_1 x)) (w_10_2 x)) && (xor (xor (xor true (w_10_1 x)) (w_10_2 x)) (w_10_4 x))
def tgt_10_0_list : List Bool := [false, true, true, false, false, false]
def tgt_10_0 (i : Fin 6) : Bool := tgt_10_0_list.getD i.1 false
def out_10_0 (x : Fin 6) : Bool := (xor false (w_10_4 x))
theorem j_10_build_target_0 : out_10_0 = tgt_10_0 := checkBoolEq_sound rfl

def tgt_10_1_list : List Bool := [false, false, false, true, true, false]
def tgt_10_1 (i : Fin 6) : Bool := tgt_10_1_list.getD i.1 false
def out_10_1 (x : Fin 6) : Bool := (xor (xor true (w_10_3 x)) (w_10_4 x))
theorem j_10_build_target_1 : out_10_1 = tgt_10_1 := checkBoolEq_sound rfl

def tgt_10_2_list : List Bool := [false, false, false, false, true, true]
def tgt_10_2 (i : Fin 6) : Bool := tgt_10_2_list.getD i.1 false
def out_10_2 (x : Fin 6) : Bool := (xor false (w_10_2 x))
theorem j_10_build_target_2 : out_10_2 = tgt_10_2 := checkBoolEq_sound rfl

def tgt_10_3_list : List Bool := [true, true, false, false, false, false]
def tgt_10_3 (i : Fin 6) : Bool := tgt_10_3_list.getD i.1 false
def out_10_3 (x : Fin 6) : Bool := (xor (xor true (w_10_1 x)) (w_10_2 x))
theorem j_10_build_target_3 : out_10_3 = tgt_10_3 := checkBoolEq_sound rfl

def tgt_10_4_list : List Bool := [false, true, false, true, false, true]
def tgt_10_4 (i : Fin 6) : Bool := tgt_10_4_list.getD i.1 false
def out_10_4 (x : Fin 6) : Bool := (xor (xor (xor (xor false (w_10_1 x)) (w_10_3 x)) (w_10_4 x)) (w_10_5 x))
theorem j_10_build_target_4 : out_10_4 = tgt_10_4 := checkBoolEq_sound rfl

def tgt_10_5_list : List Bool := [true, false, true, false, true, false]
def tgt_10_5 (i : Fin 6) : Bool := tgt_10_5_list.getD i.1 false
def out_10_5 (x : Fin 6) : Bool := (xor (xor (xor (xor true (w_10_1 x)) (w_10_3 x)) (w_10_4 x)) (w_10_5 x))
theorem j_10_build_target_5 : out_10_5 = tgt_10_5 := checkBoolEq_sound rfl

def sw_clauses_11 : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [((0, false), ((1, false), (1, false))), ((0, true), ((1, true), (1, true))), ((1, false), ((2, false), (2, false))), ((1, true), ((2, true), (2, true))), ((2, false), ((0, false), (0, false))), ((2, true), ((0, true), (0, true)))]
theorem j_11_switch_checked : ObeliskDictionary.evalSwitch 3 sw_clauses_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_derive_proved
#print axioms j_6_build_target_0
#print axioms j_6_build_target_1
#print axioms j_6_build_target_2
#print axioms j_6_build_target_3
#print axioms j_7_cancel_checked
#print axioms j_8_cancel_checked
#print axioms j_9_build0_refuted
#print axioms j_10_build_target_0
#print axioms j_10_build_target_1
#print axioms j_10_build_target_2
#print axioms j_10_build_target_3
#print axioms j_10_build_target_4
#print axioms j_10_build_target_5
#print axioms j_11_switch_checked
end Cert_Exchange
