import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Field
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, true, false, false, true, false], [false, false, true, false, true, false, true, false], [true, true, false, true, true, true, false, false], [true, false, true, false, true, true, false, true], [false, true, true, true, false, true, true, false], [false, false, true, true, true, false, false, true], [true, true, false, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, false, false, false, false, true, false, false] := by decide

def alg_r : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, true, false, false, false, false] := by decide

def alg_first : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))))
theorem alg_first_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_first) = [false, true, false, true, true, false, false, false] := by decide

def alg_entered : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))
theorem alg_entered_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_entered) = [false, true, false, true, true, true, true, true] := by decide

def alg_ph : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_p)
theorem alg_ph_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ph) = [true, false, true, true, true, true, false, true] := by decide

def alg_pb : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p)
theorem alg_pb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pb) = [true, false, true, true, false, true, true, false] := by decide

def alg_rf : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_r)
theorem alg_rf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rf) = [true, false, true, true, true, true, false, true] := by decide

def alg_eg : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_eg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_eg) = [true, false, true, false, true, false, true, false] := by decide

def alg_firstC : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_first)
theorem alg_firstC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstC) = [false, true, true, true, false, false, true, false] := by decide

def alg_firstF : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_first)
theorem alg_firstF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstF) = [true, true, true, true, false, true, false, true] := by decide

def alg_firstG : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_first)
theorem alg_firstG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstG) = [false, false, true, false, true, true, true, false] := by decide

def alg_nextH : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_entered)
theorem alg_nextH_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nextH) = [false, true, true, false, false, true, true, false] := by decide

def alg_nextI : Fin 8 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_entered)
theorem alg_nextI_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nextI) = [true, false, false, true, false, true, true, false] := by decide

def case_menu : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)), alg_eg]

def read_possibleP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_menu)

def read_possibleR : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_menu)

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, true]
def fq_0 (i : Fin 2) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := [0, 1]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_2_list : List Nat := [0, 1]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, true]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_3_list : List Nat := [0, 1]
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1]
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_r_verified
#print axioms alg_first_verified
#print axioms alg_entered_verified
#print axioms alg_ph_verified
#print axioms alg_pb_verified
#print axioms alg_rf_verified
#print axioms alg_eg_verified
#print axioms alg_firstC_verified
#print axioms alg_firstF_verified
#print axioms alg_firstG_verified
#print axioms alg_nextH_verified
#print axioms alg_nextI_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_proved
end Cert_Field
