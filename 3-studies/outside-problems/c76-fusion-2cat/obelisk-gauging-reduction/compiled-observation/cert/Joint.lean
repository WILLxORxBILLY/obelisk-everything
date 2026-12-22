import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Joint
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_states : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))]

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_states)

def read_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_states)

def read_c : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_states)

def read_ab : List Nat := (ObeliskDictionary.changeNatLists read_a read_b)

def read_ready : List Nat := (ObeliskDictionary.changeNatLists read_ab read_c)

def og_gens_0 : List Nat := [255, 170, 204, 240]
def og_aff_0 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_0.getD i 0) else acc) 0
def og_in_ext_0 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_0 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_0 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_0 a) &&& (og_aff_0 b); ([128] : List Nat).all (fun t => og_in_ext_0 g t)))
theorem j_0_build1_refuted : og_one_gate_feasible_0 = false := by decide

def w_1_0_list : List Bool := [false, true, false, true, false, true, false, true]
def w_1_0 (i : Fin 8) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_1_1 (i : Fin 8) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, false, false, true, true, true, true]
def w_1_2 (i : Fin 8) : Bool := w_1_2_list.getD i.1 false
def w_1_3 (x : Fin 8) : Bool := (xor true (w_1_2 x)) && (xor true (w_1_1 x))
def w_1_4 (x : Fin 8) : Bool := (xor (xor (xor false (w_1_1 x)) (w_1_2 x)) (w_1_3 x)) && (xor true (w_1_0 x))
def tgt_1_0_list : List Bool := [false, false, false, false, false, false, false, true]
def tgt_1_0 (i : Fin 8) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 8) : Bool := (xor (xor (xor (xor (xor false (w_1_0 x)) (w_1_1 x)) (w_1_2 x)) (w_1_3 x)) (w_1_4 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

#print axioms modelD_valid
#print axioms j_0_build1_refuted
#print axioms j_1_build_target_0
end Cert_Joint
