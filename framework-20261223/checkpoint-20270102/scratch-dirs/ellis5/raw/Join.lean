/-! # Three axes, one place. Lean 4.15.0, core only. Agent-written, Dec 26, 2026.
A pair of witnesses that holds one fact (its axis) has four words left over: nothing, J, X, Y (step 68: a couple with one fact is a disclosure).
J = the step along the axis: it acts. X = "time or axis?": it reads. Y = J with X: it reads. A line is written (j, x): J = (1,0), X = (0,1), Y = (1,1). -/
namespace Join
abbrev W := Bool × Bool
def b1 (u v : W) : Bool := xor (u.1 &amp;&amp; v.2) (u.2 &amp;&amp; v.1)
/-- the charge of step 23: true = acts -/
def q1 (u : W) : Bool := u.1 &amp;&amp; !u.2
def add1 (u v : W) : W := (xor u.1 v.1, xor u.2 v.2)
/-- the four words of a line, and also the four meanings of a witness -/
def all1 : List (Bool × Bool) := [(false,false), (true,false), (false,true), (true,true)]
theorem all1_is_all : ∀ a b : Bool, (a, b) ∈ all1 := by decide
/-- the pair itself: words of two witnesses that leave the fact (a,a) alone, up to that fact -/
abbrev M := Bool × Bool
def bM (u v : M) : Bool := xor (u.1 &amp;&amp; v.2) (u.2 &amp;&amp; v.1)
def some (u : M) : Bool := u.1 || u.2
/-- read a word (m, n) of the pair as a word of its line: x = "is m other to a", j = "do m and n differ, up to the fact" -/
def toLine (m n : M) : W := (xor m.1 n.1, m.2)
/-- **a pair with one fact is a line:** a = (1,0). Comparison, charge and fusion agree, and two words give the same line word exactly when they differ by the fact -/
theorem pair_with_one_fact_is_a_line : ∀ m ∈ all1, ∀ n ∈ all1, ∀ m' ∈ all1, ∀ n' ∈ all1,
    xor (bM m (true, false)) (bM n (true, false)) = false → xor (bM m' (true, false)) (bM n' (true, false)) = false →
    (xor (bM m m') (bM n n') = b1 (toLine m n) (toLine m' n')) ∧ (xor (some m) (some n) = q1 (toLine m n)) ∧
    (toLine m n = toLine m' n' ↔ ((m, n) = (m', n') ∨ (m, n) = ((!m'.1, m'.2), (!n'.1, n'.2)))) := by decide

/-! ## Three lines -/
abbrev W3 := W × W × W
def B (u v : W3) : Bool := xor (b1 u.1 v.1) (xor (b1 u.2.1 v.2.1) (b1 u.2.2 v.2.2))
def q (u : W3) : Bool := xor (q1 u.1) (xor (q1 u.2.1) (q1 u.2.2))
def add (u v : W3) : W3 := (add1 u.1 v.1, add1 u.2.1 v.2.1, add1 u.2.2 v.2.2)
def o : W := (false, false)
def J : W := (true, false)
def X : W := (false, true)
def Y : W := (true, true)
def zero : W3 := (o, o, o)
/-- the joint fact: "time or axis?" asked of all three at once -/
def g : W3 := (X, X, X)
def all3 : List W3 := all1.flatMap fun a =&gt; all1.flatMap fun b =&gt; all1.map fun c =&gt; (a, b, c)
/-- **1. There are 35 facts that three lines could hold.** Eight of them treat the three lines alike: X or Y on each. -/
theorem thirty_five : (all3.filter fun w =&gt; w != zero &amp;&amp; !q w).length = 35 := by decide
/-- the kind of a line word: nothing, the step, or a reading -/
def kind (u : W) : Nat := if u = o then 0 else if u = J then 1 else 2
theorem all3_is_all : ∀ a b c d e f : Bool, ((a, b), (c, d), (e, f)) ∈ all3 := by decide
theorem alike_means_all_readings : ∀ w ∈ all3, w ≠ zero → q w = false → kind w.1 = kind w.2.1 → kind w.2.1 = kind w.2.2 →
    kind w.1 = 2 ∧ kind w.2.1 = 2 ∧ kind w.2.2 = 2 := by decide
theorem eight_alike : (all3.filter fun w =&gt; w != zero &amp;&amp; !q w &amp;&amp; kind w.1 == kind w.2.1 &amp;&amp; kind w.2.1 == kind w.2.2).length = 8 := by decide
/-- moving the lines round, 1 to 2 to 3 to 1, leaves two of the eight alone: X on all, or Y on all -/
theorem moved_round : ∀ a ∈ all1, ∀ b ∈ all1, ∀ c ∈ all1, kind a = 2 → (a, b, c) = (b, c, a) → (a, b, c) = g ∨ (a, b, c) = (Y, Y, Y) := by decide
/-- the turn of one line by its own step trades X and Y; so the eight are one, up to those turns -/
def turnJ (u : W) : W := if b1 u J then add1 u J else u
theorem the_eight_are_one : ∀ a ∈ all1, ∀ b ∈ all1, ∀ c ∈ all1, kind a = 2 → kind b = 2 → kind c = 2 →
    ((if a = Y then turnJ a else a), (if b = Y then turnJ b else b), (if c = Y then turnJ c else c)) = g := by decide

/-- **2. What a witness at the place can say by itself about joining is only "these two axes are one".** Words made of steps alone: -/
theorem steps_only_merge : ∀ a b c : Bool, let w : W3 := ((a, false), (b, false), (c, false));
    w ≠ zero → q w = false → (w = (J, J, o) ∨ w = (J, o, J) ∨ w = (o, J, J)) := by decide

/-- **3. With the joint fact held, the three pairs are one place again:** 6 words act and 9 can be read, up to the fact -/
def silent : List W3 := all3.filter fun w =&gt; !B w g
theorem again_a_place : silent.length = 32 ∧ (silent.filter q).length = 2 * 6 ∧ (silent.filter fun w =&gt; !q w &amp;&amp; w != zero &amp;&amp; w != g).length = 2 * 9 := by decide
/-- its two witnesses are the two ways round: 1 to 2 to 3 to 1, and back -/
def round : Fin 3 → W3
  | 0 =&gt; (o, J, Y)
  | 1 =&gt; (Y, o, J)
  | 2 =&gt; (J, Y, o)
def back : Fin 3 → W3
  | 0 =&gt; (o, Y, J)
  | 1 =&gt; (J, o, Y)
  | 2 =&gt; (Y, J, o)
theorem two_ways_round :
    (∀ k, q (round k) = true ∧ B (round k) g = false ∧ q (back k) = true ∧ B (back k) g = false) ∧
    (∀ i k, i ≠ k → B (round i) (round k) = true ∧ B (back i) (back k) = true) ∧ (∀ i k, B (round i) (back k) = false) ∧
    (∀ w ∈ all3, q w = true → B w g = false →
      w ∈ [round 0, round 1, round 2, back 0, back 1, back 2] ∨ add w g ∈ [round 0, round 1, round 2, back 0, back 1, back 2]) := by decide
/-- **4. They share one time:** if two pairs are at their time, so is the third. And X k is the matched fact of the two ways round. -/
theorem two_times_force_the_third : add (add (X, o, o) (o, X, o)) (o, o, X) = g := by decide
theorem time_is_the_translation : add (round 0) (back 0) = add (X, o, o) g ∧ add (round 1) (back 1) = add (o, X, o) g ∧ add (round 2) (back 2) = add (o, o, X) g := by decide
/-- **5. One step along one axis undoes the joint fact; two steps along two axes keep it.** -/
theorem one_step_undoes_it : B (J, o, o) g = true ∧ B (o, J, o) g = true ∧ B (o, o, J) g = true ∧
    B (J, J, o) g = false ∧ B (J, o, J) g = false ∧ B (o, J, J) g = false := by decide

/-- **5b. Two unjoined lines are already a place:** 6 words act, in two sets of three. Its axes are a, b and "both". Both has no line of its own. -/
theorem two_lines_are_a_place : (all1.flatMap fun a =&gt; (all1.filter fun b =&gt; xor (q1 a) (q1 b)).map fun b =&gt; (a, b)) =
      [(o, J), (J, o), (J, X), (J, Y), (X, J), (Y, J)] ∧
    (∀ u ∈ [(J, o), (X, J), (Y, J)], ∀ v ∈ [(o, J), (J, X), (J, Y)], xor (b1 u.1 v.1) (b1 u.2 v.2) = false) ∧
    (∀ s ∈ [[(J, o), (X, J), (Y, J)], [(o, J), (J, X), (J, Y)]], ∀ u ∈ s, ∀ v ∈ s, u ≠ v → xor (b1 u.1 v.1) (b1 u.2 v.2) = true) := by decide

/-! ## 6. Why three. With d lines and the joint fact on all of them: how many words act, up to the fact? -/
def BL : List W → List W → Bool
  | a :: s, b :: t =&gt; xor (b1 a b) (BL s t)
  | _, _ =&gt; false
def qL : List W → Bool
  | a :: s =&gt; xor (q1 a) (qL s)
  | [] =&gt; false
def allL : Nat → List (List W)
  | 0 =&gt; [[]]
  | n + 1 =&gt; all1.flatMap fun a =&gt; (allL n).map (a :: ·)
def actsLeft (d : Nat) : Nat := ((allL d).filter fun w =&gt; qL w &amp;&amp; !BL w (List.replicate d X)).length / 2
theorem only_three_gives_a_place : actsLeft 2 = 1 ∧ actsLeft 3 = 6 ∧ actsLeft 4 = 28 := by decide +kernel
end Join
#print axioms Join.pair_with_one_fact_is_a_line
#print axioms Join.alike_means_all_readings
#print axioms Join.two_ways_round
#print axioms Join.again_a_place
#print axioms Join.only_three_gives_a_place
