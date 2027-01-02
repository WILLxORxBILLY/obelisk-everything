import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Restricted
open ObeliskFundamental

def w_0_0_list : List Bool := [true, false, true, false, true, false, true]
def w_0_0 (i : Fin 7) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, true, true, false, false, true, true]
def w_0_1 (i : Fin 7) : Bool := w_0_1_list.getD i.1 false
def w_0_2_list : List Bool := [false, false, false, true, true, true, true]
def w_0_2 (i : Fin 7) : Bool := w_0_2_list.getD i.1 false
def tgt_0_0_list : List Bool := [true, true, true, true, true, true, true]
def tgt_0_0 (i : Fin 7) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (_x : Fin 7) : Bool := true
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

#print axioms j_0_build_target_0
end Cert_Restricted
