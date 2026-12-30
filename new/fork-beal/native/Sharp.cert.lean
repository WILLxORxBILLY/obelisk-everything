import ForceDictionary
set_option autoImplicit false
namespace Cert_Sharp
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_0_0 (i : Fin 16) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_0_1 (i : Fin 16) : Bool := w_0_1_list.getD i.1 false
def w_0_2 (x : Fin 16) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def tgt_0_0 (i : Fin 16) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_0_0 x)) (w_0_1 x)) (w_0_2 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

def w_1_0_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def w_1_0 (i : Fin 16) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_1_1 (i : Fin 16) : Bool := w_1_1_list.getD i.1 false
def w_1_2 (x : Fin 16) : Bool := (xor true (w_1_0 x)) && (xor true (w_1_1 x))
def tgt_1_0_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true]
def tgt_1_0 (i : Fin 16) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 16) : Bool := (xor (xor (xor true (w_1_0 x)) (w_1_1 x)) (w_1_2 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

def w_2_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_2_2 (i : Fin 16) : Bool := w_2_2_list.getD i.1 false
def w_2_3_list : List Bool := [false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true]
def w_2_3 (i : Fin 16) : Bool := w_2_3_list.getD i.1 false
def w_2_4_list : List Bool := [false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, true]
def w_2_4 (i : Fin 16) : Bool := w_2_4_list.getD i.1 false
def w_2_5 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor (xor (xor (xor false (w_2_1 x)) (w_2_2 x)) (w_2_3 x)) (w_2_4 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, false]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor false (w_2_1 x)) (w_2_2 x)) (w_2_3 x)) (w_2_4 x)) (w_2_5 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def tgt_2_1_list : List Bool := [true, true, true, true, true, true, true, true, false, false, true, true, true, true, true, false]
def tgt_2_1 (i : Fin 16) : Bool := tgt_2_1_list.getD i.1 false
def out_2_1 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor (xor true (w_2_0 x)) (w_2_1 x)) (w_2_2 x)) (w_2_3 x)) (w_2_4 x)) (w_2_5 x))
theorem j_2_build_target_1 : out_2_1 = tgt_2_1 := checkBoolEq_sound rfl

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 10) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 12 10) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 10 12) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 10 14) := by decide

def fw_7_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 10 0) := by decide

def fw_8_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_9_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false]
def fq_9 (i : Fin 16) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_10_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 14) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.free 15 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false]
def fq_13 (i : Fin 16) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.free 0 15) := by decide

def fw_15_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.free 15 8) := by decide

def fw_16_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_17_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_18_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.free 8 15) := by decide

#print axioms j_0_build_target_0
#print axioms j_1_build_target_0
#print axioms j_2_build_target_0
#print axioms j_2_build_target_1
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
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
end Cert_Sharp
