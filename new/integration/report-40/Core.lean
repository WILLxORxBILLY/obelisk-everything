import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration40
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def record (_ : Fin 2) := false
def answer (x : Fin 2) := x.val == 0
theorem twin : evalForce record false answer = .free 1 0 := by decide
theorem repair (a b : Bool) :
    changeBit (otherBit a true) (otherBit b true) = !(a || b) := by
  cases a <;> cases b <;> decide
def odd (x : Nat) (j : Nat) := x.testBit j
def good (x : Nat) :=
  !(odd x 0 || odd x 1) && ((odd x 2 || odd x 3) == (odd x 4 && odd x 5))
def pts := ((List.range 63).map (·+1)).filter good
theorem five : pts = [16,32,52,56,60] := by decide
theorem sharp : (pts.all fun x => pts.all fun y => x == y || !(good (x ^^^ y))) = true := by decide
theorem plane : [16,64,80].all good = true := by decide
theorem census : 8032 = 127 + 255 * 31 := by decide
theorem mass : 254 * 8032 = 251 * (127 * 64) := by decide
theorem spread (p o u : Int) (low : 64*u ≤ p)
    (h : 32*u ≥ 9*p - 512*u - 18*o) : p ≤ 36*o := by omega
theorem signs (h k t a c scale : Int) (u : h ≤ 32*scale) (v : k ≥ 8*scale) (w : t ≥ -scale)
    (s : a = 128*(k+t)-h) (m : 960*c+9*h ≥ 80*k+64*t) :
    a ≥ 864*scale ∧ 10*c ≥ 3*scale := by omega
theorem dual (h k t c : Int) (lo : 960*c+9*h ≥ 80*k+64*t)
    (hi : 960*c ≤ 63*h+8*k+64*t) : k ≤ h := by omega
theorem adverse (e s : Int) (h : 256*s-e ≤ 4*48*s+7*e) : e ≥ 8*s := by omega
theorem wordcap : 2*(3*32^2+24^2)*2 = 57*256 := by decide
theorem count : (2*864+56)/57 = 31 := by decide
theorem clipped (h k y d s u : Int) (defect : d = 2*(128*k-h-128*u-y)+512*s)
    (volume : 8*h ≤ 256*u+d) (support : 8*u ≤ k) (norm : 0 ≤ s) :
    8*(864*u-y) ≤ 5*d := by omega
theorem noSeven (u a b : Int) (pos : u > 0) (need : a+b ≤ -52*u)
    (a7 : a ≥ -16*u) (b6 : b ≥ -32*u) : False := by omega
theorem dualCap (m t : Int) (ok : 5*m < 312*t) (pos : t > 0) : m < 63*t := by omega
theorem leakage (p o u : Int) (lo : 64*u ≤ p) (cap : 5*(p-o) ≤ 317*u + 5*o) :
    3*p ≤ 640*o := by omega
#print axioms clipped
#print axioms repair
end Integration40
