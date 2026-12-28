/-! # Levels: Ellis's "coherent higher level" is Obelisk's recovery test
Agent-written, Dec 26, 2026, for the Ellis comparison. Lean 4.15.0 core, no Mathlib.

Ellis (arXiv:1108.5261, section 3, Diagram 1): "A coherent higher level dynamics T emerges from the lower
level action t if the same higher level action T results for all lower level states i that correspond to the
same higher level state I". Here `t : X → X` is the lower-level action, `lev : X → Y` sends a lower-level
state to its higher-level state, and an equivalence class is a fibre of `lev`. -/
set_option autoImplicit false
namespace Levels
universe u v w

/-- the question `q` is recoverable from the record `r`: constant on each fibre of `r` -/
def Recovers {X : Type u} {Y : Type v} {Z : Type w} (r : X → Y) (q : X → Z) : Prop :=
  ∀ x x', r x = r x' → q x = q x'

/-- Ellis's condition, stated as he does: the next higher state is recoverable from the present one -/
def Coherent {X : Type u} {Y : Type v} (lev : X → Y) (t : X → X) : Prop :=
  Recovers lev (fun x => lev (t x))

/-- **1. A higher-level law exists exactly when the next level-state is recoverable from this one.** -/
theorem coherent_iff_law {X : Type u} {Y : Type v} (lev : X → Y) (t : X → X) :
    Coherent lev t ↔ ∃ T : Y → Y, ∀ x, lev (t x) = T (lev x) := by
  constructor
  · intro h
    classical
    refine ⟨fun y => if e : ∃ x, lev x = y then lev (t e.choose) else y, fun x => ?_⟩
    have e : ∃ x', lev x' = lev x := ⟨x, rfl⟩
    show lev (t x) = if e : ∃ x', lev x' = lev x then lev (t e.choose) else lev x
    rw [dif_pos e]
    exact h x e.choose e.choose_spec.symm
  · rintro ⟨T, hT⟩ x x' e
    show lev (t x) = lev (t x')
    rw [hT, hT, e]

/-- **2. Causal effect in Ellis's Definition 1 (arXiv:1212.2275), for a many-to-one level.**
Setting the level to `y` can be realised by any lower state in the class. The result on `q` is "reliable" exactly
when it does not depend on which one, and "a change" when two settings give two results. -/
def Effect {X : Type u} {Y : Type v} {Z : Type w} (lev : X → Y) (q : X → Z) : Prop :=
  Recovers lev q ∧ ∃ x x', q x ≠ q x'
theorem effect_iff {X : Type u} {Y : Type v} {Z : Type w} (lev : X → Y) (q : X → Z) :
    Effect lev q ↔ Recovers lev q ∧ ∃ x x', lev x ≠ lev x' ∧ q x ≠ q x' := by
  constructor
  · rintro ⟨h, x, x', d⟩; exact ⟨h, x, x', fun e => d (h x x' e), d⟩
  · rintro ⟨h, x, x', _, d⟩; exact ⟨h, x, x', d⟩
/-- the lower level always has that effect too, so Definition 1 never excludes it -/
theorem lower_level_has_it_too {X : Type u} {Y : Type v} {Z : Type w} (lev : X → Y) (q : X → Z)
    (h : Effect lev q) : Effect (fun x : X => x) q :=
  ⟨fun _ _ e => congrArg q e, h.2⟩

/-- **3. A context fixed by the lower state is absorbed.** The lower law may depend on a higher-level context `c`.
If the context is a function of the lower state, one closed lower law does the same. -/
theorem context_absorbed {X : Type u} {C : Type v} (t : C → X → X) (ctx : X → C) :
    ∃ t' : X → X, ∀ x, t (ctx x) x = t' x := ⟨fun x => t (ctx x) x, fun _ => rfl⟩
/-- **3b.** If the context really matters and is not fixed below, no closed lower law does. It is an extra datum. -/
theorem context_supplied {X : Type u} {C : Type v} (t : C → X → X) (c c' : C) (x : X) (h : t c x ≠ t c' x) :
    ¬ ∃ t' : X → X, ∀ c x, t c x = t' x := by
  rintro ⟨t', ht⟩; exact h ((ht c x).trans (ht c' x).symm)

/-- `t` done `n` times -/
def iter {X : Type u} (t : X → X) : Nat → X → X
  | 0, x => x
  | n + 1, x => iter t n (t x)
theorem iter_level {X : Type u} {Y : Type v} (lev : X → Y) (t : X → X) (T : Y → Y)
    (h : ∀ x, lev (t x) = T (lev x)) : ∀ n x, lev (iter t n x) = iter T n (lev x)
  | 0, _ => rfl
  | n + 1, x => by
      show lev (iter t n (t x)) = iter T n (T (lev x))
      rw [iter_level lev t T h n (t x), h]

/-- **4. No arrow at a coherent level of an undoable law.** If the lower law returns after `n + 1` steps (every
undoable law on finitely many states does, for some `n`), so does the higher law, and it merges no two states. -/
theorem level_returns {X : Type u} {Y : Type v} (lev : X → Y) (t : X → X) (T : Y → Y)
    (h : ∀ x, lev (t x) = T (lev x)) (n : Nat) (ret : ∀ x, iter t (n + 1) x = x) :
    ∀ x, iter T (n + 1) (lev x) = lev x := by
  intro x; rw [← iter_level lev t T h, ret]
theorem level_merges_nothing {X : Type u} {Y : Type v} (lev : X → Y) (t : X → X) (T : Y → Y)
    (h : ∀ x, lev (t x) = T (lev x)) (n : Nat) (ret : ∀ x, iter t (n + 1) x = x) :
    ∀ x x', T (lev x) = T (lev x') → lev x = lev x' := by
  intro x x' e
  have a := level_returns lev t T h n ret x
  have b := level_returns lev t T h n ret x'
  rw [← a, ← b]
  show iter T n (T (lev x)) = iter T n (T (lev x'))
  rw [e]

/-- **4b. With infinitely many states an arrow can appear.** Shift a two-way infinite row of bits (undoable) and
look only at places 0, 1, 2, ...: the level is coherent, and its law forgets a bit each step. -/
def shift (x : Int → Bool) : Int → Bool := fun i => x (i + 1)
def unshift (x : Int → Bool) : Int → Bool := fun i => x (i - 1)
def half (x : Int → Bool) : Nat → Bool := fun n => x (Int.ofNat n)
def halfShift (y : Nat → Bool) : Nat → Bool := fun n => y (n + 1)
theorem shift_undoable : (∀ x, unshift (shift x) = x) ∧ (∀ x, shift (unshift x) = x) := by
  constructor <;> intro x <;> funext i
  · show x (i - 1 + 1) = x i; rw [Int.sub_add_cancel]
  · show x (i + 1 - 1) = x i; rw [Int.add_sub_cancel]
theorem half_coherent : ∀ x, half (shift x) = halfShift (half x) := fun _ => rfl
theorem half_forgets : ∃ y y' : Nat → Bool, y ≠ y' ∧ halfShift y = halfShift y' := by
  refine ⟨fun n => n == 0, fun _ => false, ?_, ?_⟩
  · intro e; exact absurd (congrFun e 0) (by decide)
  · funext n; show (n + 1 == 0) = false; rfl

/-! ## 5. The coarsest coherent level that still answers a question is Obelisk's memory (F21). -/
section Memory
variable {A : Type w} {X : Type u} {Z : Type v} (act : A → X → X) (q : X → Z)
/-- a word of acts, first act first -/
def doAll : List A → X → X
  | [], x => x
  | a :: as, x => doAll as (act a x)
/-- the row of futures of `x`: the answer to `q` after every word of acts -/
def futures (x : X) : List A → Z := fun h => q (doAll act h x)
theorem memory_answers : Recovers (futures act q) q := fun _ _ e => congrFun e []
theorem memory_coherent (a : A) : Coherent (futures act q) (act a) := by
  intro x x' e; funext h; exact congrFun e (a :: h)
/-- any level that is coherent for every act and answers `q` already holds the memory -/
theorem memory_is_coarsest {Y : Type v} (lev : X → Y) (co : ∀ a, Coherent lev (act a)) (ans : Recovers lev q) :
    Recovers lev (futures act q) := by
  intro x x' e; funext h
  induction h generalizing x x' with
  | nil => exact ans x x' e
  | cons a as ih => exact ih (act a x) (act a x') (co a x x' e)
end Memory

/-! ## 6. In Obelisk's words: which questions are levels for which actors. -/
section Questions
variable {V : Type u} (add : V → V → V) (B : V → V → Bool)
/-- the turn of `x` by the actor `a` (step 3) -/
def turn (a x : V) : V := if B x a then add x a else x
theorem reads_after_turn (lin : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (a x w : V) :
    B (turn add B a x) w = xor (B x w) (B x a && B a w) := by
  unfold turn
  cases h : B x a
  · simp
  · simp [lin]
/-- **6a. One question `w` is a coherent level for the turns by `a` exactly when `a` is silent to `w`.** Any size. -/
theorem question_level_iff (lin : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (sym : ∀ x y, B x y = B y x)
    (self : ∀ x, B x x = false) (zero : V) (hz : ∀ w, B zero w = false) (a w : V) :
    Coherent (fun x => B x w) (turn add B a) ↔ B a w = false := by
  constructor
  · intro h
    have e := h w zero (by show B w w = B zero w; rw [self, hz])
    simp only [reads_after_turn add B lin, self, hz] at e
    rw [sym w a] at e
    cases hb : B a w
    · rfl
    · rw [hb] at e; exact absurd e (by decide)
  · intro ha x x' e
    show B (turn add B a x) w = B (turn add B a x') w
    rw [reads_after_turn add B lin, reads_after_turn add B lin, ha]
    simpa using e
/-- **6b. A set of questions `S` is a coherent level for `a` if `a` is silent to all of `S`, or `a` is one of them.** -/
theorem questions_level (lin : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (S : V → Prop) (a : V)
    (h : (∀ w, S w → B a w = false) ∨ S a) :
    ∀ x x', (∀ w, S w → B x w = B x' w) → ∀ w, S w → B (turn add B a x) w = B (turn add B a x') w := by
  intro x x' e w hw
  rw [reads_after_turn add B lin, reads_after_turn add B lin, e w hw]
  cases h with
  | inl s => rw [s w hw]; simp
  | inr s => rw [e a s]
end Questions

/-! ## 7. Averaging fails to commute in the bare run (steps 58 and 73). `now` and `old` are the counts of the three
meanings now and one round before, as in `StartFixesWeights.lean`. -/
structure St where
  x : Nat
  y : Nat
  z : Nat
  ox : Nat
  oy : Nat
  oz : Nat
deriving DecidableEq
def step (s : St) : St :=
  { x := s.x + 2 * (s.y * s.z - s.oy * s.oz), y := s.y + 2 * (s.x * s.z - s.ox * s.oz),
    z := s.z + 2 * (s.x * s.y - s.ox * s.oy), ox := s.x, oy := s.y, oz := s.z }
def counts (s : St) : Nat × Nat × Nat := (s.x, s.y, s.z)
/-- **7a.** The counts by meaning are not a coherent level: (1,1,2) as a start goes to (5,5,4); (1,1,2) reached from
the start (1,1,0) goes to (5,5,2). -/
theorem counts_not_coherent : ¬ Coherent counts step := by
  intro h
  exact absurd (h ⟨1, 1, 2, 0, 0, 0⟩ ⟨1, 1, 2, 1, 1, 0⟩ rfl) (by decide)
/-- **7b.** Counts together with the start are a coherent level: next = start + 2 × products of the present counts. -/
def startOf (s : St) : Int × Int × Int :=
  ((s.x : Int) - 2 * (s.oy * s.oz), (s.y : Int) - 2 * (s.ox * s.oz), (s.z : Int) - 2 * (s.ox * s.oy))
def nextCounts (st : Int × Int × Int) (c : Int × Int × Int) : Int × Int × Int :=
  (st.1 + 2 * (c.2.1 * c.2.2), st.2.1 + 2 * (c.1 * c.2.2), st.2.2 + 2 * (c.1 * c.2.1))
theorem start_and_counts_coherent (s : St) (hx : s.ox ≤ s.x) (hy : s.oy ≤ s.y) (hz : s.oz ≤ s.z) :
    startOf (step s) = startOf s ∧
    (((step s).x : Int), ((step s).y : Int), ((step s).z : Int)) = nextCounts (startOf s) (s.x, s.y, s.z) := by
  have key : ∀ a b c d : Nat, c ≤ a → d ≤ b → ((a * b - c * d : Nat) : Int) = (a : Int) * b - (c : Int) * d := by
    intro a b c d h1 h2
    rw [Int.ofNat_sub (Nat.mul_le_mul h1 h2)]; simp
  have k1 := key s.y s.z s.oy s.oz hy hz
  have k2 := key s.x s.z s.ox s.oz hx hz
  have k3 := key s.x s.y s.ox s.oy hx hy
  constructor
  · simp only [startOf, step, Int.ofNat_add, Int.ofNat_mul, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rw [k1]; simp; omega
    · rw [k2]; simp; omega
    · rw [k3]; simp; omega
  · simp only [startOf, step, nextCounts, Int.ofNat_add, Int.ofNat_mul, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rw [k1]; simp; omega
    · rw [k2]; simp; omega
    · rw [k3]; simp; omega
/-- **7c.** Shares are not a coherent level either: (1,1,0) and (2,2,0) have the same shares, and the next shares of
the third meaning are 2/4 and 8/12. -/
theorem shares_not_coherent :
    counts (step ⟨1, 1, 0, 0, 0, 0⟩) = (1, 1, 2) ∧ counts (step ⟨2, 2, 0, 0, 0, 0⟩) = (2, 2, 8) ∧
    2 * 12 ≠ 8 * 4 := by decide
end Levels
#print axioms Levels.coherent_iff_law
#print axioms Levels.effect_iff
#print axioms Levels.context_absorbed
#print axioms Levels.context_supplied
#print axioms Levels.level_merges_nothing
#print axioms Levels.shift_undoable
#print axioms Levels.half_forgets
#print axioms Levels.memory_coherent
#print axioms Levels.memory_is_coarsest
#print axioms Levels.question_level_iff
#print axioms Levels.questions_level
#print axioms Levels.counts_not_coherent
#print axioms Levels.start_and_counts_coherent
#print axioms Levels.shares_not_coherent
