import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Switch
open ObeliskFundamental

def fw_0_list : List Nat := [1, 0, 1, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true, false, true]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_1_list : List Nat := [1, 0, 1, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def sw_clauses_2 : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [((0, false), ((0, false), (0, false))), ((0, true), ((0, true), (0, true)))]
theorem j_2_switch_checked : ObeliskDictionary.evalSwitch 1 sw_clauses_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def sw_clauses_3 : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool)) := [((0, false), ((0, false), (0, false)))]
theorem j_3_switch_checked : ObeliskDictionary.evalSwitch 1 sw_clauses_3 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_switch_checked
#print axioms j_3_switch_checked
end Cert_Switch
