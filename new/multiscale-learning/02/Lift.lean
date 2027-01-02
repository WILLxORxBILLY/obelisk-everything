import Std
namespace Lift
inductive Op | a | b | d
open Op
structure Cell where
  l : Bool
  r : Bool
  z : Bool
  p : Bool
  deriving DecidableEq, Repr
def plus (x y : Cell) : Cell :=
  ⟨x.l ^^ y.l,x.r ^^ y.r,x.z ^^ y.z,x.p ^^ y.p⟩
def step (x : Cell) : Op → Cell
  | a => ⟨x.l, x.r ^^ x.l, x.z ^^ x.l, x.p⟩
  | b => ⟨x.l ^^ x.r, x.r, x.z ^^ x.r, x.p⟩
  | d => ⟨x.l ^^ x.z, x.r ^^ x.z, x.z, x.p ^^ x.z⟩
abbrev Triple := Bool × Bool × Bool
def turn (x : Triple) : Op → Triple
  | a => (x.1 ^^ (x.2.1 && x.2.2),x.2)
  | b => (x.1,x.2.1 ^^ (x.1 && x.2.2),x.2.2)
  | d => (x.1,x.2.1,x.2.2 ^^ (x.1 && x.2.1))
def lift (x : Triple) : Cell :=
  ⟨x.2.1 && x.2.2, x.1 && x.2.2, x.1 && x.2.1, !x.2.2⟩
theorem allEight (x : Triple) (o : Op) : lift (turn x o) = step (lift x) o := by
  rcases x with ⟨c,h,t⟩; cases o <;> decide +revert
theorem linear (x y : Cell) (o : Op) : step (plus x y) o = plus (step x o) (step y o) := by
  cases x; cases y; cases o <;> decide +revert
theorem inv (x : Cell) (o : Op) : step (step x o) o = x := by
  cases x; cases o <;> decide +revert
theorem merge (x y : Cell) (w : List Op) :
    w.foldl step (plus x y) = plus (w.foldl step x) (w.foldl step y) := by
  induction w generalizing x y with
  | nil => rfl
  | cons o w ih => simp only [List.foldl_cons, linear, ih]
def view (x : Cell) :=
  (x.p, ([d].foldl step x).p, ([d,a,d].foldl step x).p, ([d,a,d,b,d].foldl step x).p)
theorem inject (x y : Cell) (e : view x = view y) : x=y := by
  revert e; cases x; cases y; decide +revert
theorem roundtrip (x : Cell) :
    [d,a,d,b,d,d,b,d,a,d].foldl step x = x ∧
    [a,d,b,d,a,d,b,d].foldl step x = x := by
  cases x; decide +revert
def triples : List Triple :=
  [ (false,false,false),(false,false,true),(false,true,false),(false,true,true),
    (true,false,false),(true,false,true),(true,true,false),(true,true,true) ]
theorem two (x : Cell) :
    (triples.any fun u => triples.any fun v => plus (lift u) (lift v) == x) = true := by
  cases x; decide +revert
-- Independent four-slot walk. Slots are initial active labels currently at 0,A,B,D.
abbrev Perm := Nat × Nat × Nat × Nat
def swap (p : Perm) : Op → Perm
 | a => (p.2.1,p.1,p.2.2)
 | b => (p.2.2.1,p.2.1,p.1,p.2.2.2)
 | d => (p.2.2.2,p.2.1,p.2.2.1,p.1)
def good (w : List Op) : Bool :=
  let start : Perm := (0,1,2,3)
  let f := w.foldl (fun (v : Perm × Nat) o =>
    let p := swap v.1 o
    (p, v.2 ||| (1 <<< p.2.2.2))) (start,8)
  f == (start,15)
def others (x : Bool) := if x then a else b
theorem alternating (x y z t : Bool) :
    good [others x,d,others y,d,others z,d,others t,d] =
      ((x != y) && (x == z) && (y == t)) := by decide +revert
#print axioms allEight
#print axioms linear
#print axioms inv
#print axioms merge
#print axioms inject
#print axioms roundtrip
#print axioms two
#print axioms alternating
end Lift
