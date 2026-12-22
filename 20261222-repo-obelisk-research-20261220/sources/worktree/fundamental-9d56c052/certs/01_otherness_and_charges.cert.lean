import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_TwoItems
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q_neutral : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_q_neutral_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_neutral) = [false, false] := by decide

def alg_q_a : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_q_neutral)
theorem alg_q_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_a) = [false, true] := by decide

def alg_q_b : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_q_neutral)
theorem alg_q_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_b) = [true, false] := by decide

def alg_q_both : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_q_both_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_both) = [true, true] := by decide

def alg_q_prod : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_q_prod_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_prod) = [true, true] := by decide

def alg_q_prod_self : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_q_prod_self_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q_prod_self) = [false, false] := by decide

def alg_pair_ab : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_pair_ab_verified : alg_pair_ab = true := by decide

def alg_pair_a_ab : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_q_both)
theorem alg_pair_a_ab_verified : alg_pair_a_ab = true := by decide

def alg_pair_b_ab : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_q_both)
theorem alg_pair_b_ab_verified : alg_pair_b_ab = true := by decide

def alg_pair_self : Bool := (ObeliskDictionary.pairD modelD alg_q_both alg_q_both)
theorem alg_pair_self_verified : alg_pair_self = false := by decide

def alg_order_ab : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))
theorem alg_order_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_order_ab) = [true, true] := by decide

def alg_order_ba : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))
theorem alg_order_ba_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_order_ba) = [true, false] := by decide

def alg_silent_read : Fin 2 → Bool := alg_q_neutral
theorem alg_silent_read_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_silent_read) = [false, false] := by decide

def read_read_a : List Nat := (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))

def read_silent_read : List Nat := (ObeliskDictionary.profileToNatList modelD alg_q_neutral)

def r_0_list : List Nat := read_read_a
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_silent_read
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := read_read_a
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_3_list : List Nat := read_silent_read
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, true]
def fq_3 (i : Fin 2) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms modelD_valid
#print axioms alg_q_neutral_verified
#print axioms alg_q_a_verified
#print axioms alg_q_b_verified
#print axioms alg_q_both_verified
#print axioms alg_q_prod_verified
#print axioms alg_q_prod_self_verified
#print axioms alg_pair_ab_verified
#print axioms alg_pair_a_ab_verified
#print axioms alg_pair_b_ab_verified
#print axioms alg_pair_self_verified
#print axioms alg_order_ab_verified
#print axioms alg_order_ba_verified
#print axioms alg_silent_read_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
end Cert_TwoItems
