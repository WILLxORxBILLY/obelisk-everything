/-
EulerLagrange.lean — the case analysis that ends the proof of the Euler-Lagrange condition for the ten words
at κ = 1/8 on the full space (four free eigenvalues). Agent-written, 2026-12-26. Lean 4.15.0, Mathlib v4.15.0.

x = 1 + ν Γ + z, with Γ a unit combination of the five words and z in the span of their products.
A = |α|, B = |β|, h are the three sizes that describe z, g = α·β; Mh = a1 b1 + a2 b2; m = √det x.
The four expressions are the sums over the ten words of four proved lower bounds for the action.
Not proved here: that they are lower bounds (this uses the pair lemma), and the formula for det x.
-/
import Mathlib
namespace FinsterForced

/-- One-variable inequality behind the middle range `√2 < ν < √6`. -/
theorem middle {q d : ℝ} (hq : q ^ 2 = 2) (l : 1414 / 1000 < q) (r : q < 1415 / 1000) (d0 : 0 < d) (d1 : d < 11 / 10) :
    4 * d ^ 2 * (q + d + 1) ^ 2 ≤ (8 - 3 * q) * (((q + d) ^ 2 - 1) ^ 2 - (1 + 2 / 5 * q * d + 4 / 5 * d ^ 2) ^ 2) := by
  have e : ((q + d) ^ 2 - 1) ^ 2 - (1 + 2 / 5 * q * d + 4 / 5 * d ^ 2) ^ 2
      = d * ((8 / 5 * q + d / 5) * (2 + 12 / 5 * q * d + 9 / 5 * d ^ 2)) := by
    have : (q + d) ^ 2 = 2 + 2 * q * d + d ^ 2 := by linear_combination hq
    rw [this]; ring
  rw [e]
  have b1 : (22624 / 10000 + d / 5) * (2 + 33936 / 10000 * d + 9 / 5 * d ^ 2)
      ≤ (8 / 5 * q + d / 5) * (2 + 12 / 5 * q * d + 9 / 5 * d ^ 2) := by
    apply mul_le_mul
    · linarith
    · nlinarith
    · positivity
    · linarith
  have b2 : 3755 / 1000 * ((22624 / 10000 + d / 5) * (2 + 33936 / 10000 * d + 9 / 5 * d ^ 2))
      ≤ (8 - 3 * q) * ((8 / 5 * q + d / 5) * (2 + 12 / 5 * q * d + 9 / 5 * d ^ 2)) :=
    mul_le_mul (by linarith) b1 (by positivity) (by linarith)
  have b3 : (q + d + 1) ^ 2 ≤ (2415 / 1000 + d) ^ 2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  have b4 : 4 * d * (2415 / 1000 + d) ^ 2 ≤ 3755 / 1000 * ((22624 / 10000 + d / 5) * (2 + 33936 / 10000 * d + 9 / 5 * d ^ 2)) := by
    nlinarith [mul_pos d0 d0, mul_pos (mul_pos d0 d0) d0, mul_pos d0 (by linarith : 0 < 11 / 10 - d),
      mul_pos (mul_pos d0 d0) (by linarith : 0 < 11 / 10 - d)]
  have b5 : 4 * d * (q + d + 1) ^ 2 ≤ (8 - 3 * q) * ((8 / 5 * q + d / 5) * (2 + 12 / 5 * q * d + 9 / 5 * d ^ 2)) := by
    have := mul_le_mul_of_nonneg_left b3 (by linarith : 0 ≤ 4 * d); linarith
  have := mul_le_mul_of_nonneg_left b5 d0.le
  calc 4 * d ^ 2 * (q + d + 1) ^ 2 = d * (4 * d * (q + d + 1) ^ 2) := by ring
    _ ≤ _ := this
    _ = _ := by ring

set_option maxHeartbeats 1000000 in
theorem el_cases {q ν A B h g Mh m : ℝ} (hq : q ^ 2 = 2) (q0 : 0 < q) (n0 : 0 ≤ ν) (a0 : 0 ≤ A) (b0 : 0 ≤ B)
    (hg : g ≤ A * B) (hM : Mh ≤ 2 * ν ^ 2 - 2 + A ^ 2 + B ^ 2 + 2 * h ^ 2) (m0 : 0 ≤ m)
    (hm : m ^ 2 = (ν ^ 2 - 1 + h ^ 2) ^ 2 - A ^ 2 * (ν - 1) ^ 2 - B ^ 2 * (ν + 1) ^ 2 + A ^ 2 * B ^ 2 - 2 * h ^ 2 * g) :
    68 ≤ 45 - 3 * ν ^ 2 + 21 / 4 * (2 * A ^ 2 + 2 * B ^ 2 + 4 * h ^ 2) - 5 / 2 * Mh + 10 * m + 12 * q * ν
          + 3 / 2 * q * (2 * A ^ 2 - 2 * B ^ 2) ∨
    68 ≤ 80 + 4 * ν ^ 2 + 7 * (2 * A ^ 2 + 2 * B ^ 2 + 4 * h ^ 2) - 10 * Mh + q * (2 * A ^ 2 - 2 * B ^ 2) ∨
    68 ≤ 55 + ν ^ 2 + 8 * q * ν + 21 / 4 * (2 * A ^ 2 + 2 * B ^ 2 + 4 * h ^ 2) - 5 / 2 * Mh
          + 3 / 2 * q * (2 * A ^ 2 - 2 * B ^ 2) ∨
    68 ≤ 20 + 8 * ν ^ 2 := by
  have l : 1414 / 1000 < q := by by_contra hc; push_neg at hc; nlinarith
  have r : q < 1415 / 1000 := by by_contra hc; push_neg at hc; nlinarith
  have A2 := sq_nonneg A
  have B2 := sq_nonneg B
  have h2 := sq_nonneg h
  have cA : 0 ≤ (8 + 3 * q) * A ^ 2 := mul_nonneg (by linarith) A2
  have cB : 0 ≤ (8 - 3 * q) * B ^ 2 := mul_nonneg (by linarith) B2
  by_cases c2 : ν ^ 2 ≤ 2
  · right; left
    have p1 : 0 ≤ (4 + 2 * q) * A ^ 2 := mul_nonneg (by linarith) A2
    have p2 : 0 ≤ (4 - 2 * q) * B ^ 2 := mul_nonneg (by linarith) B2
    linarith
  by_cases c6 : 6 ≤ ν ^ 2
  · right; right; right; linarith
  push_neg at c2 c6
  obtain ⟨d, hd⟩ : ∃ d, d = ν - q := ⟨_, rfl⟩
  have hν : ν = q + d := by linarith
  have d0 : 0 < d := by by_contra hc; push_neg at hc; nlinarith
  have d1 : d < 11 / 10 := by by_contra hc; push_neg at hc; nlinarith
  have e2 : ν ^ 2 = 2 + 2 * q * d + d ^ 2 := by rw [hν]; linear_combination hq
  have e3 : q * ν = 2 + q * d := by rw [hν]; linear_combination hq
  by_cases c3 : 4 * d ^ 2 ≤ (8 + 3 * q) * A ^ 2 + (8 - 3 * q) * B ^ 2 + 16 * h ^ 2
  · right; right; left
    have e4 : 8 * q * ν = 8 * (q * ν) := by ring
    rw [e4, e3]; linarith
  push_neg at c3
  left
  have hR : (8 + 3 * q) * A ^ 2 + (8 - 3 * q) * B ^ 2 ≤ 4 * d ^ 2 := by linarith
  have AB : A * B ≤ ν ^ 2 - 1 := by
    have t1 : 0 ≤ d * (11 / 10 - d) := mul_nonneg d0.le (by linarith)
    have t2 : 0 ≤ (3 * q - 4) * A ^ 2 := mul_nonneg (by linarith) A2
    have t3 : 0 ≤ (5 - 3 * q) * B ^ 2 := mul_nonneg (by linarith) B2
    have t4 : 0 ≤ (2 * A - B) ^ 2 := sq_nonneg _
    have t5 : 0 < q * d := mul_pos q0 d0
    have t6 : 0 ≤ d ^ 2 := sq_nonneg d
    have t7 : 12 * (A * B) ≤ 44 / 10 * d := by linarith
    rw [e2]; linarith
  have low : (ν ^ 2 - 1) ^ 2 - A ^ 2 * (ν - 1) ^ 2 - B ^ 2 * (ν + 1) ^ 2 ≤ m ^ 2 := by
    rw [hm]
    have t2 : 0 ≤ h ^ 2 * (ν ^ 2 - 1 - A * B) := mul_nonneg h2 (by linarith)
    have t3 : h ^ 2 * g ≤ h ^ 2 * (A * B) := mul_le_mul_of_nonneg_left hg h2
    have t4 : 0 ≤ A ^ 2 * B ^ 2 := mul_nonneg A2 B2
    have t5 : 0 ≤ h ^ 2 * h ^ 2 := mul_nonneg h2 h2
    linarith
  have mid := middle hq l r d0 d1
  rw [← hν] at mid
  -- the loss from A, B is at most the B-vertex value
  have loss : (8 - 3 * q) * (A ^ 2 * (ν - 1) ^ 2 + B ^ 2 * (ν + 1) ^ 2) ≤ 4 * d ^ 2 * (ν + 1) ^ 2 := by
    have s1 : (8 - 3 * q) * (ν - 1) ^ 2 ≤ (8 + 3 * q) * (ν + 1) ^ 2 := by
      apply mul_le_mul (by linarith) _ (sq_nonneg _) (by linarith)
      nlinarith
    have s2 := mul_le_mul_of_nonneg_left s1 A2
    have s3 := mul_le_mul_of_nonneg_right hR (sq_nonneg (ν + 1))
    linarith
  have key : (1 + 2 / 5 * q * d + 4 / 5 * d ^ 2) ^ 2 ≤ m ^ 2 := by
    have c0 : 0 < 8 - 3 * q := by linarith
    have : (8 - 3 * q) * (1 + 2 / 5 * q * d + 4 / 5 * d ^ 2) ^ 2 ≤ (8 - 3 * q) * m ^ 2 := by
      have := mul_le_mul_of_nonneg_left low c0.le; linarith
    exact le_of_mul_le_mul_left this c0
  have fin : 1 + 2 / 5 * q * d + 4 / 5 * d ^ 2 ≤ m := by
    by_contra hc; push_neg at hc
    have : m ^ 2 < (1 + 2 / 5 * q * d + 4 / 5 * d ^ 2) ^ 2 := pow_lt_pow_left₀ hc m0 (by norm_num)
    linarith
  have e4 : 12 * q * ν = 12 * (q * ν) := by ring
  rw [e4, e3]; linarith
end FinsterForced
#print axioms FinsterForced.el_cases
