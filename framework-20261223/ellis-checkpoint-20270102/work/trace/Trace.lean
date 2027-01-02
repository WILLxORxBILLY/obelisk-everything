import Mathlib
/-! # Does the finest net leave a trace that nature could show? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
The news of `NEWS.md` on the plain net: the next value and the one before make twice the mean of the six neighbours. A wave with the steps k 0, k 1, k 2 for each link along the three directions, and w for each tick, obeys 3 cos w = cos (k 0) + cos (k 1) + cos (k 2). Long waves go 1/√3 of a link in each tick. -/
open Real
namespace Trace
/-- **1. A thing that goes straight through flat cells sees no net.** Wherever a wall cuts its way, the parts add up to the whole. -/
theorem through {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] (x y z : P) (h : Wbtw ℝ x y z) : dist x y + dist y z = dist x z := h.dist_add_dist
/-- a wave of the news obeys the act just when it obeys this rule (one direction shown; the others go alike) -/
theorem rule (a w : ℝ) (k : Fin 3 → ℝ) (h : 3 * cos w = cos (k 0) + cos (k 1) + cos (k 2)) :
    cos (a + w) + cos (a - w) = 2 * ((cos (a + k 0) + cos (a - k 0) + cos (a + k 1) + cos (a - k 1) + cos (a + k 2) + cos (a - k 2)) / 6) := by
  simp only [cos_add, cos_sub]; linear_combination (2 * cos a / 3) * h
/-- the sine falls behind its start -/
theorem behind {k m : ℝ} (hk : 0 < k) (hkm : k < m) (hm : m ≤ π) : sin m / m < sin k / k := by
  have m0 : 0 < m := hk.trans hkm
  have h := strictConcaveOn_sin_Icc.2 (show (0:ℝ) ∈ Set.Icc 0 π from ⟨le_rfl, pi_pos.le⟩) (show m ∈ Set.Icc 0 π from ⟨m0.le, hm⟩) m0.ne (show 0 < 1 - k / m by rw [sub_pos, div_lt_one m0]; exact hkm) (show 0 < k / m from div_pos hk m0) (by ring)
  simp only [smul_eq_mul, sin_zero, mul_zero, zero_add] at h
  rw [div_mul_cancel₀ k m0.ne'] at h
  rw [lt_div_iff₀ hk]; calc sin m / m * k = k / m * sin m := by ring
    _ < sin k := h
/-- the cosine lies above its tangent, taken in the square -/
theorem above {k m : ℝ} (hk0 : 0 ≤ k) (hk : k ≤ π) (hm0 : 0 < m) (hm : m ≤ π) : cos m - sin m / (2 * m) * (k ^ 2 - m ^ 2) ≤ cos k := by
  let h : ℝ → ℝ := fun x => cos x + sin m / (2 * m) * (x ^ 2 - m ^ 2)
  have d : ∀ x, HasDerivAt h (-sin x + sin m / m * x) x := fun x => by
    have := (hasDerivAt_cos x).add ((((hasDerivAt_id x).pow 2).sub_const (m ^ 2)).const_mul (sin m / (2 * m)))
    convert this using 1; simp; field_simp; ring
  have c : Continuous h := continuous_iff_continuousAt.2 fun x => (d x).continuousAt
  have hmm : h m = cos m := by simp [h]
  have goal : h m ≤ h k := by
    rcases le_total k m with le | le
    · refine antitoneOn_of_deriv_nonpos (convex_Icc 0 m) c.continuousOn (fun x _ => (d x).differentiableAt.differentiableWithinAt) (fun x hx => ?_) ⟨hk0, le⟩ ⟨hm0.le, le_rfl⟩ le
      rw [interior_Icc] at hx; rw [(d x).deriv]; have := behind hx.1 hx.2 hm; rw [lt_div_iff₀ hx.1] at this; linarith
    · refine monotoneOn_of_deriv_nonneg (convex_Icc m π) c.continuousOn (fun x _ => (d x).differentiableAt.differentiableWithinAt) (fun x hx => ?_) ⟨le_rfl, hm⟩ ⟨le, hk⟩ le
      rw [interior_Icc] at hx; rw [(d x).deriv]; have x0 := hm0.trans hx.1; have := behind hm0 hx.1 hx.2.le; rw [div_lt_iff₀ x0] at this; linarith
  rw [hmm] at goal
  have g : cos m ≤ cos k + sin m / (2 * m) * (k ^ 2 - m ^ 2) := goal
  linarith
/-- **2. No wave of the news is faster than the long ones,** in any direction and for any length down to two links. -/
theorem never_faster (k : Fin 3 → ℝ) (hk : ∀ i, 0 ≤ k i ∧ k i ≤ π) (w : ℝ) (hw0 : 0 ≤ w) (hw : w ≤ π) (law : 3 * cos w = cos (k 0) + cos (k 1) + cos (k 2)) :
    w ≤ √((k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) / 3) := by
  set m := √((k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) / 3) with hm
  have msq : m ^ 2 = (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) / 3 := sq_sqrt (by positivity)
  have m0 : 0 ≤ m := sqrt_nonneg _
  have mpi : m ≤ π := by
    rw [hm, sqrt_le_left pi_pos.le]
    have s : ∀ i, k i ^ 2 ≤ π ^ 2 := fun i => pow_le_pow_left₀ (hk i).1 (hk i).2 2
    linarith [s 0, s 1, s 2]
  by_contra lt; push_neg at lt
  have cw : cos w < cos m := strictAntiOn_cos ⟨m0, mpi⟩ ⟨hw0, hw⟩ lt
  rcases m0.eq_or_lt with z | pos
  · have z' : k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 = 0 := by rw [← z] at msq; linarith
    have a : k 0 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
    have b : k 1 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
    have c : k 2 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
    rw [a, b, c, cos_zero] at law; rw [← z, cos_zero] at cw; linarith
  · have a := above (hk 0).1 (hk 0).2 pos mpi; have b := above (hk 1).1 (hk 1).2 pos mpi; have c := above (hk 2).1 (hk 2).2 pos mpi
    have s : sin m / (2 * m) * (k 0 ^ 2 - m ^ 2) + sin m / (2 * m) * (k 1 ^ 2 - m ^ 2) + sin m / (2 * m) * (k 2 ^ 2 - m ^ 2) = 0 := by rw [msq]; ring
    linarith
/-- **3. From corner to corner there is no lag at all,** whatever the length of the wave. -/
theorem corner_way (q w : ℝ) (hq : 0 ≤ q ∧ q ≤ π) (hw : 0 ≤ w ∧ w ≤ π) (law : 3 * cos w = cos q + cos q + cos q) : w = q :=
  injOn_cos hw hq (by linarith)
/-- **4. Along a link every wave lags behind the long ones.** -/
theorem along_a_link (k w : ℝ) (hk0 : 0 < k) (hk : k ≤ π) (hw : 0 ≤ w ∧ w ≤ π) (law : 3 * cos w = cos k + 1 + 1) : w < k / √3 := by
  have r : (1:ℝ) < √3 := by rw [lt_sqrt] <;> norm_num
  have r3 : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  have m0 : 0 < k / √3 := by positivity
  have mk : k / √3 < k := div_lt_self hk0 r
  by_contra le; push_neg at le
  have cw : cos w ≤ cos (k / √3) := strictAntiOn_cos.antitoneOn ⟨m0.le, mk.le.trans hk⟩ hw le
  -- 2 sin² (k/2) / 3 against 2 sin² (k / (2 √3))
  have h := behind (k := k / √3 / 2) (m := k / 2) (by positivity) (by linarith) (by linarith [pi_pos])
  have s1 : 0 < sin (k / 2) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [pi_pos])
  have e : sin (k / 2) < √3 * sin (k / √3 / 2) := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)] at h
    have : sin (k / 2) * (k / √3 / 2) * (√3 * 2 / k) < sin (k / √3 / 2) * (k / 2) * (√3 * 2 / k) := mul_lt_mul_of_pos_right h (by positivity)
    have x1 : sin (k / 2) * (k / √3 / 2) * (√3 * 2 / k) = sin (k / 2) := by field_simp
    have x2 : sin (k / √3 / 2) * (k / 2) * (√3 * 2 / k) = √3 * sin (k / √3 / 2) := by field_simp; ring
    rwa [x1, x2] at this
  have e2 : sin (k / 2) ^ 2 < 3 * sin (k / √3 / 2) ^ 2 := by
    have := pow_lt_pow_left₀ e s1.le (two_ne_zero); rwa [mul_pow, r3] at this
  have c1 : cos k = 1 - 2 * sin (k / 2) ^ 2 := by have a := cos_two_mul (k / 2); rw [show 2 * (k / 2) = k by ring] at a; have := sin_sq_add_cos_sq (k / 2); linarith
  have c2 : cos (k / √3) = 1 - 2 * sin (k / √3 / 2) ^ 2 := by have a := cos_two_mul (k / √3 / 2); rw [show 2 * (k / √3 / 2) = k / √3 by ring] at a; have := sin_sq_add_cos_sq (k / √3 / 2); linarith
  rw [c1] at law; rw [c2] at cw; linarith
/-- **5. The lag over the sky.** For long enough waves the square of the speed falls short by k² f, with f = (the sum of the fourth powers of the three parts of the way) / 12 - 1/36. It is never below 0 and never above 1/18. -/
theorem over_the_sky (a b c : ℝ) (h : a ^ 2 + b ^ 2 + c ^ 2 = 1) : 0 ≤ (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 ∧ (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 ≤ 1 / 18 := by
  constructor
  · nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
  · nlinarith [mul_nonneg (sq_nonneg a) (sq_nonneg b), mul_nonneg (sq_nonneg b) (sq_nonneg c), mul_nonneg (sq_nonneg a) (sq_nonneg c)]
/-- **6. There is no lag only from corner to corner.** -/
theorem only_corners (a b c : ℝ) (h : a ^ 2 + b ^ 2 + c ^ 2 = 1) (z : (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 = 0) : a ^ 2 = b ^ 2 ∧ b ^ 2 = c ^ 2 := by
  have s : (a ^ 2 - b ^ 2) ^ 2 + (b ^ 2 - c ^ 2) ^ 2 + (a ^ 2 - c ^ 2) ^ 2 = 0 := by linear_combination 36 * z - (a ^ 2 + b ^ 2 + c ^ 2 + 1) * h
  constructor
  · have : (a ^ 2 - b ^ 2) ^ 2 = 0 := by nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 this)
  · have : (b ^ 2 - c ^ 2) ^ 2 = 0 := by nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 this)
end Trace
#print axioms Trace.through
#print axioms Trace.rule
#print axioms Trace.never_faster
#print axioms Trace.corner_way
#print axioms Trace.along_a_link
#print axioms Trace.over_the_sky
#print axioms Trace.only_corners
