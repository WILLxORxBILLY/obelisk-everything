import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Pullback
open ObeliskFundamental

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 10) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 10) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1, 0, 1]
def r_1 (i : Fin 10) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1, 0, 1]
def q_1 (i : Fin 10) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1, 0, 1]
def r_2 (i : Fin 10) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0, 1, 0, 0, 0, 1, 1, 0, 1]
def q_2 (i : Fin 10) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
end Cert_Pullback
