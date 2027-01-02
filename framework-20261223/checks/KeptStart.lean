import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # May what is kept still act? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 422, on a lead of the Ellis session)
Things mean sums of start things, om says if two are other, what y makes of x is x + y. Kept start things are there at all times.
1. `acted_on_moves`   if p is other to x and p acts on x, what comes of x does not mean x.
2. `compared_with_all`  two meanings that compare alike with each start thing compare alike with everything that is made. So who knows how x compares with all start things knows all that comparing can tell of x.
3. `not_acted_on`     parts that are alike both ways (step 390): if u makes nothing of v, then v makes nothing of u, if u has weight. So with exchange of motion a kept thing can not act and stay as it is.
4. `what_is_left`     if a kept thing goes on as itself with the part c < 1 of its weight in each beat, what is left of it goes to nothing. -/
namespace KeptStart
variable {M I : Type*} [Add M] (om : M → M → Bool)
theorem acted_on_moves (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w)) (symm : ∀ u v, om u v = om v u) (self : ∀ u, om u u = false) (x p : M) (h : om x p = true) : x + p ≠ x := by
  intro e; have a := adds x p x; rw [e, self, symm p x, h] at a; exact Bool.noConfusion a
inductive Th (I : Type*) | leaf : I → Th I | act : Th I → Th I → Th I
def mean (μ : I → M) : Th I → M | .leaf i => μ i | .act x y => mean μ x + mean μ y
theorem compared_with_all (adds2 : ∀ u v w, om u (v + w) = xor (om u v) (om u w)) (μ : I → M) (x y : M) (h : ∀ i, om x (μ i) = om y (μ i)) : ∀ z : Th I, om x (mean μ z) = om y (mean μ z)
  | .leaf i => h i
  | .act u v => by rw [mean, adds2, adds2, compared_with_all adds2 μ x y h u, compared_with_all adds2 μ x y h v]
theorem not_acted_on {V : Type*} (p : V → ℝ) (t : V → V → ℝ) (alike : ∀ u v, p u * t u v = p v * t v u) (u v : V) (pu : 0 < p u) (h : t v u = 0) : t u v = 0 := by
  have a := alike u v; rw [h, mul_zero] at a; exact (mul_eq_zero.1 a).resolve_left pu.ne'
theorem what_is_left (c w : ℝ) (h0 : 0 ≤ c) (h1 : c < 1) : Filter.Tendsto (fun n : ℕ => w * c ^ n) Filter.atTop (nhds 0) := by
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1).const_mul w
end KeptStart
#print axioms KeptStart.acted_on_moves
#print axioms KeptStart.compared_with_all
#print axioms KeptStart.not_acted_on
#print axioms KeptStart.what_is_left
