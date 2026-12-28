import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Boundary
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_plane : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_plane_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_plane) = [true, true, false, false] := by decide

def alg_seed : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_seed_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_seed) = [false, false, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_seed (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, true, false, false] := by decide

def alg_g0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_plane alg_seed)
theorem alg_g0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g0) = [false, false, false, false] := by decide

def alg_g1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_plane alg_z)
theorem alg_g1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g1) = [true, false, false, false] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_plane (ObeliskDictionary.otherProfile alg_g0 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, false, false] := by decide

def alg_sq : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_u)
theorem alg_sq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sq) = [true, true, false, false] := by decide

def alg_endpt : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_plane (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_plane alg_sq) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_endpt_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_endpt) = [false, true, false, false] := by decide

def alg_gap : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_endpt alg_z)
theorem alg_gap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gap) = [false, false, false, false] := by decide

def alg_obs0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_seed)
theorem alg_obs0_verified : alg_obs0 = false := by decide

def alg_obs1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z)
theorem alg_obs1_verified : alg_obs1 = false := by decide

def alg_obs2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_g0)
theorem alg_obs2_verified : alg_obs2 = false := by decide

def alg_obs3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_g1)
theorem alg_obs3_verified : alg_obs3 = true := by decide

def alg_obs4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_u)
theorem alg_obs4_verified : alg_obs4 = true := by decide

def alg_obs5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_gap)
theorem alg_obs5_verified : alg_obs5 = false := by decide

def alg_obs6 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_gap)
theorem alg_obs6_verified : alg_obs6 = false := by decide

def alg_obs7 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_gap)
theorem alg_obs7_verified : alg_obs7 = false := by decide

def alg_obs8 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_gap)
theorem alg_obs8_verified : alg_obs8 = false := by decide

def read_zeros : List Nat := (ObeliskDictionary.otherNatLists [(if alg_obs5 then 1 else 0), (if alg_obs6 then 1 else 0), (if alg_obs7 then 1 else 0), (if alg_obs8 then 1 else 0)] [(if alg_obs5 then 1 else 0), (if alg_obs6 then 1 else 0), (if alg_obs7 then 1 else 0), (if alg_obs8 then 1 else 0)])

def r_0_list : List Nat := [(if alg_obs0 then 1 else 0), (if alg_obs1 then 1 else 0)]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_obs0 then 1 else 0), (if alg_obs4 then 1 else 0)]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_obs2 then 1 else 0), (if alg_obs3 then 1 else 0)]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_obs0 then 1 else 0), (if alg_obs4 then 1 else 0)]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_zeros
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_obs5 then 1 else 0), (if alg_obs6 then 1 else 0), (if alg_obs7 then 1 else 0), (if alg_obs8 then 1 else 0)]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_plane_verified
#print axioms alg_seed_verified
#print axioms alg_z_verified
#print axioms alg_g0_verified
#print axioms alg_g1_verified
#print axioms alg_u_verified
#print axioms alg_sq_verified
#print axioms alg_endpt_verified
#print axioms alg_gap_verified
#print axioms alg_obs0_verified
#print axioms alg_obs1_verified
#print axioms alg_obs2_verified
#print axioms alg_obs3_verified
#print axioms alg_obs4_verified
#print axioms alg_obs5_verified
#print axioms alg_obs6_verified
#print axioms alg_obs7_verified
#print axioms alg_obs8_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
end Cert_Boundary
