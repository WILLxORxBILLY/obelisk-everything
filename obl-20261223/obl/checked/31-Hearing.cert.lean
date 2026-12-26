import ForceDictionary
set_option autoImplicit false
namespace Cert_Hearing
open ObeliskFundamental

def fw_0_list : List Nat := [0, 1, 0, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, true]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def fw_1_list : List Nat := [0, 0, 0, 1]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 1, 0, 1]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true, true, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 3 1) := by decide

def fw_4_list : List Nat := [1, 0, 1, 0]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true, true, false]
def fq_4 (i : Fin 4) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
end Cert_Hearing
