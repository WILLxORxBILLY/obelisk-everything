/-! # What the firing rule can ever make (steps 61 and 58). Lean 4.15.0 core, no Mathlib.
See `related/What-firing-makes.md`.
Rule (steps 51 to 53): when a and x are other, the item a + x is added; silent pairs add nothing. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace WhatFiringMakes

/-! ## 1. On words. `e` is the order sign, central. Every word below is a product in any monoid. -/
section Words
variable {G : Type} (mul : G → G → G) (one e : G)
/-- Words that firing makes from a start: the start, and a·x whenever a and x are other (a·x = e·(x·a)). -/
inductive Made (start : G → Prop) : G → Prop
  | base {w : G} : start w → Made start w
  | fire {a x : G} : Made start a → Made start x → mul a x = mul e (mul x a) → Made start (mul a x)

/-- **Every word ever made squares to the sign**, if the start words do. With e = -1: each is a square root of -1.
Any start, any size, any depth. (Step 26c: this is what a word needs in order to act as a turn.) -/
theorem every_made_word_squares_to_the_sign (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (ec : ∀ g, mul e g = mul g e) (ee : mul e e = one) (one_mul : ∀ a, mul one a = a)
    (start : G → Prop) (hs : ∀ w, start w → mul w w = e) : ∀ w, Made mul e start w → mul w w = e := by
  intro w hw
  induction hw with
  | base h => exact hs _ h
  | @fire a x _ _ hax iha ihx =>
      calc mul (mul a x) (mul a x) = mul (mul e (mul x a)) (mul a x) := by conv => lhs; arg 1; rw [hax]
        _ = mul e (mul x (mul (mul a a) x)) := by simp only [assoc]
        _ = mul e (mul x (mul e x)) := by rw [iha]
        _ = mul e (mul e (mul x x)) := by rw [← assoc x e x, ← ec x, assoc e x x]
        _ = mul e (mul e e) := by rw [ihx]
        _ = e := by rw [ee, ec, one_mul]

/-- **A word made by firing is never silent to everything.** It does not commute with its own first factor. So an i that
commutes with everything is never made by firing, from any start. -/
theorem made_by_firing_is_not_central (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (cancel : ∀ a b g, mul a g = mul b g → a = b) (one_mul : ∀ a, mul one a = a) (ec : ∀ g, mul e g = mul g e)
    (he : e ≠ one) (a x : G) (hax : mul a x = mul e (mul x a)) : mul a (mul a x) ≠ mul (mul a x) a := by
  intro h
  have k : mul a (mul a x) = mul e (mul (mul a x) a) := by
    calc mul a (mul a x) = mul a (mul e (mul x a)) := by conv => lhs; arg 2; rw [hax]
      _ = mul e (mul (mul a x) a) := by rw [← assoc a e, ← ec a, assoc e a, ← assoc a x a]
  rw [h] at k
  exact he (cancel _ _ (mul (mul a x) a) (by rw [one_mul]; exact k.symm))
end Words

/-! ## 2. On labels. `q` is a charge (step 23): q(u+v) = q u + q v + B u v. -/
section Labels
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
inductive Reach (start : V → Prop) : V → Prop
  | base {v : V} : start v → Reach start v
  | fire {a x : V} : Reach start a → Reach start x → B a x = true → Reach start (add a x)

/-- **Charge is never lost.** If every start item is charged, every meaning ever made is charged. -/
theorem every_made_meaning_is_charged (q : V → Bool) (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v))
    (start : V → Prop) (hs : ∀ v, start v → q v = true) : ∀ v, Reach add B start v → q v = true := by
  intro v hv
  induction hv with
  | base h => exact hs _ h
  | fire _ _ hax iha ihx => rw [hq, iha, ihx, hax]; rfl

/-- **The charge exists: it is the half of step 26f read on itself.** -/
theorem half_gives_charge (s : V → V → Bool) (sl : ∀ a b c, s (add a b) c = xor (s a c) (s b c))
    (sr : ∀ a b c, s c (add a b) = xor (s c a) (s c b)) (half : ∀ u v, xor (s u v) (s v u) = B u v) (u v : V) :
    s (add u v) (add u v) = xor (xor (s u u) (s v v)) (B u v) := by
  rw [sl, sr, sr, ← half u v]; cases s u u <;> cases s v v <;> cases s u v <;> cases s v u <;> rfl

/-- **Two silent charged items fuse to an uncharged one, which is never made.** Fusion (F7) reaches it; firing does not. -/
theorem silent_pair_fuses_uncharged (q : V → Bool) (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v))
    (u v : V) (hu : q u = true) (hv : q v = true) (h : B u v = false) : q (add u v) = false := by rw [hq, hu, hv, h]; rfl

/-- **"Neither" is never made**, from any start without it: a + x = 0 would need x = a, and nothing is other to itself. -/
theorem neither_is_never_made (zero : V) (cancel : ∀ a x, add a x = zero → x = a) (Bself : ∀ x, B x x = false)
    (start : V → Prop) (hs : ¬ start zero) : ¬ Reach add B start zero := by
  suffices ∀ v, Reach add B start v → v ≠ zero from fun h => this _ h rfl
  intro v hv
  induction hv with
  | base h => intro e; rw [e] at h; exact hs h
  | fire _ _ hax _ _ => intro e; rw [cancel _ _ e, Bself] at hax; cases hax
end Labels

/-! ## 3. The rule is the bracket. -/
/-- In any ring: for others the bracket a·x − x·a is twice the made word; for silent words it is nothing. Stated with
`neg`, `add` and the two facts used. -/
theorem firing_is_the_bracket {R : Type} (add mul : R → R → R) (neg : R → R) (zero : R)
    (nn : ∀ a, neg (neg a) = a) (an : ∀ a, add a (neg a) = zero) (a x : R) :
    (mul a x = neg (mul x a) → add (mul a x) (neg (mul x a)) = add (mul a x) (mul a x)) ∧
    (mul a x = mul x a → add (mul a x) (neg (mul x a)) = zero) :=
  ⟨fun h => by rw [← h], fun h => by rw [← h, an]⟩

/-! ## 4. The weights on one pair, from F2's minimal start (step 58). Each ordered comparison is performed once. -/
/-- **The rounds telescope.** A round adds only comparisons not performed before, so a count is its start plus twice the
present product of the other two. `p` is the product one round earlier. -/
theorem rounds_telescope (start p now : Nat) (h : p ≤ now) : (start + 2 * p) + 2 * (now - p) = start + 2 * now := by omega
/-- Counts of x (= of y) and of x + y, round by round, from one x and one y. -/
def counts : Nat → Nat × Nat
  | 0 => (1, 0)
  | n + 1 => (1 + 2 * ((counts n).1 * (counts n).2), 2 * ((counts n).1 * (counts n).1))
theorem matches_step_58 : (List.range 5).map counts = [(1, 0), (1, 2), (5, 2), (21, 50), (2101, 882)] := by decide
/-- **The lead reverses every round, for ever.** x + y leads x exactly after an odd number of rounds. So the present
counts alone tell whether the number of rounds is even or odd. -/
theorem lead_reverses_every_round : ∀ n, 1 ≤ (counts n).1 ∧
    ((counts n).2 < (counts n).1 → (counts (n + 1)).1 < (counts (n + 1)).2) ∧
    ((counts n).1 < (counts n).2 → (counts (n + 1)).2 < (counts (n + 1)).1) := by
  intro n
  have pos : 1 ≤ (counts n).1 := by cases n <;> simp [counts]
  refine ⟨pos, fun h => ?_, fun h => ?_⟩ <;> show _ < _ <;> simp only [counts]
  · have : (counts n).1 * ((counts n).2 + 1) ≤ (counts n).1 * (counts n).1 := Nat.mul_le_mul_left _ h
    rw [Nat.mul_add, Nat.mul_one] at this; omega
  · have : (counts n).1 * (counts n).1 ≤ (counts n).1 * (counts n).2 := Nat.mul_le_mul_left _ (Nat.le_of_lt h)
    omega
theorem two_beat : ∀ n, ((counts (2 * n)).2 < (counts (2 * n)).1) ∧ ((counts (2 * n + 1)).1 < (counts (2 * n + 1)).2)
  | 0 => by decide
  | n + 1 => by
      have h1 := (two_beat n).2
      have h2 := (lead_reverses_every_round (2 * n + 1)).2.2 h1
      have h3 := (lead_reverses_every_round (2 * n + 2)).2.1 h2
      exact ⟨h2, h3⟩
end WhatFiringMakes
#print axioms WhatFiringMakes.every_made_word_squares_to_the_sign
#print axioms WhatFiringMakes.made_by_firing_is_not_central
#print axioms WhatFiringMakes.every_made_meaning_is_charged
#print axioms WhatFiringMakes.half_gives_charge
#print axioms WhatFiringMakes.silent_pair_fuses_uncharged
#print axioms WhatFiringMakes.neither_is_never_made
#print axioms WhatFiringMakes.firing_is_the_bracket
#print axioms WhatFiringMakes.rounds_telescope
#print axioms WhatFiringMakes.matches_step_58
#print axioms WhatFiringMakes.lead_reverses_every_round
#print axioms WhatFiringMakes.two_beat
