import Antecedent
import AddressWitnesses
open Continuation Continuation.Eight
namespace Address

-- Track the actual graph along the previously certified repeating contact word.
def cyclePath : Nat → Point → List Point
  | 0, _ => []
  | n+1, p => p :: cyclePath n (((next p).filter (fun t => core.contains t)).headD seed)
def path := cyclePath 72 seed

def extra (p : Point) (ws : List Nat) : Graph :=
  (vertices.map fun i => (p.g.getD i 0) + 256 *
    ((List.range ws.length).foldl (fun r j =>
      if (ws.getD j 0).testBit i then r + (1 <<< j) else r) 0)) ++ ws

def track (ws : List Nat) : List Point → List Point
  | [] => []
  | p::ps =>
    {p with g := extra p ws} ::
      track (ws.map fun w => if w.testBit p.a then w ^^^ (1 <<< p.b) else w) ps

def witness (w : Nat) (cert : Nat × Nat × Nat) :=
  let rows := track [w] path
  let (i,j,m) := cert
  let f := fun x => (m >>> (4*x)) % 16
  let p := rows.getD i seed
  let q := rows.getD j seed
  let vs := List.range 9
  i < 72 && j < 72 && (vs.map f).eraseDups.length == 9 &&
    (f p.a != q.a || f p.b != q.b) &&
    vs.all fun x => f x < 9 && vs.all fun y =>
      linked p x y == linked q (f x) (f y)
theorem allFail : (failures.length == 256 &&
    (List.range 256).all fun w => witness w (failures.getD w (0,0,0))) = true := by native_decide

-- Equality of all exact neighborhood profiles implies equality of these hashes.
-- Only the direction from distinct hashes to distinct profiles is used.
def color (p : Point) (cs : List Nat) (i : Nat) :=
  let nb := (((List.range p.g.length).filter (linked p i)).map fun j => cs.getD j 0).mergeSort
  nb.foldl (fun h x => (h * 100003 + x + 1) % 2147483647) (cs.getD i 0 + 1)
def label (p : Point) :=
  let vs := List.range p.g.length
  (List.range 4).foldl (fun cs _ => vs.map (color p cs)) (vs.map fun _ => 0)
def phases (ws : List Nat) :=
  (((track ws path).map fun p => (label p).mergeSort).eraseDups).length
def fixed (p : Point) :=
  let cs := label p
  cs.count (cs.getD p.a 0) == 1 && cs.count (cs.getD p.b 0) == 1
theorem sharpen : (phases [8] == 72 && phases [8,81] == 72 &&
    (track [8,81] path).all fixed) = true := by native_decide

variable {X Y Z : Type}
theorem impossible (read : X → Y) (contact : X → Z) (u v : X)
    (same : read u = read v) (diff : contact u ≠ contact v) :
    ¬ Recovers read contact := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => diff (h u v same)
theorem enough (read : X → Y) (contact : X → Z) (decode : Y → Z)
    (h : ∀ u, decode (read u) = contact u) : Recovers read contact := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  rw [← h u, ← h v, e]
end Address

namespace Opening
open Address
-- Each reachable pointed state occurs after a predecessor, including the seed.
-- Inspect each newly opened edge in both orientations.
def names (p : Point) (r : Nat) :=
  (List.range r).foldl (fun cs _ => vertices.map (color p cs)) (vertices.map fun _ => 0)
def reports (r : Nat) :=
  reachable.flatMap fun p =>
    let cs := names p r
    let a := cs.getD p.a 0
    let b := cs.getD p.b 0
    [((a,b),core.contains p), ((b,a),false)]
def works (r : Nat) :=
  let cases := reports r
  let positive := (cases.filter Prod.snd).map Prod.fst
  (cases.filter fun t => !t.2).all fun t => !positive.contains t.1
theorem threeRounds : works 3 = true := by native_decide

-- Actual two-round profiles, with no hashing.
def two (p : Point) (i : Nat) :=
  ((vertices.filter (linked p i)).map (Antecedent.degree p.g)).mergeSort
def pair (p : Point) := (two p p.a,two p p.b)
def ambiguous := core.any fun p => reachable.any fun q =>
  (!core.contains q && pair p == pair q) || pair p == (two q q.b,two q q.a)
theorem lowerBound : ambiguous = true := by native_decide
end Opening
