import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OnePair
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_plane : List (Fin 2 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_plane)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_plane)

def read_d : List Nat := (ObeliskDictionary.otherNatLists read_u read_v)

def read_j : List Nat := (ObeliskDictionary.changeNatLists read_u read_v)

def og_gens_0 : List Nat := [15, 12, 10]
def og_aff_0 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_0.getD i 0) else acc) 0
def og_in_ext_0 (g t : Nat) : Bool := (List.range 8).any (fun c => let base := og_aff_0 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_0 : Bool := (List.range 8).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_0 a) &&& (og_aff_0 b); ([8] : List Nat).all (fun t => og_in_ext_0 g t)))
theorem j_0_encode_w1_b1_refuted : og_one_gate_feasible_0 = false := by decide

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_p_verified
#print axioms j_0_encode_w1_b1_refuted
end Cert_OnePair
