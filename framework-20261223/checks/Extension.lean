/-! Own replay of gamma-necessity-01a2913b §§1–3 from the raw tables, both wirings. -/
def pop (n : Nat) : Nat := (List.range 8).countP fun i => n.testBit i
structure W where (M L : List Nat)
def w0 : W := ⟨[76,84,59,181,110,156,147,104], [0,0,35,161,98,128,131,0]⟩
def w1 : W := ⟨[206,213,35,161,98,156,147,107], [76,84,0,0,0,28,16,104]⟩
namespace W
def legal (w : W) (s i : Nat) : Bool := s.testBit i && pop (s &&& w.L[i]!) == 1
def nxt (w : W) (s i : Nat) : Nat := s ^^^ w.M[i]!
def viable (w : W) : List Nat := (List.range 100).foldl (fun live _ =>
  live.filter fun s => (List.range 8).any fun i => w.legal s i && live.contains (w.nxt s i)) (List.range 256)
def succ (w : W) (V : List Nat) (s i : Nat) : Option Nat :=
  if w.legal s i && V.contains (w.nxt s i) then some (w.nxt s i) else none
def K (w : W) : List (Nat × Nat) :=
  let V := w.viable
  let K0 := V.flatMap fun x => V.map fun y => (x, y)
  (List.range 8).foldl (fun K _ => K0.filter fun (x, y) => (List.range 8).any fun i =>
    match w.succ V x i, w.succ V y i with
    | some a, some b => K.contains (a, b) | _, _ => false) K0
def classes (w : W) : List (List Nat) :=
  let V := w.viable; let K := w.K
  (V.map fun x => V.filter fun y => K.contains (x, y)).eraseDups
/-- common sends of a class: letters enabled at every member, landing in one class -/
def common (w : W) (c : List Nat) : List Nat :=
  let V := w.viable; let cl := w.classes
  (List.range 8).filter fun i => c.all (fun x => (w.succ V x i).isSome) &&
    ((c.filterMap fun x => w.succ V x i).map fun y => cl.findIdx (·.contains y)).eraseDups.length == 1
def report (w : W) : Nat × Nat × Nat × List Nat × Nat :=
  let cl := w.classes; let ns := cl.map fun c => (w.common c).length
  (w.viable.length, cl.length, ns.countP (· == 1), ns.filter (· ≥ 2), ns.foldl (· * ·) 1)
/-- phase n(s) = |s ∩ Ω| + Σ_{acting i} (3 − d_i) x_i mod 4, where M x = s over GF(2) -/
def solve (w : W) (s : Nat) : Nat :=
  ((List.range 256).find? fun x => (List.range 8).foldl (fun acc i => if x.testBit i then acc ^^^ w.M[i]! else acc) 0 == s).getD 999
def omega (w : W) : Nat := w.L.foldl (· ||| ·) 0
def phase (w : W) (s : Nat) : Nat :=
  let x := w.solve s
  (pop (s &&& w.omega) + (List.range 8).foldl (fun acc i =>
    if w.L[i]! != 0 && x.testBit i then acc + (3 - pop w.L[i]!) else acc) 0) % 4
/-- check on every legal send from all 256 preparations (viable or not) -/
def phaseLaw (w : W) : Nat × Nat :=
  let es := (List.range 256).flatMap fun s => (List.range 8).filterMap fun i =>
    if w.legal s i then some (s, w.nxt s i) else none
  (es.length, es.countP fun (s, t) => w.phase t == (w.phase s + 1) % 4)
def oddDegrees (w : W) : Bool := w.L.all fun l => l == 0 || pop l % 2 == 1
end W

/-! Least wiring extension for the repeated F19 crossing (gamma-joint-01a2913b §4), recomputed
from its stated definitions on wiring 0. Framework session, Dec 25. Bits: B=0 C=1 E=2 F=3 G=4 H=5 I=6 J=7.
Receiver D, its leaf A; the eight ports' comparison rows are `w0.M`; `s` is D's contact mask. -/
def letter (i : Nat) : String := ["B","C","E","F","G","H","I","J"][i]!
def adj (a z : Nat) : Bool := (w0.M[a]!).testBit z
/-- outside degree of an original port z, excluding the sender a and the receiver D -/
def outDeg (a z : Nat) : Nat := ((List.range 8).filter fun y => y != a && y != z && adj z y).length
/-- the eight deficits h(z), sender's position 0; `two` = both starting directions -/
def deficits (two : Bool) (s a : Nat) : List Nat :=
  let others := (List.range 8).filter (· != a)
  let U := others.filter fun z => adj a z && !s.testBit z
  let V := others.filter fun z => !adj a z && s.testBit z
  let W := others.filter fun z => adj a z && s.testBit z
  let u := U.length + 1; let v := V.length + 1; let w := W.length + 1   -- new leaf, A, new marker
  let bU := if two then u + max v w - 1 else u + v - 1
  let bV := if two then v + max w u - 1 else v + w - 1
  let bW := if two then w + max u v - 1 else w + u - 1
  (List.range 8).map fun z =>
    if z == a then 0
    else if U.contains z then bU - outDeg a z
    else if V.contains z then bV - outDeg a z
    else if W.contains z then bW - outDeg a z else 0
def sortDesc (l : List Nat) : List Nat := l.mergeSort (· ≥ ·)
def addedPorts (h : List Nat) : Nat := 2 + h.foldl max 0
def addedLinks (h : List Nat) : Nat := 3 + h.foldl (· + ·) 0
def V0 : List Nat := w0.viable
def sends (s : Nat) : List Nat := (List.range 8).filter fun i => (w0.succ V0 s i).isSome
def events : List (Nat × Nat) := V0.flatMap fun s => (sends s).map fun i => (s, i)
def histPorts (two : Bool) : List Nat :=
  [5, 6, 7].map fun p => (events.filter fun (s, i) => addedPorts (deficits two s i) == p).length
/-- weakly smaller at every rank, strictly at some -/
def dom (x y : List Nat) : Bool := (List.zipWith (fun a b => decide (a ≤ b)) x y).all id && x != y
def least (s : Nat) : List Nat :=
  let c := sends s
  c.filter fun i => c.all fun j => j == i || dom (sortDesc (deficits true s i)) (sortDesc (deficits true s j))
def multi : List Nat := V0.filter fun s => (sends s).length ≥ 2
def leastLinks (s : Nat) : List Nat :=
  let c := sends s; let m := (c.map fun i => addedLinks (deficits true s i)).foldl min 1000
  c.filter fun i => addedLinks (deficits true s i) == m
#eval (events.length, histPorts false, histPorts true)            -- source: 119, [56,58,5], [37,75,7]
#eval [2, 4].map fun i => (letter i, sortDesc (deficits true 150 i), addedPorts (deficits true 150 i), addedLinks (deficits true 150 i))
#eval (multi.length, multi.all fun s => (least s).length == 1)     -- source: 18, all have one least
#eval ((multi.map fun s => ((sends s).map letter, (least s).map letter)).eraseDups)
#eval multi.all fun s => leastLinks s == least s                   -- source: also uniquely minimizes links

/-! The repeated crossing on the full ten-port graph. Nodes 0–7 the ports, 8 = D, 9 = A. -/
def E10 (s : Nat) (p q : Nat) : Bool :=
  if p == q then false
  else if p < 8 && q < 8 then adj p q
  else if p == 8 && q < 8 then s.testBit q else if q == 8 && p < 8 then s.testBit p
  else (p == 8 && q == 9) || (p == 9 && q == 8)
def deg10 (s p : Nat) : Nat := ((List.range 10).filter (E10 s p)).length
/-- the admit10 a → x: adjacent, x has a degree-one neighbour, exactly one common neighbour of degree < deg a -/
def admit10 (s a x : Nat) : Bool × Bool × Bool :=
  (E10 s a x,
   (List.range 10).any fun y => E10 s x y && deg10 s y == 1,
   ((List.range 10).filter fun y => E10 s a y && E10 s x y && deg10 s y < deg10 s a).length == 1)
def ok (g : Bool × Bool × Bool) : Bool := g.1 && g.2.1 && g.2.2
-- the degree admit10 reproduces the wiring's own legality table on all 256 masks × 8 senders
#eval (List.range 256).all fun s => (List.range 8).all fun i => ok (admit10 s i 8) == w0.legal s i
/-- after a → D, D's links to a's other neighbours toggle; the repeat is D → a -/
def repeatGuard (s a : Nat) : Bool × Bool × Bool := admit10 (w0.nxt s a) 8 a
#eval ((events.filter fun (s, a) => ok (repeatGuard s a)).length,
       (events.map fun (s, a) => repeatGuard s a).eraseDups)     -- source: zero of 119
