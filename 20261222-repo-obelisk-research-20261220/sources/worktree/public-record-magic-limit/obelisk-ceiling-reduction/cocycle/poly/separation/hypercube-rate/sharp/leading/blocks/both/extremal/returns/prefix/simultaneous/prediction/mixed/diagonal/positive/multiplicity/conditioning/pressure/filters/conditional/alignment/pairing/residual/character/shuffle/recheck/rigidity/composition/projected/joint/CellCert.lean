import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Cell
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true, false, true, true, true]
def fq_1 (i : Fin 8) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, true, false, true, true, true]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 9 fq_2 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 8, fw_2 i ≠ 9) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_2 9 fq_2).mp (by decide)⟩

def dreads_mat_3 : List (List Bool) := [[false, false, false], [false, false, true], [false, true, false], [false, true, true], [true, false, false], [true, false, true], [true, true, false], [true, true, true]]
def dreads_3 (x : Fin 8) (r : Fin 3) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, true, false, true, true, true]
def dtgt_3 (i : Fin 8) : Bool := dtgt_3_list.getD i.1 false
def dform_3 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))))))
theorem j_3_derive_proved : ∀ x : Fin 8, dform_3.eval (dreads_3 x) = dtgt_3 x := by decide

def bw_4_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_4_0 (i : Fin 8) : Bool := bw_4_0_list.getD i.1 false
def bw_4_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_4_1 (i : Fin 8) : Bool := bw_4_1_list.getD i.1 false
def bw_4_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_4_2 (i : Fin 8) : Bool := bw_4_2_list.getD i.1 false
def ftgt_4_list : List Bool := [false, false, false, true, false, true, true, true]
def ftgt_4 (i : Fin 8) : Bool := ftgt_4_list.getD i.1 false
inductive Bank_4 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_4 bw_4_0
  | w1 : Bank_4 bw_4_1
  | w2 : Bank_4 bw_4_2
def cancelS_4 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨3, by decide⟩ : Fin 8)]
theorem j_4_build0_refuted : ¬ InAffine Bank_4 ftgt_4 := by
  apply cancellation_refutes_free_build cancelS_4 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_5_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_5_0 (i : Fin 8) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_5_1 (i : Fin 8) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_5_2 (i : Fin 8) : Bool := w_5_2_list.getD i.1 false
def w_5_3 (x : Fin 8) : Bool := (xor (xor false (w_5_0 x)) (w_5_1 x)) && (xor (xor false (w_5_0 x)) (w_5_2 x))
def tgt_5_0_list : List Bool := [false, false, false, true, false, true, true, true]
def tgt_5_0 (i : Fin 8) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 8) : Bool := (xor (xor false (w_5_0 x)) (w_5_3 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def tgt_5_1_list : List Bool := [false, true, true, false, true, false, false, true]
def tgt_5_1 (i : Fin 8) : Bool := tgt_5_1_list.getD i.1 false
def out_5_1 (x : Fin 8) : Bool := (xor (xor (xor false (w_5_0 x)) (w_5_1 x)) (w_5_2 x))
theorem j_5_build_target_1 : out_5_1 = tgt_5_1 := checkBoolEq_sound rfl

def cq_6_0_list : List Bool := [false, false, false, false, true, true, true, true]
def cq_6_0 (i : Fin 8) : Bool := cq_6_0_list.getD i.1 false
def cq_6_1_list : List Bool := [false, false, true, true, false, false, true, true]
def cq_6_1 (i : Fin 8) : Bool := cq_6_1_list.getD i.1 false
def cq_6_2_list : List Bool := [false, true, false, true, false, true, false, true]
def cq_6_2 (i : Fin 8) : Bool := cq_6_2_list.getD i.1 false
def csub_6 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨6, by decide⟩ : Fin 8)]
theorem j_6_cancel_checked : (2 ≤ csub_6.length ∧ csub_6.length % 2 = 0) ∧ cancels csub_6 cq_6_0 = false ∧ cancels csub_6 cq_6_1 = false ∧ cancels csub_6 cq_6_2 = false := by decide

def cq_7_0_list : List Bool := [false, false, false, false, true, true, true, true]
def cq_7_0 (i : Fin 8) : Bool := cq_7_0_list.getD i.1 false
def cq_7_1_list : List Bool := [false, false, true, true, false, false, true, true]
def cq_7_1 (i : Fin 8) : Bool := cq_7_1_list.getD i.1 false
def cq_7_2_list : List Bool := [false, true, false, true, false, true, false, true]
def cq_7_2 (i : Fin 8) : Bool := cq_7_2_list.getD i.1 false
def cq_7_3_list : List Bool := [false, false, false, true, false, true, true, true]
def cq_7_3 (i : Fin 8) : Bool := cq_7_3_list.getD i.1 false
def csub_7 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨2, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨6, by decide⟩ : Fin 8)]
theorem j_7_cancel_checked : ¬ ((2 ≤ csub_7.length ∧ csub_7.length % 2 = 0) ∧ cancels csub_7 cq_7_0 = false ∧ cancels csub_7 cq_7_1 = false ∧ cancels csub_7 cq_7_2 = false ∧ cancels csub_7 cq_7_3 = false) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_derive_proved
#print axioms j_4_build0_refuted
#print axioms j_5_build_target_0
#print axioms j_5_build_target_1
#print axioms j_6_cancel_checked
#print axioms j_7_cancel_checked
end Cert_Cell
