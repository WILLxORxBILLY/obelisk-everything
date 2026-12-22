import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Merge
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_states : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))]

def read_leftBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_states)

def read_rightBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_states)

def read_coupling : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_states)

def read_overlap : List Nat := (ObeliskDictionary.changeNatLists read_leftBit read_rightBit)

def read_extra : List Nat := (ObeliskDictionary.otherNatLists read_rightBit read_overlap)

def read_yes : List Nat := (ObeliskDictionary.otherNatLists read_leftBit (ObeliskDictionary.changeNatLists read_coupling read_extra))

def w_0_0_list : List Bool := [false, true, false, true, false, true, false, true]
def w_0_0 (i : Fin 8) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_0_1 (i : Fin 8) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, false, false, true, true, true, true]
def w_0_2 (i : Fin 8) : Bool := w_0_2_list.getD i.1 false
def w_0_3 (x : Fin 8) : Bool := (xor true (w_0_2 x)) && (xor true (w_0_1 x))
def w_0_4 (x : Fin 8) : Bool := (xor (xor (xor false (w_0_1 x)) (w_0_2 x)) (w_0_3 x)) && (xor true (w_0_0 x))
def tgt_0_0_list : List Bool := [false, true, false, true, false, true, true, true]
def tgt_0_0 (i : Fin 8) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 8) : Bool := (xor true (w_0_4 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

#print axioms modelD_valid
#print axioms j_0_build_target_0
end Cert_Merge
