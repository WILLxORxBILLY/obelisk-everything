from stock import *
a=fixed()
print("""import Std
namespace Instance
set_option maxRecDepth 100000
set_option maxHeartbeats 24000000
def parity (x : Nat) : Nat :=
  let y := x ^^^ (x >>> 8)
  let z := y ^^^ (y >>> 4)
  let t := z ^^^ (z >>> 2)
  (t ^^^ (t >>> 1)) % 2
def unit := (List.range 11).map fun i => 1 <<< i
""")
print("def G : List Nat :=",G)
print("def plan : List (Nat × Nat × Nat) :=",list(map(tuple,a['dag'])))
print("def dispatch : List Nat :=",a['roots'])
print("""def guard (x : Nat) : Nat := (G.map fun y => parity (x &&& y)).foldr (fun b t => b+2*t) 0
def valid (w : List Nat) : List (Nat × Nat × Nat) → Bool
  | [] => dispatch.all fun x => w.contains x
  | (x,y,z)::l => (w.contains x && w.contains y && (x ^^^ y == z) &&
       parity ((guard x) &&& y) == 1 && valid (z::w) l)
def act (y x a : Nat) : Nat :=
  if parity ((guard x ^^^ y) &&& a) == 1 then x ^^^ a else x
def exactOnBasis (w : List Nat) : Bool :=
  unit.all fun y => w.foldl (act y) 0 == (parity (1181 &&& y) * 1181)
theorem preparation : plan.length = 37 ∧ valid unit plan = true := by decide +kernel
theorem target : exactOnBasis dispatch = true := by decide +kernel
theorem fragile : (dispatch.all fun x => !(exactOnBasis (dispatch.erase x))) = true := by
  decide +kernel
#print axioms preparation
#print axioms target
#print axioms fragile
end Instance""")
