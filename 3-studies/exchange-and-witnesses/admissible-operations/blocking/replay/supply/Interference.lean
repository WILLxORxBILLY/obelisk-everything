import Endogenous
open Continuation Continuation.Eight Endogenous
namespace Interference
abbrev Edge := Nat × Nat
abbrev State := Graph × List Edge
def allEdges : List Edge := vertices.flatMap fun i => vertices.map fun j => (i,j)
def startState : State := (seed.g,[(0,1)])
def update (s : State) (w : List Edge) : Graph :=
  w.foldl (fun g e => exchange g e.1 e.2) s.1
-- Only contacts still present survive. A new edge is directed out of a changed slot.
def step (s : State) (w : List Edge) : State :=
  let g := update s w
  (g, allEdges.filter fun e =>
    bit g e.1 e.2 && ((s.2.contains e && !w.contains e) ||
      (!bit s.1 e.1 e.2 && w.any fun f => f.2 == e.1)))
def go : State → List Edge → State
  | s, [] => s
  | s, e::w => go (step s [e]) w
def legal : State → List Edge → Bool
  | _, [] => true
  | s, e::w => s.2.contains e && Eight.proper ⟨s.1,e.1,e.2⟩ && legal (step s [e]) w
def lap : List Edge := [(0,1),(1,2),(2,3),(3,6),(6,4),(4,0),(0,2),(2,5),
 (5,3),(3,7),(7,1),(1,0),(0,5),(5,4),(4,3),(3,6),(6,2),(2,0),
 (0,4),(4,1),(1,3),(3,7),(7,5),(5,0)]
def race := go startState (lap.take 4)
def settled := go startState lap
theorem split : (legal startState (lap.take 4 ++ [(3,4)]) &&
    race.2 == [(2,4),(3,4),(6,4)] && (step race [(3,4)]).2.isEmpty &&
    (step race [(6,4)]).2 == [(2,4),(4,0),(4,7)] &&
    legal startState lap && legal settled lap && go settled lap == settled &&
    settled.1 == seed.g && settled.2.length == 6) = true := by native_decide

-- Delay until the underlying comparison actually goes silent.
def untilClosed (s : State) (e : Edge) : List Edge → Nat
  | [] => 100
  | a::w =>
    let t := step s [a]
    if bit t.1 e.1 e.2 then 1 + untilClosed t e w else 1
def auditAt (i : Nat) :=
  let s := go settled (lap.take i)
  let a := lap.getD i (8,8)
  let t := step s [a]
  let rest := (lap ++ lap).drop (i+1)
  let fresh := next ⟨s.1,a.1,a.2⟩
  let losers := fresh.filter fun p => !alive p
  let winners := fresh.filter alive
  let delays := losers.map fun p => untilClosed t (p.a,p.b) rest
  (winners.map (fun p => (p.a,p.b)) == rest.take 1 &&
    losers.all (fun p => t.2.contains (p.a,p.b) &&
      !(rest.take (untilClosed t (p.a,p.b) rest)).contains (p.a,p.b)) &&
    s.2.all (fun e => e == a || untilClosed s e (a::rest) ≤ 14), delays)
theorem cancellation : ((List.range 24).all (fun i => (auditAt i).1) &&
    (List.range 24).flatMap (fun i => (auditAt i).2) ==
      [5,2,14,6,5,2,14,6,5,2,14,6,5,2,14,6]) = true := by native_decide

def batch (s : State) := step s s.2
def third := batch (batch startState)
def fourth := batch third
def perms : List Edge → List (List Edge)
  | [a] => [[a]]
  | [a,b] => [[a,b],[b,a]]
  | [a,b,c] => [[a,b,c],[a,c,b],[b,a,c],[b,c,a],[c,a,b],[c,b,a]]
  | _ => []
def simultaneous (s : State) :=
  (perms s.2).all fun w => legal s w && update s w == (batch s).1
theorem waves : ([startState,batch startState,third,fourth].all simultaneous &&
    third.2 == [(2,3),(2,4)] && fourth.2 == [(3,6),(4,6),(4,7)] &&
    (batch fourth).2.isEmpty &&
    (perms third.2).all (fun w => go third w == fourth)) = true := by native_decide

def orders (b : Bool) : List Edge :=
  if b then [(3,6),(4,7),(4,6)] else [(3,6),(4,6),(4,7)]
def out (b : Bool) := go fourth (orders b)
def pending (b : Bool) := (out b).2
def carrier (b : Bool) := (out b).1
theorem histories : (legal fourth (orders true) && legal fourth (orders false) &&
    carrier true == carrier false && pending true == [(6,2),(6,7)] &&
    pending false == [(6,2),(7,6)]) = true := by native_decide
theorem collision : ¬ Recovers carrier pending := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : pending true ≠ pending false) (h true false (by native_decide))
theorem repair {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (carrier b,r b)) pending ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : pending true ≠ pending false)
      (h true false (Prod.ext (by change carrier true = carrier false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
-- Masks of formal sums in the eight original charge variables.
def charges (w : List Edge) : List Nat :=
  w.foldl (fun g e => g.set e.2 ((g.getD e.1 0) ^^^ (g.getD e.2 0)))
    (vertices.map fun i => 1 <<< i)
def full (b : Bool) := (carrier b,charges (lap.take 2 ++ third.2 ++ orders b))
theorem fullCollision : ¬ Recovers full pending := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : pending true ≠ pending false) (h true false (by native_decide))
def lastTarget (b : Bool) := ((orders b).getLast? == some (4,6))
theorem oneBit : Recovers (fun b => (full b,lastTarget b)) pending := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro a b
  cases a <;> cases b <;> native_decide

-- Four active positions, padded with four isolated rows.
def small : State := ([14,1,9,5,0,0,0,0],[(0,1)])
def order4 (b : Bool) : List Edge :=
  if b then [(0,1),(1,2),(1,3)] else [(0,1),(1,3),(1,2)]
def obs4 (b : Bool) := ((go small (order4 b)).1, charges (order4 b))
def want4 (b : Bool) := (go small (order4 b)).2
theorem four : (legal small (order4 true) && legal small (order4 false) &&
    (step small [(0,1)]).2 == [(1,2),(1,3)] &&
    want4 true == [(3,2)] && want4 false == [(2,3)]) = true := by native_decide
theorem exactFour {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (obs4 b,r b)) want4 ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : want4 true ≠ want4 false)
      (h true false (Prod.ext (by change obs4 true = obs4 false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
end Interference
