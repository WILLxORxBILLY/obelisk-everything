/-! # Does a firing keep its target? What the premises settle and what they do not. Lean 4.15.0, core only.
Agent-written, Dec 28, 2026. An attack on CHAIN step 83, asked for by the session that wrote it.
a fires on x, and they are other. The new meaning is x + a either way (F18). Adding: x stays. Replacing: x + a stands where x stood.
The trace is F20's: the list of enacted firings. It gets one entry per firing under both. -/
namespace KeepOrReplace
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Rules : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x

/-! ## Replacing, from two items. A trace is a list of bits: true = the first turns the second, false = the second turns the first. -/
def turn (a x : V) : V := if B a x then add x a else x
def step (w : V × V) (d : Bool) : V × V := if d then (w.1, turn add B w.1 w.2) else (turn add B w.2 w.1, w.2)
def run (w : V × V) : List Bool → V × V
  | [] => w
  | d :: t => run (step add B w d) t
variable {add B}
theorem step_other (R : Rules add B) (w : V × V) (d : Bool) (h : B w.1 w.2 = true) : B (step add B w d).1 (step add B w d).2 = true := by
  have h' : B w.2 w.1 = true := by rw [R.sym]; exact h
  cases d
  · show B (turn add B w.2 w.1) w.2 = true
    rw [R.sym]; simp only [turn, h', if_true]; rw [R.addR, h', R.silent]; rfl
  · show B w.1 (turn add B w.1 w.2) = true
    simp only [turn, h, if_true]; rw [R.addR, h, R.silent]; rfl
/-- **1. Replacing, from two others: after every trace the two are still other.** So nothing merges, the comparison stays, and there is
always a next firing. No step is the last. -/
theorem never_stops (R : Rules add B) (t : List Bool) : ∀ w : V × V, B w.1 w.2 = true → B (run add B w t).1 (run add B w t).2 = true := by
  induction t with
  | nil => intro w h; exact h
  | cons d t ih => intro w h; exact ih _ (step_other R w d h)
theorem turn_twice (R : Rules add B) (a x : V) : turn add B a (turn add B a x) = x := by
  unfold turn; cases h : B a x
  · simp [h]
  · have k : B a (add x a) = true := by rw [R.addR, h, R.silent]; rfl
    simp [k, R.back]
theorem step_twice (R : Rules add B) (w : V × V) (d : Bool) : step add B (step add B w d) d = w := by
  cases d <;> simp [step, turn_twice R]
theorem run_append (w : V × V) (s t : List Bool) : run add B w (s ++ t) = run add B (run add B w s) t := by
  induction s generalizing w with
  | nil => rfl
  | cons d s ih => exact ih _
/-- **2. Replacing loses nothing that the trace does not hold:** what is present, with the trace, gives back the start. -/
theorem start_recovered (R : Rules add B) (t : List Bool) : ∀ w : V × V, run add B (run add B w t) t.reverse = w := by
  induction t with
  | nil => intro w; rfl
  | cons d t ih =>
    intro w
    show run add B (run add B (step add B w d) t) (d :: t).reverse = w
    rw [List.reverse_cons, run_append, ih]
    exact step_twice R w d

/-! ## Adding: no order is needed -/
/-- the items added when the listed pairs of present items fire, in that order -/
def added (add : V → V → V) (B : V → V → Bool) (L : List (V × V)) : List V := (L.filter fun p => B p.1 p.2).map fun p => add p.2 p.1
/-- **3. Adding: whatever the order of the firings, the same items are there, each the same number of times.** -/
theorem adding_needs_no_order {L M : List (V × V)} (h : L.Perm M) (W : List V) : (W ++ added add B L).Perm (W ++ added add B M) :=
  List.Perm.append_left W ((h.filter _).map _)

/-! ## Replacing, from three items that are all other to each other: the order is read. One pair: is = (1,0), isn't = (0,1), both = (1,1). -/
abbrev P := Bool × Bool
def add2 (x y : P) : P := (xor x.1 y.1, xor x.2 y.2)
def B2 (x y : P) : Bool := xor (x.1 && y.2) (x.2 && y.1)
theorem rules2 : Rules add2 B2 where
  silent := by rintro ⟨a, b⟩; cases a <;> cases b <;> rfl
  sym := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  addR := by rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  back := by rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
/-- item i turns item j, in place -/
def act (w : List P) (p : Nat × Nat) : List P := w.set p.2 (turn add2 B2 (w.getD p.1 (false,false)) (w.getD p.2 (false,false)))
def table (w : List P) : List (List Bool) := w.map fun x => w.map fun y => B2 x y
def others (w : List P) : Nat := ((w.map fun x => (w.filter fun y => B2 x y).length).foldl (· + ·) 0) / 2
def start3 : List P := [(true,false), (false,true), (true,true)]
def pairs3 : List (Nat × Nat) := [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]
def perms : Nat → List (Nat × Nat) → List (List (Nat × Nat))
  | 0, _ => [[]]
  | n + 1, l => l.flatMap fun a => (perms n (l.erase a)).map (a :: ·)
/-- **4. Replacing one after another, from three mutually other items, reads the order.** Every ordered pair acts once in both runs. The first
order leaves three other pairs. The second leaves two, because two of the items have become the same. -/
theorem replacing_reads_the_order : others ([(0,1), (0,2), (1,0), (1,2), (2,0), (2,1)].foldl act start3) = 3 ∧
    others ([(0,1), (0,2), (1,0), (2,0), (1,2), (2,1)].foldl act start3) = 2 := by decide
/-- **5. Replacing both at the same moment, from two others: they become the same item,** so nothing is other and the run stops. -/
theorem at_once_they_merge (comm : ∀ x y, add x y = add y x) (R : Rules add B) (x y : V) (h : B x y = true) :
    turn add B y x = turn add B x y ∧ B (turn add B y x) (turn add B x y) = false := by
  have h' : B y x = true := by rw [R.sym]; exact h
  have e : turn add B y x = turn add B x y := by simp only [turn, h, h', if_true]; exact comm x y
  exact ⟨e, by rw [e]; exact R.silent _⟩
/-- all 720 orders of the six ordered pairs: how many leave three other pairs, and how many leave two -/
def left : List Nat := (perms 6 pairs3).map fun o => others (o.foldl act start3)
#eval (left.length, (left.filter (· == 3)).length, (left.filter (· == 2)).length)
end KeepOrReplace
#print axioms KeepOrReplace.never_stops
#print axioms KeepOrReplace.start_recovered
#print axioms KeepOrReplace.adding_needs_no_order
#print axioms KeepOrReplace.replacing_reads_the_order
#print axioms KeepOrReplace.at_once_they_merge
