import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ReturnProfiles
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_both : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_both_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_both) = [true, true] := by decide

def alg_neutral : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_both alg_both)
theorem alg_neutral_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_neutral) = [false, false] := by decide

def alg_u : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_both (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false] := by decide

def alg_v : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_both (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [false, true] := by decide

def alg_w : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_both alg_both)
theorem alg_w_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w) = [true, true] := by decide

def alg_x : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [true, true] := by decide

def alg_y : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_y) = [true, true] := by decide

def alg_j : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [true, true] := by decide

def alg_k : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_both alg_both)
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [false, false] := by decide

def alg_zero : Bool := (ObeliskDictionary.pairD modelD alg_neutral (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_zero_verified : alg_zero = false := by decide

def alg_one : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_one_verified : alg_one = true := by decide

def alg_a : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_u)
theorem alg_a_verified : alg_a = false := by decide

def alg_b : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_v)
theorem alg_b_verified : alg_b = true := by decide

def alg_c : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_c_verified : alg_c = true := by decide

def alg_d : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_d_verified : alg_d = false := by decide

def alg_e : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_x)
theorem alg_e_verified : alg_e = true := by decide

def alg_f : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_y)
theorem alg_f_verified : alg_f = true := by decide

def alg_g : Bool := (ObeliskDictionary.pairD modelD alg_both alg_j)
theorem alg_g_verified : alg_g = false := by decide

def alg_h : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_k)
theorem alg_h_verified : alg_h = false := by decide

def r_0_list : List Nat := [(if alg_g then 1 else 0), (if alg_h then 1 else 0)]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_c then 1 else 0), (if alg_d then 1 else 0)]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_e then 1 else 0), (if alg_f then 1 else 0)]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_c then 1 else 0), (if alg_d then 1 else 0)]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [(if alg_a then 1 else 0), (if alg_b then 1 else 0)]
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_c then 1 else 0), (if alg_d then 1 else 0)]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [(if alg_c then 1 else 0), (if alg_d then 1 else 0)]
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_a then 1 else 0), (if alg_b then 1 else 0)]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_both_verified
#print axioms alg_neutral_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_w_verified
#print axioms alg_x_verified
#print axioms alg_y_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms alg_zero_verified
#print axioms alg_one_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_d_verified
#print axioms alg_e_verified
#print axioms alg_f_verified
#print axioms alg_g_verified
#print axioms alg_h_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
end Cert_ReturnProfiles
