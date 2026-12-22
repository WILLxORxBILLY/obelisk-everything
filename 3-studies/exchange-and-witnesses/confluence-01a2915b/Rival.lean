import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Rival
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, false], [true, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, true] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, true, false] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_r)
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, true, true, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_t)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_az : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_az_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_az) = [false, false, false, false] := by decide

def alg_at : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_at_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_at) = [false, false, false, true] := by decide

def alg_as : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_as_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_as) = [false, false, false, true] := by decide

def alg_ya : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_az alg_z)
theorem alg_ya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ya) = [false, false, false, false] := by decide

def alg_yb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_az alg_t)
theorem alg_yb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yb) = [true, true, true, false] := by decide

def alg_yc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_az alg_s)
theorem alg_yc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yc) = [true, true, true, true] := by decide

def alg_yd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_at alg_z)
theorem alg_yd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yd) = [false, false, false, false] := by decide

def alg_ye : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_at alg_t)
theorem alg_ye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ye) = [true, true, true, true] := by decide

def alg_yf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_at alg_s)
theorem alg_yf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yf) = [true, true, true, false] := by decide

def alg_yg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_as alg_z)
theorem alg_yg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yg) = [false, false, false, false] := by decide

def alg_yh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_as alg_t)
theorem alg_yh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yh) = [true, true, true, true] := by decide

def alg_yi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_as alg_s)
theorem alg_yi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yi) = [true, true, true, false] := by decide

def alg_cs : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yf)
theorem alg_cs_verified : alg_cs = true := by decide

def alg_ct : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yf)
theorem alg_ct_verified : alg_ct = false := by decide

def alg_zz : Bool := (ObeliskDictionary.pairD modelD alg_z alg_z)
theorem alg_zz_verified : alg_zz = false := by decide

def alg_bb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_t)
theorem alg_bb_verified : alg_bb = true := by decide

def r_0_list : List Nat := [(if alg_ct then 1 else 0), (if alg_cs then 1 else 0)]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_zz then 1 else 0), (if alg_bb then 1 else 0)]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_az_verified
#print axioms alg_at_verified
#print axioms alg_as_verified
#print axioms alg_ya_verified
#print axioms alg_yb_verified
#print axioms alg_yc_verified
#print axioms alg_yd_verified
#print axioms alg_ye_verified
#print axioms alg_yf_verified
#print axioms alg_yg_verified
#print axioms alg_yh_verified
#print axioms alg_yi_verified
#print axioms alg_cs_verified
#print axioms alg_ct_verified
#print axioms alg_zz_verified
#print axioms alg_bb_verified
#print axioms j_0_covers_proved
end Cert_Rival
