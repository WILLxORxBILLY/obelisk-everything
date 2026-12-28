import ForceDictionary

/-! What can be inferred when execution or selection is left open?
All machines, records and observations below are variables. No machine is adopted.
`Reusable`, `apply` and `Machine` come from the .obl checker. -/
open ObeliskFundamental
namespace Execution
variable {X R A Y : Type} (m : Machine X A) (r : X → R)

/-- Restriction is a mathematical comparison of possible admissions. It leaves
the conditional operation untouched, including its value at uncalled arguments. -/
def restrictTo (p : X → A → Bool) : Machine X A :=
  ⟨fun x a => m.enabled x a && p x a, m.step⟩

/-- With a fixed reusable alphabet of operations, exactly the effective permission
masks constant on each record fibre keep reuse. Entries outside the alphabet do
not matter. The same action label is supplied on both sides. -/
theorem permission_iff (reuse : Reusable m r id) (p : X → A → Bool) :
    Reusable (restrictTo m p) r id ↔
    ∀ x y a, r x = r y → m.enabled x a = true → p x a = p y a := by
  constructor
  · intro h x y a e yes
    have eq := (h x y a a e rfl).1
    have yyes := ((reuse x y a a e rfl).1).symm.trans yes
    simpa [restrictTo, yes, yyes] using eq
  · intro h x y a b e same
    change a = b at same
    subst b
    obtain ⟨he, ht⟩ := reuse x y a a e rfl
    cases hx : m.enabled x a with
    | false =>
      have hy := he.symm.trans hx
      simp [restrictTo, Machine.apply, hx, hy, e]
    | true =>
      have hy := he.symm.trans hx
      have hp := h x y a e hx
      cases hy' : p y a with
      | false => simp [restrictTo, Machine.apply, hx, hy, hp, hy', e]
      | true => simpa [restrictTo, Machine.apply, hx, hy, hp, hy'] using ht

/-- Two compatible admissions at any untested, available record-action pair.
The trace of prior calls may include refusals. Their flags AND outcomes agree. -/
theorem fresh_permission [DecidableEq R] [DecidableEq A] (reuse : Reusable m r id)
    (tested : R → A → Prop) (x : X) (a : A) (avail : m.enabled x a = true)
    (fresh : ¬ tested (r x) a) :
    ∃ m' : Machine X A, m'.step = m.step ∧ Reusable m' r id ∧
      (∀ y b, tested (r y) b →
        m'.enabled y b = m.enabled y b ∧ m'.apply y b = m.apply y b) ∧
      m'.enabled x a = false := by
  let mask := fun (y : X) (b : A) => !decide (r y = r x ∧ b = a)
  refine ⟨restrictTo m mask, rfl, (permission_iff m r reuse mask).2 ?_, ?_, ?_⟩
  · intro y z b e _
    simp [mask, e]
  · intro y b h
    have diff : ¬ (r y = r x ∧ b = a) := by
      rintro ⟨hr, rfl⟩
      exact fresh (hr ▸ h)
    have hy : mask y b = true := by unfold mask; rw [decide_eq_false diff]; rfl
    simp [restrictTo, hy, Machine.apply]
  · simp [restrictTo, mask, avail]

/- A past observation of an actual choice constrains that choice at its
record on every subsequent request to the same deterministic selector.
Use the empty relation when no such choices are known. -/
variable (past : R → A → Prop)
def Valid (f : R → A) : Prop :=
  (∀ x, m.enabled x (f (r x)) = true) ∧ (∀ z a, past z a → f z = a)

def Common (z : R) (a : A) : Prop :=
  (∀ x, r x = z → m.enabled x a = true) ∧ (∀ b, past z b → a = b)

variable [DecidableEq R] {f : R → A}

/-- Exact range over all deterministic selectors consistent with prior calls.
One valid completion rules out vacuity. No independent priorities, fairness or
further constraints on the whole function are presumed. -/
theorem possible_iff (base : Valid m r past f) (z : R) (a : A) :
    (∃ g, Valid m r past g ∧ g z = a) ↔ Common m r past z a := by
  constructor
  · rintro ⟨g, hg, rfl⟩
    exact ⟨fun x hx => hx ▸ hg.1 x, hg.2 z⟩
  · intro h
    refine ⟨fun t => if t = z then a else f t, ⟨?_, ?_⟩, by simp⟩
    · intro x
      dsimp only
      split
      · exact h.1 x ‹_›
      · exact base.1 x
    · intro t b hb
      dsimp only
      split
      · subst t; exact h.2 b hb
      · exact base.2 t b hb

/-- Includes hidden cases as well as different selectors. Take q x a = a for
the chosen action, or q x a = view (m.apply x a) for its observable result. -/
theorem forced_iff (base : Valid m r past f) (z : R) (attained : ∃ x, r x = z)
    (q : X → A → Y) (v : Y) :
    ((∃ x g, r x = z ∧ Valid m r past g ∧ q x (g z) = v) ∧
      ∀ x g, r x = z → Valid m r past g → q x (g z) = v) ↔
    ∀ x a, r x = z → Common m r past z a → q x a = v := by
  constructor
  · intro h x a hx ha
    obtain ⟨g, hg, rfl⟩ := (possible_iff m r past base z a).2 ha
    exact h.2 x g hx hg
  · intro h
    obtain ⟨x, hx⟩ := attained
    have all : ∀ y g, r y = z → Valid m r past g → q y (g z) = v :=
      fun y g hy hg => h y (g z) hy ((possible_iff m r past base z (g z)).1 ⟨g, hg, rfl⟩)
    exact ⟨⟨x, f, hx, base, all x f hx base⟩, all⟩

/-- n counts supplied invocations. This defines no clock or duty to act. -/
def after (g : R → A) (x : X) : Nat → X
  | 0 => x
  | n+1 => let y := after g x n; m.apply y (g (r y))

/-- An all-length test on ONE compatible run. For every compatible fixed
selector to give the same record sequence, it is necessary and sufficient
that every common choice at each record visited by the reference run agree
on the next record. Even an earlier visit to the same record is covered. -/
theorem all_lengths_iff (base : Valid m r past f) (reuse : Reusable m r id) (x : X) :
    (∀ g, Valid m r past g → ∀ n, r (after m r g x n) = r (after m r f x n)) ↔
    ∀ n a, Common m r past (r (after m r f x n)) a →
      r (m.apply (after m r f x n) a) = r (after m r f x (n+1)) := by
  constructor
  · intro h n a ha
    obtain ⟨g, hg, eq⟩ := (possible_iff m r past base _ a).2 ha
    have prev := h g hg n
    have nxt := h g hg (n+1)
    simp only [after, prev, eq] at nxt
    exact ((reuse _ _ a a prev rfl).2).symm.trans nxt
  · intro h g hg n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [after, ih]
      refine ((reuse _ _ _ _ ih rfl).2).trans ?_
      exact h n _ ((possible_iff m r past base _ _).1 ⟨g, hg, rfl⟩)

end Execution
#print axioms Execution.permission_iff
#print axioms Execution.fresh_permission
#print axioms Execution.possible_iff
#print axioms Execution.forced_iff
#print axioms Execution.all_lengths_iff
