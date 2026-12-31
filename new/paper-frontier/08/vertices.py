"""Export the rounded 3D candidates for an independent Lean kernel check."""
import json,sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from hull import Poly
p=Poly(3)
for t in json.loads(Path('planes3.json').read_text()):p.cut(tuple(t))
print("""import Std
namespace Hull
set_option maxRecDepth 50000
set_option maxHeartbeats 8000000
structure V where
  x : Nat
  y : Nat
  z : Nat

def vertices : List V := [""")
print(',\n'.join(f'  ⟨{a},{b},{c}⟩' for a,b,c in p.box(100000)))
print("""  ]
def first (v w : V) :=
  3*(v.y*w.z + v.z*w.y) + 3*(v.x*w.z + v.z*w.x) + v.x*w.y + v.y*w.x
def second (v : V) := 10*v.x+12*v.y+12*v.z
theorem grid1 : vertices.all (fun v => vertices.all (fun w =>
    decide (first v w ≤ 44121289104))) = true := by decide +kernel
theorem grid2 : vertices.all (fun v => decide (second v ≤ 1899110)) = true :=
    by decide +kernel
theorem tests (v w : V) (hv : v ∈ vertices) (hw : w ∈ vertices) :
    first v w < 442077862*100 ∧ second v < 19*100000 := by
  have a := List.all_eq_true.mp (List.all_eq_true.mp grid1 v hv) w hw
  have b := List.all_eq_true.mp grid2 v hv
  simp only [decide_eq_true_eq] at a b
  omega
#print axioms tests
end Hull""")
