import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Update
open ObeliskFundamental

def og_gens_0 : List Nat := [65535, 65280, 61680, 52428, 43690]
def og_aff_0 (c : Nat) : Nat := (List.range 5).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_0.getD i 0) else acc) 0
def og_in_ext_0 (g t : Nat) : Bool := (List.range 32).any (fun c => let base := og_aff_0 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_0 : Bool := (List.range 32).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_0 a) &&& (og_aff_0 b); ([65416, 62194] : List Nat).all (fun t => og_in_ext_0 g t)))
theorem j_0_build1_refuted : og_one_gate_feasible_0 = false := by decide

#print axioms j_0_build1_refuted
end Cert_Update
