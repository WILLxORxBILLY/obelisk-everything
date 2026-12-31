import Mathlib
/-! # Does area × gap make short news lag? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
The rule that the programs find for the waves of all lengths on the plain net: 1 - cos w = c² (the sum of the three 1 - cos (k i)). k i = the steps for each link, w = the step for each tick, c = the length of a tick beside a link. Long waves go c links in each tick. -/
open Real
namespace Waves
/-- a tick of 1/√3 gives the rule of `TRACE.md` -/
theorem third (k : Fin 3 → ℝ) (w c : ℝ) (hc : c ^ 2 = 1 / 3) : 1 - cos w = c ^ 2 * ((1 - cos (k 0)) + (1 - cos (k 1)) + (1 - cos (k 2))) ↔ 3 * cos w = cos (k 0) + cos (k 1) + cos (k 2) := by
  rw [hc]; constructor <;> intro h <;> linarith
theorem behind {k m : ℝ} (hk : 0 < k) (hkm : k < m) (hm : m ≤ π) : sin m / m < sin k / k := by
  have m0 : 0 < m := hk.trans hkm
  have h := strictConcaveOn_sin_Icc.2 (show (0:ℝ) ∈ Set.Icc 0 π from ⟨le_rfl, pi_pos.le⟩) (show m ∈ Set.Icc 0 π from ⟨m0.le, hm⟩) m0.ne (show 0 < 1 - k / m by rw [sub_pos, div_lt_one m0]; exact hkm) (show 0 < k / m from div_pos hk m0) (by ring)
  simp only [smul_eq_mul, sin_zero, mul_zero, zero_add] at h
  rw [div_mul_cancel₀ k m0.ne'] at h
  rw [lt_div_iff₀ hk]; calc sin m / m * k = k / m * sin m := by ring
    _ < sin k := h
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
theorem mix (S C q K0 K1 K2 M : ℝ) (h : M = q * (K0 + K1 + K2)) : (1 - 3 * q) * (C - S * (0 ^ 2 - M)) + q * ((C - S * (K0 - M)) + (C - S * (K1 - M)) + (C - S * (K2 - M))) = C := by linear_combination S * h
theorem last_step {q o a b e k0 k1 k2 C W : ℝ} (p : 0 ≤ 1 - 3 * q) (hq : 0 ≤ q) (ho : o ≤ 1) (ha : a ≤ k0) (hb : b ≤ k1) (he : e ≤ k2) (key : (1 - 3 * q) * o + q * (a + b + e) = C)
    (law : 1 - W = q * ((1 - k0) + (1 - k1) + (1 - k2))) : C ≤ W := by
  have t1 := mul_le_mul_of_nonneg_left ho p
  have t2 := mul_le_mul_of_nonneg_left (add_le_add (add_le_add ha hb) he) hq
  linarith
/-- **1. No wave is faster than the long ones, for any tick up to 1/√3.** -/
theorem never_faster (k : Fin 3 → ℝ) (hk : ∀ i, 0 ≤ k i ∧ k i ≤ π) (w c : ℝ) (hw0 : 0 ≤ w) (hw : w ≤ π) (hc0 : 0 ≤ c) (hc : c ^ 2 ≤ 1 / 3)
    (law : 1 - cos w = c ^ 2 * ((1 - cos (k 0)) + (1 - cos (k 1)) + (1 - cos (k 2)))) : w ≤ c * √(k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) := by
  set r := √(k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) with hr
  have rsq : r ^ 2 = k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 := sq_sqrt (by positivity)
  have r0 : 0 ≤ r := sqrt_nonneg _
  set m := c * r with hm
  have m0 : 0 ≤ m := mul_nonneg hc0 r0
  have msq : m ^ 2 = c ^ 2 * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) := by rw [hm, mul_pow, rsq]
  have s : ∀ i, k i ^ 2 ≤ π ^ 2 := fun i => pow_le_pow_left₀ (hk i).1 (hk i).2 2
  have mpi : m ≤ π := by
    have : m ^ 2 ≤ π ^ 2 := by
      rw [msq]
      calc c ^ 2 * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) ≤ 1 / 3 * (3 * π ^ 2) := mul_le_mul hc (by linarith [s 0, s 1, s 2]) (by positivity) (by norm_num)
        _ = π ^ 2 := by ring
    exact (sq_le_sq₀ m0 pi_pos.le).1 this
  clear_value m r
  by_contra lt; push_neg at lt
  have cw : cos w < cos m := strictAntiOn_cos ⟨m0, mpi⟩ ⟨hw0, hw⟩ lt
  rcases m0.eq_or_lt with z | pos
  · rw [← z, cos_zero] at cw
    have z' : c ^ 2 * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2) = 0 := by rw [← msq, ← z]; ring
    rcases mul_eq_zero.1 z' with h | h
    · rw [h, zero_mul] at law; linarith
    · have a : k 0 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
      have b : k 1 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
      have e : k 2 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1), sq_nonneg (k 2)]
      rw [a, b, e, cos_zero] at law; linarith
  · have o := above le_rfl pi_pos.le pos mpi; rw [cos_zero] at o
    have a := above (hk 0).1 (hk 0).2 pos mpi; have b := above (hk 1).1 (hk 1).2 pos mpi; have e := above (hk 2).1 (hk 2).2 pos mpi
    have p : 0 ≤ 1 - 3 * c ^ 2 := by linarith
    have q : 0 ≤ c ^ 2 := sq_nonneg c
    have key := mix (sin m / (2 * m)) (cos m) (c ^ 2) (k 0 ^ 2) (k 1 ^ 2) (k 2 ^ 2) (m ^ 2) msq
    exact absurd cw (not_lt.2 (last_step p q o a b e key law))
/-- **2. A tick longer than 1/√3 cannot be.** Then the shortest wave from corner to corner has no step at all: it runs away. So 1/√3 is the longest tick. -/
theorem runs_away (c : ℝ) (hc : 1 / 3 < c ^ 2) : ¬ ∃ w : ℝ, 1 - cos w = c ^ 2 * ((1 - cos π) + (1 - cos π) + (1 - cos π)) := by
  rintro ⟨w, h⟩; rw [cos_pi] at h; have := neg_one_le_cos w; linarith
/-- **3. The shorter the tick, the greater the lag, in every direction.** For long enough waves the square of the speed falls short by k² times (the sum of the fourth powers of the parts of the way - c²) / 12. That is at least (1/3 - c²) / 12. -/
theorem least_lag (a b d c : ℝ) (h : a ^ 2 + b ^ 2 + d ^ 2 = 1) : (1 / 3 - c ^ 2) / 12 ≤ (a ^ 4 + b ^ 4 + d ^ 4 - c ^ 2) / 12 := by
  nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - d ^ 2), sq_nonneg (a ^ 2 - d ^ 2)]
end Waves
#print axioms Waves.third
#print axioms Waves.never_faster
#print axioms Waves.runs_away
#print axioms Waves.least_lag
