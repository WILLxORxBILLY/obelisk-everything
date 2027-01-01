"""Generate finite identities over arbitrary Boolean traces. Run Lean on the resulting source."""
from align import *
def gen():
    s="""import Std
namespace Aperture
set_option maxRecDepth 6000
set_option maxHeartbeats 4000000

-- Four independent positive marks as a basis, hence off-diagonal Gram.
abbrev V := BitVec 4
def par (x : V) := x[0] ^^ x[1] ^^ x[2] ^^ x[3]
def cross (x y : V) := (par x && par y) ^^ par (x &&& y)
def turn (a t : V) := if cross a t then a ^^^ t else t
def r (p q : V) := turn (turn p 5) (turn 6 q)
theorem unordered : r 1 2 = 4 ∧ r 2 1 = 4 ∧ turn 12 4 = 8 := by decide
def positive (x : V) := x == 1 || x == 2 || x == 4 || x == 8 ||
    x == 3 || x == 5 || x == 9 || x == 6 || x == 10 || x == 12
theorem closed : ∀ a b : V, positive a → positive b →
    positive (turn a b) := by decide
theorem unique : ∀ u v : V, positive u → positive v →
    cross 3 u → cross 12 v → cross 12 u = false → cross 3 v = false →
    (u = 1 ∨ u = 2) ∧ (v = 4 ∨ v = 8) ∧ cross u v := by decide
theorem escape : cross 7 11 ∧ cross 1 7 = false ∧ cross 1 11 = false ∧
    cross 2 7 = false ∧ cross 2 11 = false ∧ turn 12 7 = 11 := by decide

-- Bit j denotes the source bit j places beyond the start.
abbrev Rail := BitVec 14
def scan (m x : Rail) : Nat → Bool
  | 0 => false
  | k+1 => scan m x k ^^ (m.getLsbD k && x.getLsbD k)
theorem split4 (a b c d e : Bool) :
    ((a ^^ b) ^^ ((c ^^ d) && e)) = ((a ^^ (c && e)) ^^ (b ^^ (d && e))) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
theorem linear (x a b : Rail) (k : Nat) :
    (scan a x k ^^ scan b x k) = scan (a ^^^ b) x k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [scan, BitVec.getLsbD_xor, ← ih, split4]
def atMask (m x : Rail) := scan m x 14
theorem merge (x a b : Rail) : (atMask a x ^^ atMask b x) = atMask (a ^^^ b) x := linear x a b 14
"""
    def xor(ns):return f'atMask {ns} x'
    data={'target':pol(51),'u':pol(58),'v':pol(73),'a':pol(1)<<1,
          'd':pol(29),'d2':pol(29)<<2,'r0':pol(171),'r1':pol(6)<<1,'r2':pol(146)<<2}
    for k,v in data.items():s+=f'def {k} (x : Rail) := {xor(v)}\n'
    s+="""
theorem taps (x : Rail) : (u x ^^ v x ^^ a x) = target x ∧
     (d x ^^ d2 x) = target x ∧ (r0 x ^^ r1 x ^^ r2 x) = target x := by
  unfold u v a target d d2 r0 r1 r2
  simp only [merge] <;> repeat
    first | constructor | rfl
theorem torn (x y : Rail) :
    ((u x ^^ v y ^^ a x) = target x) ↔ v x = v y := by
  rw [← (taps x).1]
  generalize u x = i
  generalize v y = j
  generalize v x = k
  generalize a x = l
  cases i <;> cases j <;> cases k <;> cases l <;> decide
"""
    names=['linear','unordered','closed','unique','escape','taps','torn']
    for ns,k,tag in [([6],4,'six'),([8],4,'eight'),([6,8],2,'joined')]:
        rows=algebra(ns,k);h,solve=rankbasis(rows)
        assert h==k+10
        for j,m in enumerate(rows):s+=f'def {tag}{j} (x : Rail) := {xor(m)}\n'
        eqs=[]
        for t in range(h):
            inv=solve(1<<t)
            args=' ^^ '.join(f'{tag}{j} x' for j in range(len(rows)) if inv>>j&1)
            eqs.append('('+args+') = atMask '+str(1<<t)+' x')
        nm=tag+'Inverse';names.append(nm)
        s+=f'theorem {nm} (x : Rail) :\n    '+' ∧\n    '.join(eqs)+' := by\n  unfold '+' '.join(tag+str(j) for j in range(len(rows)) if any(solve(1<<t)>>j&1 for t in range(h)))+'\n  simp only [merge] <;> repeat\n    first | constructor | rfl\n'
    return s+'\n'+''.join('#print axioms '+n+'\n' for n in names)+'end Aperture\n'
if __name__=='__main__':artifact('lean/Aperture.lean',gen().encode())
