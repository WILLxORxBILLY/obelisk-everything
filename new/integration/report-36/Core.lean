import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration36
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
theorem total : 105 * 105 * 24 * 24 = 6350400 := by decide
theorem rows : 3794 - 502 = 3292 := by decide
theorem blocks : 36*(25+25+36) = 3096 := by decide
theorem first : (53130 * 2^5) % 256 = 64 := by decide
theorem second : (657800 * 2^7) % 256 = 0 := by decide
theorem gap : 25 * 10 = 250 := by decide
theorem volume : 26 * 20 = 520 := by decide
def masks : List Nat := [9603584,6583323,898075,1590180,2294724,2390015,1277984,1736768]
set_option maxRecDepth 3000 in
theorem miss : (masks.all fun a => masks.all fun b => masks.all fun c => (a ||| b ||| c) != 16777215) = true := by decide
theorem hit : (9603584 ||| 6583323 ||| 898075 ||| 2390015 : Nat) = 16777215 := by decide
theorem interval (r : Nat) (vol : 256 ≤ 25*r) (ext : r ≤ 20) : 11 ≤ r ∧ r ≤ 20 := by omega
def magnitude : Int := 3 * 1052776548148495505894423415929015307134961
def residue : Int := 512 * 325766974567111553405809700461100845435
theorem margin : decide (1000*residue < 53*magnitude) = true := by decide
theorem impossible (s h : Int) (p : 0 ≤ s) (t : h ≤ residue)
    (cert : s = -magnitude+h) : False := by
  unfold magnitude at cert
  unfold residue at t
  omega
theorem transport (b a c x y : Int) (p : b ≤ a*x + c*y) (u : x = 0) : b ≤ c*y := by
  simpa [u] using p
#print axioms miss
#print axioms impossible
#print axioms tokens
end Integration36
