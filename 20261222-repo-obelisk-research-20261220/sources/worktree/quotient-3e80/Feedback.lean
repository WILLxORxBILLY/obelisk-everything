import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_InternalFork
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_a : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z)
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [false, true] := by decide

def alg_b : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z)
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_a)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_ez : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_z alg_a) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_a alg_z) alg_z))
theorem alg_ez_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ez) = [false, true] := by decide

def alg_ea : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_a alg_a) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_a alg_a) alg_a))
theorem alg_ea_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ea) = [false, true] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_ez)
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_q : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_ea)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [true, true] := by decide

def alg_dz : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_z alg_p)
theorem alg_dz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dz) = [true, true] := by decide

def alg_da : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_a alg_q)
theorem alg_da_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_da) = [true, false] := by decide

def alg_left : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_dz alg_p)
theorem alg_left_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_left) = [true, true] := by decide

def alg_right : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_da alg_q)
theorem alg_right_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_right) = [false, true] := by decide

def alg_sameBegin : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_ez alg_ea)
theorem alg_sameBegin_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sameBegin) = [false, false] := by decide

def alg_sameNext : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_p alg_q)
theorem alg_sameNext_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sameNext) = [false, false] := by decide

def alg_differs : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_left alg_right)
theorem alg_differs_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_differs) = [true, false] := by decide

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false]
def fq_0 (i : Fin 2) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, false]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_2_list : List Nat := [1, 1]
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [1, 0]
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [1, 0]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def dreads_mat_4 : List (List Bool) := [[true], [false]]
def dreads_4 (x : Fin 2) (r : Fin 1) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [true, false]
def dtgt_4 (i : Fin 2) : Bool := dtgt_4_list.getD i.1 false
def dform_4 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_4_derive_proved : ∀ x : Fin 2, dform_4.eval (dreads_4 x) = dtgt_4 x := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_ez_verified
#print axioms alg_ea_verified
#print axioms alg_p_verified
#print axioms alg_q_verified
#print axioms alg_dz_verified
#print axioms alg_da_verified
#print axioms alg_left_verified
#print axioms alg_right_verified
#print axioms alg_sameBegin_verified
#print axioms alg_sameNext_verified
#print axioms alg_differs_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_derive_proved
end Cert_InternalFork
