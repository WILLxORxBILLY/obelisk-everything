import Mathlib
/-! # There is one thing to tell. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 87.
A net of places. News = one number for each link. A reading = a sum of news, with one number for each link: how much it takes of that news. "No place has a position": to move a place makes news that reads 0. That is the same as: at each place the reading, as arrows along the links there, adds up to nothing. No length, no angle and no metric is used, only arrows. The numbers K can be any field, and the directions any in number. -/
open Finset
set_option linter.unusedSectionVars false
namespace Forced
section ring
variable {K E : Type*} [Field K] [AddCommGroup E] [Module K E] {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- A ring of n + 2 places r 0 .. r (n + 1) round a middle with the places h i (in three directions the two ends of a link, in four the three corners of a triangle). A reading takes mid i j of the middle's own links, side i k of the link from h i to r k, rim k of the link from r k to r (k + 1), and last of the link that closes the ring. -/
structure Reading (h : ι → E) (r : ℕ → E) (n : ℕ) where
  mid : ι → ι → K
  side : ι → ℕ → K
  rim : ℕ → K
  last : K
  /-- at the first place of the ring all arrows add up to nothing -/
  first0 : ∑ i, side i 0 • (h i - r 0) + rim 0 • (r 1 - r 0) + last • (r (n + 1) - r 0) = 0
  /-- at each place between -/
  between : ∀ k < n, ∑ i, side i (k + 1) • (h i - r (k + 1)) + rim (k + 1) • (r (k + 2) - r (k + 1)) + rim k • (r k - r (k + 1)) = 0
  /-- at the last one -/
  final : ∑ i, side i (n + 1) • (h i - r (n + 1)) + last • (r 0 - r (n + 1)) + rim n • (r n - r (n + 1)) = 0
  /-- and at each place of the middle -/
  middle : ∀ i, ∑ j : {j // j ≠ i}, mid i j • (h j - h i) + ∑ k ∈ range (n + 2), side i k • (r k - h i) = 0
/-- the cells of the ring are real ones: in each, the arrows from a place of the ring to the others are free of each other -/
structure Real (K : Type*) [Field K] [Module K E] (h : ι → E) (r : ℕ → E) (n : ℕ) : Prop where
  cell : ∀ k ≤ n, LinearIndependent K fun o : Option ι => o.elim (r (k + 1) - r k) fun i => h i - r k
  cell' : LinearIndependent K fun i => h i - r (n + 1)
  core : ∀ i, LinearIndependent K fun j : {j // j ≠ i} => h j - h i
variable {h : ι → E} {r : ℕ → E} {n : ℕ}
theorem free {k : ℕ} (c : LinearIndependent K fun o : Option ι => o.elim (r (k + 1) - r k) fun i => h i - r k) (s : ι → K) (t : K) (e : ∑ i, s i • (h i - r k) + t • (r (k + 1) - r k) = 0) : (∀ i, s i = 0) ∧ t = 0 := by
  have := Fintype.linearIndependent_iff.1 c (fun o => o.elim t s) (by rw [Fintype.sum_option]; simpa [add_comm] using e)
  exact ⟨fun i => this (some i), this none⟩
/-- **1. Before a ring closes there is nothing to tell.** If a reading takes nothing of the link that closes the ring, it takes nothing at all. -/
theorem open_tells_nothing (c : Real K h r n) (x : Reading (K := K) h r n) (z : x.last = 0) : (∀ k ≤ n, x.rim k = 0) ∧ (∀ i, ∀ k ≤ n + 1, x.side i k = 0) ∧ ∀ i j, j ≠ i → x.mid i j = 0 := by
  have a : ∀ k ≤ n, (∀ i, x.side i k = 0) ∧ x.rim k = 0 := by
    intro k; induction k with
    | zero => intro hk; exact free (c.cell 0 hk) _ _ (by have := x.first0; rwa [z, zero_smul, add_zero] at this)
    | succ k ih => intro hk; exact free (c.cell (k + 1) hk) _ _ (by have := x.between k (by omega); rwa [(ih (by omega)).2, zero_smul, add_zero] at this)
  have b : ∀ i, x.side i (n + 1) = 0 := by
    have := x.final; rw [z, zero_smul, add_zero, (a n le_rfl).2, zero_smul, add_zero] at this
    exact Fintype.linearIndependent_iff.1 c.cell' _ this
  have s : ∀ i, ∀ k ≤ n + 1, x.side i k = 0 := fun i k hk => by rcases Nat.lt_or_ge k (n + 1) with l | l; exact (a k (by omega)).1 i; rw [show k = n + 1 by omega]; exact b i
  refine ⟨fun k hk => (a k hk).2, s, fun i j ne => ?_⟩
  have m := x.middle i
  rw [sum_eq_zero (s := range (n + 2)) fun k hk => by rw [s i k (by have := mem_range.1 hk; omega), zero_smul], add_zero] at m
  exact Fintype.linearIndependent_iff.1 (c.core i) (fun j => x.mid i j) m ⟨j, ne⟩
/-- two readings, mixed -/
def mix (a b : K) (x y : Reading (K := K) h r n) : Reading (K := K) h r n where
  mid i j := a * x.mid i j + b * y.mid i j
  side i k := a * x.side i k + b * y.side i k
  rim k := a * x.rim k + b * y.rim k
  last := a * x.last + b * y.last
  first0 := by
    have e := congrArg₂ (· + ·) (congrArg (a • ·) x.first0) (congrArg (b • ·) y.first0); simp only [smul_zero, add_zero] at e; rw [← e]
    simp only [add_smul, mul_smul, sum_add_distrib, smul_add, smul_sum]; abel
  between k hk := by
    have e := congrArg₂ (· + ·) (congrArg (a • ·) (x.between k hk)) (congrArg (b • ·) (y.between k hk)); simp only [smul_zero, add_zero] at e; rw [← e]
    simp only [add_smul, mul_smul, sum_add_distrib, smul_add, smul_sum]; abel
  final := by
    have e := congrArg₂ (· + ·) (congrArg (a • ·) x.final) (congrArg (b • ·) y.final); simp only [smul_zero, add_zero] at e; rw [← e]
    simp only [add_smul, mul_smul, sum_add_distrib, smul_add, smul_sum]; abel
  middle i := by
    have e := congrArg₂ (· + ·) (congrArg (a • ·) (x.middle i)) (congrArg (b • ·) (y.middle i)); simp only [smul_zero, add_zero] at e; rw [← e]
    simp only [add_smul, mul_smul, sum_add_distrib, smul_add, smul_sum]; abel
/-- **2. Round a ring there is only one thing to tell.** Any two readings near it that know no position are the same but for one factor. So whatever is read there, to first order, is the bend, in one unit or another. -/
theorem one_thing_to_tell (c : Real K h r n) (x y : Reading (K := K) h r n) : (∀ k ≤ n, y.last * x.rim k = x.last * y.rim k) ∧ (∀ i, ∀ k ≤ n + 1, y.last * x.side i k = x.last * y.side i k) ∧ ∀ i j, j ≠ i → y.last * x.mid i j = x.last * y.mid i j := by
  have z := open_tells_nothing c (mix y.last (-x.last) x y) (by show y.last * x.last + -x.last * y.last = 0; ring)
  refine ⟨fun k hk => ?_, fun i k hk => ?_, fun i j ne => ?_⟩
  · have := z.1 k hk; simp only [mix] at this; linear_combination this
  · have := z.2.1 i k hk; simp only [mix] at this; linear_combination this
  · have := z.2.2 i j ne; simp only [mix] at this; linear_combination this
end ring
/-- **3. The count behind it, for each number of directions.** In d + 1 directions the middle has d places and d (d - 1) / 2 links, and the ring n places. Twice the links: d (d - 1) + 2 d n + 2 n. Twice the numbers that only say where the places are: 2 (d + 1) (d + n), less the (d + 1) (d + 2) that move all as one. The difference is always just one. -/
theorem always_one (d n : ℕ) : (d * (d - 1 : ℤ) + 2 * d * n + 2 * n) - (2 * (d + 1) * (d + n) - (d + 1) * (d + 2)) = 2 := by ring
/-- **4. The same for signs.** Let s be the signs round a ring of n + 1 links (0 plus, 1 minus). To give a place its other name turns the two signs there. What no name changes depends on the product of all the signs, and on nothing else. -/
theorem one_sign_to_tell {α : Type*} (n : ℕ) (f : (ℕ → ZMod 2) → α) (own : ∀ s s' : ℕ → ZMod 2, (∀ k ≤ n, s k = s' k) → f s = f s')
    (noname : ∀ s t : ℕ → ZMod 2, f (fun k => s k + t k + (if k = n then t 0 else t (k + 1))) = f s) (s s' : ℕ → ZMod 2) (e : ∑ k ∈ range (n + 1), s k = ∑ k ∈ range (n + 1), s' k) : f s = f s' := by
  have two : ∀ a : ZMod 2, a + a = 0 := by decide
  let t : ℕ → ZMod 2 := fun k => ∑ j ∈ range k, (s j + s' j)
  rw [← noname s t]; refine own _ _ fun k hk => ?_
  by_cases h : k = n
  · subst h; simp only [if_true, t, range_zero, sum_empty, add_zero]
    have z : ∑ j ∈ range (k + 1), (s j + s' j) = 0 := by rw [sum_add_distrib, e, two]
    rw [sum_range_succ] at z
    linear_combination z - two (s' k)
  · simp only [h, if_false, t, sum_range_succ]
    have := two (∑ j ∈ range k, (s j + s' j)); linear_combination this + two (s k)
section law
variable {K L : Type*} [Field K] [Fintype L]
/-- two links touch if each takes something of the other's news in its one reading R -/
def touch (R : L → L → K) (a b : L) : Prop := R a b ≠ 0 ∧ R b a ≠ 0
/-- **5. In three directions there is one law.** There each link has one reading round it (2), so a law is a factor for each link. If it is two-way, and the net hangs together, two such laws are the same but for one factor for the whole net. So its strength can not change from place to place. -/
theorem one_law (R M M' : L → L → K) (one : ∀ a, ∃ c, ∀ b, M a b = c * R a b) (one' : ∀ a, ∃ c, ∀ b, M' a b = c * R a b) (way : ∀ a b, M a b = M b a) (way' : ∀ a b, M' a b = M' b a)
    (a0 b0 : L) (some_ : M' a0 b0 ≠ 0) (whole : ∀ a, Relation.ReflTransGen (touch R) a0 a) : ∃ c, ∀ a b, M a b = c * M' a b := by
  choose c hc using one; choose c' hc' using one'
  have n0 : c' a0 ≠ 0 := fun z => some_ (by rw [hc', z, zero_mul])
  have all : ∀ a, c a * c' a0 = c a0 * c' a ∧ c' a ≠ 0 := by
    intro a; induction whole a with
    | refl => exact ⟨rfl, n0⟩
    | @tail a b _ t ih =>
      have w := way a b; have w' := way' a b; rw [hc, hc] at w; rw [hc', hc'] at w'
      refine ⟨mul_right_cancel₀ t.2 ?_, fun z => ?_⟩
      · linear_combination -c' a0 * w + R a b * ih.1 + c a0 * w'
      · rw [z, zero_mul] at w'; exact (mul_ne_zero ih.2 t.1) w'
  refine ⟨c a0 / c' a0, fun a b => ?_⟩
  rw [hc, hc', div_mul_eq_mul_div, eq_div_iff n0]; linear_combination R a b * (all a).1
/-- **6. So bends balance at each place.** s = the news that is made by moving one place. If no position is known and the law is two-way, then whatever the news y is, its bends, taken along s, add up to nothing. This is what was asked of the counts: that they come from lengths. -/
theorem bends_balance (M : L → L → K) (way : ∀ a b, M a b = M b a) (s : L → K) (noplace : ∀ a, ∑ b, M a b * s b = 0) (y : L → K) : ∑ a, s a * ∑ b, M a b * y b = 0 := by
  calc ∑ a, s a * ∑ b, M a b * y b = ∑ b, y b * ∑ a, M b a * s a := by
        simp only [mul_sum]; rw [sum_comm]; exact sum_congr rfl fun b _ => sum_congr rfl fun a _ => by rw [way a b]; ring
    _ = 0 := sum_eq_zero fun b _ => by rw [noplace, mul_zero]
end law
/-- **7. Only in four.** For long waves the number of such laws in D directions is D ^ 2 (D + 1) (D - 1) ^ 2 (D - 2) / 144 (counted for D = 2 .. 5, by hand for all). A metric has D (D + 1) / 2 numbers. With D = d + 2 the two are equal just when (d + 2) (d + 1) ^ 2 d = 72, and that is so for d = 2 only. -/
theorem only_four (d : ℕ) : (d + 2) ^ 2 * (d + 3) * (d + 1) ^ 2 * d = 72 * ((d + 2) * (d + 3)) ↔ d = 2 := by
  constructor
  · intro h
    have p : 0 < (d + 2) * (d + 3) := by positivity
    have e : (d + 2) * (d + 1) ^ 2 * d = 72 := Nat.eq_of_mul_eq_mul_left p (by linarith [h, show (d + 2) * (d + 3) * ((d + 2) * (d + 1) ^ 2 * d) = (d + 2) ^ 2 * (d + 3) * (d + 1) ^ 2 * d by ring])
    have l : d ≤ 2 := by
      by_contra n
      have g : 3 ≤ d := by omega
      have : (3 + 2) * (3 + 1) ^ 2 * 3 ≤ (d + 2) * (d + 1) ^ 2 * d := by gcongr
      omega
    interval_cases d <;> simp_all
  · rintro rfl; norm_num
end Forced
#print axioms Forced.open_tells_nothing
#print axioms Forced.one_thing_to_tell
#print axioms Forced.always_one
#print axioms Forced.one_sign_to_tell
#print axioms Forced.one_law
#print axioms Forced.bends_balance
#print axioms Forced.only_four
