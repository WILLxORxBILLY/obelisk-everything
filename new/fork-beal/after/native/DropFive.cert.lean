import ForceDictionary
set_option autoImplicit false
namespace Cert_DropFive
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_0_0 (i : Fin 32) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_0_1 (i : Fin 32) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_2 (i : Fin 32) : Bool := w_0_2_list.getD i.1 false
def w_0_3 (x : Fin 32) : Bool := (xor (xor false (w_0_0 x)) (w_0_1 x)) && (xor (xor false (w_0_0 x)) (w_0_2 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true]
def tgt_0_0 (i : Fin 32) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 32) : Bool := (xor (xor false (w_0_0 x)) (w_0_3 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_1_0 (i : Fin 32) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_1_1 (i : Fin 32) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_1_2 (i : Fin 32) : Bool := w_1_2_list.getD i.1 false
def tgt_1_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_1_0 (i : Fin 32) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 32) : Bool := (xor (xor (xor false (w_1_0 x)) (w_1_1 x)) (w_1_2 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true]
def w_2_0 (i : Fin 32) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_2_1 (i : Fin 32) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_2 (i : Fin 32) : Bool := w_2_2_list.getD i.1 false
def w_2_3 (x : Fin 32) : Bool := (xor (xor false (w_2_0 x)) (w_2_1 x)) && (xor (xor false (w_2_0 x)) (w_2_2 x))
def tgt_2_0_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, false, false, true, false, true, true, true]
def tgt_2_0 (i : Fin 32) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 32) : Bool := (xor (xor false (w_2_0 x)) (w_2_3 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true]
def w_3_0 (i : Fin 32) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, false, true, false, true, true, true, false, true, true, true, false, false, false, true, false, true, true, true, false, false, false, true, false, false, false, true, false, true, true, true]
def w_3_1 (i : Fin 32) : Bool := w_3_1_list.getD i.1 false
def w_3_2 (x : Fin 32) : Bool := (xor true (w_3_0 x)) && (xor true (w_3_1 x))
def tgt_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def tgt_3_0 (i : Fin 32) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 32) : Bool := (xor (xor (xor true (w_3_0 x)) (w_3_1 x)) (w_3_2 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_4_0 (i : Fin 32) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_4_1 (i : Fin 32) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_2 (i : Fin 32) : Bool := w_4_2_list.getD i.1 false
def w_4_3 (x : Fin 32) : Bool := (xor true (w_4_0 x)) && (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
def tgt_4_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def tgt_4_0 (i : Fin 32) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 32) : Bool := (xor (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x)) (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_5_0 (i : Fin 32) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_5_1 (i : Fin 32) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_5_2 (i : Fin 32) : Bool := w_5_2_list.getD i.1 false
def w_5_3 (x : Fin 32) : Bool := (xor true (w_5_0 x)) && (xor (xor (xor true (w_5_0 x)) (w_5_1 x)) (w_5_2 x))
def tgt_5_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def tgt_5_0 (i : Fin 32) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 32) : Bool := (xor (xor (xor (xor true (w_5_0 x)) (w_5_1 x)) (w_5_2 x)) (w_5_3 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_6_0 (i : Fin 32) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_6_1 (i : Fin 32) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_6_2 (i : Fin 32) : Bool := w_6_2_list.getD i.1 false
def w_6_3 (x : Fin 32) : Bool := (xor true (w_6_0 x)) && (xor (xor (xor true (w_6_0 x)) (w_6_1 x)) (w_6_2 x))
def tgt_6_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def tgt_6_0 (i : Fin 32) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 32) : Bool := (xor (xor (xor (xor true (w_6_0 x)) (w_6_1 x)) (w_6_2 x)) (w_6_3 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_7_0 (i : Fin 32) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_7_1 (i : Fin 32) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_7_2 (i : Fin 32) : Bool := w_7_2_list.getD i.1 false
def w_7_3 (x : Fin 32) : Bool := (xor true (w_7_0 x)) && (xor (xor false (w_7_1 x)) (w_7_2 x))
def tgt_7_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def tgt_7_0 (i : Fin 32) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 32) : Bool := (xor (xor (xor false (w_7_1 x)) (w_7_2 x)) (w_7_3 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_8_0 (i : Fin 32) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def w_8_1 (i : Fin 32) : Bool := w_8_1_list.getD i.1 false
def w_8_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def w_8_2 (i : Fin 32) : Bool := w_8_2_list.getD i.1 false
def w_8_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def w_8_3 (i : Fin 32) : Bool := w_8_3_list.getD i.1 false
def w_8_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def w_8_4 (i : Fin 32) : Bool := w_8_4_list.getD i.1 false
def tgt_8_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true]
def tgt_8_0 (i : Fin 32) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 32) : Bool := (xor (xor (xor (xor false (w_8_0 x)) (w_8_2 x)) (w_8_3 x)) (w_8_4 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def w_9_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_9_0 (i : Fin 32) : Bool := w_9_0_list.getD i.1 false
def w_9_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def w_9_1 (i : Fin 32) : Bool := w_9_1_list.getD i.1 false
def w_9_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def w_9_2 (i : Fin 32) : Bool := w_9_2_list.getD i.1 false
def w_9_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def w_9_3 (i : Fin 32) : Bool := w_9_3_list.getD i.1 false
def w_9_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def w_9_4 (i : Fin 32) : Bool := w_9_4_list.getD i.1 false
def tgt_9_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true]
def tgt_9_0 (i : Fin 32) : Bool := tgt_9_0_list.getD i.1 false
def out_9_0 (x : Fin 32) : Bool := (xor (xor (xor (xor false (w_9_0 x)) (w_9_1 x)) (w_9_3 x)) (w_9_4 x))
theorem j_9_build_target_0 : out_9_0 = tgt_9_0 := checkBoolEq_sound rfl

def w_10_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_10_0 (i : Fin 32) : Bool := w_10_0_list.getD i.1 false
def w_10_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def w_10_1 (i : Fin 32) : Bool := w_10_1_list.getD i.1 false
def w_10_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def w_10_2 (i : Fin 32) : Bool := w_10_2_list.getD i.1 false
def w_10_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def w_10_3 (i : Fin 32) : Bool := w_10_3_list.getD i.1 false
def w_10_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def w_10_4 (i : Fin 32) : Bool := w_10_4_list.getD i.1 false
def tgt_10_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true]
def tgt_10_0 (i : Fin 32) : Bool := tgt_10_0_list.getD i.1 false
def out_10_0 (x : Fin 32) : Bool := (xor (xor (xor (xor false (w_10_0 x)) (w_10_1 x)) (w_10_2 x)) (w_10_4 x))
theorem j_10_build_target_0 : out_10_0 = tgt_10_0 := checkBoolEq_sound rfl

def w_11_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_11_0 (i : Fin 32) : Bool := w_11_0_list.getD i.1 false
def w_11_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def w_11_1 (i : Fin 32) : Bool := w_11_1_list.getD i.1 false
def w_11_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def w_11_2 (i : Fin 32) : Bool := w_11_2_list.getD i.1 false
def w_11_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def w_11_3 (i : Fin 32) : Bool := w_11_3_list.getD i.1 false
def w_11_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def w_11_4 (i : Fin 32) : Bool := w_11_4_list.getD i.1 false
def tgt_11_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, true]
def tgt_11_0 (i : Fin 32) : Bool := tgt_11_0_list.getD i.1 false
def out_11_0 (x : Fin 32) : Bool := (xor (xor (xor (xor false (w_11_0 x)) (w_11_1 x)) (w_11_2 x)) (w_11_3 x))
theorem j_11_build_target_0 : out_11_0 = tgt_11_0 := checkBoolEq_sound rfl

def w_12_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false, true, false, true, true, true]
def w_12_0 (i : Fin 32) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]
def w_12_1 (i : Fin 32) : Bool := w_12_1_list.getD i.1 false
def w_12_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false]
def w_12_2 (i : Fin 32) : Bool := w_12_2_list.getD i.1 false
def w_12_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, true, false]
def w_12_3 (i : Fin 32) : Bool := w_12_3_list.getD i.1 false
def w_12_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false]
def w_12_4 (i : Fin 32) : Bool := w_12_4_list.getD i.1 false
def tgt_12_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def tgt_12_0 (i : Fin 32) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 32) : Bool := (xor (xor (xor (xor (xor false (w_12_0 x)) (w_12_1 x)) (w_12_2 x)) (w_12_3 x)) (w_12_4 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_build_target_0
#print axioms j_8_build_target_0
#print axioms j_9_build_target_0
#print axioms j_10_build_target_0
#print axioms j_11_build_target_0
#print axioms j_12_build_target_0
end Cert_DropFive
