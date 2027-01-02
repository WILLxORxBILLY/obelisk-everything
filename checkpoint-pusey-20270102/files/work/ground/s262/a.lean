/-! # A body that stands still. Core Lean 4.15.0. Agent-written, Dec 31, 2026. (CHAIN step 262)
The law of step 258 on the net of triangles, as a program on finitely many things. A thing: place x, y and way i (0 to 5, 60 degrees apart). -/
namespace Still
abbrev Thing := Int × Int × Nat
def stepX (i : Nat) : Int := [1, 1, 0, -1, -1, 0].getD i 0
def stepY (i : Nat) : Int := [0, 1, 1, 0, -1, -1].getD i 0
/-- the part of the way i along the link j: 1, -1, or 0 if it is silent to it -/
def part (j i : Nat) : Int := [0, 1, -1, 0, -1, 1].getD ((i + 6 - j) % 6) 0
/-- the turn of the way i by the link j -/
def turn (j i : Nat) : Nat := (j + [0, 2, 1, 3, 5, 4].getD ((i + 6 - j) % 6) 0) % 6
/-- the turn is a - (a.w) w -/
theorem turn_is : ∀ j ∈ [0, 1, 2], ∀ i ∈ [0, 1, 2, 3, 4, 5], stepX (turn j i) = stepX i - part j i * stepX j ∧ stepY (turn j i) = stepY i - part j i * stepY j := by decide
/-- the place where the link of row j begins that joins this thing's place to a next one, for the even (e = 0) or the odd (e = 1) links -/
def base (j : Nat) (e : Int) (t : Thing) : Int × Int := if (if j = 2 then t.2.1 else t.1) % 2 = e then (t.1, t.2.1) else (t.1 - stepX j, t.2.1 - stepY j)
/-- all these links turn what is at their two ends, each if the parts along it add up to nothing -/
def links (j : Nat) (e : Int) (s : List Thing) : List Thing :=
  s.map fun t => if (s.foldl (fun n u => if base j e u = base j e t then n + part j u.2.2 else n) 0) = 0 then (t.1, t.2.1, turn j t.2.2) else t
def go (s : List Thing) : List Thing := s.map fun t => (t.1 + stepX t.2.2, t.2.1 + stepY t.2.2, t.2.2)
def before (t u : Thing) : Bool := t.1 < u.1 || (t.1 == u.1 && (t.2.1 < u.2.1 || (t.2.1 == u.2.1 && t.2.2 ≤ u.2.2)))
def put (t : Thing) : List Thing → List Thing
  | [] => [t]
  | u :: s => if before t u then t :: u :: s else u :: put t s
/-- a state is a set, so its things are listed in one order -/
def sorted (s : List Thing) : List Thing := s.foldr put []
/-- one beat, the rows of links in the order o -/
def beat (o : List Nat) (s : List Thing) : List Thing := sorted (go (o.foldl (fun s j => links j 1 (links j 0 s)) s))
def beats (o : List Nat) : Nat → List Thing → List Thing
  | 0, s => s
  | n + 1, s => beats o n (beat o s)
/-- six things, one for each way, on four places -/
def body (x y : Int) : List Thing := [(x, y, 3), (x, y, 4), (x, y + 1, 2), (x + 1, y, 5), (x + 1, y + 1, 0), (x + 1, y + 1, 1)]
theorem one_beat : ∀ x ∈ [(0 : Int), 1], ∀ y ∈ [(0 : Int), 1], beat [0, 1, 2] (body x y) = body x y := by decide
theorem fixed (o : List Nat) (s : List Thing) (h : beat o s = s) (n : Nat) : beats o n s = s := by
  induction n with
  | zero => rfl
  | succ n k => rw [beats, h, k]
/-- **It stands still for ever**: after any number of beats it is the same, wherever it is, by even and odd -/
theorem stands_still (n : Nat) : ∀ x ∈ [(0 : Int), 1], ∀ y ∈ [(0 : Int), 1], beats [0, 1, 2] n (body x y) = body x y := fun x hx y hy => fixed _ _ (one_beat x hx y hy) n
/-- yet each of its things goes on at every beat: none has the way 0, 0 -/
theorem none_stands : ∀ i ∈ [0, 1, 2, 3, 4, 5], (stepX i, stepY i) ≠ (0, 0) := by decide
/-- in another order of the rows it parts: after 8 beats two of its things are 5 places apart or more -/
set_option maxRecDepth 20000 in
theorem other_order : ∀ o ∈ [[0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]], (beats o 8 (body 0 0)).any (fun t => (beats o 8 (body 0 0)).any fun u => decide (5 ≤ t.1 - u.1 ∨ 5 ≤ t.2.1 - u.2.1)) = true := by decide
end Still
#print axioms Still.turn_is
#print axioms Still.stands_still
#print axioms Still.other_order
