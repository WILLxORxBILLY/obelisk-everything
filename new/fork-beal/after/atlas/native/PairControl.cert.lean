import ForceDictionary
set_option autoImplicit false
namespace Cert_PairControl
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_4_2 (i : Fin 16) : Bool := w_4_2_list.getD i.1 false
def w_4_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_3 (i : Fin 16) : Bool := w_4_3_list.getD i.1 false
def tgt_4_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def tgt_4_0 (i : Fin 16) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 16) : Bool := (xor false (w_4_0 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_6_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_6_0 (i : Fin 16) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_6_1 (i : Fin 16) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_6_2 (i : Fin 16) : Bool := w_6_2_list.getD i.1 false
def w_6_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_6_3 (i : Fin 16) : Bool := w_6_3_list.getD i.1 false
def tgt_6_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def tgt_6_0 (i : Fin 16) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 16) : Bool := (xor (xor false (w_6_0 x)) (w_6_1 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_7_0 (i : Fin 16) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_7_1 (i : Fin 16) : Bool := w_7_1_list.getD i.1 false
def w_7_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_7_2 (i : Fin 16) : Bool := w_7_2_list.getD i.1 false
def w_7_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_7_3 (i : Fin 16) : Bool := w_7_3_list.getD i.1 false
def tgt_7_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def tgt_7_0 (i : Fin 16) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 16) : Bool := (xor (xor false (w_7_0 x)) (w_7_2 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def w_8_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_8_0 (i : Fin 16) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_8_1 (i : Fin 16) : Bool := w_8_1_list.getD i.1 false
def w_8_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_8_2 (i : Fin 16) : Bool := w_8_2_list.getD i.1 false
def w_8_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_8_3 (i : Fin 16) : Bool := w_8_3_list.getD i.1 false
def tgt_8_0_list : List Bool := [false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false]
def tgt_8_0 (i : Fin 16) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 16) : Bool := (xor (xor false (w_8_0 x)) (w_8_3 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def w_9_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_9_0 (i : Fin 16) : Bool := w_9_0_list.getD i.1 false
def w_9_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_9_1 (i : Fin 16) : Bool := w_9_1_list.getD i.1 false
def w_9_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_9_2 (i : Fin 16) : Bool := w_9_2_list.getD i.1 false
def w_9_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_9_3 (i : Fin 16) : Bool := w_9_3_list.getD i.1 false
def tgt_9_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def tgt_9_0 (i : Fin 16) : Bool := tgt_9_0_list.getD i.1 false
def out_9_0 (x : Fin 16) : Bool := (xor (xor false (w_9_0 x)) (w_9_1 x))
theorem j_9_build_target_0 : out_9_0 = tgt_9_0 := checkBoolEq_sound rfl

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_11_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_11_0 (i : Fin 16) : Bool := w_11_0_list.getD i.1 false
def w_11_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_11_1 (i : Fin 16) : Bool := w_11_1_list.getD i.1 false
def w_11_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_11_2 (i : Fin 16) : Bool := w_11_2_list.getD i.1 false
def w_11_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_11_3 (i : Fin 16) : Bool := w_11_3_list.getD i.1 false
def tgt_11_0_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def tgt_11_0 (i : Fin 16) : Bool := tgt_11_0_list.getD i.1 false
def out_11_0 (x : Fin 16) : Bool := (xor (xor false (w_11_1 x)) (w_11_2 x))
theorem j_11_build_target_0 : out_11_0 = tgt_11_0 := checkBoolEq_sound rfl

def w_12_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_12_0 (i : Fin 16) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_12_1 (i : Fin 16) : Bool := w_12_1_list.getD i.1 false
def w_12_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_12_2 (i : Fin 16) : Bool := w_12_2_list.getD i.1 false
def w_12_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_12_3 (i : Fin 16) : Bool := w_12_3_list.getD i.1 false
def tgt_12_0_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def tgt_12_0 (i : Fin 16) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 16) : Bool := (xor (xor false (w_12_1 x)) (w_12_3 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

def w_13_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_13_0 (i : Fin 16) : Bool := w_13_0_list.getD i.1 false
def w_13_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_13_1 (i : Fin 16) : Bool := w_13_1_list.getD i.1 false
def w_13_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_13_2 (i : Fin 16) : Bool := w_13_2_list.getD i.1 false
def w_13_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_13_3 (i : Fin 16) : Bool := w_13_3_list.getD i.1 false
def tgt_13_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def tgt_13_0 (i : Fin 16) : Bool := tgt_13_0_list.getD i.1 false
def out_13_0 (x : Fin 16) : Bool := (xor (xor false (w_13_0 x)) (w_13_2 x))
theorem j_13_build_target_0 : out_13_0 = tgt_13_0 := checkBoolEq_sound rfl

def w_14_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_14_0 (i : Fin 16) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_14_1 (i : Fin 16) : Bool := w_14_1_list.getD i.1 false
def w_14_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_14_2 (i : Fin 16) : Bool := w_14_2_list.getD i.1 false
def w_14_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_14_3 (i : Fin 16) : Bool := w_14_3_list.getD i.1 false
def tgt_14_0_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def tgt_14_0 (i : Fin 16) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 16) : Bool := (xor (xor false (w_14_1 x)) (w_14_2 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_16_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_16_0 (i : Fin 16) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_16_1 (i : Fin 16) : Bool := w_16_1_list.getD i.1 false
def w_16_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_16_2 (i : Fin 16) : Bool := w_16_2_list.getD i.1 false
def w_16_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_16_3 (i : Fin 16) : Bool := w_16_3_list.getD i.1 false
def tgt_16_0_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def tgt_16_0 (i : Fin 16) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 16) : Bool := (xor (xor false (w_16_2 x)) (w_16_3 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def w_17_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_17_0 (i : Fin 16) : Bool := w_17_0_list.getD i.1 false
def w_17_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_17_1 (i : Fin 16) : Bool := w_17_1_list.getD i.1 false
def w_17_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_17_2 (i : Fin 16) : Bool := w_17_2_list.getD i.1 false
def w_17_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_17_3 (i : Fin 16) : Bool := w_17_3_list.getD i.1 false
def tgt_17_0_list : List Bool := [false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false]
def tgt_17_0 (i : Fin 16) : Bool := tgt_17_0_list.getD i.1 false
def out_17_0 (x : Fin 16) : Bool := (xor (xor false (w_17_0 x)) (w_17_3 x))
theorem j_17_build_target_0 : out_17_0 = tgt_17_0 := checkBoolEq_sound rfl

def w_18_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_18_0 (i : Fin 16) : Bool := w_18_0_list.getD i.1 false
def w_18_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_18_1 (i : Fin 16) : Bool := w_18_1_list.getD i.1 false
def w_18_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_18_2 (i : Fin 16) : Bool := w_18_2_list.getD i.1 false
def w_18_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_18_3 (i : Fin 16) : Bool := w_18_3_list.getD i.1 false
def tgt_18_0_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def tgt_18_0 (i : Fin 16) : Bool := tgt_18_0_list.getD i.1 false
def out_18_0 (x : Fin 16) : Bool := (xor (xor false (w_18_1 x)) (w_18_3 x))
theorem j_18_build_target_0 : out_18_0 = tgt_18_0 := checkBoolEq_sound rfl

def w_19_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_19_0 (i : Fin 16) : Bool := w_19_0_list.getD i.1 false
def w_19_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_19_1 (i : Fin 16) : Bool := w_19_1_list.getD i.1 false
def w_19_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_19_2 (i : Fin 16) : Bool := w_19_2_list.getD i.1 false
def w_19_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_19_3 (i : Fin 16) : Bool := w_19_3_list.getD i.1 false
def tgt_19_0_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def tgt_19_0 (i : Fin 16) : Bool := tgt_19_0_list.getD i.1 false
def out_19_0 (x : Fin 16) : Bool := (xor (xor false (w_19_2 x)) (w_19_3 x))
theorem j_19_build_target_0 : out_19_0 = tgt_19_0 := checkBoolEq_sound rfl

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def w_21_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def w_21_0 (i : Fin 16) : Bool := w_21_0_list.getD i.1 false
def w_21_1_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def w_21_1 (i : Fin 16) : Bool := w_21_1_list.getD i.1 false
def w_21_2_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def w_21_2 (i : Fin 16) : Bool := w_21_2_list.getD i.1 false
def tgt_21_0_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def tgt_21_0 (i : Fin 16) : Bool := tgt_21_0_list.getD i.1 false
def out_21_0 (x : Fin 16) : Bool := (xor (xor false (w_21_0 x)) (w_21_1 x))
theorem j_21_build_target_0 : out_21_0 = tgt_21_0 := checkBoolEq_sound rfl

def w_22_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def w_22_0 (i : Fin 16) : Bool := w_22_0_list.getD i.1 false
def w_22_1_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def w_22_1 (i : Fin 16) : Bool := w_22_1_list.getD i.1 false
def w_22_2_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def w_22_2 (i : Fin 16) : Bool := w_22_2_list.getD i.1 false
def tgt_22_0_list : List Bool := [false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false]
def tgt_22_0 (i : Fin 16) : Bool := tgt_22_0_list.getD i.1 false
def out_22_0 (x : Fin 16) : Bool := (xor (xor (xor false (w_22_0 x)) (w_22_1 x)) (w_22_2 x))
theorem j_22_build_target_0 : out_22_0 = tgt_22_0 := checkBoolEq_sound rfl

def w_23_0_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def w_23_0 (i : Fin 16) : Bool := w_23_0_list.getD i.1 false
def w_23_1_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def w_23_1 (i : Fin 16) : Bool := w_23_1_list.getD i.1 false
def w_23_2_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def w_23_2 (i : Fin 16) : Bool := w_23_2_list.getD i.1 false
def tgt_23_0_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def tgt_23_0 (i : Fin 16) : Bool := tgt_23_0_list.getD i.1 false
def out_23_0 (x : Fin 16) : Bool := (xor (xor false (w_23_1 x)) (w_23_2 x))
theorem j_23_build_target_0 : out_23_0 = tgt_23_0 := checkBoolEq_sound rfl

def r_24_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_24 (i : Fin 16) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
def q_24 (i : Fin 16) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_refuted : ¬ ObeliskUnified.Covers r_24 q_24 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_24 q_24).mpr h)

def r_25_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_25 (i : Fin 16) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def q_25 (i : Fin 16) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_proved : ObeliskUnified.Covers r_25 q_25 := (fibre_iff r_25 q_25).mp (checkFibre_sound rfl)

def r_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_26 (i : Fin 16) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_26 (i : Fin 16) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_27 (i : Fin 16) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_27 (i : Fin 16) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_28 (i : Fin 16) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_28 (i : Fin 16) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_refuted : ¬ ObeliskUnified.Covers r_28 q_28 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_28 q_28).mpr h)

def r_29_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_29 (i : Fin 16) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_29 (i : Fin 16) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_30 (i : Fin 16) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_30 (i : Fin 16) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_proved : ObeliskUnified.Covers r_30 q_30 := (fibre_iff r_30 q_30).mp (checkFibre_sound rfl)

def r_31_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_31 (i : Fin 16) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_31 (i : Fin 16) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_proved : ObeliskUnified.Covers r_31 q_31 := (fibre_iff r_31 q_31).mp (checkFibre_sound rfl)

def r_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_32 (i : Fin 16) : Nat := r_32_list.getD i.1 0
def q_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_32 (i : Fin 16) : Nat := q_32_list.getD i.1 0
theorem j_32_covers_refuted : ¬ ObeliskUnified.Covers r_32 q_32 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_32 q_32).mpr h)

def r_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_33 (i : Fin 16) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_33 (i : Fin 16) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def r_34_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_34 (i : Fin 16) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_34 (i : Fin 16) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_refuted : ¬ ObeliskUnified.Covers r_34 q_34 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_34 q_34).mpr h)

def r_35_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_35 (i : Fin 16) : Nat := r_35_list.getD i.1 0
def q_35_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_35 (i : Fin 16) : Nat := q_35_list.getD i.1 0
theorem j_35_covers_refuted : ¬ ObeliskUnified.Covers r_35 q_35 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_35 q_35).mpr h)

def r_36_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_36 (i : Fin 16) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_36 (i : Fin 16) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_refuted : ¬ ObeliskUnified.Covers r_36 q_36 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_36 q_36).mpr h)

def r_37_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_37 (i : Fin 16) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_37 (i : Fin 16) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_proved : ObeliskUnified.Covers r_37 q_37 := (fibre_iff r_37 q_37).mp (checkFibre_sound rfl)

def r_38_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_38 (i : Fin 16) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_38 (i : Fin 16) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_proved : ObeliskUnified.Covers r_38 q_38 := (fibre_iff r_38 q_38).mp (checkFibre_sound rfl)

def r_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_39 (i : Fin 16) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def q_39 (i : Fin 16) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_refuted : ¬ ObeliskUnified.Covers r_39 q_39 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_39 q_39).mpr h)

def r_40_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_40 (i : Fin 16) : Nat := r_40_list.getD i.1 0
def q_40_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_40 (i : Fin 16) : Nat := q_40_list.getD i.1 0
theorem j_40_covers_refuted : ¬ ObeliskUnified.Covers r_40 q_40 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_40 q_40).mpr h)

def r_41_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_41 (i : Fin 16) : Nat := r_41_list.getD i.1 0
def q_41_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_41 (i : Fin 16) : Nat := q_41_list.getD i.1 0
theorem j_41_covers_refuted : ¬ ObeliskUnified.Covers r_41 q_41 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_41 q_41).mpr h)

def r_42_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_42 (i : Fin 16) : Nat := r_42_list.getD i.1 0
def q_42_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_42 (i : Fin 16) : Nat := q_42_list.getD i.1 0
theorem j_42_covers_refuted : ¬ ObeliskUnified.Covers r_42 q_42 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_42 q_42).mpr h)

def r_43_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_43 (i : Fin 16) : Nat := r_43_list.getD i.1 0
def q_43_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_43 (i : Fin 16) : Nat := q_43_list.getD i.1 0
theorem j_43_covers_refuted : ¬ ObeliskUnified.Covers r_43 q_43 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_43 q_43).mpr h)

def r_44_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_44 (i : Fin 16) : Nat := r_44_list.getD i.1 0
def q_44_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_44 (i : Fin 16) : Nat := q_44_list.getD i.1 0
theorem j_44_covers_proved : ObeliskUnified.Covers r_44 q_44 := (fibre_iff r_44 q_44).mp (checkFibre_sound rfl)

def r_45_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_45 (i : Fin 16) : Nat := r_45_list.getD i.1 0
def q_45_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_45 (i : Fin 16) : Nat := q_45_list.getD i.1 0
theorem j_45_covers_proved : ObeliskUnified.Covers r_45 q_45 := (fibre_iff r_45 q_45).mp (checkFibre_sound rfl)

def r_46_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_46 (i : Fin 16) : Nat := r_46_list.getD i.1 0
def q_46_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_46 (i : Fin 16) : Nat := q_46_list.getD i.1 0
theorem j_46_covers_refuted : ¬ ObeliskUnified.Covers r_46 q_46 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_46 q_46).mpr h)

def r_47_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_47 (i : Fin 16) : Nat := r_47_list.getD i.1 0
def q_47_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_47 (i : Fin 16) : Nat := q_47_list.getD i.1 0
theorem j_47_covers_refuted : ¬ ObeliskUnified.Covers r_47 q_47 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_47 q_47).mpr h)

def r_48_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 1, 1, 0]
def r_48 (i : Fin 16) : Nat := r_48_list.getD i.1 0
def q_48_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_48 (i : Fin 16) : Nat := q_48_list.getD i.1 0
theorem j_48_covers_refuted : ¬ ObeliskUnified.Covers r_48 q_48 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_48 q_48).mpr h)

def r_49_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_49 (i : Fin 16) : Nat := r_49_list.getD i.1 0
def q_49_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_49 (i : Fin 16) : Nat := q_49_list.getD i.1 0
theorem j_49_covers_refuted : ¬ ObeliskUnified.Covers r_49 q_49 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_49 q_49).mpr h)

def r_50_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 0]
def r_50 (i : Fin 16) : Nat := r_50_list.getD i.1 0
def q_50_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_50 (i : Fin 16) : Nat := q_50_list.getD i.1 0
theorem j_50_covers_refuted : ¬ ObeliskUnified.Covers r_50 q_50 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_50 q_50).mpr h)

def r_51_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_51 (i : Fin 16) : Nat := r_51_list.getD i.1 0
def q_51_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_51 (i : Fin 16) : Nat := q_51_list.getD i.1 0
theorem j_51_covers_proved : ObeliskUnified.Covers r_51 q_51 := (fibre_iff r_51 q_51).mp (checkFibre_sound rfl)

def r_52_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def r_52 (i : Fin 16) : Nat := r_52_list.getD i.1 0
def q_52_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_52 (i : Fin 16) : Nat := q_52_list.getD i.1 0
theorem j_52_covers_proved : ObeliskUnified.Covers r_52 q_52 := (fibre_iff r_52 q_52).mp (checkFibre_sound rfl)

def r_53_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def r_53 (i : Fin 16) : Nat := r_53_list.getD i.1 0
def q_53_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_53 (i : Fin 16) : Nat := q_53_list.getD i.1 0
theorem j_53_covers_refuted : ¬ ObeliskUnified.Covers r_53 q_53 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_53 q_53).mpr h)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_build_target_0
#print axioms j_5_force_checked
#print axioms j_6_build_target_0
#print axioms j_7_build_target_0
#print axioms j_8_build_target_0
#print axioms j_9_build_target_0
#print axioms j_10_force_checked
#print axioms j_11_build_target_0
#print axioms j_12_build_target_0
#print axioms j_13_build_target_0
#print axioms j_14_build_target_0
#print axioms j_15_force_checked
#print axioms j_16_build_target_0
#print axioms j_17_build_target_0
#print axioms j_18_build_target_0
#print axioms j_19_build_target_0
#print axioms j_20_force_checked
#print axioms j_21_build_target_0
#print axioms j_22_build_target_0
#print axioms j_23_build_target_0
#print axioms j_24_covers_refuted
#print axioms j_25_covers_proved
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_refuted
#print axioms j_29_covers_refuted
#print axioms j_30_covers_proved
#print axioms j_31_covers_proved
#print axioms j_32_covers_refuted
#print axioms j_33_covers_refuted
#print axioms j_34_covers_refuted
#print axioms j_35_covers_refuted
#print axioms j_36_covers_refuted
#print axioms j_37_covers_proved
#print axioms j_38_covers_proved
#print axioms j_39_covers_refuted
#print axioms j_40_covers_refuted
#print axioms j_41_covers_refuted
#print axioms j_42_covers_refuted
#print axioms j_43_covers_refuted
#print axioms j_44_covers_proved
#print axioms j_45_covers_proved
#print axioms j_46_covers_refuted
#print axioms j_47_covers_refuted
#print axioms j_48_covers_refuted
#print axioms j_49_covers_refuted
#print axioms j_50_covers_refuted
#print axioms j_51_covers_proved
#print axioms j_52_covers_proved
#print axioms j_53_covers_refuted
end Cert_PairControl
