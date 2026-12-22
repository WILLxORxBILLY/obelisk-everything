import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fusion
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, false], [true, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, true] := by decide

def alg_a : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [true, true, false, true] := by decide

def alg_b : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false, true, true] := by decide

def alg_c : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_a alg_b)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [false, true, true, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c)
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, true, false] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_r)
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, true, true, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_t)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_residue : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_s)
theorem alg_residue_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_residue) = [false, false, false, true] := by decide

def alg_meett : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_t)
theorem alg_meett_verified : alg_meett = false := by decide

def alg_meets : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_s)
theorem alg_meets_verified : alg_meets = true := by decide

def alg_meetr : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_residue)
theorem alg_meetr_verified : alg_meetr = true := by decide

def alg_meetz : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_z)
theorem alg_meetz_verified : alg_meetz = false := by decide

def alg_trial : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_residue alg_t)
theorem alg_trial_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_trial) = [true, true, true, true] := by decide

def alg_loop : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r alg_trial)
theorem alg_loop_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_loop) = [true, true, true, false] := by decide

def alg_testm : Bool := (ObeliskDictionary.pairD modelD alg_residue (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_testm_verified : alg_testm = false := by decide

def alg_testn : Bool := (ObeliskDictionary.pairD modelD alg_residue (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_testn_verified : alg_testn = false := by decide

def alg_testp : Bool := (ObeliskDictionary.pairD modelD alg_residue (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_testp_verified : alg_testp = false := by decide

def r_0_list : List Nat := [(if alg_testm then 1 else 0), (if alg_testn then 1 else 0)]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_meetz then 1 else 0), (if alg_meetr then 1 else 0)]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_meetz then 1 else 0), (if alg_meetr then 1 else 0)]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_meett then 1 else 0), (if alg_meets then 1 else 0)]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_residue_verified
#print axioms alg_meett_verified
#print axioms alg_meets_verified
#print axioms alg_meetr_verified
#print axioms alg_meetz_verified
#print axioms alg_trial_verified
#print axioms alg_loop_verified
#print axioms alg_testm_verified
#print axioms alg_testn_verified
#print axioms alg_testp_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
end Cert_Fusion
