import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Reversal
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_Z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_Z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Z) = [false, false] := by decide

def alg_F : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_F_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_F) = [true, true] := by decide

def case_rowx : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F, alg_F]

def case_rowy : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F]

def case_rowz : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F]

def read_px : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_rowx)

def read_sx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rowx)

def read_py : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_rowy)

def read_sy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rowy)

def read_pz : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_F case_rowz)

def read_sz : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rowz)

def read_firstB : List Nat := (ObeliskDictionary.otherNatLists read_sy (ObeliskDictionary.otherNatLists read_px read_py))

def read_secondB : List Nat := (ObeliskDictionary.otherNatLists read_sx (ObeliskDictionary.otherNatLists read_py read_px))

def read_middleB : List Nat := (ObeliskDictionary.otherNatLists read_sz (ObeliskDictionary.otherNatLists read_px read_pz))

def read_endB : List Nat := (ObeliskDictionary.otherNatLists read_middleB (ObeliskDictionary.otherNatLists read_py read_pz))

def read_zeroRead : List Nat := (ObeliskDictionary.otherNatLists read_px read_px)

def read_mirror00 : List Nat := (ObeliskDictionary.otherNatLists read_px (ObeliskDictionary.otherNatLists read_px read_pz))

def read_err00 : List Nat := (ObeliskDictionary.otherNatLists read_mirror00 read_pz)

def read_mirror01 : List Nat := (ObeliskDictionary.otherNatLists read_sx (ObeliskDictionary.otherNatLists read_secondB read_endB))

def read_err01 : List Nat := (ObeliskDictionary.otherNatLists read_mirror01 read_sz)

def read_mirror10 : List Nat := (ObeliskDictionary.otherNatLists read_py (ObeliskDictionary.otherNatLists read_py read_py))

def read_err10 : List Nat := (ObeliskDictionary.otherNatLists read_mirror10 read_py)

def read_mirror11 : List Nat := (ObeliskDictionary.otherNatLists read_sy (ObeliskDictionary.otherNatLists read_firstB read_firstB))

def read_err11 : List Nat := (ObeliskDictionary.otherNatLists read_mirror11 read_sy)

def read_mirror20 : List Nat := (ObeliskDictionary.otherNatLists read_pz (ObeliskDictionary.otherNatLists read_pz read_px))

def read_err20 : List Nat := (ObeliskDictionary.otherNatLists read_mirror20 read_px)

def read_mirror21 : List Nat := (ObeliskDictionary.otherNatLists read_sz (ObeliskDictionary.otherNatLists read_sz read_sx))

def read_err21 : List Nat := (ObeliskDictionary.otherNatLists read_mirror21 read_sx)

def fw_0_list : List Nat := read_zeroRead
def fw_0 (i : Fin 64) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_err00
def fq_0 (i : Fin 64) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_zeroRead
def fw_1 (i : Fin 64) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_err01
def fq_1 (i : Fin 64) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zeroRead
def fw_2 (i : Fin 64) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_err10
def fq_2 (i : Fin 64) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zeroRead
def fw_3 (i : Fin 64) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_err11
def fq_3 (i : Fin 64) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zeroRead
def fw_4 (i : Fin 64) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_err20
def fq_4 (i : Fin 64) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zeroRead
def fw_5 (i : Fin 64) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_err21
def fq_5 (i : Fin 64) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_Z_verified
#print axioms alg_F_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
end Cert_Reversal
