import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Latch
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, true, true]
def w_0_0 (i : Fin 4) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, true, false, true]
def w_0_1 (i : Fin 4) : Bool := w_0_1_list.getD i.1 false
def w_0_2 (x : Fin 4) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, true, true, true]
def tgt_0_0 (i : Fin 4) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 4) : Bool := (xor true (w_0_2 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

#print axioms j_0_build_target_0
end Cert_Latch
