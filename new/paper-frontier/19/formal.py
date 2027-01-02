"""Export affine combinations, plus general Boolean cancellation identities."""
from pathlib import Path
import contextlib,io,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
with contextlib.redirect_stdout(io.StringIO()):
 from ties import *
print("""import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Exterior
def step (q : Bool) : Int := if q then -1 else 1
theorem tie (a b x y : Bool) (h : (x ^^ y) = !(a ^^ b)) :
    step (a ^^ x) + step (b ^^ y) = 0 := by
  revert h
  cases a <;> cases b <;> cases x <;> cases y <;> decide
theorem slide (u v f : Bool) (h : u ≠ v) :
    step (u ^^ f) + step (v ^^ f) = 0 := by
  revert h
  cases u <;> cases v <;> cases f <;> decide
theorem recover (a b c d : Bool) (h : (a ^^ b ^^ c ^^ d) = false) :
    d = (a ^^ b ^^ c) := by
  revert h
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem orientation {α : Type} (s t : α) (endpoint : α → Nat) (bit : α → Bool)
    (same : endpoint s = endpoint t) (opp : bit s ≠ bit t) :
    ¬ ∃ f : Nat → Bool, ∀ a, f (endpoint a) = bit a := by
  rintro ⟨f,h⟩
  exact opp ((h s).symm.trans ((congrArg f same).trans (h t)))
#print axioms tie
#print axioms slide
#print axioms recover
#print axioms orientation""")
for j,((x,y,k),(r,c))in enumerate(edges.items()):
 w=c^parity(1<<h for u in (x,y)for h in ans[u])
 rows=elimination(r)
 cert=decompose(rows,w)
 expr=' ^^^ '.join(str(r[i])for i in bits(cert))or '0'
 print(f'theorem square{j} : ({expr} : Nat) = {w} := by decide\n#print axioms square{j}')
print('end Exterior')
