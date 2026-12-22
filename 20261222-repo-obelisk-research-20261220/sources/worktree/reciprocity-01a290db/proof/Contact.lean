import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Contact
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_Z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_Z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Z) = [false, false] := by decide

def alg_F : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_F_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_F) = [true, true] := by decide

def alg_w021 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)]
theorem alg_w021_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w021)) = [true, true] := by decide

def alg_w031 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), alg_F, (ObeliskDictionary.turnProfile modelD alg_F alg_Z)]
theorem alg_w031_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w031)) = [true, false] := by decide

def alg_w102 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]
theorem alg_w102_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w102)) = [false, false] := by decide

def alg_w103 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_F)]
theorem alg_w103_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w103)) = [false, false] := by decide

def alg_w120 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]
theorem alg_w120_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w120)) = [false, false] := by decide

def alg_w123 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_F)]
theorem alg_w123_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w123)) = [false, false] := by decide

def alg_w130 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_F alg_Z), alg_F, (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]
theorem alg_w130_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w130)) = [false, false] := by decide

def alg_w132 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_F alg_Z), alg_F, (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]
theorem alg_w132_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w132)) = [false, false] := by decide

def alg_w201 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)]
theorem alg_w201_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w201)) = [true, true] := by decide

def alg_w231 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), alg_F, (ObeliskDictionary.turnProfile modelD alg_F alg_Z)]
theorem alg_w231_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w231)) = [false, true] := by decide

def alg_w301 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_F), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)]
theorem alg_w301_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w301)) = [true, false] := by decide

def alg_w321 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_F), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)]
theorem alg_w321_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_w321)) = [false, true] := by decide

def case_x : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F, alg_F, alg_F]

def case_y : List (Fin 2 → Bool) := [alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_z : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_Z, alg_F, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z]

def read_px : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_x)

def read_sx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_x)

def read_py : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_y)

def read_sy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_y)

def read_pz : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_z)

def read_sz : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_z)

def read_leftB : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_py read_sx) (ObeliskDictionary.changeNatLists read_sy read_px))

def read_rightB : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_py read_sz) (ObeliskDictionary.changeNatLists read_sy read_pz))

def read_odd : List Nat := (ObeliskDictionary.otherNatLists read_leftB read_rightB)

def read_onlyR : List Nat := (ObeliskDictionary.otherNatLists read_rightB (ObeliskDictionary.changeNatLists read_leftB read_rightB))

def read_first : List Nat := (ObeliskDictionary.otherNatLists read_px (ObeliskDictionary.otherNatLists read_py read_pz))

def read_second : List Nat := (ObeliskDictionary.otherNatLists read_sx (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_py read_sy) read_sz))

def read_sigma : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_second] 24)

def r_0_list : List Nat := read_odd
def r_0 (i : Fin 24) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_onlyR
def q_0 (i : Fin 24) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 24)) (y := (⟨6, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_leftB, read_rightB] 24)
def r_1 (i : Fin 24) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_onlyR
def q_1 (i : Fin 24) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_Z_verified
#print axioms alg_F_verified
#print axioms alg_w021_verified
#print axioms alg_w031_verified
#print axioms alg_w102_verified
#print axioms alg_w103_verified
#print axioms alg_w120_verified
#print axioms alg_w123_verified
#print axioms alg_w130_verified
#print axioms alg_w132_verified
#print axioms alg_w201_verified
#print axioms alg_w231_verified
#print axioms alg_w301_verified
#print axioms alg_w321_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
end Cert_Contact
