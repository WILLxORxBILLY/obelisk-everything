"""Compile each face equation into an abstract commutative product theorem."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from columns import *
def prod(l):
 if len(l)==1:return l[0]
 k=len(l)//2
 return '(op '+prod(l[:k])+' '+prod(l[k:])+')'
print("""import Std
set_option maxRecDepth 16384
set_option maxHeartbeats 10000000
namespace Sheet

-- d models the determinant of minus identity on the chosen kernel.
theorem balance {G : Type} (op : G → G → G)
    [Std.Associative op] [Std.Commutative op] (unit d : G)
    (left : ∀ x, op unit x = x) (right : ∀ x, op x unit = x)
    (two : op d d = unit)
    (f r : Nat → G) (cancel : ∀ i, op (f i) (r i) = unit)""")
terms=[];faces=[]
for i in range(len(rows)):
 a=[]
 for k,c in enumerate(cols.values()):
    if c[i]:
        a.append('('+('f' if c[i]>0 else 'r')+' '+str(k)+')')
        if c[i]>0:terms.append(f'(op (f {k}) (r {k}))')
 faces.append(prod(a))
 print(f'    (h{i} : {faces[-1]} = d)')
print('    : d = unit := by')
print('  have h : '+prod(faces)+' =\n      '+prod(terms)+' := by ac_rfl')
print('  simp only ['+', '.join('h'+str(i) for i in range(len(rows)))+', cancel, two, left, right] at h')
print("""  exact h

theorem blocks (prev now after m : Nat)
    (p : 2 ∣ prev) (q : 2 ∣ after)
    (dif : 2 * now = prev + after + m) : 2 ∣ m := by omega

theorem small (d a b : Nat) (total : d = 2 * (a+b)) (dim : d = 4)
    (pa : 2 ∣ a) (pb : 2 ∣ b) (pos : a > 0) : a = 2 ∧ b = 0 := by omega

theorem noLongBlock (first total : Nat) (m : total = 2)
    (p : 0 < first) (q : first ≤ total) (h : 2 ∣ first) : first = total := by omega

#print axioms balance
#print axioms blocks
#print axioms small
#print axioms noLongBlock
end Sheet""")
