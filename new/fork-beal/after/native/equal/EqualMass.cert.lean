import ForceDictionary
set_option autoImplicit false
namespace Cert_EqualMass
open ObeliskFundamental

def w_0_0_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_0_0 (i : Fin 64) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_0_1 (i : Fin 64) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_2 (i : Fin 64) : Bool := w_0_2_list.getD i.1 false
def w_0_3 (x : Fin 64) : Bool := (xor (xor false (w_0_1 x)) (w_0_2 x)) && (xor (xor false (w_0_0 x)) (w_0_2 x))
def tgt_0_0_list : List Bool := [false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true]
def tgt_0_0 (i : Fin 64) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 64) : Bool := (xor (xor false (w_0_2 x)) (w_0_3 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true]
def w_1_0 (i : Fin 64) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_1_1 (i : Fin 64) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_1_2 (i : Fin 64) : Bool := w_1_2_list.getD i.1 false
def w_1_3 (x : Fin 64) : Bool := (xor (xor false (w_1_1 x)) (w_1_2 x)) && (xor (xor false (w_1_0 x)) (w_1_2 x))
def tgt_1_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, true, true, true, true, true, true, true]
def tgt_1_0 (i : Fin 64) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 64) : Bool := (xor (xor false (w_1_2 x)) (w_1_3 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, true, true, true]
def w_2_0 (i : Fin 64) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, true, true, true, true, true, true, true]
def w_2_1 (i : Fin 64) : Bool := w_2_1_list.getD i.1 false
def w_2_2 (x : Fin 64) : Bool := (xor true (w_2_1 x)) && (xor true (w_2_0 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def tgt_2_0 (i : Fin 64) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 64) : Bool := (xor (xor (xor true (w_2_0 x)) (w_2_1 x)) (w_2_2 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_3_0 (i : Fin 64) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_3_1 (i : Fin 64) : Bool := w_3_1_list.getD i.1 false
def w_3_2 (x : Fin 64) : Bool := (xor true (w_3_1 x)) && (xor true (w_3_0 x))
def tgt_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def tgt_3_0 (i : Fin 64) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 64) : Bool := (xor (xor (xor true (w_3_0 x)) (w_3_1 x)) (w_3_2 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_4_0 (i : Fin 64) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_1 (i : Fin 64) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_4_2 (i : Fin 64) : Bool := w_4_2_list.getD i.1 false
def w_4_3 (x : Fin 64) : Bool := (xor true (w_4_0 x)) && (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
def tgt_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def tgt_4_0 (i : Fin 64) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 64) : Bool := (xor (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x)) (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_5_0 (i : Fin 64) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_5_1 (i : Fin 64) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_5_2 (i : Fin 64) : Bool := w_5_2_list.getD i.1 false
def w_5_3 (x : Fin 64) : Bool := (xor true (w_5_0 x)) && (xor (xor (xor true (w_5_0 x)) (w_5_1 x)) (w_5_2 x))
def tgt_5_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false]
def tgt_5_0 (i : Fin 64) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 64) : Bool := (xor (xor (xor (xor true (w_5_0 x)) (w_5_1 x)) (w_5_2 x)) (w_5_3 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_6_0 (i : Fin 64) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_6_1 (i : Fin 64) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_6_2 (i : Fin 64) : Bool := w_6_2_list.getD i.1 false
def w_6_3 (x : Fin 64) : Bool := (xor (xor false (w_6_1 x)) (w_6_2 x)) && (xor true (w_6_0 x))
def tgt_6_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false]
def tgt_6_0 (i : Fin 64) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 64) : Bool := (xor (xor (xor false (w_6_1 x)) (w_6_2 x)) (w_6_3 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_7_0 (i : Fin 64) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_7_1 (i : Fin 64) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_7_2 (i : Fin 64) : Bool := w_7_2_list.getD i.1 false
def w_7_3 (x : Fin 64) : Bool := (xor (xor false (w_7_1 x)) (w_7_2 x)) && (xor true (w_7_0 x))
def tgt_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false]
def tgt_7_0 (i : Fin 64) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 64) : Bool := (xor (xor (xor false (w_7_1 x)) (w_7_2 x)) (w_7_3 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_8_0 (i : Fin 64) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true]
def w_8_1 (i : Fin 64) : Bool := w_8_1_list.getD i.1 false
def w_8_2_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_8_2 (i : Fin 64) : Bool := w_8_2_list.getD i.1 false
def w_8_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_8_3 (i : Fin 64) : Bool := w_8_3_list.getD i.1 false
def w_8_4 (x : Fin 64) : Bool := (xor true (w_8_0 x)) && (xor (xor (xor true (w_8_1 x)) (w_8_2 x)) (w_8_3 x))
def tgt_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def tgt_8_0 (i : Fin 64) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 64) : Bool := (xor (xor (xor (xor (xor true (w_8_0 x)) (w_8_1 x)) (w_8_2 x)) (w_8_3 x)) (w_8_4 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def r_9_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8, 9, 9, 9, 9, 10, 10, 10, 10, 11, 11, 11, 11, 12, 12, 12, 13, 14, 14, 14, 14, 15, 15, 15, 16, 17, 17, 17, 18, 19, 20, 21, 22]
def r_9 (i : Fin 64) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_9 (i : Fin 64) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 64)) (y := (⟨1, by decide⟩ : Fin 64)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8, 9, 9, 9, 9, 10, 10, 10, 10, 11, 11, 11, 11, 12, 12, 12, 13, 14, 14, 14, 14, 15, 15, 15, 16, 17, 17, 17, 18, 19, 20, 21, 22]
def r_10 (i : Fin 64) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_10 (i : Fin 64) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 64)) (y := (⟨2, by decide⟩ : Fin 64)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 4, 5, 6, 7, 4, 5, 6, 8, 9, 10, 11, 12, 9, 10, 11, 12, 9, 10, 11, 12, 9, 10, 11, 13, 14, 15, 16, 17, 14, 15, 16, 18, 14, 15, 16, 19, 14, 20, 21, 22]
def r_11 (i : Fin 64) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_11 (i : Fin 64) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 4, 5, 6, 7, 4, 5, 6, 7, 4, 5, 6, 7, 4, 5, 6, 8, 9, 10, 11, 12, 9, 10, 11, 12, 9, 10, 11, 12, 9, 10, 11, 13, 14, 15, 16, 17, 14, 15, 16, 18, 14, 15, 16, 19, 14, 20, 21, 22]
def r_12 (i : Fin 64) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_12 (i : Fin 64) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_build_target_0
#print axioms j_8_build_target_0
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_proved
end Cert_EqualMass
