"""Export the six lifted equations and 30-site finite instance."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from duality import *
from density import chart,rows,masks,pairs
import contextlib,io
with contextlib.redirect_stdout(io.StringIO()):Q0=duality()
E0=sorted(set(i for j in Q0 for i,s in F[j]))
print('''import Std
import Std.Tactic.BVDecide
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace Relay

theorem obstruction (''',' '.join('u'+str(j)for j in range(len(E0))),''': Bool) :''')
def wrap(l):return l[0] if len(l)==1 else '('+l[0]+' != '+wrap(l[1:])+')'
print('    ('+' &&\n     '.join('('+wrap(['u'+str(E0.index(i))for i,s in F[j]])+' == '+('true' if rhs(F[j])else 'false')+')'for j in Q0)+') = false := by bv_decide')
print('''
theorem triple (a b c : Bool) :
    ((a || b) && (b || c) && (c || a) && !(a && b && c)) →
    ((a != b) != c) = false := by bv_decide

theorem block (w x y z : Nat) (base : w ≤ 15)
    (full : x ≤ 1 ∨ y ≤ 1 ∨ z ≤ 1 → w ≤ 12) :
    20*w ≤ 240 + 15*x + 15*y + 6*z := by omega

theorem aggregate (p d f : Nat)
    (bound : 60*p ≤ 2400 + 15*4*d + 6*10*f) :
    60 ≤ 100-p+d+f := by omega

-- Each group stores the earlier bits that forbid adding its vertex.
def groups : List (List Nat) := [''')
K=masks(sum((rows[p]for p in C(range(3),2)),[]),chart()[0])
print(',\n'.join('  '+str(sorted(k^(1<<j)for k in K if k.bit_length()==j+1))for j in range(30))+']')
print('''
def hits (xs : List Nat) (mask : Nat) : Bool :=
  xs.any (fun x => mask &&& x == x)

def search (target : Nat) (chosen : Nat) (mask : Nat) (bit : Nat) : List (List Nat) → Bool
  | [] => decide (chosen ≥ target)
  | xs :: rest =>
    if chosen ≥ target then true
    else if chosen + rest.length + 1 < target then false
    else (!hits xs mask && search target (chosen+1) (mask+bit) (2*bit) rest) ||
      search target chosen mask (2*bit) rest

theorem localMaximum :
    search 15 0 0 1 groups = true ∧ search 16 0 0 1 groups = false := by
  native_decide

#print axioms obstruction
#print axioms triple
#print axioms block
#print axioms aggregate
#print axioms localMaximum
end Relay''')
