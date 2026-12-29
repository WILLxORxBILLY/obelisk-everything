import PathCert
import GroupCross

namespace PathRows
open ObeliskDictionary SignedWord Cert_Path
set_option autoImplicit false
abbrev W := SignedWord 2

def reversal (x y : W) := signBit (mul x y) ^^ signBit (mul y x)
def pairs : List W → List Bool
  | [] => []
  | x::xs => xs.map (reversal x) ++ pairs xs

theorem charges : case_bank.length = 8 ∧
    (case_bank.all fun w => eqWord (mul w w) (GroupCross.shift true (one 2))) = true ∧
    case_bank.map GroupCross.squareBit = fq_0_list := by decide +kernel

theorem path :
    GroupCross.R alg_A alg_X = alg_X ∧
    eqWord alg_EL (GroupCross.lhs alg_A alg_Y alg_X) = true ∧
    eqWord alg_ER (GroupCross.rhs alg_A alg_Y alg_X) = true ∧
    eqWord alg_EL alg_ER = true ∧
    eqWord alg_EL ⟨fun _ => true, fun _ => true, 3⟩ = true ∧
    eqWord alg_ratio (one 2) = true := by
  refine ⟨rfl,?_⟩
  decide +kernel

theorem counts :
    pairs case_left = fq_4_list ∧ pairs case_right = fq_5_list ∧
    (pairs case_left).count true = 11 ∧ (pairs case_right).count true = 10 ∧
    reversal alg_D alg_ML = true ∧ reversal alg_D alg_MR = false := by decide +kernel

#print axioms charges
#print axioms path
#print axioms counts
end PathRows
