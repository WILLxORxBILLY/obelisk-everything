import ForceDictionary
set_option autoImplicit false
namespace Cert_Saturation
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_0_0 (i : Fin 16) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_1 (i : Fin 16) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_0_2 (i : Fin 16) : Bool := w_0_2_list.getD i.1 false
def w_0_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_0_3 (i : Fin 16) : Bool := w_0_3_list.getD i.1 false
def w_0_4 (x : Fin 16) : Bool := (xor true (w_0_1 x)) && (xor true (w_0_2 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def tgt_0_0 (i : Fin 16) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_0_1 x)) (w_0_2 x)) (w_0_4 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_1_0 (i : Fin 16) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_1_1 (i : Fin 16) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_1_2 (i : Fin 16) : Bool := w_1_2_list.getD i.1 false
def w_1_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_1_3 (i : Fin 16) : Bool := w_1_3_list.getD i.1 false
def w_1_4_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def w_1_4 (i : Fin 16) : Bool := w_1_4_list.getD i.1 false
def w_1_5 (x : Fin 16) : Bool := (xor true (w_1_0 x)) && (xor true (w_1_4 x))
def tgt_1_0_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, true, false]
def tgt_1_0 (i : Fin 16) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 16) : Bool := (xor (xor (xor (xor true (w_1_0 x)) (w_1_3 x)) (w_1_4 x)) (w_1_5 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_2_2 (i : Fin 16) : Bool := w_2_2_list.getD i.1 false
def w_2_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_3 (i : Fin 16) : Bool := w_2_3_list.getD i.1 false
def w_2_4_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def w_2_4 (i : Fin 16) : Bool := w_2_4_list.getD i.1 false
def w_2_5 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor (xor false (w_2_3 x)) (w_2_4 x))
def tgt_2_0_list : List Bool := [false, false, false, false, true, true, true, true, false, true, false, true, true, false, false, true]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor (xor false (w_2_1 x)) (w_2_3 x)) (w_2_4 x)) (w_2_5 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def w_3_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_3_0 (i : Fin 16) : Bool := w_3_0_list.getD i.1 false
def w_3_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_3_1 (i : Fin 16) : Bool := w_3_1_list.getD i.1 false
def w_3_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_3_2 (i : Fin 16) : Bool := w_3_2_list.getD i.1 false
def w_3_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_3_3 (i : Fin 16) : Bool := w_3_3_list.getD i.1 false
def w_3_4 (x : Fin 16) : Bool := (xor true (w_3_0 x)) && (xor true (w_3_1 x))
def tgt_3_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def tgt_3_0 (i : Fin 16) : Bool := tgt_3_0_list.getD i.1 false
def out_3_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_3_0 x)) (w_3_1 x)) (w_3_4 x))
theorem j_3_build_target_0 : out_3_0 = tgt_3_0 := checkBoolEq_sound rfl

def w_4_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_4_0 (i : Fin 16) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_4_1 (i : Fin 16) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_4_2 (i : Fin 16) : Bool := w_4_2_list.getD i.1 false
def w_4_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_4_3 (i : Fin 16) : Bool := w_4_3_list.getD i.1 false
def w_4_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def w_4_4 (i : Fin 16) : Bool := w_4_4_list.getD i.1 false
def w_4_5 (x : Fin 16) : Bool := (xor true (w_4_2 x)) && (xor (xor false (w_4_3 x)) (w_4_4 x))
def tgt_4_0_list : List Bool := [false, false, false, true, false, false, false, true, true, true, true, false, true, true, false, true]
def tgt_4_0 (i : Fin 16) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 16) : Bool := (xor (xor (xor (xor false (w_4_0 x)) (w_4_3 x)) (w_4_4 x)) (w_4_5 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def w_5_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_5_0 (i : Fin 16) : Bool := w_5_0_list.getD i.1 false
def w_5_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_5_1 (i : Fin 16) : Bool := w_5_1_list.getD i.1 false
def w_5_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_5_2 (i : Fin 16) : Bool := w_5_2_list.getD i.1 false
def w_5_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_5_3 (i : Fin 16) : Bool := w_5_3_list.getD i.1 false
def w_5_4 (x : Fin 16) : Bool := (xor true (w_5_2 x)) && (xor true (w_5_3 x))
def tgt_5_0_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def tgt_5_0 (i : Fin 16) : Bool := tgt_5_0_list.getD i.1 false
def out_5_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_5_2 x)) (w_5_3 x)) (w_5_4 x))
theorem j_5_build_target_0 : out_5_0 = tgt_5_0 := checkBoolEq_sound rfl

def w_6_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_6_0 (i : Fin 16) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_6_1 (i : Fin 16) : Bool := w_6_1_list.getD i.1 false
def w_6_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_6_2 (i : Fin 16) : Bool := w_6_2_list.getD i.1 false
def w_6_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_6_3 (i : Fin 16) : Bool := w_6_3_list.getD i.1 false
def w_6_4_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def w_6_4 (i : Fin 16) : Bool := w_6_4_list.getD i.1 false
def w_6_5 (x : Fin 16) : Bool := (xor true (w_6_0 x)) && (xor true (w_6_4 x))
def tgt_6_0_list : List Bool := [false, false, false, true, true, true, true, false, false, false, false, false, true, true, true, true]
def tgt_6_0 (i : Fin 16) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_6_0 x)) (w_6_1 x)) (w_6_5 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def fw_7_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.free 4 0) := by decide

def fw_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_9_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_9 (i : Fin 16) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def fw_10_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_11_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 5 1) := by decide

def fw_12_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 1 5) := by decide

def fw_13_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_13 (i : Fin 16) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.free 1 9) := by decide

def fw_14_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 1 13) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.free 8 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.free 0 13) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 9 4) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.free 4 9) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.free 4 12) := by decide

def fw_23_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.free 4 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_25_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_26_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.free 0 14) := by decide

def fw_27_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_27 (i : Fin 16) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 1 fq_27 = (ObeliskDictionary.ForceVal.free 7 3) := by decide

def fw_28_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_28 (i : Fin 16) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 1 fq_28 = (ObeliskDictionary.ForceVal.free 3 7) := by decide

def fw_29_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_29 (i : Fin 16) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_29 (i : Fin 16) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.free 3 8) := by decide

def fw_30_list : List Nat := [0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1]
def fw_30 (i : Fin 16) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_30 (i : Fin 16) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 1 fq_30 = (ObeliskDictionary.ForceVal.free 3 12) := by decide

def fw_31_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_31 (i : Fin 16) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_31 (i : Fin 16) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.free 7 0) := by decide

def fw_32_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_32 (i : Fin 16) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 16) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.free 0 7) := by decide

def fw_33_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_33 (i : Fin 16) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_33 (i : Fin 16) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.free 0 8) := by decide

def fw_34_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_34 (i : Fin 16) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_34 (i : Fin 16) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_35 (i : Fin 16) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 16) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.free 4 3) := by decide

def fw_36_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_36 (i : Fin 16) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 16) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 1 fq_36 = (ObeliskDictionary.ForceVal.free 3 4) := by decide

def fw_37_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_37 (i : Fin 16) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false]
def fq_37 (i : Fin 16) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 1 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_38_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1]
def fw_38 (i : Fin 16) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_38 (i : Fin 16) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = (ObeliskDictionary.ForceVal.free 3 12) := by decide

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_3_build_target_0
#print axioms j_4_build_target_0
#print axioms j_5_build_target_0
#print axioms j_6_build_target_0
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
end Cert_Saturation
