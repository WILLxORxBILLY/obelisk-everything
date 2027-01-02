from fractions import Fraction as F
import json,math
from bridge import save
src="""import ForceDictionary
import Std
open ObeliskDictionary
namespace Integration37
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
def seen (_ : Fin 2) := false
def outside (i : Fin 2) := i.val == 1
theorem twin : evalForce seen false outside = .free 0 1 := by decide
theorem total : 945^2 * 120^2 = 12859560000 := by decide
theorem square : 235273 - 225617 = 9656 := by decide
theorem raw : 235273 - 218061 = 17212 := by decide
theorem extra : 9656 - 322 = 9334 := by decide
theorem spectral : 2*8603^2 - 5*(5*256 + 4*28185)*256 = 2077618 := by decide
theorem batch : 256 * 4378 = 1120768 := by decide
theorem mix : 21845 * 341 * 256 = 24232 * 341 * 32 + 2387 * 84 * 32 * 256 := by decide
theorem cost : 2387 * 6165 * 3387827456 = 43155 * 24232 * 47674528 := by decide
theorem detSlack : decide (5 * 208922923648 < 1461421236659) = true := by decide
theorem ext : (230230 * 2^6) % 256 = 128 := by decide
theorem nine : decide (1422 * 9 > 10000) = true := by decide
def repair (a b c d : Bool) :=
  otherBit (otherBit b d) (changeBit (otherBit b d) (otherBit a c))
theorem universal (a b c d : Bool) (f : b = true → a = true) (g : d = true → c = true) :
    repair a b c d = otherBit (changeBit b c) (changeBit a d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [repair, otherBit, changeBit]
theorem noRealNine (n d : Nat) (low : 1422*d < 10000*n) (up : 9*n ≤ d) : False := by omega
"""
for tag,b in [('32-8',F(3968,10000)),('32-9',F(2844,10000)),('32-28',F(11830,100000)),('26-20',F(27,5000)**2)]:
    A=json.load(open('data/proof-'+tag+'.json'))
    c,v,p=[F(A[k]) for k in ('cost','tail','price')]
    d=math.lcm(c.denominator,v.denominator,(p*b).denominator)
    src+=f"theorem cut{tag.replace('-','x')} : decide ({-c*d} > {v*d} + {p*b*d}) = true := by decide\n"
A=json.load(open('data/fifth.json'));v=A['v']
for j,(tag,S)in enumerate(A['control'].items()):
    row=' + '.join(f'({a} * ({g}) * {b})' for a,u in zip(v,S['gram'])for b,g in zip(v,u))
    src+=f"theorem gram{j} : ({row} : Int) = ({S['cost']}) := by decide\n"
src+="#print axioms universal\n#print axioms noRealNine\n#print axioms tokens\nend Integration37\n"
save('Core.lean',src)
