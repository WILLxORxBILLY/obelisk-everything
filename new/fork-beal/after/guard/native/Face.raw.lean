import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Face
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_0_0 (i : Fin 16) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_0_1 (i : Fin 16) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_0_2 (i : Fin 16) : Bool := w_0_2_list.getD i.1 false
def w_0_3 (x : Fin 16) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def tgt_0_0 (i : Fin 16) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_0_0 x)) (w_0_1 x)) (w_0_3 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def bw_1_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def bw_1_0 (i : Fin 16) : Bool := bw_1_0_list.getD i.1 false
def bw_1_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def bw_1_1 (i : Fin 16) : Bool := bw_1_1_list.getD i.1 false
def bw_1_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_1_2 (i : Fin 16) : Bool := bw_1_2_list.getD i.1 false
def ftgt_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def ftgt_1 (i : Fin 16) : Bool := ftgt_1_list.getD i.1 false
inductive Bank_1 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_1 bw_1_0
  | w1 : Bank_1 bw_1_1
  | w2 : Bank_1 bw_1_2
def cancelS_1 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨2, by decide⟩ : Fin 16), (⟨8, by decide⟩ : Fin 16), (⟨10, by decide⟩ : Fin 16)]
theorem j_1_build0_refuted : ¬ InAffine Bank_1 ftgt_1 := by
  apply cancellation_refutes_free_build cancelS_1 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_2_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_2_2 (i : Fin 16) : Bool := w_2_2_list.getD i.1 false
def w_2_3 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor true (w_2_1 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, true, false, true, false, false, false, false, false, true, false, true]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_2_0 x)) (w_2_1 x)) (w_2_3 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def bw_3_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def bw_3_0 (i : Fin 16) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def bw_3_1 (i : Fin 16) : Bool := bw_3_1_list.getD i.1 false
def bw_3_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_3_2 (i : Fin 16) : Bool := bw_3_2_list.getD i.1 false
def ftgt_3_list : List Bool := [false, false, false, false, false, true, false, true, false, false, false, false, false, true, false, true]
def ftgt_3 (i : Fin 16) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
  | w2 : Bank_3 bw_3_2
def cancelS_3 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨1, by decide⟩ : Fin 16), (⟨4, by decide⟩ : Fin 16), (⟨5, by decide⟩ : Fin 16)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, false, false, false, true, false, true, false, false, false, false, false, true, false, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_4_2 (i : Fin 16) : Bool := w_4_2_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, false, false, false, false, true, false, true, false, false, true, true, false, true, true, false]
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
def w_5_5 (x : Fin 16) : Bool := (xor true (w_5_0 x)) && (xor true (w_5_2 x))
def w_5_6 (x : Fin 16) : Bool := (xor true (w_5_1 x)) && (xor true (w_5_3 x))
def tgt_5_0_list : List Bool := [false, false, false, false, false, true, false, true, false, false, true, true, false, true, true, false]
def tgt_5_0 (i : Fin 16) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor (xor false (w_5_0 x)) (w_5_1 x)) (w_5_2 x)) (w_5_3 x)) (w_5_5 x)) (w_5_6 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def og_gens_6 : List Nat := [65535, 65280, 61680, 52428, 43690, 65535]
def og_aff_6 (c : Nat) : Nat := (List.range 6).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_6.getD i 0) else acc) 0
def og_in_ext_6 (g t : Nat) : Bool := (List.range 64).any (fun c => let base := og_aff_6 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_6 : Bool := (List.range 64).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_6 a) &&& (og_aff_6 b); ([27808] : List Nat).all (fun t => og_in_ext_6 g t)))
theorem j_6_build1_refuted : og_one_gate_feasible_6 = false := by decide

#print axioms j_0_build_target_0
#print axioms j_1_build0_refuted
#print axioms j_2_build_target_0
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build1_refuted
end Cert_Face
