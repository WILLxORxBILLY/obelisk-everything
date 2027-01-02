import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic
/-! # What does an empty place hold? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 418)
Things mean sums of start things, x + x = 0, om says if two are other. What y makes of x is x + y. A weight w is kept if what is made of x weighs as much as x: no act adds weight and none takes it away.
1. `place_weighs_as_a_thing`  p and q are places next to each other, k is a kind that is silent to both. Then the empty place p weighs as much as a thing of the kind k at p, and as much as the link.
2. `free_number`      things and places that are silent to each other, and no thing that has a place in its meaning. Then a place can weigh any number c, and a thing one, and all is kept.
3. `speeds_iff`       a world of the size a, that grows with the speed r, holds m, with the law a (1 + r^2) = m of step 386 and of Ellis's `friedmann`. Its growth speeds up if and only if what it holds grows, in its parts, faster than its size does.
4. `fixed_slows`      if what it holds stays, growth slows.
5. `power`            if it holds c a^(k+1), growth speeds up if and only if k is at least 1. So new places have to come in faster than in step with the size. -/
namespace EmptyPlace
theorem place_weighs_as_a_thing {M W : Type*} [AddCommGroup M] (om : M → M → Bool) (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w)) (symm : ∀ u v, om u v = om v u)
    (w : M → W) (kept : ∀ x y, om x y = true → w (x + y) = w x) (p q k : M) (pq : om p q = true) (kq : om k q = false) : w (p + k) = w p ∧ w (p + q) = w p ∧ w q = w p := by
  have a : w (p + k + q) = w (p + k) := kept _ _ (by rw [adds, pq, kq]; rfl)
  have b : w (q + (p + k)) = w q := kept _ _ (by rw [symm, adds, pq, kq]; rfl)
  have c : w (p + q) = w p := kept _ _ pq
  have d : w (q + p) = w q := kept _ _ (by rw [symm]; exact pq)
  have e : w q = w p := by rw [← d, add_comm, c]
  exact ⟨by rw [← a, add_comm, b, e], c, e⟩
theorem free_number {P K : Type*} [AddCommGroup P] [AddCommGroup K] [DecidableEq K] (twice : ∀ k : K, k + k = 0) (omP : P → P → Bool) (omK : K → K → Bool) (self : ∀ k, omK k k = false) (c : ℝ) :
    let w : P × K → ℝ := fun x => if x.2 = 0 then c else 1
    (∀ p q : P, omP p q = true → w ((p, 0) + (q, 0)) = w (p, 0)) ∧ (∀ k l : K, k ≠ 0 → omK k l = true → w ((0, k) + (0, l)) = w (0, k)) := by
  refine ⟨fun p q _ => by simp, fun k l hk h => ?_⟩
  have ne : k + l ≠ 0 := by
    intro e; have : k = l := by have t := twice l; rw [← t] at e; exact add_right_cancel e
    rw [this, self] at h; exact Bool.false_ne_true h
  simp [ne, hk]
theorem speeds_iff (a r m : ℝ → ℝ) (q n t : ℝ) (ha : 0 < a t) (hr : 0 < r t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (h3 : HasDerivAt m n t) (law : ∀ᶠ s in nhds t, a s * (1 + r s ^ 2) = m s) :
    0 < q ↔ r t * m t < a t * n := by
  have d := h1.mul ((h2.pow 2).const_add 1)
  have e := (d.congr_of_eventuallyEq (law.mono fun s hs => hs.symm)).unique h3
  have g := law.self_of_nhds
  simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one] at e
  have f : a t * n - r t * m t = 2 * a t ^ 2 * r t * q := by rw [← e, ← g]; ring
  have pos : 0 < 2 * a t ^ 2 * r t := by positivity
  constructor
  · intro hq; have := mul_pos pos hq; linarith
  · intro h; by_contra hn; push_neg at hn
    have := mul_nonpos_of_nonneg_of_nonpos pos.le hn; linarith
theorem fixed_slows (a r m : ℝ → ℝ) (q t : ℝ) (ha : 0 < a t) (hr : 0 < r t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (h3 : HasDerivAt m 0 t) (law : ∀ᶠ s in nhds t, a s * (1 + r s ^ 2) = m s) : ¬ 0 < q := by
  rw [speeds_iff a r m q 0 t ha hr h1 h2 h3 law, mul_zero, not_lt, ← law.self_of_nhds]; positivity
theorem power (a r : ℝ → ℝ) (c q t : ℝ) (k : ℕ) (hc : 0 < c) (ha : 0 < a t) (hr : 0 < r t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (law : ∀ᶠ s in nhds t, a s * (1 + r s ^ 2) = c * a s ^ (k + 1)) : 0 < q ↔ 1 ≤ k := by
  have h3 : HasDerivAt (fun s => c * a s ^ (k + 1)) (c * (((k + 1 : ℕ) : ℝ) * a t ^ k * r t)) t := by simpa using (h1.pow (k + 1)).const_mul c
  rw [speeds_iff a r _ q _ t ha hr h1 h2 h3 law]
  have e : a t * (c * (((k + 1 : ℕ) : ℝ) * a t ^ k * r t)) - r t * (c * a t ^ (k + 1)) = (k : ℝ) * (c * r t * a t ^ (k + 1)) := by push_cast; ring
  have pos : 0 < c * r t * a t ^ (k + 1) := by positivity
  constructor
  · intro h; by_contra hk; have : k = 0 := by omega
    subst this; simp only [Nat.cast_zero, zero_mul] at e; linarith
  · intro h; have : (0 : ℝ) < k := by exact_mod_cast h
    have := mul_pos this pos; linarith
end EmptyPlace
#print axioms EmptyPlace.place_weighs_as_a_thing
#print axioms EmptyPlace.free_number
#print axioms EmptyPlace.speeds_iff
#print axioms EmptyPlace.fixed_slows
#print axioms EmptyPlace.power
