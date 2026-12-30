import ForceDictionary
set_option autoImplicit false
namespace Cert_Split
open ObeliskFundamental

def w_0_0_list : List Bool := [false, true, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_0_0 (i : Fin 37) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_0_1 (i : Fin 37) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_0_2 (i : Fin 37) : Bool := w_0_2_list.getD i.1 false
def w_0_3_list : List Bool := [false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_0_3 (i : Fin 37) : Bool := w_0_3_list.getD i.1 false
def w_0_4_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, true, true, true, false, false, false]
def w_0_4 (i : Fin 37) : Bool := w_0_4_list.getD i.1 false
def w_0_5_list : List Bool := [false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, false, true, true, false]
def w_0_5 (i : Fin 37) : Bool := w_0_5_list.getD i.1 false
def w_0_6_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, false, true]
def w_0_6 (i : Fin 37) : Bool := w_0_6_list.getD i.1 false
def w_0_7_list : List Bool := [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, true]
def w_0_7 (i : Fin 37) : Bool := w_0_7_list.getD i.1 false
def tgt_0_0_list : List Bool := [false, true, false, false, true, false, false, false, false, true, true, false, true, true, true, true, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def tgt_0_0 (i : Fin 37) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 37) : Bool := (xor (xor false (w_0_0 x)) (w_0_3 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, true, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_1_0 (i : Fin 37) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_1_1 (i : Fin 37) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_1_2 (i : Fin 37) : Bool := w_1_2_list.getD i.1 false
def w_1_3_list : List Bool := [false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_1_3 (i : Fin 37) : Bool := w_1_3_list.getD i.1 false
def w_1_4_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, true, true, true, false, false, false]
def w_1_4 (i : Fin 37) : Bool := w_1_4_list.getD i.1 false
def w_1_5_list : List Bool := [false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, false, true, true, false]
def w_1_5 (i : Fin 37) : Bool := w_1_5_list.getD i.1 false
def w_1_6_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, false, true]
def w_1_6 (i : Fin 37) : Bool := w_1_6_list.getD i.1 false
def w_1_7_list : List Bool := [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, true]
def w_1_7 (i : Fin 37) : Bool := w_1_7_list.getD i.1 false
def tgt_1_0_list : List Bool := [false, false, true, true, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def tgt_1_0 (i : Fin 37) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 37) : Bool := (xor (xor false (w_1_1 x)) (w_1_2 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, true, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_2_0 (i : Fin 37) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_2_1 (i : Fin 37) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_2_2 (i : Fin 37) : Bool := w_2_2_list.getD i.1 false
def w_2_3_list : List Bool := [false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_2_3 (i : Fin 37) : Bool := w_2_3_list.getD i.1 false
def w_2_4_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, true, true, true, false, false, false]
def w_2_4 (i : Fin 37) : Bool := w_2_4_list.getD i.1 false
def w_2_5_list : List Bool := [false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, false, true, true, false]
def w_2_5 (i : Fin 37) : Bool := w_2_5_list.getD i.1 false
def w_2_6_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, false, true]
def w_2_6 (i : Fin 37) : Bool := w_2_6_list.getD i.1 false
def w_2_7_list : List Bool := [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, true]
def w_2_7 (i : Fin 37) : Bool := w_2_7_list.getD i.1 false
def tgt_2_0_list : List Bool := [false, false, false, false, false, true, false, false, true, false, false, false, true, false, false, true, false, false, true, false, false, true, false, true, false, false, true, true, false, false, true, true, true, false, false, true, true]
def tgt_2_0 (i : Fin 37) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 37) : Bool := (xor (xor false (w_2_4 x)) (w_2_7 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, true, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_3_0 (i : Fin 37) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_3_1 (i : Fin 37) : Bool := w_3_1_list.getD i.1 false
def w_3_2_list : List Bool := [false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_3_2 (i : Fin 37) : Bool := w_3_2_list.getD i.1 false
def w_3_3_list : List Bool := [false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_3_3 (i : Fin 37) : Bool := w_3_3_list.getD i.1 false
def w_3_4_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, true, true, true, false, false, false]
def w_3_4 (i : Fin 37) : Bool := w_3_4_list.getD i.1 false
def w_3_5_list : List Bool := [false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, false, true, true, false]
def w_3_5 (i : Fin 37) : Bool := w_3_5_list.getD i.1 false
def w_3_6_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, false, true]
def w_3_6 (i : Fin 37) : Bool := w_3_6_list.getD i.1 false
def w_3_7_list : List Bool := [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, true]
def w_3_7 (i : Fin 37) : Bool := w_3_7_list.getD i.1 false
def tgt_3_0_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, true, true, false, false, false, false, true, true, false, false, false, true, true, false, false, true, true, false, true, true, false, false, true, true]
def tgt_3_0 (i : Fin 37) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 37) : Bool := (xor (xor false (w_3_5 x)) (w_3_6 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, true, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_4_0 (i : Fin 37) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_4_1 (i : Fin 37) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_4_2 (i : Fin 37) : Bool := w_4_2_list.getD i.1 false
def w_4_3_list : List Bool := [false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_4_3 (i : Fin 37) : Bool := w_4_3_list.getD i.1 false
def w_4_4_list : List Bool := [false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, true, true, true, false, false, false]
def w_4_4 (i : Fin 37) : Bool := w_4_4_list.getD i.1 false
def w_4_5_list : List Bool := [false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, false, true, true, false]
def w_4_5 (i : Fin 37) : Bool := w_4_5_list.getD i.1 false
def w_4_6_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, false, true]
def w_4_6 (i : Fin 37) : Bool := w_4_6_list.getD i.1 false
def w_4_7_list : List Bool := [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false, true, false, true, true]
def w_4_7 (i : Fin 37) : Bool := w_4_7_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, true, false, true]
def tgt_4_0 (i : Fin 37) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 37) : Bool := (xor (xor (xor (xor false (w_4_1 x)) (w_4_3 x)) (w_4_5 x)) (w_4_7 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, true, false, false, true, false, false, false, false, true, true, false, true, true, true, true, false, true, false, false, false, false, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false]
def w_5_0 (i : Fin 37) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, true, true, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false]
def w_5_1 (i : Fin 37) : Bool := w_5_1_list.getD i.1 false
def w_5_2 (x : Fin 37) : Bool := (xor false (w_5_1 x)) && (xor false (w_5_0 x))
def tgt_5_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def tgt_5_0 (i : Fin 37) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 37) : Bool := (xor false (w_5_2 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, false, true, false, false, true, false, false, false, true, false, false, true, false, false, true, false, false, true, false, true, false, false, true, true, false, false, true, true, true, false, false, true, true]
def w_6_0 (i : Fin 37) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, true, true, false, false, false, false, true, true, false, false, false, true, true, false, false, true, true, false, true, true, false, false, true, true]
def w_6_1 (i : Fin 37) : Bool := w_6_1_list.getD i.1 false
def w_6_2 (x : Fin 37) : Bool := (xor (xor false (w_6_0 x)) (w_6_1 x)) && (xor true (w_6_0 x))
def tgt_6_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def tgt_6_0 (i : Fin 37) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 37) : Bool := (xor (xor false (w_6_1 x)) (w_6_2 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def w_7_0 (i : Fin 37) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def w_7_1 (i : Fin 37) : Bool := w_7_1_list.getD i.1 false
def tgt_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def tgt_7_0 (i : Fin 37) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 37) : Bool := (xor (xor false (w_7_0 x)) (w_7_1 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def w_8_0 (i : Fin 37) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, true, false, true]
def w_8_1 (i : Fin 37) : Bool := w_8_1_list.getD i.1 false
def w_8_2 (x : Fin 37) : Bool := (xor true (w_8_0 x)) && (xor true (w_8_1 x))
def tgt_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, true, false, false, false, false, true]
def tgt_8_0 (i : Fin 37) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 37) : Bool := (xor (xor (xor true (w_8_0 x)) (w_8_1 x)) (w_8_2 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]
def fw_9 (i : Fin 37) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, true, false, false, false, false, true]
def fq_9 (i : Fin 37) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 9) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]
def fw_10 (i : Fin 37) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, true, false, false, false, false, true]
def fq_10 (i : Fin 37) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 9) := by decide

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_build_target_0
#print axioms j_8_build_target_0
#print axioms j_9_force_checked
#print axioms j_10_force_checked
end Cert_Split
