import Mathlib
/-! # Step 71: the real completion is one bit, not a choice of number system (framework session, Dec 26)
Lean 4.15.0, Mathlib v4.15.0.
The process makes only whole-number counts, so its shares are rational (step 58), and from the minimal
start they never settle, so no limit is given. Step 9 supplies "the real completion".
* `shares_embed_uniquely`: the rational shares go into any ordered field in exactly one way that keeps
  sums, products and order.
* `ordered_completion_is_real`: any field that is ordered and complete (every bounded set of shares has a
  least upper bound) is the real numbers, by an isomorphism that keeps sums, products and order; and
  there is only one such isomorphism.
So once the order of shares is kept (counts are ordered, and so are the forced points 0, ½, 1 of
step 41), the only thing supplied is whether to take limits at all. Which number system the limits live
in is forced. Without order, other completions of the rationals exist (the p-adic numbers); they cannot
keep the order of shares. -/
open LinearOrderedField

/-- The rationals go into any ordered field in exactly one order-keeping way. -/
theorem shares_embed_uniquely {K : Type*} [LinearOrderedField K] (f g : ℚ →+*o K) : f = g := by
  apply OrderRingHom.ext; intro q
  have hf : (f : ℚ →+* K) = Rat.castHom K := RingHom.ext_rat _ _
  have hg : (g : ℚ →+* K) = Rat.castHom K := RingHom.ext_rat _ _
  have := congrArg (fun h : ℚ →+* K => h q) (hf.trans hg.symm)
  simpa using this

/-- **Ordered and complete means real.** -/
theorem ordered_completion_is_real (K : Type*) [ConditionallyCompleteLinearOrderedField K] :
    Nonempty (K ≃+*o ℝ) := ⟨inducedOrderRingIso K ℝ⟩

/-- ... and the identification is unique. -/
theorem ordered_completion_unique (K : Type*) [ConditionallyCompleteLinearOrderedField K] (e e' : K ≃+*o ℝ) :
    e = e' := by
  have h : (e.toOrderRingHom : K →+*o ℝ) = e'.toOrderRingHom := Subsingleton.elim _ _
  ext x
  exact congrArg (fun φ : K →+*o ℝ => φ x) h

#print axioms shares_embed_uniquely
#print axioms ordered_completion_is_real
#print axioms ordered_completion_unique
