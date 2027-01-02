import Mathlib
/-! # Which of all made things are places? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Choice
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- x turned by y (F18) -/
def turn (y x : V) : V := x + B x y • y
/-- what the register makes from a start -/
inductive Made (start : Set V) : V → Prop
  | given {x} (h : x ∈ start) : Made start x
  | turned {x y} (hx : Made start x) (hy : Made start y) : Made start (turn B y x)
theorem two (z : V) : z + z = 0 := by rw [← two_smul (ZMod 2) z, show (2 : ZMod 2) = 0 by decide, zero_smul]
/-! ## No thing can be told to be a place -/
/-- **1. Two that are other can be changed over.** The turn by what they make together sends x to y. -/
theorem change_over (alt : ∀ x, B x x = 0) (x y : V) (h : B x y = 1) : turn B (turn B y x) x = y := by
  unfold turn; rw [h, one_smul, map_add, alt, h, zero_add, one_smul, ← add_assoc, two, zero_add]
/-- **2. And a turn changes no comparison.** So nothing that compares tells x from y in the whole of what is made. -/
theorem turn_keeps (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (w x y : V) : B (turn B w x) (turn B w y) = B x y := by
  unfold turn; simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, alt, smul_eq_mul, mul_zero, add_zero, sym w y]
  have : ∀ a b c : ZMod 2, a + c * b + b * c = a := by decide
  linear_combination this (B x y) (B x w) (B y w)
/-- all that is made from things that are made is made -/
theorem made_mono {s t : Set V} (h : ∀ x ∈ s, Made B t x) {x : V} (hx : Made B s x) : Made B t x := by
  induction hx with
  | given h' => exact h _ h'
  | turned _ _ ix iy => exact Made.turned ix iy
/-! ## A whole net can be chosen, and all choices of one shape are alike -/
/-- **3. Two choices with the same table.** Let p and q be two sets of independent things that give all, with the same comparisons. Then there is a way to change all things over that sends p to q, keeps every comparison, and sends what is made to what is made. So nobody inside can tell which was chosen. -/
theorem frames_alike {ι : Type*} (p q : Basis ι (ZMod 2) V) (same : ∀ i j, B (p i) (p j) = B (q i) (q j)) :
    ∃ f : V ≃ₗ[ZMod 2] V, (∀ i, f (p i) = q i) ∧ (∀ x y, B (f x) (f y) = B x y) ∧ ∀ x, Made B (Set.range p) x → Made B (Set.range q) (f x) := by
  let f := p.equiv q (Equiv.refl ι)
  have hf : ∀ i, f (p i) = q i := fun i => by simp [f]
  have keep : ∀ x y, B (f x) (f y) = B x y := by
    have : (B.compl₁₂ f.toLinearMap f.toLinearMap) = B := by
      apply p.ext; intro i; apply p.ext; intro j; simp [LinearMap.compl₁₂_apply, hf, same]
    intro x y; have := congrArg (fun C => C x y) this; simpa [LinearMap.compl₁₂_apply] using this
  refine ⟨f, hf, keep, fun x hx => ?_⟩
  induction hx with
  | given h => obtain ⟨i, rfl⟩ := h; rw [hf]; exact Made.given (Set.mem_range_self i)
  | @turned x y _ _ ix iy =>
    have : f (turn B y x) = turn B (f y) (f x) := by unfold turn; rw [map_add, map_smul, keep]
    rw [this]; exact Made.turned ix iy
/-- **4. Size is no fact of the register.** Let x 0 .. x n be all next to all. Let the row be e i = x i + x (i + 1) for i < n, and x n at its end. Both starts make the same things. -/
theorem same_things (n : ℕ) (x : ℕ → V) (alt : ∀ x, B x x = 0) (all : ∀ i ≤ n, ∀ j ≤ n, i ≠ j → B (x i) (x j) = 1) (z : V) :
    Made B {v | ∃ i ≤ n, v = x i} z ↔ Made B {v | (∃ i < n, v = x i + x (i + 1)) ∨ v = x n} z := by
  constructor
  · refine made_mono B ?_
    rintro _ ⟨i, hi, rfl⟩
    have down : ∀ k ≤ n, Made B {v | (∃ i < n, v = x i + x (i + 1)) ∨ v = x n} (x (n - k)) := by
      intro k; induction k with
      | zero => intro _; exact Made.given (Or.inr rfl)
      | succ k ih =>
        intro hk
        have a := ih (by omega)
        have b : Made B {v | (∃ i < n, v = x i + x (i + 1)) ∨ v = x n} (x (n - (k + 1)) + x (n - (k + 1) + 1)) := Made.given (Or.inl ⟨n - (k + 1), by omega, rfl⟩)
        rw [show n - (k + 1) + 1 = n - k by omega] at b
        have c := Made.turned b a
        have d : B (x (n - (k + 1)) + x (n - k)) (x (n - k)) = 1 := by rw [map_add, LinearMap.add_apply, alt, add_zero]; exact all _ (by omega) _ (by omega) (by omega)
        unfold turn at c; rw [d, one_smul, add_assoc, two, add_zero] at c; exact c
    have := down (n - i) (by omega); rwa [show n - (n - i) = i by omega] at this
  · refine made_mono B ?_
    rintro _ (⟨i, hi, rfl⟩ | rfl)
    · have := Made.turned (B := B) (Made.given (start := {v | ∃ i ≤ n, v = x i}) ⟨i, hi.le, rfl⟩) (Made.given ⟨i + 1, hi, rfl⟩)
      unfold turn at this; rwa [all i (by omega) (i + 1) (by omega) (by omega), one_smul] at this
    · exact Made.given ⟨n, le_rfl, rfl⟩
/-- **5. What is made has a mark.** Let q be 1 on the start, with q (x + y) = q x + q y + B x y. Then q is 1 on all that is made. For a set of places q is its places and the links in it, counted by twos. -/
theorem odd (q : V → ZMod 2) (law : ∀ x y, q (x + y) = q x + q y + B x y) (start : Set V) (one : ∀ x ∈ start, q x = 1) {x : V} (hx : Made B start x) : q x = 1 := by
  induction hx with
  | given h => exact one _ h
  | @turned x y _ _ ix iy =>
    unfold turn; have bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
    rcases bit (B x y) with h | h
    · rw [h, zero_smul, add_zero, ix]
    · rw [h, one_smul, law, ix, iy, h]; decide
/-! ## What the other things are -/
/-- **6. Each thing is a set of places, in just one way.** -/
theorem one_set {ι : Type*} [Fintype ι] [DecidableEq ι] (p : Basis ι (ZMod 2) V) (x : V) : ∃! s : Finset ι, x = ∑ i ∈ s, p i := by
  have bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
  refine ⟨Finset.univ.filter fun i => p.repr x i = 1, ?_, ?_⟩
  · simp only; conv_lhs => rw [← p.sum_repr x]
    rw [Finset.sum_filter]; refine Finset.sum_congr rfl fun i _ => ?_
    rcases bit (p.repr x i) with h | h <;> simp [h]
  · intro s hs; ext i; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    have : p.repr x i = if i ∈ s then 1 else 0 := by
      rw [hs, map_sum, Finsupp.finset_sum_apply]; simp [Finsupp.single_apply]
    rw [this]; by_cases h : i ∈ s <;> simp [h]
/-- **7. A region is read by counting links.** How a set of places s reads at a place j: the number of places of s that are next to j, by twos. So with an even number of them it is silent: inside a region where each place has all its neighbours in it, and an even number of them, nothing is read. A region is read at its border. -/
theorem border {ι : Type*} [DecidableEq ι] (p : ι → V) (next : ι → ι → Prop) [DecidableRel next] (table : ∀ i j, B (p i) (p j) = if next i j then 1 else 0) (s : Finset ι) (j : ι) :
    B (∑ i ∈ s, p i) (p j) = ((s.filter fun i => next i j).card : ZMod 2) := by
  rw [map_sum, LinearMap.sum_apply, Finset.sum_congr rfl fun i _ => table i j, Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul, mul_one]
/-- **8. Far regions are silent.** If no place of s is next to a place of t, the two are silent. -/
theorem far {ι : Type*} (p : ι → V) (s t : Finset ι) (apart : ∀ i ∈ s, ∀ j ∈ t, B (p i) (p j) = 0) : B (∑ i ∈ s, p i) (∑ j ∈ t, p j) = 0 := by
  rw [map_sum]; refine Finset.sum_eq_zero fun j hj => ?_
  rw [map_sum, LinearMap.sum_apply]; exact Finset.sum_eq_zero fun i hi => apart i hi j hj
/-- **9. A new place goes in by one act.** Let b and c be next to each other, and s next to both. Turn c by s. Then b and the new c are silent, s is next to both, and nothing changes for all that are silent to s. -/
theorem goes_in (alt : ∀ x, B x x = 0) (b c s : V) (bc : B b c = 1) (bs : B b s = 1) (sc : B s c = 1) (cs : B c s = 1) :
    B b (turn B s c) = 0 ∧ B s (turn B s c) = 1 ∧ ∀ z, B z s = 0 → B z (turn B s c) = B z c := by
  unfold turn; rw [cs, one_smul]; refine ⟨?_, ?_, fun z hz => ?_⟩
  · rw [map_add, bc, bs]; decide
  · rw [map_add, sc, alt, add_zero]
  · rw [map_add, hz, add_zero]
/-! ## Added after a review -/
/-- from x one gets to y by turns by made things -/
inductive Reach (start : Set V) (x : V) : V → Prop
  | here : Reach start x x
  | go {y w} (h : Reach start x y) (hw : Made B start w) : Reach start x (turn B w y)
/-- x and y are linked: a chain of made things, each other to the next -/
inductive Linked (start : Set V) (x : V) : V → Prop
  | here : Linked start x x
  | go {y z} (h : Linked start x y) (hy : Made B start y) (hz : Made B start z) (o : B y z = 1) : Linked start x z
theorem linked_trans {start : Set V} {x y z : V} (h : Linked B start x y) (k : Linked B start y z) : Linked B start x z := by
  induction k with
  | here => exact h
  | go _ hy hz o ih => exact Linked.go ih hy hz o
/-- **10. In a connected start all made things are alike.** From any made thing one gets to any other by turns by made things. (By 2 no turn changes a comparison.) It holds for plain rows as well as for nets that branch. -/
theorem all_alike (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (start : Set V) (joined : ∀ x ∈ start, ∀ y ∈ start, Linked B start x y) {x y : V}
    (hx : Made B start x) (hy : Made B start y) : Reach B start x y := by
  have bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
  have back : ∀ {a b : V}, Linked B start a b → Linked B start b a := by
    intro a b h; induction h with
    | here => exact Linked.here
    | go _ hy hz o ih => exact linked_trans B (Linked.go Linked.here hz hy (by rw [sym]; exact o)) ih
  have down : ∀ {z : V}, Made B start z → ∃ s ∈ start, Linked B start s z := by
    intro z hz; induction hz with
    | @given z h => exact ⟨z, h, Linked.here⟩
    | @turned a b ha hb ia ib =>
      rcases bit (B a b) with h | h
      · obtain ⟨s, hs, l⟩ := ia; refine ⟨s, hs, ?_⟩; unfold turn; rw [h, zero_smul, add_zero]; exact l
      · obtain ⟨s, hs, l⟩ := ib; refine ⟨s, hs, Linked.go l hb (Made.turned ha hb) ?_⟩
        unfold turn; rw [h, one_smul, map_add, alt, add_zero, sym]; exact h
  have walk : ∀ {a b : V}, Linked B start a b → Reach B start a b := by
    intro a b h; induction h with
    | here => exact Reach.here
    | @go c d _ hc hd o ih => have := Reach.go ih (Made.turned hc hd); rwa [change_over B alt c d o] at this
  obtain ⟨s, hs, ls⟩ := down hx; obtain ⟨t, ht, lt⟩ := down hy
  exact walk (linked_trans B (back ls) (linked_trans B (joined s hs t ht) lt))
/-- **11. The mark of 5 is there for every start of independent things.** -/
theorem mark {ι : Type*} [LinearOrder ι] (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (p : Basis ι (ZMod 2) V) :
    ∃ q : V → ZMod 2, (∀ i, q (p i) = 1) ∧ ∀ x y, q (x + y) = q x + q y + B x y := by
  let A : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2 := p.constr (ZMod 2) fun i => p.constr (ZMod 2) fun j => if i < j then B (p i) (p j) else if i = j then 1 else 0
  have a : ∀ i j, A (p i) (p j) = if i < j then B (p i) (p j) else if i = j then 1 else 0 := fun i j => by simp [A, Basis.constr_basis]
  have both : A + A.flip = B := by
    apply p.ext; intro i; apply p.ext; intro j
    simp only [LinearMap.add_apply, LinearMap.flip_apply, a]
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.not_lt, h.ne']
    · subst h; simp [alt]; decide
    · simp [h, h.not_lt, h.ne', sym (p i) (p j)]
  refine ⟨fun x => A x x, fun i => by simp [a], fun x y => ?_⟩
  have := congrArg (fun C => C x y) both; simp only [LinearMap.add_apply, LinearMap.flip_apply] at this
  simp only [map_add, LinearMap.add_apply]; rw [← this]; ring
end Choice
#print axioms Choice.change_over
#print axioms Choice.turn_keeps
#print axioms Choice.frames_alike
#print axioms Choice.same_things
#print axioms Choice.odd
#print axioms Choice.one_set
#print axioms Choice.border
#print axioms Choice.far
#print axioms Choice.goes_in
#print axioms Choice.all_alike
#print axioms Choice.mark
