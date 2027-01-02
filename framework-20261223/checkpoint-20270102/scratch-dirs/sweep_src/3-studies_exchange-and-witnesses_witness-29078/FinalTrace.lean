import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Survive
open ObeliskFundamental

def dreads_mat_0 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_0 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_0.getD x.1 []).getD r.1 false
def dtgt_0_list : List Bool := [false, true, false, false]
def dtgt_0 (i : Fin 4) : Bool := dtgt_0_list.getD i.1 false
def dform_0 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_0_derive_proved : ∀ x : Fin 4, dform_0.eval (dreads_0 x) = dtgt_0 x := by decide

def dreads_mat_1 : List (List Bool) := [[false], [false], [true], [true]]
def dreads_1 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [false, true, false, false]
def dtgt_1 (i : Fin 4) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 1, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨1, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨1, by decide⟩ := by decide

def dreads_mat_2 : List (List Bool) := [[false], [true], [false], [true]]
def dreads_2 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, true, false, false]
def dtgt_2 (i : Fin 4) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 1, dreads_2 ⟨1, by decide⟩ r = dreads_2 ⟨3, by decide⟩ r) ∧ dtgt_2 ⟨1, by decide⟩ ≠ dtgt_2 ⟨3, by decide⟩ := by decide

def bw_3_0_list : List Bool := [false, false, true, true]
def bw_3_0 (i : Fin 4) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, true, false, true]
def bw_3_1 (i : Fin 4) : Bool := bw_3_1_list.getD i.1 false
def ftgt_3_list : List Bool := [false, true, false, false]
def ftgt_3 (i : Fin 4) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
def cancelS_3 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, true, true]
def w_4_0 (i : Fin 4) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true]
def w_4_1 (i : Fin 4) : Bool := w_4_1_list.getD i.1 false
def w_4_2 (x : Fin 4) : Bool := (xor true (w_4_0 x)) && (xor true (w_4_1 x))
def tgt_4_0_list : List Bool := [false, true, false, false]
def tgt_4_0 (i : Fin 4) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 4) : Bool := (xor (xor true (w_4_0 x)) (w_4_2 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

#print axioms j_0_derive_proved
#print axioms j_1_derive_refuted
#print axioms j_2_derive_refuted
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
end Cert_Survive
