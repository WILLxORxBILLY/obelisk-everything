import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Ports
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_both : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_both_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_both) = [true, true] := by decide

def alg_neutral : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_both alg_both)
theorem alg_neutral_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_neutral) = [false, false] := by decide

def alg_leftE : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_neutral)
theorem alg_leftE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftE) = [false, false] := by decide

def alg_leftM : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_neutral)
theorem alg_leftM_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftM) = [false, false] := by decide

def alg_rightE : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_rightE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightE) = [true, true] := by decide

def alg_rightM : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_rightM_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightM) = [true, true] := by decide

def alg_gainE : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_rightE)
theorem alg_gainE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gainE) = [false, true] := by decide

def alg_gainM : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_rightM)
theorem alg_gainM_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gainM) = [true, false] := by decide

def alg_a : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_leftE)
theorem alg_a_verified : alg_a = false := by decide

def alg_b : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_leftE)
theorem alg_b_verified : alg_b = false := by decide

def alg_c : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_leftM)
theorem alg_c_verified : alg_c = false := by decide

def alg_d : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_leftM)
theorem alg_d_verified : alg_d = false := by decide

def alg_e : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_gainE)
theorem alg_e_verified : alg_e = false := by decide

def alg_f : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_gainE)
theorem alg_f_verified : alg_f = true := by decide

def alg_g : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_gainM)
theorem alg_g_verified : alg_g = true := by decide

def alg_h : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_gainM)
theorem alg_h_verified : alg_h = false := by decide

def alg_i : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_rightE)
theorem alg_i_verified : alg_i = true := by decide

def alg_j : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_rightE)
theorem alg_j_verified : alg_j = true := by decide

def alg_k : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_rightM)
theorem alg_k_verified : alg_k = true := by decide

def alg_l : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_rightM)
theorem alg_l_verified : alg_l = true := by decide

def read_parity : List Nat := (ObeliskDictionary.otherNatLists [(if alg_a then 1 else 0), (if alg_e then 1 else 0), (if alg_g then 1 else 0), (if alg_i then 1 else 0)] [(if alg_b then 1 else 0), (if alg_f then 1 else 0), (if alg_h then 1 else 0), (if alg_j then 1 else 0)])

def r_0_list : List Nat := [(if alg_a then 1 else 0), (if alg_b then 1 else 0), (if alg_c then 1 else 0), (if alg_d then 1 else 0)]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_a then 1 else 0), (if alg_e then 1 else 0), (if alg_g then 1 else 0), (if alg_i then 1 else 0)]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_i then 1 else 0), (if alg_j then 1 else 0), (if alg_k then 1 else 0), (if alg_l then 1 else 0)]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_b then 1 else 0), (if alg_f then 1 else 0), (if alg_h then 1 else 0), (if alg_j then 1 else 0)]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [(if alg_a then 1 else 0), (if alg_e then 1 else 0), (if alg_g then 1 else 0), (if alg_i then 1 else 0)]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_b then 1 else 0), (if alg_f then 1 else 0), (if alg_h then 1 else 0), (if alg_j then 1 else 0)]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [(if alg_b then 1 else 0), (if alg_f then 1 else 0), (if alg_h then 1 else 0), (if alg_j then 1 else 0)]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_a then 1 else 0), (if alg_e then 1 else 0), (if alg_g then 1 else 0), (if alg_i then 1 else 0)]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := read_parity
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_a then 1 else 0), (if alg_e then 1 else 0), (if alg_g then 1 else 0), (if alg_i then 1 else 0)]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

#print axioms modelD_valid
#print axioms alg_both_verified
#print axioms alg_neutral_verified
#print axioms alg_leftE_verified
#print axioms alg_leftM_verified
#print axioms alg_rightE_verified
#print axioms alg_rightM_verified
#print axioms alg_gainE_verified
#print axioms alg_gainM_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_d_verified
#print axioms alg_e_verified
#print axioms alg_f_verified
#print axioms alg_g_verified
#print axioms alg_h_verified
#print axioms alg_i_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms alg_l_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
end Cert_Ports
