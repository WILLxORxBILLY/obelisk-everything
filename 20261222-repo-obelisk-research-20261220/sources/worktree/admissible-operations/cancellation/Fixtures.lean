import Obelisk


namespace Continuation
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

-- Before bits u (actor to outsider) and v (target to outsider).
-- Integer flow conservation has the same support consequence as real flow.
abbrev Graph := List Nat
def start : Graph := [52,16,65,48,43,25,4]
def finish : Graph := [114,53,66,64,3,67,45]
def V := List.range 7
def bit (g : Graph) (a b : Nat) := (g.getD a 0).testBit b
def proper (g : Graph) := V.all fun i =>
  !(bit g i i) && V.all fun j => bit g i j == bit g j i
def act (g : Graph) (a b : Nat) :=
  let d := (g.getD a 0) ^^^ (1 <<< b)
  V.map fun i => (g.getD i 0) ^^^ (if i == b then d else 0) ^^^
        (if d.testBit i then 1 <<< b else 0)
def exits (g : Graph) (a b : Nat) :=
  V.filter fun i => i != b && bit g a i && !bit g b i
def deg (g : Graph) (i : Nat) := (V.filter (bit g i)).length
def signature (g : Graph) := (V.map (deg g)).mergeSort
def word := [4,0,3,2,1,5,6,3]
-- Return all records. False flags a depth overflow or an illegal step.
abbrev Row := List Nat × Graph × Bool × Bool
def tree : Nat → Graph → Nat → Nat → List Nat → List Row
  | 0, g, _, _, w => [(w,g,false,false)]
  | n+1, g, a, b, w =>
    let h := act g a b
    let js := exits g a b
    (w,h,js.isEmpty,proper g && bit g a b && proper h && act h a b == g) ::
      js.flatMap (fun j => tree n h b j (w ++ [j]))
def allRuns := V.flatMap fun a =>
  (V.filter (bit start a)).flatMap fun b => tree 12 start a b [a,b]
def matchesEnd := allRuns.filter fun r => signature r.2.1 == signature finish
def audit := allRuns.length == 204 && allRuns.all (fun r => r.2.2.2) &&
  (allRuns.filter fun r => r.2.2.1).length == 64 &&
  matchesEnd == [(word,finish,true,true)] &&
  signature start != signature finish
#eval (audit)
-- Two rounds of comparing neighbors' signatures distinguish every final position.
def profile (g : Graph) (i : Nat) :=
  (deg g i, ((V.filter (bit g i)).map (deg g)).mergeSort)
def marks (g : Graph) (i : Nat) :=
  (profile g i, V.map fun j => ((V.filter (bit g i)).map (profile g)).count (profile finish j))
#eval (V.map (marks finish)).eraseDups.length == 7
namespace Eight
structure Point where
  g : List Nat
  a : Nat
  b : Nat
deriving BEq, Repr

def seed : Point := ⟨[102,121,193,130,34,211,167,108],0,1⟩
def vertices := List.range 8
def linked (s : Point) (i j : Nat) := (s.g.getD i 0).testBit j
def proper (s : Point) := linked s s.a s.b && vertices.all fun i =>
  !(linked s i i) && vertices.all fun j => linked s i j == linked s j i
def next (s : Point) : List Point :=
  let d := (s.g.getD s.a 0) ^^^ (1 <<< s.b)
  let g := vertices.map fun i =>
    (s.g.getD i 0) ^^^ (if i == s.b then d else 0) ^^^
      (if d.testBit i then 1 <<< s.b else 0)
  (vertices.filter fun i => d.testBit i && !linked s s.b i).map fun i => ⟨g,s.b,i⟩


def forward : Nat → List Point
  | 0 => [seed]
  | n+1 => (forward n).flatMap next
def reachable := ((List.range 35).flatMap forward).eraseDups
def image := reachable.flatMap next
def reachTest :=
  reachable.length == 160 && image.length == 160 &&
  reachable.all (fun p => proper p && image.count p == 1) &&
  (reachable.filter (fun p => (next p).isEmpty)).length == 40
#eval (reachTest)
def prune (u : List Point) :=
  u.filter fun p => (next p).any fun q => u.contains q
def core := (List.range 10).foldl (fun u _ => prune u) reachable
#eval ((core.length == 24 && prune core == core &&
      core.all (fun p => ((next p).filter fun q => core.contains q).length == 1)))
end Eight

-- If two admissible pointed states have the same predecessor, the predecessor
-- alone cannot identify which of the two occurred.
end Continuation

open Continuation Continuation.Eight
namespace Endogenous

-- A positive pair remains positive even under repeated internal exchanges.
-- Work in aligned coordinates. Rows may include every external column.
abbrev Table := Nat → Nat → Bool
def change (g : Table) (a b : Nat) : Table := fun i j =>
  if i = b then (if j = b then false else g i j != g a j)
  else if j = b then g i j != g i a else g i j
def run (g : Table) : List (Nat × Nat) → Table
  | [] => g
  | (a,b)::w => run (change g a b) w
def fork (p : Point) := decide (2 ≤ (next p).length)
def echoes (p : Point) :=
  let children := next p
  let grandchildren := children.flatMap next
  decide (2 ≤ ((p::grandchildren).filter fork).length) ||
    decide (2 ≤ (children.filter fork).length)
def alive (p : Point) := core.contains p
#eval ((reachable.all fun p =>
    (echoes p == alive p) &&
    ((next p).filter echoes).length == (if echoes p then 1 else 0)))
def pick (b : Bool) : Point :=
  if b then ⟨[98,29,218,134,38,209,165,108],2,3⟩
  else ⟨[98,13,218,150,236,209,181,124],4,3⟩
def shape (p : Point) := ((next p).map fun q => (next q).length).mergeSort
#eval (([true,false].all fun b =>
    reachable.contains (pick b) && alive (pick b) == b &&
    shape (pick b) == [1,1]))
def Domain := {p : Point // p ∈ reachable}
#eval (reachable.all fun p => echoes p == alive p)
def hard : Point := ⟨[114,21,154,68,199,193,185,116],4,0⟩
def aligned (b : Bool) (i : Nat) :=
  if b then i else [7,2,1,3,4,5,6,0].getD i i
def localRows (b : Bool) := [6,4,0,7].map fun i =>
  vertices.map fun j => linked hard (aligned b i) (aligned b j)
def outside (b : Bool) := linked hard (aligned b 1) 3
def selected (b : Bool) := alive {hard with b := aligned b 0}
def exchange (g : Graph) (a b : Nat) :=
  let d := (g.getD a 0) ^^^ (1 <<< b)
  vertices.map fun i => (g.getD i 0) ^^^ (if i == b then d else 0) ^^^
    (if d.testBit i then 1 <<< b else 0)
def check : Graph → List (Nat × Nat) → Bool
  | _, [] => false
  | g, (a,b)::w =>
    let p : Point := ⟨g,a,b⟩
    Eight.proper p && if w.isEmpty then
      match next p with
      | [q] => q.a == 4 && q.b == 0 && !linked q 4 7 &&
        (next q).length == 1 && ((next q).flatMap next).length == 2 &&
        (((next q).flatMap next).flatMap next).isEmpty
      | _ => false
    else check (exchange g a b) w
#eval ((alive hard && reachable.contains {hard with b := 7} &&
    !alive {hard with b := 7} &&
    check hard.g [(1,0),(2,7),(6,0),(6,7),(6,4),(3,4)]))
def prior : Point := ⟨[12,52,75,197,34,146,12,40],2,0⟩
def sample (b : Bool) : Point :=
  if b then ⟨[98,21,218,84,46,209,173,100],3,6⟩
  else ⟨[70,53,75,196,34,146,13,40],0,1⟩
def three (p : Point) := ((next p).map shape).mergeSort
def layer (p : Point) (n : Nat) :=
  (List.range n).foldl (fun u _ => u.flatMap next) [p]
def fourth (b : Bool) := decide (2 ≤ (layer (sample b) 4).length)
#eval ((Eight.proper prior && (next prior).contains (sample false) &&
    alive (sample true) && echoes (sample false) &&
    three (sample true) == [[2,2]] && three (sample false) == [[2,2]] &&
    ((List.range 12).map fun i => (layer (sample false) i).length) ==
      [1,1,2,4,1,1,1,1,1,1,1,0]))
end Endogenous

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
#eval ((legal startState (lap.take 4 ++ [(3,4)]) &&
    race.2 == [(2,4),(3,4),(6,4)] && (step race [(3,4)]).2.isEmpty &&
    (step race [(6,4)]).2 == [(2,4),(4,0),(4,7)] &&
    legal startState lap && legal settled lap && go settled lap == settled &&
    settled.1 == seed.g && settled.2.length == 6))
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
#eval (((List.range 24).all (fun i => (auditAt i).1) &&
    (List.range 24).flatMap (fun i => (auditAt i).2) ==
      [5,2,14,6,5,2,14,6,5,2,14,6,5,2,14,6]))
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
#eval (([startState,batch startState,third,fourth].all simultaneous &&
    third.2 == [(2,3),(2,4)] && fourth.2 == [(3,6),(4,6),(4,7)] &&
    (batch fourth).2.isEmpty &&
    (perms third.2).all (fun w => go third w == fourth)))
def orders (b : Bool) : List Edge :=
  if b then [(3,6),(4,7),(4,6)] else [(3,6),(4,6),(4,7)]
def out (b : Bool) := go fourth (orders b)
def pending (b : Bool) := (out b).2
def carrier (b : Bool) := (out b).1
#eval ((legal fourth (orders true) && legal fourth (orders false) &&
    carrier true == carrier false && pending true == [(6,2),(6,7)] &&
    pending false == [(6,2),(7,6)]))
-- Masks of formal sums in the eight original charge variables.
def charges (w : List Edge) : List Nat :=
  w.foldl (fun g e => g.set e.2 ((g.getD e.1 0) ^^^ (g.getD e.2 0)))
    (vertices.map fun i => 1 <<< i)
def full (b : Bool) := (carrier b,charges (lap.take 2 ++ third.2 ++ orders b))
def lastTarget (b : Bool) := ((orders b).getLast? == some (4,6))
-- Four active positions, padded with four isolated rows.
def small : State := ([14,1,9,5,0,0,0,0],[(0,1)])
def order4 (b : Bool) : List Edge :=
  if b then [(0,1),(1,2),(1,3)] else [(0,1),(1,3),(1,2)]
def obs4 (b : Bool) := ((go small (order4 b)).1, charges (order4 b))
def want4 (b : Bool) := (go small (order4 b)).2
#eval ((legal small (order4 true) && legal small (order4 false) &&
    (step small [(0,1)]).2 == [(1,2),(1,3)] &&
    want4 true == [(3,2)] && want4 false == [(2,3)]))
end Interference

#eval Interference.full true == Interference.full false

#eval Interference.obs4 true == Interference.obs4 false

#eval Endogenous.localRows true == Endogenous.localRows false && Endogenous.selected true != Endogenous.selected false
