import ForceDictionary
set_option autoImplicit false
namespace Cert_Pairwise
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_0_0 (i : Fin 16) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_1 (i : Fin 16) : Bool := w_0_1_list.getD i.1 false
def w_0_2 (x : Fin 16) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_0_0 (i : Fin 16) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_0_0 x)) (w_0_1 x)) (w_0_2 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_1_0 (i : Fin 16) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_1_1 (i : Fin 16) : Bool := w_1_1_list.getD i.1 false
def w_1_2 (x : Fin 16) : Bool := (xor true (w_1_0 x)) && (xor true (w_1_1 x))
def tgt_1_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true]
def tgt_1_0 (i : Fin 16) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_1_0 x)) (w_1_1 x)) (w_1_2 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor true (w_2_1 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, false, false, false, false, true, false, true, false, true, false, true]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_2_0 x)) (w_2_1 x)) (w_2_2 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_3_0 (i : Fin 16) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_3_1 (i : Fin 16) : Bool := w_3_1_list.getD i.1 false
def w_3_2 (x : Fin 16) : Bool := (xor true (w_3_0 x)) && (xor true (w_3_1 x))
def tgt_3_0_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def tgt_3_0 (i : Fin 16) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_3_0 x)) (w_3_1 x)) (w_3_2 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2 (x : Fin 16) : Bool := (xor true (w_4_0 x)) && (xor true (w_4_1 x))
def tgt_4_0_list : List Bool := [false, false, false, false, false, true, false, true, false, false, false, false, false, true, false, true]
def tgt_4_0 (i : Fin 16) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_5_0 (i : Fin 16) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_5_1 (i : Fin 16) : Bool := w_5_1_list.getD i.1 false
def w_5_2 (x : Fin 16) : Bool := (xor true (w_5_0 x)) && (xor true (w_5_1 x))
def tgt_5_0_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def tgt_5_0 (i : Fin 16) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_5_0 x)) (w_5_1 x)) (w_5_2 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
end Cert_Pairwise
