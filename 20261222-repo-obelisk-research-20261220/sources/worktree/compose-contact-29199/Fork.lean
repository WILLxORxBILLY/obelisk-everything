import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fork
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 0]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 0]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 0, 1, 1, 0]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def bw_3_0_list : List Bool := [false, false, false, false, true, true, true, true]
def bw_3_0 (i : Fin 8) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, false, true, true, false, false, true, true]
def bw_3_1 (i : Fin 8) : Bool := bw_3_1_list.getD i.1 false
def bw_3_2_list : List Bool := [false, true, false, true, false, true, false, true]
def bw_3_2 (i : Fin 8) : Bool := bw_3_2_list.getD i.1 false
def ftgt_3_list : List Bool := [false, false, false, false, false, true, true, false]
def ftgt_3 (i : Fin 8) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 8 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
  | w2 : Bank_3 bw_3_2
def cancelS_3 : List (Fin 8) := [(⟨0, by decide⟩ : Fin 8), (⟨1, by decide⟩ : Fin 8), (⟨4, by decide⟩ : Fin 8), (⟨5, by decide⟩ : Fin 8)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, false, false, true, true, true, true]
def w_4_0 (i : Fin 8) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_4_1 (i : Fin 8) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, true, false, true, false, true, false, true]
def w_4_2 (i : Fin 8) : Bool := w_4_2_list.getD i.1 false
def w_4_3 (x : Fin 8) : Bool := (xor true (w_4_0 x)) && (xor (xor false (w_4_1 x)) (w_4_2 x))
def tgt_4_0_list : List Bool := [false, false, false, false, false, true, true, false]
def tgt_4_0 (i : Fin 8) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 8) : Bool := (xor (xor (xor false (w_4_1 x)) (w_4_2 x)) (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
end Cert_Fork
