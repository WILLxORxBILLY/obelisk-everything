import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Origin
open ObeliskFundamental

def og_gens_0 : List Nat := [255, 170, 204, 240]
def og_aff_0 (c : Nat) : Nat := (List.range 4).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_0.getD i 0) else acc) 0
def og_in_ext_0 (g t : Nat) : Bool := (List.range 16).any (fun c => let base := og_aff_0 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_0 : Bool := (List.range 16).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_0 a) &&& (og_aff_0 b); ([254] : List Nat).all (fun t => og_in_ext_0 g t)))
theorem j_0_build1_refuted : og_one_gate_feasible_0 = false := by decide

def w_1_0_list : List Bool := [false, true, false, true, false, true, false, true]
def w_1_0 (i : Fin 8) : Bool := w_1_0_list.getD i.1 false
def w_1_1_list : List Bool := [false, false, true, true, false, false, true, true]
def w_1_1 (i : Fin 8) : Bool := w_1_1_list.getD i.1 false
def w_1_2_list : List Bool := [false, false, false, false, true, true, true, true]
def w_1_2 (i : Fin 8) : Bool := w_1_2_list.getD i.1 false
def w_1_3 (x : Fin 8) : Bool := (xor true (w_1_2 x)) && (xor true (w_1_1 x))
def w_1_4 (x : Fin 8) : Bool := (xor false (w_1_3 x)) && (xor true (w_1_0 x))
def tgt_1_0_list : List Bool := [false, true, true, true, true, true, true, true]
def tgt_1_0 (i : Fin 8) : Bool := tgt_1_0_list.getD i.1 false
def out_1_0 (x : Fin 8) : Bool := (xor true (w_1_4 x))
theorem j_1_build_target_0 : out_1_0 = tgt_1_0 := checkBoolEq_sound rfl

#print axioms j_0_build1_refuted
#print axioms j_1_build_target_0
end Cert_Origin
