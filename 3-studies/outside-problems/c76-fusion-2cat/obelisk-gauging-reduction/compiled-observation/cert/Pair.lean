import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Pair
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_states : List (Fin 2 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_states)

def read_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_states)

def read_ready : List Nat := (ObeliskDictionary.changeNatLists read_a read_b)

def bw_0_0_list : List Bool := [false, true, false, true]
def bw_0_0 (i : Fin 4) : Bool := bw_0_0_list.getD i.1 false
def bw_0_1_list : List Bool := [false, false, true, true]
def bw_0_1 (i : Fin 4) : Bool := bw_0_1_list.getD i.1 false
def ftgt_0_list : List Bool := [false, false, false, true]
def ftgt_0 (i : Fin 4) : Bool := ftgt_0_list.getD i.1 false
inductive Bank_0 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_0 bw_0_0
  | w1 : Bank_0 bw_0_1
def cancelS_0 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_0_build0_refuted : ¬ InAffine Bank_0 ftgt_0 := by
  apply cancellation_refutes_free_build cancelS_0 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_1_0_list : List Bool := [false, true, false, true]
def w_1_0 (i : Fin 4) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, true]
def w_1_1 (i : Fin 4) : Bool := w_1_1_list.getD i.1 false
def w_1_2 (x : Fin 4) : Bool := (xor true (w_1_1 x)) && (xor true (w_1_0 x))
def tgt_1_0_list : List Bool := [false, false, false, true]
def tgt_1_0 (i : Fin 4) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_1_0 x)) (w_1_1 x)) (w_1_2 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

#print axioms modelD_valid
#print axioms j_0_build0_refuted
#print axioms j_1_build_target_0
end Cert_Pair
