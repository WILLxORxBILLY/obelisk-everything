"""Lean 4.15 table checks, incidence cancellation and local update law."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panels import *
print('''import Std.Tactic.BVDecide
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace SelectorFree
abbrev Bit := BitVec 1
theorem square (a b c d p x y s t : Bit) :
   (s ^^^ (a &&& p) ^^^ (b &&& (p ^^^ x)) ^^^ (t ^^^ c)) ^^^
   (s ^^^ (b &&& p) ^^^ (a &&& (p ^^^ y)) ^^^ (t ^^^ d)) =
   (b &&& x) ^^^ (a &&& y) ^^^ c ^^^ d := by bv_decide
theorem inverseStep (a p x t s : Bit) :
   let v := p ^^^ x
   let u := s ^^^ (a &&& p) ^^^ t
   (v ^^^ x = p) ∧ (u ^^^ (a &&& v) ^^^ (t ^^^ (a &&& x)) = s) := by bv_decide
#print axioms square
#print axioms inverseStep
def parity8 (x : Nat) : Nat :=
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def check (a x y f c u v g : Nat) : Bool :=
  parity8 ((x &&& v) ^^^ (u &&& y) ^^^ (a &&& g) ^^^ (c &&& f)) == 1
def inv (a x y f : Nat) : Bool := parity8 ((a &&& f) ^^^ (x &&& y)) == 0''')
def chunk(name,tests):
 for i in range(0,len(tests),20):
    n=name+str(i//20)
    print(f'theorem {n} : (\n    '+ ' &&\n    '.join(tests[i:i+20]) + f') = true := by decide\n#print axioms {n}')
def line(a):return ' '.join(map(str,[a]+settings[a]))
chunk('back',['inv '+line(a)for a in U])
chunk('interchange',['check '+line(a)+' '+line(b) for a,b in P])
data=json.load(open('residue.json'))
def code(i,j):return min(i,j)*256+max(i,j)
inc={}
for k,*f in data:
 for j,(a,b) in enumerate(around(f)):
    inc.setdefault(code(a,b),[]).append(k*(-1)**j)
chunk('balance',['((['+', '.join(map(str,v))+'] : List Int).sum == 0)' for x,v in sorted(inc.items())])
print('theorem oddMass : (['+', '.join(str(k)for k,*f in data)+'] : List Int).sum % 2 = 1 := by decide\n#print axioms oddMass\nend SelectorFree')
