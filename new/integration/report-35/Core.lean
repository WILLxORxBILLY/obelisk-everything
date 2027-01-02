import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration35
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
theorem total : 15*15*6*6 = 8100 := by decide
theorem rows : 112-91 = 21 := by decide
theorem blocks : 46*(4*4*3*3 + 4*4*3*3) = 13248 := by decide
theorem first : (11628 * 2^5) % 256 = 128 := by decide
theorem second : (35960 * 2^4) % 256 = 128 := by decide
theorem gap : 19 * 13 = 247 := by decide
theorem volume : 20 * 13 = 260 := by decide
def a (i : Nat) := [1,0,3,2,5,4][i]?.getD 6
def b (i : Nat) := [2,5,0,4,3,1][i]?.getD 6
def c (i : Nat) := [5,2,1,4,3,0][i]?.getD 6
def e (i : Nat) := (i+3)%6
def hits (f : Nat → Nat) := ((List.range 6).filter fun i => e (f (a i)) == i).length
theorem hit : hits b = 2 := by decide
theorem miss : hits c = 0 := by decide
theorem corner (r : Nat) (low : r ≤ 14) (volume : 256 ≤ 19*r) : r = 14 := by omega
theorem joint (r : Nat) (ext : r ≤ 14) (squares : 15 ≤ r) : False := by omega
theorem impossible (s h den : Int) (p : 0 ≤ s) (t : h = 0)
    (q : 0 < den) (cert : s+h = -den) : False := by omega
#print axioms joint
#print axioms impossible
#print axioms tokens
end Integration35
