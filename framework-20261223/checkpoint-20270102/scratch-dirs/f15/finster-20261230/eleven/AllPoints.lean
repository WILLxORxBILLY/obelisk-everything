import Mathlib
/-! All points for two cells. `X` = traceless part divided by its length, eigenvalues `s0+s, s0-s, -s0-k, -s0+k`, `4 s0^2 + 2 s^2 + 2 k^2 = 1`.
The point is `w/2 + X` with `w = 2/N`. `dl = s - k` is the offset, `xi = 2 s0 (s+k)`. -/
namespace FinsterAll

theorem trace_three (s0 s k : ℝ) :
    (s0+s)^3 + (s0-s)^3 + (-s0-k)^3 + (-s0+k)^3 = 3*(s-k)*(2*s0*(s+k)) := by ring

theorem trace_four {s0 s k : ℝ} (h : 4*s0^2 + 2*s^2 + 2*k^2 = 1) :
    (s0+s)^4 + (s0-s)^4 + (-s0-k)^4 + (-s0+k)^4 - 1/4 = (2*s0*(s+k))^2 + (s-k)^2 - (s-k)^4 := by
  have e : s0^2 = (1 - 2*s^2 - 2*k^2)/4 := by linarith
  have e4 : s0^4 = ((1 - 2*s^2 - 2*k^2)/4)^2 := by rw [← e]; ring
  have : (s0+s)^4 + (s0-s)^4 + (-s0-k)^4 + (-s0+k)^4 - 1/4 - ((2*s0*(s+k))^2 + (s-k)^2 - (s-k)^4)
      = 4*s0^4 + 12*s0^2*(s^2+k^2) + 2*s^4 + 2*k^4 - 1/4 - 4*s0^2*(s+k)^2 - (s-k)^2 + (s-k)^4 := by ring
  have z : 4*s0^4 + 12*s0^2*(s^2+k^2) + 2*s^4 + 2*k^4 - 1/4 - 4*s0^2*(s+k)^2 - (s-k)^2 + (s-k)^4 = 0 := by
    rw [e4, e]; ring
  linarith

/-- the two products `m1 = a1 b1`, `m2 = a2 b2` in the new coordinates -/
theorem products {s0 s k w : ℝ} (h : 4*s0^2 + 2*s^2 + 2*k^2 = 1) :
    -(w/2+s0+s)*(w/2-s0-k) + -(w/2+s0-s)*(w/2-s0+k) = (1-w^2)/2 - (s-k)^2 ∧
    -(w/2+s0+s)*(w/2-s0-k) - -(w/2+s0-s)*(w/2-s0+k) = 2*s0*(s+k) - w*(s-k) := by
  constructor
  · linear_combination (1/2)*h
  · ring

/-- the exact region of real points -/
theorem region {s0 s k w : ℝ} (h : 4*s0^2 + 2*s^2 + 2*k^2 = 1) (hw : 0 ≤ w) (hs : 0 ≤ s) (hk : 0 ≤ k)
    (h1 : k ≤ s0 - w/2) (h2 : s ≤ s0 + w/2) :
    (w - 2*(s-k))^2 + 2*(s-k)^2 ≤ 1 ∧ (s-k)^2 ≤ (1-w^2)/2 ∧ (s-k)^2*(1-2*(s-k)^2) ≤ (2*s0*(s+k))^2 := by
  have hs0 : 0 ≤ s0 := by linarith
  have sk : 0 ≤ s*k := mul_nonneg hs hk
  have a : (w - 2*(s-k))^2 ≤ (2*s0)^2 := by
    apply sq_le_sq'
    · linarith
    · linarith
  refine ⟨by nlinarith, ?_, ?_⟩
  · have m : 0 ≤ (w/2+s0+s)*(s0+k-w/2) + (w/2+s0-s)*(s0-k-w/2) :=
      add_nonneg (mul_nonneg (by linarith) (by linarith)) (mul_nonneg (by linarith) (by linarith))
    nlinarith
  · have d : (s-k)^2 ≤ (2*s0)^2 := by
      apply sq_le_sq'
      · linarith
      · linarith
    have e : (2*s0*(s+k))^2 - (s-k)^2*(1-2*(s-k)^2) = 4*(s*k)*((2*s0)^2 - (s-k)^2) + (s+k)^2*0 := by
      have e2 : (2*s0)^2 = 1 - 2*s^2 - 2*k^2 := by linarith
      have : (2*s0*(s+k))^2 = (2*s0)^2*(s+k)^2 := by ring
      rw [this, e2]; ring
    have : 0 ≤ 4*(s*k)*((2*s0)^2 - (s-k)^2) := mul_nonneg (by linarith) (by linarith)
    linarith

/-- corner bound: if `f - U x²/2` is concave on `[a,b]` (that is, `f'' ≤ U`), `f` stays above its smaller corner value minus `U (b-a)²/8`. -/
theorem corner_bound {f : ℝ → ℝ} {a b U m x : ℝ} (hU : 0 ≤ U) (hab : a ≤ b)
    (hc : ConcaveOn ℝ (Set.Icc a b) (fun y => f y - U/2*y^2)) (ha : m ≤ f a) (hb : m ≤ f b) (hx : x ∈ Set.Icc a b) :
    m - U*(b-a)^2/8 ≤ f x := by
  rcases eq_or_lt_of_le hab with e | l
  · have : x = a := le_antisymm (by rw [e]; exact hx.2) hx.1
    rw [this, ← e]; simpa using ha
  · obtain ⟨t, ht0, ht1, rfl⟩ : ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = (1-t)*a + t*b := by
      refine ⟨(x-a)/(b-a), div_nonneg (by linarith [hx.1]) (by linarith), (div_le_one (by linarith)).2 (by linarith [hx.2]), ?_⟩
      have : b - a ≠ 0 := by linarith
      field_simp; ring
    have k := hc.2 (Set.left_mem_Icc.2 hab) (Set.right_mem_Icc.2 hab) (by linarith : 0 ≤ 1-t) ht0 (by ring)
    simp only [smul_eq_mul] at k
    have q : (1-t)*m + t*m ≤ (1-t)*f a + t*f b :=
      add_le_add (mul_le_mul_of_nonneg_left ha (by linarith)) (mul_le_mul_of_nonneg_left hb ht0)
    have r : t*(1-t) ≤ 1/4 := by nlinarith [sq_nonneg (t-1/2)]
    have r2 : U*(b-a)^2*(t*(1-t)) ≤ U*(b-a)^2*(1/4) := mul_le_mul_of_nonneg_left r (by positivity)
    nlinarith
end FinsterAll
#print axioms FinsterAll.trace_three
#print axioms FinsterAll.trace_four
#print axioms FinsterAll.products
#print axioms FinsterAll.region
#print axioms FinsterAll.corner_bound
