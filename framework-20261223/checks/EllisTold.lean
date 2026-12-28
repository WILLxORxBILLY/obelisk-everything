import Mathlib
/-! # How many steps can a view see? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
A thing is how it was made (decision 2). A world at depth n holds every thing made in at most n rounds: in a round every other pair fires, both ways round (steps 51 to 54). A view is any function f on things. A depth is told when the next round gives an answer that was not there. A step that no view tells is no step (F22). -/
namespace Told
inductive D (ι : Type*) | start (i : ι) | fire (u v : D ι)
variable {ι A : Type*}
/-- the world at depth n; o = which two things are other -/
def W (o : D ι → D ι → Prop) : ℕ → Set (D ι)
  | 0 => Set.range D.start
  | n + 1 => W o n ∪ {t | ∃ u ∈ W o n, ∃ v ∈ W o n, o u v ∧ t = D.fire u v}
def told (o : D ι → D ι → Prop) (f : D ι → A) (n : ℕ) : Prop := ¬ (f '' W o (n + 1) ⊆ f '' W o n)
theorem grows (o : D ι → D ι → Prop) {m n : ℕ} (h : m ≤ n) : W o m ⊆ W o n := by
  induction h with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans Set.subset_union_left
/-- **1. A view that answers everything alike sees no step.** -/
theorem no_reading_no_step (o : D ι → D ι → Prop) (a : A) (n : ℕ) (i : ι) : ¬ told o (fun _ => a) n := by
  intro h; apply h; rintro _ ⟨_, _, rfl⟩
  exact ⟨D.start i, grows o (Nat.zero_le n) ⟨i, rfl⟩, rfl⟩
/-- **2. A view with N answers sees at most N steps, ever.** Any view, any start, any law of this kind. -/
theorem finite_view_finite_steps [Finite A] (o : D ι → D ι → Prop) (f : D ι → A) : Finite {n // told o f n} ∧ Nat.card {n // told o f n} ≤ Nat.card A := by
  have h : ∀ n : {n // told o f n}, ∃ a, a ∈ f '' W o (n.1 + 1) ∧ a ∉ f '' W o n.1 := fun n => Set.not_subset.mp n.2
  choose g hg using h
  have inj : Function.Injective g := by
    intro m n e
    rcases lt_trichotomy m.1 n.1 with l | l | l
    · exact absurd (Set.image_mono (grows o l) (e ▸ (hg m).1)) (hg n).2
    · exact Subtype.ext l
    · exact absurd (Set.image_mono (grows o l) (e ▸ (hg n).1)) (hg m).2
  exact ⟨Finite.of_injective g inj, Nat.card_le_card_of_injective g inj⟩
/-! ## Views that last: the answer on a made thing, and whether two things fire, are read off from the answers on the makers. -/
def next (p : A → A → Prop) (c : A → A → A) (S : Set A) : Set A := S ∪ {a | ∃ u ∈ S, ∃ v ∈ S, p u v ∧ a = c u v}
theorem world_of_answers (o : D ι → D ι → Prop) (f : D ι → A) (p : A → A → Prop) (c : A → A → A) (hp : ∀ u v, o u v ↔ p (f u) (f v)) (hc : ∀ u v, f (.fire u v) = c (f u) (f v)) (n : ℕ) :
    f '' W o (n + 1) = next p c (f '' W o n) := by
  ext a; constructor
  · rintro ⟨t, ht | ⟨u, hu, v, hv, h, rfl⟩, rfl⟩
    · exact Or.inl ⟨t, ht, rfl⟩
    · exact Or.inr ⟨f u, ⟨u, hu, rfl⟩, f v, ⟨v, hv, rfl⟩, (hp u v).mp h, hc u v⟩
  · rintro (⟨t, ht, rfl⟩ | ⟨_, ⟨u, hu, rfl⟩, _, ⟨v, hv, rfl⟩, h, rfl⟩)
    · exact ⟨t, Or.inl ht, rfl⟩
    · exact ⟨.fire u v, Or.inr ⟨u, hu, v, hv, (hp u v).mpr h, rfl⟩, hc u v⟩
/-- **3. Once a lasting view misses a step, it never sees one again.** -/
theorem once_missed_never_again (o : D ι → D ι → Prop) (f : D ι → A) (p : A → A → Prop) (c : A → A → A) (hp : ∀ u v, o u v ↔ p (f u) (f v)) (hc : ∀ u v, f (.fire u v) = c (f u) (f v)) (n : ℕ) (h : ¬ told o f n) :
    ∀ k, ¬ told o f (n + k) := by
  have e : ∀ m, ¬ told o f m → f '' W o (m + 1) = f '' W o m := fun m hm => (not_not.mp hm).antisymm (Set.image_mono (grows o m.le_succ))
  intro k; induction k with
  | zero => exact h
  | succ k ih =>
    intro t; apply t
    rw [show n + (k + 1) = (n + k) + 1 by ring, world_of_answers o f p c hp hc (n + k + 1), e _ ih, ← world_of_answers o f p c hp hc (n + k), e _ ih]
/-! ## One pair, x and j -/
inductive S | x | j
/-- how many x and how many j -/
def cx : D S → ℤ | .start .x => 1 | .start .j => 0 | .fire u v => cx u + cx v
def cj : D S → ℤ | .start .x => 0 | .start .j => 1 | .fire u v => cj u + cj v
/-- other: the bracket is odd (F8 on one pair) -/
def oth (u v : D S) : Prop := Odd (cx u * cj v - cj u * cx v)
/-- **4. Counts see a step at every depth.** At depth n + 1 the count (n + 1, 1) is new. -/
theorem counts_see_every_step (n : ℕ) : told oth (fun t => (cx t, cj t)) n := by
  have pos : ∀ n, ∀ t ∈ W oth n, 0 ≤ cx t ∧ 0 ≤ cj t := by
    intro n; induction n with
    | zero => rintro _ ⟨i, rfl⟩; cases i <;> simp [cx, cj]
    | succ n ih => rintro t (h | ⟨u, hu, v, hv, _, rfl⟩)
                   · exact ih t h
                   · have a := ih u hu; have b := ih v hv; simp only [cx, cj]; omega
  have none : ∀ n, ∀ t ∈ W oth n, cj t = 0 → cx t = 1 := by
    intro n; induction n with
    | zero => rintro _ ⟨i, rfl⟩; cases i <;> simp [cx, cj]
    | succ n ih => rintro t (h | ⟨u, hu, v, hv, o, rfl⟩) e
                   · exact ih t h e
                   · have a := pos n u hu; have b := pos n v hv; simp only [cj] at e
                     have eu : cj u = 0 := by omega
                     have ev : cj v = 0 := by omega
                     unfold oth at o; rw [eu, ev] at o; norm_num at o
  have one : ∀ n : ℕ, ∀ t ∈ W oth n, cj t = 1 → cx t ≤ n := by
    intro n; induction n with
    | zero => rintro _ ⟨i, rfl⟩; cases i <;> simp [cx, cj]
    | succ n ih => rintro t (h | ⟨u, hu, v, hv, _, rfl⟩) e
                   · have := ih t h e; push_cast; omega
                   · have a := pos n u hu; have b := pos n v hv; simp only [cj] at e
                     rcases (by omega : (cj u = 0 ∧ cj v = 1) ∨ (cj u = 1 ∧ cj v = 0)) with ⟨h0, h1⟩ | ⟨h1, h0⟩
                     · have := none n u hu h0; have := ih v hv h1; simp only [cx]; push_cast; omega
                     · have := none n v hv h0; have := ih u hu h1; simp only [cx]; push_cast; omega
  have there : ∀ n : ℕ, ∃ t ∈ W oth n, cx t = n ∧ cj t = 1 := by
    intro n; induction n with
    | zero => exact ⟨.start .j, ⟨.j, rfl⟩, rfl, rfl⟩
    | succ n ih => obtain ⟨t, ht, h1, h2⟩ := ih
                   refine ⟨.fire t (.start .x), Or.inr ⟨t, ht, .start .x, grows oth (Nat.zero_le n) ⟨.x, rfl⟩, ?_, rfl⟩, ?_, ?_⟩
                   · unfold oth; rw [h2]; simp [cx, cj]
                   · simp only [cx]; push_cast; rw [h1]
                   · simp only [cj]; rw [h2]; rfl
  intro sub
  obtain ⟨t, ht, h1, h2⟩ := there (n + 1)
  obtain ⟨u, hu, e⟩ := sub ⟨t, ht, rfl⟩
  simp only [Prod.mk.injEq] at e
  have := one n u hu (by rw [e.2, h2]); rw [e.1, h1] at this; push_cast at this; omega
/-! ## Every firing by itself -/
def size : D ι → ℕ | .start _ => 0 | .fire u v => size u + size v + 1
def Made (o : D ι → D ι → Prop) : D ι → Prop | .start _ => True | .fire u v => Made o u ∧ Made o v ∧ o u v
/-- **5. If every firing is a step, the view reads everything.** A stage is any set of made things that holds the start and the makers of all it holds. Suppose that at every stage, each firing of something new gives an answer that was not there. Then no two things have one answer. In particular [u, v] and [v, u] have two. -/
theorem every_firing_told (o : D ι → D ι → Prop) (f : D ι → A) (starts : ∀ i j, f (.start i) = f (.start j) → i = j)
    (every : ∀ St : Set (D ι), (∀ i, D.start i ∈ St) → (∀ t ∈ St, Made o t) → (∀ u v, D.fire u v ∈ St → u ∈ St ∧ v ∈ St) → ∀ u ∈ St, ∀ v ∈ St, o u v → D.fire u v ∉ St → f (.fire u v) ∉ f '' St) :
    ∀ s t, Made o s → Made o t → f s = f t → s = t := by
  have key : ∀ s t, Made o s → Made o t → size s ≤ size t → f s = f t → s = t := by
    intro s t hs ht le e
    by_contra ne
    cases t with
    | start j => cases s with
      | start i => exact ne (by rw [starts i j e])
      | fire a b => simp [size] at le
    | fire u v =>
      refine every {w | Made o w ∧ size w ≤ size (D.fire u v) ∧ w ≠ D.fire u v} (fun i => ⟨trivial, by simp [size], by simp⟩) (fun t h => h.1) ?_ u ⟨ht.1, by simp only [size]; omega, ?_⟩ v ⟨ht.2.1, by simp only [size]; omega, ?_⟩ ht.2.2 (fun h => h.2.2 rfl) ⟨s, ⟨hs, le, ne⟩, e⟩
      · rintro a b ⟨m, l, _⟩; simp only [size] at l
        exact ⟨⟨m.1, by simp only [size]; omega, fun h => by have := congrArg size h; simp only [size] at this; omega⟩, ⟨m.2.1, by simp only [size]; omega, fun h => by have := congrArg size h; simp only [size] at this; omega⟩⟩
      · intro h; have := congrArg size h; simp only [size] at this; omega
      · intro h; have := congrArg size h; simp only [size] at this; omega
  intro s t hs ht e
  rcases le_total (size s) (size t) with l | l
  · exact key s t hs ht l e
  · exact (key t s ht hs l e.symm).symm
/-! ## How many steps on one pair, exactly -/
/-- one round on a finite list of answers -/
def nextB [Fintype A] [DecidableEq A] (p : A → A → Bool) (c : A → A → A) (T : A → Bool) : A → Bool := fun a => T a || decide (∃ u v, T u = true ∧ T v = true ∧ p u v = true ∧ a = c u v)
theorem answers [Fintype A] [DecidableEq A] (o : D ι → D ι → Prop) (f : D ι → A) (p : A → A → Bool) (c : A → A → A) (hp : ∀ u v, o u v ↔ p (f u) (f v) = true) (hc : ∀ u v, f (.fire u v) = c (f u) (f v))
    (T : A → Bool) (h0 : f '' W o 0 = {a | T a = true}) (n : ℕ) : f '' W o n = {a | (nextB p c)^[n] T a = true} := by
  induction n with
  | zero => exact h0
  | succ n ih =>
    rw [world_of_answers o f (fun a b => p a b = true) c hp hc n, ih, Function.iterate_succ_apply']
    ext a; simp only [next, nextB, Set.mem_union, Set.mem_setOf_eq, Bool.or_eq_true, decide_eq_true_eq]
    constructor
    · rintro (h | ⟨u, hu, v, hv, h, e⟩)
      · exact Or.inl h
      · exact Or.inr ⟨u, v, hu, hv, h, e⟩
    · rintro (h | ⟨u, v, hu, hv, h, e⟩)
      · exact Or.inl h
      · exact Or.inr ⟨u, hu, v, hv, h, e⟩
/-- the meaning by twos: is x in it, is j in it -/
def mean : D S → Bool × Bool | .start .x => (true, false) | .start .j => (false, true) | .fire u v => (xor (mean u).1 (mean v).1, xor (mean u).2 (mean v).2)
def pm (a b : Bool × Bool) : Bool := xor (a.1 && b.2) (a.2 && b.1)
/-- this is `oth`, the law of theorem 4 -/
theorem same_law (u v : D S) : oth u v ↔ pm (mean u) (mean v) = true := by
  have h : ∀ t : D S, ((mean t).1 = true ↔ Odd (cx t)) ∧ ((mean t).2 = true ↔ Odd (cj t)) := by
    intro t; induction t with
    | start i => cases i <;> simp [mean, cx, cj]
    | fire a b ia ib => simp only [mean, cx, cj, Int.odd_add, ← ia.1, ← ia.2, ← Int.not_odd_iff_even, ← ib.1, ← ib.2]
                        constructor <;> (cases (mean a).1 <;> cases (mean b).1 <;> cases (mean a).2 <;> cases (mean b).2 <;> simp)
  unfold oth pm; rw [Int.odd_sub, Int.odd_mul, ← Int.not_odd_iff_even, Int.odd_mul, ← (h u).1, ← (h u).2, ← (h v).1, ← (h v).2]
  cases (mean u).1 <;> cases (mean v).1 <;> cases (mean u).2 <;> cases (mean v).2 <;> simp
/-- a signed word: minus?, x?, z? -/
abbrev G := Bool × Bool × Bool
def mul (a b : G) : G := (xor (xor a.1 b.1) (a.2.2 && b.2.1), xor a.2.1 b.2.1, xor a.2.2 b.2.2)
def word : D S → G | .start .x => (false, true, false) | .start .j => (false, false, true) | .fire u v => mul (word u) (word v)
theorem word_mean : ∀ t, (word t).2 = mean t := by
  intro t; induction t with
  | start i => cases i <;> rfl
  | fire a b ia ib => simp only [word, mean, mul, ← ia, ← ib]
/-- **6. Which meanings are there: exactly one step is seen.** -/
theorem meanings_see_one (n : ℕ) : told oth mean n ↔ n = 0 := by
  have a := answers oth mean pm (fun a b => (xor a.1 b.1, xor a.2 b.2)) same_law (fun _ _ => rfl) (fun a => decide (a = (true, false) ∨ a = (false, true)))
    (by ext a; constructor
        · rintro ⟨_, ⟨i, rfl⟩, rfl⟩; cases i <;> simp [mean]
        · intro h; simp only [Set.mem_setOf_eq, decide_eq_true_eq] at h; rcases h with rfl | rfl
          · exact ⟨_, ⟨.x, rfl⟩, rfl⟩
          · exact ⟨_, ⟨.j, rfl⟩, rfl⟩)
  have stop : ¬ told oth mean 1 := by unfold told; rw [a, a, not_not]; intro b; revert b; simp only [Set.mem_setOf_eq]; decide
  have go : told oth mean 0 := by unfold told; rw [a, a]; intro h; exact absurd (@h (true, true) (by simp only [Set.mem_setOf_eq]; decide)) (by simp only [Set.mem_setOf_eq]; decide)
  constructor
  · intro h; by_contra ne
    obtain ⟨k, rfl⟩ : ∃ k, n = 1 + k := ⟨n - 1, by omega⟩
    exact once_missed_never_again oth mean (fun a b => pm a b = true) (fun a b => (xor a.1 b.1, xor a.2 b.2)) same_law (fun _ _ => rfl) 1 stop k h
  · rintro rfl; exact go
/-- **7. With the sign: exactly two steps are seen.** -/
theorem sign_sees_two (n : ℕ) : told oth word n ↔ n < 2 := by
  have hp : ∀ u v, oth u v ↔ pm (word u).2 (word v).2 = true := fun u v => by rw [word_mean, word_mean]; exact same_law u v
  have a := answers oth word (fun a b => pm a.2 b.2) mul hp (fun _ _ => rfl) (fun a => decide (a = (false, true, false) ∨ a = (false, false, true)))
    (by ext a; constructor
        · rintro ⟨_, ⟨i, rfl⟩, rfl⟩; cases i <;> simp [word]
        · intro h; simp only [Set.mem_setOf_eq, decide_eq_true_eq] at h; rcases h with rfl | rfl
          · exact ⟨_, ⟨.x, rfl⟩, rfl⟩
          · exact ⟨_, ⟨.j, rfl⟩, rfl⟩)
  have stop : ¬ told oth word 2 := by unfold told; rw [a, a, not_not]; intro b; revert b; simp only [Set.mem_setOf_eq]; decide +kernel
  have g0 : told oth word 0 := by unfold told; rw [a, a]; intro h; exact absurd (@h (true, true, true) (by simp only [Set.mem_setOf_eq]; decide +kernel)) (by simp only [Set.mem_setOf_eq]; decide +kernel)
  have g1 : told oth word 1 := by unfold told; rw [a, a]; intro h; exact absurd (@h (true, true, false) (by simp only [Set.mem_setOf_eq]; decide +kernel)) (by simp only [Set.mem_setOf_eq]; decide +kernel)
  constructor
  · intro h; by_contra ne
    obtain ⟨k, rfl⟩ : ∃ k, n = 2 + k := ⟨n - 2, by omega⟩
    exact once_missed_never_again oth word (fun a b => pm a.2 b.2 = true) mul hp (fun _ _ => rfl) 2 stop k h
  · intro h; interval_cases n
    · exact g0
    · exact g1
end Told
#print axioms Told.no_reading_no_step
#print axioms Told.finite_view_finite_steps
#print axioms Told.once_missed_never_again
#print axioms Told.counts_see_every_step
#print axioms Told.every_firing_told
#print axioms Told.same_law
#print axioms Told.meanings_see_one
#print axioms Told.sign_sees_two
