/-
Forced.lean: what least action forces on Obelisk words read as points of a causal fermion system.
Agent-written, 2026-12-26. Lean 4.15.0, Mathlib v4.15.0. No `sorry`, no new axioms (audit at the end).

A word P (P = P*, P^2 = 1, trace 0) becomes the point 1 + t P, with s = t^2.
NOT proved here, used on paper only:
  (a) two Hermitian involutions of trace 0 on C^{2n} have n principal cosines (two-projection theorem);
      in `least_action` they enter through the two trace identities t1, t2;
  (b) `2n+1` mutually other words exist on C^{2n} only if 2^n divides 2n (Clifford modules);
      Lean checks the arithmetic that then leaves n = 1, 2.
-/
import Mathlib
open Finset BigOperators Matrix
namespace FinsterForced

section S1
/-- Pointwise inequality, in the sums `P = Σ c⁺`, `B = Σ c⁻`, `Qp = Σ (c⁺)²`, `Qm = Σ (c⁻)²`. -/
theorem core_ineq (n κ P B Qp Qm : ℝ) (hn : 1 ≤ n) (hκ : 0 ≤ κ) (hκ' : κ * (2 * n) ≤ 2 * n + 1)
    (hP : 0 ≤ P) (hB : 0 ≤ B) (hBn : B ≤ n) (h1 : P ^ 2 ≤ n * Qp) (h2 : Qm ≤ B) :
    8 * (P - B) + 8 / (n + 1) * ((P - B) ^ 2 + (Qp + Qm))
        + 4 * κ * (n ^ 2 + 4 * n * (P - B) + 4 * n / (n + 1) * ((P - B) ^ 2 + (Qp + Qm)))
      ≤ 8 * P + 16 * Qp - 8 / n * P ^ 2 + 4 * κ * (n + 2 * P) ^ 2 := by
  have hn0 : 0 < n := by linarith
  have hn1 : 0 < n + 1 := by linarith
  -- multiply by n (n+1)
  rw [← sub_nonneg]
  have key : 8 * P + 16 * Qp - 8 / n * P ^ 2 + 4 * κ * (n + 2 * P) ^ 2
      - (8 * (P - B) + 8 / (n + 1) * ((P - B) ^ 2 + (Qp + Qm))
        + 4 * κ * (n ^ 2 + 4 * n * (P - B) + 4 * n / (n + 1) * ((P - B) ^ 2 + (Qp + Qm))))
      = (8 * ((2 * n + 1) - κ * (2 * n)) * (n * Qp - P ^ 2)
          + n * (8 + 16 * κ * n) * ((n + 1) * B + 2 * P * B - B ^ 2 - Qm)) / (n * (n + 1)) := by
    rw [eq_div_iff (by positivity)]
    have e1 : 8 / n * (n * (n + 1)) = 8 * (n + 1) := by field_simp; ring
    have e2 : 8 / (n + 1) * (n * (n + 1)) = 8 * n := by field_simp; ring
    have e3 : 4 * n / (n + 1) * (n * (n + 1)) = 4 * n * n := by field_simp; ring
    linear_combination (-(P ^ 2)) * e1 - ((P - B) ^ 2 + (Qp + Qm)) * e2
      - 4 * κ * ((P - B) ^ 2 + (Qp + Qm)) * e3
  rw [key]
  apply div_nonneg _ (by positivity)
  have a1 : 0 ≤ (2 * n + 1) - κ * (2 * n) := by linarith
  have a2 : 0 ≤ n * Qp - P ^ 2 := by linarith
  have a3 : 0 ≤ (n + 1) * B + 2 * P * B - B ^ 2 - Qm := by
    nlinarith [mul_nonneg hP hB, mul_nonneg hB (by linarith : 0 ≤ n - B)]
  have a4 : 0 ≤ n * (8 + 16 * κ * n) := by positivity
  have h5 := mul_nonneg a1 a2
  have h6 := mul_nonneg a4 a3
  have : 8 * ((2 * n + 1) - κ * (2 * n)) * (n * Qp - P ^ 2)
      = 8 * (((2 * n + 1) - κ * (2 * n)) * (n * Qp - P ^ 2)) := by ring
  rw [this]; linarith

variable {n : ℕ}

/-- Lagrangian plus `κ` times the boundedness term at `τ² = 2`, from the principal cosines `c`:
the `2n` eigenvalue moduli come in pairs with sum `2 u_a` and square sum `4 u_a² - 2`. -/
noncomputable def u (c : Fin n → ℝ) (a : Fin n) : ℝ := 1 + 2 * max (c a) 0
noncomputable def Lag (κ : ℝ) (c : Fin n → ℝ) : ℝ :=
  4 * ∑ a, u c a ^ 2 - 2 * n - 2 / n * (∑ a, u c a) ^ 2 + κ * (2 * ∑ a, u c a) ^ 2

theorem lag_ge (hn : 0 < n) (κ : ℝ) (hκ : 0 ≤ κ) (hκ' : κ * (2 * n) ≤ 2 * n + 1)
    (c : Fin n → ℝ) (hc : ∀ a, -1 ≤ c a) :
    8 * ∑ a, c a + 8 / (n + 1) * ((∑ a, c a) ^ 2 + ∑ a, c a ^ 2)
        + 4 * κ * (n ^ 2 + 4 * n * ∑ a, c a
          + 4 * n / (n + 1) * ((∑ a, c a) ^ 2 + ∑ a, c a ^ 2)) ≤ Lag κ c := by
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  set p : Fin n → ℝ := fun a => max (c a) 0
  set b : Fin n → ℝ := fun a => max (-(c a)) 0
  have e1 : ∀ a, c a = p a - b a := by
    intro a; simp only [p, b]
    rcases le_total (c a) 0 with h | h
    · rw [max_eq_right h, max_eq_left (by linarith)]; ring
    · rw [max_eq_left h, max_eq_right (by linarith)]; ring
  have e2 : ∀ a, c a ^ 2 = p a ^ 2 + b a ^ 2 := by
    intro a; simp only [p, b]
    rcases le_total (c a) 0 with h | h
    · rw [max_eq_right h, max_eq_left (by linarith)]; ring
    · rw [max_eq_left h, max_eq_right (by linarith)]; ring
  have p0 : ∀ a, 0 ≤ p a := fun a => le_max_right _ _
  have b0 : ∀ a, 0 ≤ b a := fun a => le_max_right _ _
  have b1 : ∀ a, b a ≤ 1 := fun a => max_le (by linarith [hc a]) (by norm_num)
  have s1 : ∑ a, c a = ∑ a, p a - ∑ a, b a := by
    rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun a _ => e1 a
  have s2 : ∑ a, c a ^ 2 = ∑ a, p a ^ 2 + ∑ a, b a ^ 2 := by
    rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun a _ => e2 a
  have s3 : ∑ a, u c a = n + 2 * ∑ a, p a := by
    simp only [u, Finset.sum_add_distrib, ← Finset.mul_sum]; simp [p]
  have s4 : ∑ a, u c a ^ 2 = n + 4 * ∑ a, p a + 4 * ∑ a, p a ^ 2 := by
    have : ∀ a, u c a ^ 2 = 1 + 4 * p a + 4 * p a ^ 2 := by intro a; simp only [u, p]; ring
    simp only [this, Finset.sum_add_distrib, ← Finset.mul_sum]; simp
  have q1 : (∑ a, p a) ^ 2 ≤ n * ∑ a, p a ^ 2 := by
    have := sq_sum_le_card_mul_sum_sq (s := (univ : Finset (Fin n))) (f := p); simpa using this
  have q2 : ∑ a, b a ^ 2 ≤ ∑ a, b a :=
    Finset.sum_le_sum fun a _ => by nlinarith [b0 a, b1 a]
  have q3 : ∑ a, b a ≤ n := by
    calc ∑ a, b a ≤ ∑ _a : Fin n, (1 : ℝ) := Finset.sum_le_sum fun a _ => b1 a
      _ = n := by simp
  have := core_ineq n κ (∑ a, p a) (∑ a, b a) (∑ a, p a ^ 2) (∑ a, b a ^ 2) hn1 hκ hκ'
    (Finset.sum_nonneg fun a _ => p0 a) (Finset.sum_nonneg fun a _ => b0 a) q3 q1 q2
  rw [s1, s2]
  refine this.trans (le_of_eq ?_)
  unfold Lag; rw [s3, s4]; field_simp; ring
end S1

section S2
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d]

/-- A weighted sum of vectors that all have the same pairing `α` with `e`. -/
theorem weighted_cs {X : Type*} [Fintype X] (c : ι → ℝ) (h1 : ∑ i, c i = 1) (T : ι → X → ℂ)
    (E : X → ℂ) (α ε : ℝ) (hE : ∑ x, E x * star (E x) = ε) (hε : 0 < ε)
    (hT : ∀ i, ∑ x, T i x * star (E x) = α) :
    α ^ 2 / ε ≤ (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)).re := by
  set l : ℝ := α / ε
  have hT' : ∀ i, ∑ x, E x * star (T i x) = α := by
    intro i
    have := congrArg star (hT i)
    simpa [star_sum, mul_comm] using this
  have hc : ∑ i, (c i : ℂ) = 1 := by exact_mod_cast h1
  have pos : 0 ≤ (∑ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)).re := by
    rw [Complex.re_sum]
    refine Finset.sum_nonneg fun x _ => ?_
    have : ∀ z : ℂ, 0 ≤ (z * star z).re := by
      intro z; rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg z
    exact this _
  have ex : ∑ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)
      = (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)) - 2 * l * α + l ^ 2 * ε := by
    have a : ∀ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)
        = (∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x)))
          - l * (∑ i, (c i : ℂ) * (T i x * star (E x))) - l * (∑ i, (c i : ℂ) * (E x * star (T i x)))
          + l ^ 2 * (E x * star (E x)) := by
      intro x
      have st : star (∑ i, (c i : ℂ) * T i x - l * E x) = ∑ i, (c i : ℂ) * star (T i x) - l * star (E x) := by
        simp [star_sum]
      rw [st, sub_mul, mul_sub, mul_sub, Finset.sum_mul_sum]
      have b1 : ∑ i, ∑ j, (c i : ℂ) * T i x * ((c j : ℂ) * star (T j x))
          = ∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x)) :=
        Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
      have b2 : (∑ i, (c i : ℂ) * T i x) * (l * star (E x)) = l * ∑ i, (c i : ℂ) * (T i x * star (E x)) := by
        rw [Finset.sum_mul, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
      have b3 : (l * E x) * (∑ i, (c i : ℂ) * star (T i x)) = l * ∑ i, (c i : ℂ) * (E x * star (T i x)) := by
        rw [Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
      rw [b1, b2, b3]; ring
    simp_rw [a, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, hE]
    have g1 : ∑ x, ∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x))
        = ∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x) := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ => by rw [Finset.mul_sum]
    have g2 : ∀ (W : ι → X → ℂ), (∀ i, ∑ x, W i x = α) → ∑ x, ∑ i, (c i : ℂ) * W i x = α := by
      intro W hW
      rw [Finset.sum_comm]; simp_rw [← Finset.mul_sum, hW, ← Finset.sum_mul, hc, one_mul]
    rw [g1, g2 _ hT, g2 _ hT']; ring
  rw [ex] at pos
  have hl : l * ε = α := div_mul_cancel₀ α hε.ne'
  have re : ((∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)) - 2 * l * α + l ^ 2 * ε).re
      = (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)).re - 2 * l * α + l ^ 2 * ε := by
    have h1 : (2 * (l : ℂ) * α) = ((2 * l * α : ℝ) : ℂ) := by push_cast; ring
    have h2 : ((l : ℂ) ^ 2 * ε) = ((l ^ 2 * ε : ℝ) : ℂ) := by push_cast; ring
    rw [h1, h2, Complex.add_re, Complex.sub_re, Complex.ofReal_re, Complex.ofReal_re]
  rw [re] at pos
  have h3 : α ^ 2 / ε = l * α := by simp only [l]; ring
  have h4 : l ^ 2 * ε = l * α := by rw [sq, mul_assoc, hl]
  rw [h3]; linarith

/-- The symmetric square of `U`, as a four-index array. -/
def sq4 (U : Matrix d d ℂ) (x : (d × d) × (d × d)) : ℂ :=
  U x.1.1 x.1.2 * U x.2.1 x.2.2 + U x.1.1 x.2.2 * U x.2.1 x.1.2

theorem swap4 (f : d → d → d → d → ℂ) :
    ∑ a, ∑ b, ∑ e, ∑ g, f a g e b = ∑ a, ∑ b, ∑ e, ∑ g, f a b e g := by
  refine Finset.sum_congr rfl fun a _ => ?_
  calc ∑ b, ∑ e, ∑ g, f a g e b = ∑ e, ∑ b, ∑ g, f a g e b := Finset.sum_comm
    _ = ∑ e, ∑ g, ∑ b, f a g e b := Finset.sum_congr rfl fun e _ => Finset.sum_comm
    _ = ∑ g, ∑ e, ∑ b, f a g e b := Finset.sum_comm

theorem sq4_inner (U V : Matrix d d ℂ) (hV : V.IsHermitian) :
    ∑ x, sq4 U x * star (sq4 V x) = 2 * (U * V).trace ^ 2 + 2 * (U * V * (U * V)).trace := by
  have hs : ∀ a b, star (V a b) = V b a := fun a b => hV.apply b a
  have t1 : (U * V).trace ^ 2 = ∑ a, ∑ b, ∑ e, ∑ g, U a b * V b a * (U e g * V g e) := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, sq]
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by rw [Finset.mul_sum]
  have t2 : (U * V * (U * V)).trace = ∑ a, ∑ b, ∑ e, ∑ g, U a b * V b e * (U e g * V g a) := by
    simp only [Matrix.trace, Matrix.diag]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Matrix.mul_apply, Finset.sum_comm]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_mul_sum]
  have ex : ∑ x, sq4 U x * star (sq4 V x)
      = ∑ a, ∑ b, ∑ e, ∑ g, (U a b * V b a * (U e g * V g e) + U a b * V b e * (U e g * V g a)
        + (U a g * V g a * (U e b * V b e) + U a g * V g e * (U e b * V b a))) := by
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun g _ => ?_
    simp only [sq4, star_add, star_mul', hs]; ring
  have s1 := swap4 (fun a b e g => U a b * V b a * (U e g * V g e))
  have s2 := swap4 (fun a b e g => U a b * V b e * (U e g * V g a))
  rw [ex]
  simp only [Finset.sum_add_distrib]
  rw [s1, s2, ← t1, ← t2]; ring

/-- **Second-moment bound.** For Hermitian involutions of trace zero on an `N`-dimensional space. -/
theorem second_moment (c : ι → ℝ) (h1 : ∑ i, c i = 1) (U : ι → Matrix d d ℂ)
    (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (hd : 0 < Fintype.card d) :
    (Fintype.card d : ℝ) / (Fintype.card d + 1) ≤
      (∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)).re := by
  set N : ℝ := (Fintype.card d : ℝ)
  have hN : 0 < N := by show (0 : ℝ) < (Fintype.card d : ℝ); exact_mod_cast hd
  have hE : ∑ x, sq4 (1 : Matrix d d ℂ) x * star (sq4 1 x) = ((2 * N * (N + 1) : ℝ) : ℂ) := by
    rw [sq4_inner _ _ Matrix.isHermitian_one]
    simp only [mul_one, Matrix.trace_one]; push_cast [N]; ring
  have hT : ∀ i, ∑ x, sq4 (U i) x * star (sq4 (1 : Matrix d d ℂ) x) = ((2 * N : ℝ) : ℂ) := by
    intro i
    rw [sq4_inner _ _ Matrix.isHermitian_one, mul_one, h0, hU, Matrix.trace_one]; push_cast [N]; ring
  have := weighted_cs c h1 (fun i => sq4 (U i)) (sq4 1) (2 * N) (2 * N * (N + 1)) hE (by positivity) hT
  have e : (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, sq4 (U i) x * star (sq4 (U j) x))
      = 2 * ∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [sq4_inner _ _ (hH j)]; ring
  rw [e] at this
  have e2 : ∀ z : ℂ, (2 * z).re = 2 * z.re := by intro z; simp
  rw [e2] at this
  have e3 : (2 * N) ^ 2 / (2 * N * (N + 1)) = 2 * (N / (N + 1)) := by field_simp; ring
  rw [e3] at this; linarith

theorem first_moment (c : ι → ℝ) (U : ι → Matrix d d ℂ) (hH : ∀ i, (U i).IsHermitian) :
    0 ≤ (∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace).re := by
  set M : Matrix d d ℂ := ∑ i, (c i : ℂ) • U i
  have hM : ∀ a b, star (M a b) = M b a := by
    intro a b
    simp only [M, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, star_sum, star_mul']
    refine Finset.sum_congr rfl fun i _ => ?_
    have := (hH i).apply b a
    rw [this]; simp
  have e : ∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace = (M * M).trace := by
    simp only [M, Finset.sum_mul, Finset.mul_sum, Matrix.trace_sum, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.trace_smul, smul_eq_mul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Matrix.trace_mul_comm (U i) (U j)]; ring
  rw [e]
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Complex.re_sum]
  refine Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => ?_
  rw [← hM a b, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg _
end S2

section S3
/-! ### The radius -/

/-- Below `t² = 2` an other pair is timelike: two real eigenvalues of different size. -/
theorem other_timelike {t : ℝ} (h0 : t ≠ 0) (h2 : t ^ 2 < 2) :
    ∃ l m : ℝ, l * l - 2 * l + (1 - t ^ 2) ^ 2 = 0 ∧ m * m - 2 * m + (1 - t ^ 2) ^ 2 = 0 ∧ |l| ≠ |m| := by
  have hp : 0 < t ^ 2 * (2 - t ^ 2) := mul_pos (by positivity) (by linarith)
  set r := Real.sqrt (t ^ 2 * (2 - t ^ 2))
  have hr : r * r = t ^ 2 * (2 - t ^ 2) := Real.mul_self_sqrt hp.le
  have r0 : 0 < r := Real.sqrt_pos.mpr hp
  have r1 : r ≤ 1 := by nlinarith [sq_nonneg (t ^ 2 - 1)]
  refine ⟨1 + r, 1 - r, by nlinarith, by nlinarith, ?_⟩
  rw [abs_of_pos (by linarith), abs_of_nonneg (by linarith)]; intro h; linarith

/-- Action of the `2p` signed mutually other words as a function of `s = τ²` (per unit of `n`). -/
noncomputable def wordAction (p s : ℝ) : ℝ := if s ≤ 2 then 2 * s * (2 - s + s / p) else 4 * s / p

/-- Among all radii `τ² ≥ 1`, the words have least action at `τ² = 2` when `p ≥ 3`. -/
theorem radius_forced (p s : ℝ) (hp : 3 ≤ p) (hs : 1 ≤ s) : wordAction p 2 ≤ wordAction p s := by
  have p0 : 0 < p := by linarith
  have e2 : wordAction p 2 = 8 / p := by unfold wordAction; rw [if_pos le_rfl]; ring
  rw [e2]; unfold wordAction
  split_ifs with h
  · have : 2 * s * (2 - s + s / p) - 8 / p = 2 / p * ((2 - s) * ((p - 1) * s - 2)) := by
      field_simp; ring
    have q : 0 ≤ (p - 1) * s - 2 := by nlinarith
    have := mul_nonneg (by positivity : 0 ≤ 2 / p) (mul_nonneg (by linarith : 0 ≤ 2 - s) q)
    linarith
  · exact div_le_div_of_nonneg_right (by linarith) p0.le

/-- For `p > 3` (two cells: `p = 5`) no other radius ties. -/
theorem radius_unique (p s : ℝ) (hp : 3 < p) (hs : 1 ≤ s) (h2 : s ≠ 2) :
    wordAction p 2 < wordAction p s := by
  have p0 : 0 < p := by linarith
  have e2 : wordAction p 2 = 8 / p := by unfold wordAction; rw [if_pos le_rfl]; ring
  rw [e2]; unfold wordAction
  split_ifs with h
  · have h' : s < 2 := lt_of_le_of_ne h h2
    have e : 2 * s * (2 - s + s / p) - 8 / p = 2 / p * ((2 - s) * ((p - 1) * s - 2)) := by
      field_simp; ring
    have q : 0 < (p - 1) * s - 2 := by nlinarith
    have := mul_pos (by positivity : 0 < 2 / p) (mul_pos (by linarith : 0 < 2 - s) q)
    linarith
  · exact div_lt_div_of_pos_right (by linarith [not_le.mp h]) p0

/-! ### Above the critical radius the words lose -/

def D (s c : ℝ) : ℝ := 2 * s * (1 + c) * (2 - s * (1 - c))

theorem D_nonpos {s c : ℝ} (hs : 0 ≤ s) (h1 : -1 ≤ c) (h2 : 2 ≤ s * (1 - c)) : max 0 (D s c) = 0 := by
  apply max_eq_left
  unfold D
  have := mul_nonneg (mul_nonneg (by linarith : 0 ≤ 2 * s) (by linarith : 0 ≤ 1 + c))
    (by linarith : 0 ≤ s * (1 - c) - 2)
  linarith

/-- Split one point into two halves that keep all their other costs but cost less with each other. -/
theorem splitting {ι : Type*} [Fintype ι] [DecidableEq ι] (w : ι → ℝ) (L : ι → ι → ℝ)
    (hL : ∀ i j, L i j = L j i) (o : ι) (m : ℝ) (L' : Option ι → Option ι → ℝ)
    (h1 : ∀ i j, L' (some i) (some j) = L i j)
    (h2 : ∀ j, L' none (some j) = if j = o then m else L o j)
    (h3 : ∀ j, L' (some j) none = if j = o then m else L o j) (h4 : L' none none = L o o)
    (w' : Option ι → ℝ) (g1 : w' none = w o / 2)
    (g2 : ∀ i, w' (some i) = w i - if i = o then w o / 2 else 0) :
    ∑ i, ∑ j, w' i * w' j * L' i j = (∑ i, ∑ j, w i * w j * L i j) - w o ^ 2 / 2 * (L o o - m) := by
  set S := ∑ j, w j * L o j
  have a0 : ∑ j, w' (some j) * L o j = S - w o / 2 * L o o := by
    simp only [g2, sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, if_true]
  have a1 : ∑ i, ∑ j, w' (some i) * w' (some j) * L i j
      = (∑ i, ∑ j, w i * w j * L i j) - w o * S + w o ^ 2 / 4 * L o o := by
    have b : ∀ i, ∑ j, w' (some i) * w' (some j) * L i j
        = w' (some i) * ((∑ j, w j * L i j) - w o / 2 * L o i) := by
      intro i
      simp only [mul_assoc, ← Finset.mul_sum]
      congr 1
      simp only [g2, sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.sum_ite_eq',
        Finset.mem_univ, if_true, hL i o]
    simp_rw [b, g2, sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, if_true, mul_sub, Finset.sum_sub_distrib]
    have b2 : ∑ i, w i * (w o / 2 * L o i) = w o / 2 * S := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
    have b3 : ∑ i, w i * ∑ j, w j * L i j = ∑ i, ∑ j, w i * w j * L i j := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [b2, b3]; ring
  have a2 : ∑ j, w' (some j) * (if j = o then m else L o j) = S - w o / 2 * L o o - w o / 2 * (L o o - m) := by
    have : ∀ j, w' (some j) * (if j = o then m else L o j)
        = w' (some j) * L o j - if j = o then w' (some o) * (L o o - m) else 0 := by
      intro j; by_cases h : j = o
      · subst h; rw [if_pos rfl, if_pos rfl]; ring
      · simp [h]
    simp_rw [this, Finset.sum_sub_distrib, a0, Finset.sum_ite_eq', Finset.mem_univ, if_true, g2]
    simp only [if_true, eq_self_iff_true]; ring
  simp only [Fintype.sum_option, h1, h2, h3, h4, g1, Finset.sum_add_distrib, a1]
  have c1 : ∑ x, w o / 2 * w' (some x) * (if x = o then m else L o x)
      = w o / 2 * (S - w o / 2 * L o o - w o / 2 * (L o o - m)) := by
    rw [← a2, Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  have c2 : ∑ x, w' (some x) * (w o / 2) * (if x = o then m else L o x)
      = w o / 2 * (S - w o / 2 * L o o - w o / 2 * (L o o - m)) := by
    rw [← a2, Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  rw [c1, c2]; ring

/-- For `s > 2` the tilt that makes splitting pay: with `r = 1 - 2/s`, the tilted halves still cost
nothing with every other word, and cost each other less than a word costs itself. -/
theorem tilt {s : ℝ} (hs : 2 < s) :
    ∃ a b : ℝ, a ^ 2 + b ^ 2 = 1 ∧ 0 < b ∧ max 0 (D s b) = 0 ∧ max 0 (D s (-b)) = 0 ∧
      max 0 (D s (-a)) = 0 ∧ max 0 (D s 0) = 0 ∧ max 0 (D s (a ^ 2 - b ^ 2)) < max 0 (D s 1) := by
  have s0 : 0 < s := by linarith
  set r := 1 - 2 / s
  have hr : s * r = s - 2 := by simp only [r]; field_simp
  have r0 : 0 < r := by by_contra h; nlinarith [not_lt.mp h]
  have r1 : r < 1 := by have : 0 < 2 / s := by positivity
                        simp only [r]; linarith
  have q : 0 ≤ 1 - r ^ 2 := by nlinarith
  have ha := Real.sq_sqrt q
  have a0 := Real.sqrt_nonneg (1 - r ^ 2)
  set a := Real.sqrt (1 - r ^ 2)
  have a1 : a ≤ 1 := by nlinarith
  refine ⟨a, r, by linarith, r0, D_nonpos s0.le (by linarith) (by nlinarith),
    D_nonpos s0.le (by linarith) (by nlinarith), D_nonpos s0.le (by linarith) (by nlinarith),
    D_nonpos s0.le (by linarith) (by linarith), ?_⟩
  have e1 : max 0 (D s 1) = 8 * s := by unfold D; rw [max_eq_right (by nlinarith)]; ring
  rw [e1]
  apply max_lt (by linarith)
  have : a ^ 2 - r ^ 2 = 1 - 2 * r ^ 2 := by linarith
  rw [this]; unfold D
  have r2 : 0 < r ^ 2 := by positivity
  nlinarith [mul_pos s0 r2, mul_pos (mul_pos s0 s0) r2, mul_nonneg q (mul_pos s0 r2).le,
    mul_nonneg (mul_nonneg s0.le q) (mul_pos s0 r2).le]

/-! ### At `τ² = 2` least action forces words -/

/-- If all pair cosines are `-1` or non-negative and the pooled mean is zero, every cosine is
`0`, `1` or `-1`: the points are words of a mutually other set and their opposites. -/
theorem rigid {ι : Type*} [Fintype ι] {p : ℕ} (w : ι → ℝ) (hw : ∀ i, 0 < w i) (x : ι → Fin p → ℝ)
    (hx : ∀ i, ∑ a, x i a * x i a = 1) (hm : ∀ a, ∑ i, w i * x i a = 0)
    (hc : ∀ i j, ∑ a, x i a * x j a = -1 ∨ 0 ≤ ∑ a, x i a * x j a) (i k : ι) :
    ∑ a, x i a * x k a = 0 ∨ ∑ a, x i a * x k a = 1 ∨ ∑ a, x i a * x k a = -1 := by
  have m0 : ∑ j, w j * ∑ a, x i a * x j a = 0 := by
    simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    have : ∀ a, ∑ j, w j * (x i a * x j a) = x i a * ∑ j, w j * x j a := by
      intro a; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    simp [this, hm]
  obtain ⟨j, hj⟩ : ∃ j, ∑ a, x i a * x j a = -1 := by
    by_contra h; push_neg at h
    have nn : ∀ j, 0 ≤ w j * ∑ a, x i a * x j a := fun j =>
      mul_nonneg (hw j).le ((hc i j).resolve_left (h j))
    have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => nn j).mp m0 i (Finset.mem_univ i)
    rw [hx i, mul_one] at this; exact (hw i).ne' this
  have opp : ∀ a, x j a = -x i a := by
    have : ∑ a, (x i a + x j a) ^ 2 = 0 := by
      have e : ∀ a, (x i a + x j a) ^ 2 = x i a * x i a + 2 * (x i a * x j a) + x j a * x j a := by
        intro a; ring
      simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum, hx, hj]; norm_num
    intro a
    have := (Finset.sum_eq_zero_iff_of_nonneg fun a _ => sq_nonneg _).mp this a (Finset.mem_univ a)
    have := pow_eq_zero_iff (two_ne_zero) |>.mp this; linarith
  have flip : ∑ a, x j a * x k a = -∑ a, x i a * x k a := by
    rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun a _ => by rw [opp a]; ring
  rcases hc i k with h | h
  · exact Or.inr (Or.inr h)
  · rcases hc j k with h' | h'
    · rw [flip] at h'; exact Or.inr (Or.inl (by linarith))
    · rw [flip] at h'; exact Or.inl (by linarith)

/-- Mutually other sets of size `2n + 1` on `ℂ^{2n}` need `2^n ∣ 2n`, so `n = 1` or `n = 2`. -/
theorem only_one_and_two {n : ℕ} (hn : 0 < n) (h : 2 ^ n ∣ 2 * n) : n = 1 ∨ n = 2 := by
  have h1 := Nat.le_of_dvd (by omega) h
  by_contra hc; push_neg at hc
  have h3 : 3 ≤ n := by omega
  have : ∀ m, 3 ≤ m → 2 * m < 2 ^ m := by
    intro m hm; induction m, hm using Nat.le_induction with
    | base => norm_num
    | succ k hk ih => rw [pow_succ]; omega
  have := this n h3; omega

/-! ### Firing every positive comparison -/

/-- The words and pair sums of a mutually other family are closed under firing: whenever two of
them are other, the trace `x + y` is again one of them. -/
theorem firing_closed {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {m : ℕ}
    (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (hB : ∀ v, B v v = 0) (v : Fin m → V)
    (h : ∀ i j, i ≠ j → B (v i) (v j) = 1) (x y : V)
    (hx : (∃ i, x = v i) ∨ ∃ i j, i ≠ j ∧ x = v i + v j)
    (hy : (∃ i, y = v i) ∨ ∃ i j, i ≠ j ∧ y = v i + v j) (hxy : B x y = 1) :
    (∃ i, x + y = v i) ∨ ∃ i j, i ≠ j ∧ x + y = v i + v j := by
  have two : ∀ z : V, z + z = 0 := by
    intro z; have : (2 : ZMod 2) • z = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at this
  have val : ∀ i j, B (v i) (v j) = if i = j then 0 else 1 := by
    intro i j; by_cases e : i = j
    · subst e; simp [hB]
    · simp [e, h i j e]
  rcases hx with ⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩ <;> rcases hy with ⟨k, rfl⟩ | ⟨k, l, hkl, rfl⟩
  · refine Or.inr ⟨i, k, fun e => ?_, rfl⟩
    subst e; simp [hB] at hxy
  · simp only [map_add, val] at hxy
    by_cases a : i = k
    · subst a; left; exact ⟨l, by rw [← add_assoc, two, zero_add]⟩
    · by_cases b : i = l
      · subst b; left; exact ⟨k, by rw [add_comm (v k), ← add_assoc, two, zero_add]⟩
      · simp [a, b] at hxy
  · simp only [map_add, LinearMap.add_apply, val] at hxy
    by_cases a : i = k
    · subst a; left; exact ⟨j, by rw [add_comm (v i), add_assoc, two, add_zero]⟩
    · by_cases b : j = k
      · subst b; left; exact ⟨i, by rw [add_assoc, two, add_zero]⟩
      · simp [a, b] at hxy
  · simp only [map_add, LinearMap.add_apply, val] at hxy
    by_cases a : i = k
    · subst a
      by_cases c : j = l
      · subst c; simp [hij, hij.symm] at hxy
      · exact Or.inr ⟨j, l, c, by rw [add_comm (v i) (v j), add_assoc, ← add_assoc (v i), two, zero_add]⟩
    · by_cases b : i = l
      · subst b
        by_cases c : j = k
        · subst c; simp [hij, hij.symm] at hxy
        · exact Or.inr ⟨j, k, c, by
            rw [add_comm (v i) (v j), add_comm (v k), add_assoc, ← add_assoc (v i), two, zero_add]⟩
      · by_cases c : j = k
        · subst c; exact Or.inr ⟨i, l, b, by rw [add_assoc, ← add_assoc (v j), two, zero_add]⟩
        · by_cases d : j = l
          · subst d; exact Or.inr ⟨i, k, a, by
              rw [add_comm (v k), add_assoc, ← add_assoc (v j), two, zero_add]⟩
          · simp [a, b, c, d] at hxy; try exact absurd hxy (by decide)
end S3

section S4
theorem pull {ι : Type*} [Fintype ι] (K : ℝ) (f : ι → ι → ℝ) :
    ∑ i, ∑ j, K * f i j = K * ∑ i, ∑ j, f i j := by
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]

/-- **Main bound.** `U i` Hermitian, `U i ² = 1`, trace `0` on `ℂ^{2n}`: the points `1 + √2 U i`.
`γ i j` are the `n` principal cosines of the pair, characterised by the two traces. For every finite
weighting and every boundedness multiplier `0 ≤ κ ≤ 1 + 1/(2n)`, the action is at least the value
that `2n + 1` mutually other words would have. -/
theorem least_action {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d] {n : ℕ} (hn : 0 < n)
    (hd : Fintype.card d = 2 * n) (κ : ℝ) (hκ : 0 ≤ κ) (hκ' : κ * (2 * n) ≤ 2 * n + 1)
    (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i) (h1 : ∑ i, c i = 1) (U : ι → Matrix d d ℂ)
    (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (γ : ι → ι → Fin n → ℝ) (hγ : ∀ i j a, -1 ≤ γ i j a)
    (t1 : ∀ i j, (U i * U j).trace = ((2 * ∑ a, γ i j a : ℝ) : ℂ))
    (t2 : ∀ i j, (U i * U j * (U i * U j)).trace = ((4 * ∑ a, γ i j a ^ 2 - 2 * n : ℝ) : ℂ)) :
    8 * n / (2 * n + 1) + 4 * κ * (n ^ 2 * (1 + 4 / (2 * n + 1)))
      ≤ ∑ i, ∑ j, c i * c j * Lag κ (γ i j) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have m1 := first_moment c U hH
  have m2 := second_moment c h1 U hH hU h0 (by omega)
  have cd : (Fintype.card d : ℝ) = 2 * n := by exact_mod_cast hd
  rw [cd] at m2
  set X := ∑ i, ∑ j, c i * c j * ∑ a, γ i j a
  set Y := ∑ i, ∑ j, c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)
  have W : ∑ i, ∑ j, c i * c j = 1 := by rw [← Finset.sum_mul_sum, h1, one_mul]
  have x1 : (∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace).re = 2 * X := by
    have e : ∀ i j, (c i * c j : ℂ) * (U i * U j).trace
        = ((2 * (c i * c j * ∑ a, γ i j a) : ℝ) : ℂ) := by
      intro i j; rw [t1]; push_cast; ring
    simp_rw [e, ← Complex.ofReal_sum, Complex.ofReal_re]
    exact pull 2 fun i j => c i * c j * ∑ a, γ i j a
  have x2 : (∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)).re
      = 4 * Y - 2 * n := by
    have e : ∀ i j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
        = ((4 * (c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)) - 2 * n * (c i * c j) : ℝ) : ℂ) := by
      intro i j; rw [t1, t2]; push_cast; ring
    simp_rw [e, ← Complex.ofReal_sum, Complex.ofReal_re, Finset.sum_sub_distrib]
    rw [pull 4 fun i j => c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2),
      pull (2 * n) fun i j => c i * c j, W, mul_one]
  rw [x1] at m1; rw [x2] at m2
  have Y1 : n * (n + 1) / (2 * n + 1) ≤ Y := by
    have : (n : ℝ) * (n + 1) / (2 * n + 1) = (2 * n / (2 * n + 1) + 2 * n) / 4 := by field_simp; ring
    rw [this]; linarith
  have low : ∑ i, ∑ j, c i * c j * (8 * ∑ a, γ i j a + 8 / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)
        + 4 * κ * (n ^ 2 + 4 * n * ∑ a, γ i j a
          + 4 * n / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)))
      ≤ ∑ i, ∑ j, c i * c j * Lag κ (γ i j) :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
      mul_le_mul_of_nonneg_left (lag_ge hn κ hκ hκ' _ (hγ i j)) (mul_nonneg (hc i) (hc j))
  refine le_trans ?_ low
  have ex : ∑ i, ∑ j, c i * c j * (8 * ∑ a, γ i j a + 8 / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)
        + 4 * κ * (n ^ 2 + 4 * n * ∑ a, γ i j a
          + 4 * n / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)))
      = (8 + 16 * κ * n) * X + (8 + 16 * κ * n) / (n + 1) * Y + 4 * κ * n ^ 2 := by
    have e : ∀ i j, c i * c j * (8 * ∑ a, γ i j a + 8 / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)
        + 4 * κ * (n ^ 2 + 4 * n * ∑ a, γ i j a
          + 4 * n / (n + 1) * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)))
        = (8 + 16 * κ * n) * (c i * c j * ∑ a, γ i j a)
          + (8 + 16 * κ * n) / (n + 1) * (c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2))
          + 4 * κ * n ^ 2 * (c i * c j) := by intro i j; ring
    simp_rw [e, Finset.sum_add_distrib]
    rw [pull (8 + 16 * κ * n) fun i j => c i * c j * ∑ a, γ i j a,
      pull ((8 + 16 * κ * n) / (n + 1)) fun i j => c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2),
      pull (4 * κ * n ^ 2) fun i j => c i * c j, W, mul_one]
  rw [ex]
  have k0 : 0 ≤ 8 + 16 * κ * n := by positivity
  have p1 : 0 ≤ (8 + 16 * κ * n) * X := mul_nonneg k0 (by linarith)
  have p2 : (8 + 16 * κ * n) / (n + 1) * (n * (n + 1) / (2 * n + 1)) ≤ (8 + 16 * κ * n) / (n + 1) * Y :=
    mul_le_mul_of_nonneg_left Y1 (div_nonneg k0 (by positivity))
  have p3 : (8 + 16 * κ * n) / (n + 1) * (n * (n + 1) / (2 * n + 1)) + 4 * κ * n ^ 2
      = 8 * n / (2 * n + 1) + 4 * κ * (n ^ 2 * (1 + 4 / (2 * n + 1))) := by field_simp; ring
  linarith

/-- The `2p` signed words of `p` mutually other words, equal weights: the pair cosines are all `0`,
all `1` (same word) or all `-1` (opposite word). -/
theorem words_value {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (κ : ℝ) :
    ∑ k : Fin p × Bool, ∑ l : Fin p × Bool, (1 / (2 * p : ℝ)) * (1 / (2 * p)) *
      Lag κ (fun _ : Fin n => if k.1 = l.1 then (if k.2 = l.2 then (1 : ℝ) else -1) else 0)
      = 8 * n / p + 4 * κ * (n ^ 2 * (1 + 4 / p)) := by
  have n0 : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have p0 : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  have v1 : Lag κ (fun _ : Fin n => (1 : ℝ)) = 16 * n + 36 * κ * n ^ 2 := by
    unfold Lag u; simp; field_simp; ring
  have v2 : Lag κ (fun _ : Fin n => (-1 : ℝ)) = 4 * κ * n ^ 2 := by
    unfold Lag u; simp; field_simp; ring
  have v3 : Lag κ (fun _ : Fin n => (0 : ℝ)) = 4 * κ * n ^ 2 := by
    unfold Lag u; simp; field_simp; ring
  have key : ∀ k : Fin p × Bool, ∑ l : Fin p × Bool,
      Lag κ (fun _ : Fin n => if k.1 = l.1 then (if k.2 = l.2 then (1 : ℝ) else -1) else 0)
      = 16 * n + 32 * κ * n ^ 2 + 2 * p * (4 * κ * n ^ 2) := by
    rintro ⟨a, q⟩
    rw [Fintype.sum_prod_type]
    have : ∀ b : Fin p, ∑ v : Bool,
        Lag κ (fun _ : Fin n => if a = b then (if q = v then (1 : ℝ) else -1) else 0)
        = 2 * (4 * κ * n ^ 2) + if a = b then 16 * n + 32 * κ * n ^ 2 else 0 := by
      intro b
      by_cases h : a = b
      · cases q <;> simp only [h, if_true, Fintype.sum_bool, v1, v2] <;> simp [v1, v2] <;> ring
      · simp only [h, if_false, Fintype.sum_bool, v3]; ring
    simp_rw [this, Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      Finset.sum_ite_eq, Finset.mem_univ, if_true]
    ring
  simp_rw [← Finset.mul_sum, key]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
    Fintype.card_bool, nsmul_eq_mul]
  push_cast; field_simp; ring
end S4

section S5
variable {p : ℕ}

def dot (v w : Fin p → ℝ) : ℝ := ∑ a, v a * w a
/-- Signed word `±Γ_a` as a unit vector. -/
def word (k : Fin p × Bool) : Fin p → ℝ := fun b => if k.1 = b then (if k.2 then 1 else -1) else 0
/-- A tilted word `a Γ_e + b Γ_f`. -/
def tiltv (e f : Fin p) (a b : ℝ) : Fin p → ℝ := fun k => (if e = k then a else 0) + if f = k then b else 0

theorem dot_word (k l : Fin p × Bool) :
    dot (word k) (word l) = if k.1 = l.1 then (if k.2 = l.2 then 1 else -1) else 0 := by
  rcases k with ⟨a, u⟩; rcases l with ⟨b, v⟩
  simp only [dot, word, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  by_cases h : a = b
  · subst h; cases u <;> cases v <;> simp
  · simp [h, Ne.symm h]

theorem dot_tilt_word (e f : Fin p) (a b : ℝ) (l : Fin p × Bool) :
    dot (tiltv e f a b) (word l)
      = (if l.1 = e then a * (if l.2 then 1 else -1) else 0) + if l.1 = f then b * (if l.2 then 1 else -1) else 0 := by
  simp only [dot, word, tiltv, add_mul, ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  simp only [mul_ite, mul_zero]

theorem dot_tilt_tilt (e f : Fin p) (h : e ≠ f) (a b a' b' : ℝ) :
    dot (tiltv e f a b) (tiltv e f a' b') = a * a' + b * b' := by
  simp only [dot, tiltv, add_mul, ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq,
    Finset.mem_univ, if_true, if_neg h, if_neg h.symm]; ring

theorem dot_comm (v w : Fin p → ℝ) : dot v w = dot w v :=
  Finset.sum_congr rfl fun a _ => mul_comm _ _

/-- **Above the critical radius the words are never least.** For `s = τ² > 2` and `p ≥ 2` there are
`2p + 1` unit vectors with weights whose action is strictly below the action `4 s / p` of the words. -/
theorem words_lose (hp : 2 ≤ p) {s : ℝ} (hs : 2 < s) :
    ∃ (x : Option (Fin p × Bool) → Fin p → ℝ) (w : Option (Fin p × Bool) → ℝ),
      (∀ i, dot (x i) (x i) = 1) ∧ (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 ∧
      ∑ i, ∑ j, w i * w j * max 0 (D s (dot (x i) (x j))) < 4 * s / p := by
  obtain ⟨a, b, hab, b0, z1, z2, z3, z4, z5⟩ := tilt hs
  have p0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  let e : Fin p := ⟨0, by omega⟩
  let f : Fin p := ⟨1, by omega⟩
  have hef : e ≠ f := by intro h; have := congrArg Fin.val h; simp [e, f] at this
  let o : Fin p × Bool := (e, true)
  have zm : max 0 (D s (-1)) = 0 := by unfold D; simp
  -- cost of a tilted half with every other word is zero
  have tz : ∀ (q : ℝ), (q = b ∨ q = -b) → ∀ l : Fin p × Bool, l ≠ o →
      max 0 (D s (dot (tiltv e f a q) (word l))) = 0 := by
    rintro q hq ⟨k, t⟩ hl
    rw [dot_tilt_word]
    by_cases h1 : k = e
    · subst h1
      have : t = false := by cases t; rfl; exact absurd rfl hl
      subst this; simp only [if_true, if_neg hef]; simpa using z3
    · by_cases h2 : k = f
      · subst h2; simp only [if_neg h1, if_true, zero_add]
        rcases hq with rfl | rfl <;> cases t <;> simpa [z1, z2] using by assumption
      · simp only [if_neg h1, if_neg h2, zero_add]; simpa using z4
  have wz : ∀ l : Fin p × Bool, l ≠ o → max 0 (D s (dot (word o) (word l))) = 0 := by
    rintro ⟨k, t⟩ hl
    rw [dot_word]
    by_cases h1 : e = k
    · subst h1
      have : t = false := by cases t; rfl; exact absurd rfl hl
      subst this; simpa [o] using zm
    · simpa [o, h1] using z4
  let L : (Fin p × Bool) → (Fin p × Bool) → ℝ := fun i j => max 0 (D s (dot (word i) (word j)))
  let x : Option (Fin p × Bool) → Fin p → ℝ := fun i => match i with
    | none => tiltv e f a (-b)
    | some i => if i = o then tiltv e f a b else word i
  let w' : Option (Fin p × Bool) → ℝ := fun i => match i with
    | none => 1 / (2 * p) / 2
    | some i => 1 / (2 * p) - if i = o then (1 / (2 * p) / 2 : ℝ) else 0
  have unit1 : dot (tiltv e f a b) (tiltv e f a b) = 1 := by rw [dot_tilt_tilt _ _ hef]; nlinarith
  have unit2 : dot (tiltv e f a (-b)) (tiltv e f a (-b)) = 1 := by rw [dot_tilt_tilt _ _ hef]; nlinarith
  have loo : L o o = max 0 (D s 1) := by simp only [L, dot_word, if_true]
  have mid : dot (tiltv e f a (-b)) (tiltv e f a b) = a ^ 2 - b ^ 2 := by rw [dot_tilt_tilt _ _ hef]; ring
  have sp := splitting (fun _ : Fin p × Bool => 1 / (2 * p : ℝ)) L
    (fun i j => by simp only [L]; rw [dot_comm]) o (max 0 (D s (a ^ 2 - b ^ 2)))
    (fun i j => max 0 (D s (dot (x i) (x j))))
    (by
      intro i j; simp only [x]
      by_cases hi : i = o <;> by_cases hj : j = o
      · subst hi; subst hj; simp only [if_true]; rw [unit1, loo]
      · subst hi; simp only [if_true, if_neg hj]; rw [tz b (Or.inl rfl) j hj]; exact (wz j hj).symm
      · subst hj; simp only [if_true, if_neg hi]; rw [dot_comm, tz b (Or.inl rfl) i hi]
        simp only [L]; rw [dot_comm]; exact (wz i hi).symm
      · simp only [if_neg hi, if_neg hj])
    (by
      intro j; simp only [x]
      by_cases hj : j = o
      · subst hj; simp only [if_true]; rw [mid]
      · simp only [if_neg hj]; rw [tz (-b) (Or.inr rfl) j hj]; exact (wz j hj).symm)
    (by
      intro j; simp only [x]
      by_cases hj : j = o
      · subst hj; simp only [if_true]; rw [dot_comm, mid]
      · simp only [if_neg hj]; rw [dot_comm, tz (-b) (Or.inr rfl) j hj]; exact (wz j hj).symm)
    (by simp only [x]; rw [unit2, loo]) w' rfl (fun i => by simp only [w'])
  refine ⟨x, w', ?_, ?_, ?_, ?_⟩
  · rintro (_ | i)
    · exact unit2
    · by_cases hi : i = o
      · simp only [x, hi, if_true]; exact unit1
      · simp only [x, if_neg hi]; rw [dot_word]; simp
  · rintro (_ | i)
    · simp only [w']; positivity
    · simp only [w']; split_ifs
      · have : (0 : ℝ) < 1 / (2 * p) := by positivity
        linarith
      · simp only [sub_zero]; positivity
  · rw [Fintype.sum_option]
    simp only [w', Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true,
      Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool,
      nsmul_eq_mul]
    push_cast; field_simp; ring
  · rw [sp, loo]
    have v1 : max 0 (D s 1) = 8 * s := by unfold D; rw [max_eq_right (by nlinarith)]; ring
    have tot : ∑ i, ∑ j, 1 / (2 * p : ℝ) * (1 / (2 * p)) * L i j = 4 * s / p := by
      have row : ∀ i, ∑ j, L i j = 8 * s := by
        intro i
        rw [Finset.sum_eq_single i]
        · simp only [L, dot_word, if_true]; exact v1
        · rintro ⟨k, t⟩ _ hne
          simp only [L, dot_word]
          by_cases h1 : i.1 = k
          · have h2 : i.2 ≠ t := fun h2 => hne (Prod.ext h1.symm h2.symm)
            simp only [h1, if_true, if_neg h2]; exact zm
          · simp only [if_neg h1]; exact z4
        · simp
      simp_rw [← Finset.mul_sum, row]
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
        Fintype.card_bool, nsmul_eq_mul]
      push_cast; field_simp; ring
    rw [tot]
    have : 0 < (1 / (2 * p : ℝ)) ^ 2 / 2 * (max 0 (D s 1) - max 0 (D s (a ^ 2 - b ^ 2))) :=
      mul_pos (by positivity) (by linarith)
    linarith
end S5

end FinsterForced

#print axioms FinsterForced.core_ineq
#print axioms FinsterForced.lag_ge
#print axioms FinsterForced.weighted_cs
#print axioms FinsterForced.swap4
#print axioms FinsterForced.sq4_inner
#print axioms FinsterForced.second_moment
#print axioms FinsterForced.first_moment
#print axioms FinsterForced.other_timelike
#print axioms FinsterForced.radius_forced
#print axioms FinsterForced.radius_unique
#print axioms FinsterForced.D_nonpos
#print axioms FinsterForced.splitting
#print axioms FinsterForced.tilt
#print axioms FinsterForced.rigid
#print axioms FinsterForced.only_one_and_two
#print axioms FinsterForced.firing_closed
#print axioms FinsterForced.pull
#print axioms FinsterForced.least_action
#print axioms FinsterForced.words_value
#print axioms FinsterForced.dot_word
#print axioms FinsterForced.dot_tilt_word
#print axioms FinsterForced.dot_tilt_tilt
#print axioms FinsterForced.dot_comm
#print axioms FinsterForced.words_lose
