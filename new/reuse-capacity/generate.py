from capacity import game
from pathlib import Path

A,S=game(8)
lst=[]
for n in range(11):
    m=(102-10*n)//3
    lst.append('  | '+str(n)+' => '+str([(A(n,b),S(n,b))for b in range(m+1)]))
prefix="""import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
namespace Capacity

-- Each cell gives the ordinary and secondary maxima.
def row : Nat → List (Nat × Nat)
"""+'\n'.join(lst)+"""
  | _ => []

def atCell (n b : Nat) := ((row n)[b]?).getD (0,0)
def fits (n b : Nat) := 10*n + 3*b ≤ 102
def step (n b : Nat) : Bool :=
  let old := fun (m c : Nat) => if b < c then 0 else (atCell m (b-c)).1
  let h := 2^n/2
  let fresh := max (old (n+2) 14 / 3) (old (n+3) 10 / 7)
  let base := max h (max fresh (old n 1))
  let g := (atCell (n-1) b).2
  let j := min (2^n) (if n == 0 then base else max base (g + min h (max g (old (n+1) 8 / 3))))
  let w := if n == 0 then j else min (2^n)
    (max j (max (2 * old (n-1) 0) (g + min h (old (n+1) 6 / 3))))
  atCell n b == (w,j)

theorem closed (n b m c : Nat) (ok : fits n b) (fund : c ≤ b)
    (move : 10*m ≤ 10*n + 3*c) : fits m (b-c) := by
  unfold fits at *
  omega

"""
# Verify all cells, even when a smaller budget would suffice for the root.
for n in range(11):
    m=(102-10*n)//3
    prefix+=f'theorem check{n} : (List.range {m+1}).all (step {n}) = true := by decide +kernel\n#print axioms check{n}\n'
prefix+="""
theorem boundary : atCell 0 33 = (0,0) ∧ atCell 0 34 = (1,1) ∧
    atCell 2 19 = (2,2) ∧ atCell 3 23 = (6,6) := by decide +kernel
#print axioms closed
#print axioms boundary
end Capacity
"""
Path('Capacity.lean').write_text(prefix)
