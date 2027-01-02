import Mathlib
/-! The law is not needed. Points are reflections `U` on `2n` dimensions (`U = U*`, `U² = 1`, trace 0), a pair has `n` cosines.
Under any law that costs at least the floor the words are least. One such law only counts pairs that are "with" each other; there only words are least. -/
open Finset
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


section Law
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d] {n : ℕ}

/-- The floor, from the cosines of a pair: 1 for a point with itself, 0 for another one or the opposite, not above 0 between. -/
noncomputable def floor (c : Fin n → ℝ) : ℝ :=
  ((∑ a, c a) / n + ((∑ a, c a) ^ 2 + ∑ a, c a ^ 2) / (n * (n + 1))) / 2

/-- **Any law above the floor** has the value of the words as its least value or more. -/
theorem any_law (hn : 0 < n) (hd : Fintype.card d = 2 * n) (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i) (h1 : ∑ i, c i = 1)
    (U : ι → Matrix d d ℂ) (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (γ : ι → ι → Fin n → ℝ)
    (t1 : ∀ i j, (U i * U j).trace = ((2 * ∑ a, γ i j a : ℝ) : ℂ))
    (t2 : ∀ i j, (U i * U j * (U i * U j)).trace = ((4 * ∑ a, γ i j a ^ 2 - 2 * n : ℝ) : ℂ))
    (F : ι → ι → ℝ) (hF : ∀ i j, floor (γ i j) ≤ F i j) :
    1 / (2 * (2 * n + 1)) ≤ ∑ i, ∑ j, c i * c j * F i j := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have m1 := first_moment c U hH
  have m2 := second_moment c h1 U hH hU h0 (by omega)
  have cd : (Fintype.card d : ℝ) = 2 * n := by exact_mod_cast hd
  rw [cd] at m2
  have W : ∑ i, ∑ j, c i * c j = 1 := by rw [← Finset.sum_mul_sum, h1, one_mul]
  set X := ∑ i, ∑ j, c i * c j * ∑ a, γ i j a with hX
  set Y := ∑ i, ∑ j, c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2) with hY
  have x1 : (∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace).re = 2 * X := by
    have e : ∀ i j, (c i * c j : ℂ) * (U i * U j).trace = ((2 * (c i * c j * ∑ a, γ i j a) : ℝ) : ℂ) := by
      intro i j; rw [t1]; push_cast; ring
    simp_rw [e, ← Complex.ofReal_sum, Complex.ofReal_re, ← mul_sum]
  have x2 : (∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)).re
      = 4 * Y - 2 * n := by
    have e : ∀ i j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
        = ((4 * (c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)) - 2 * n * (c i * c j) : ℝ) : ℂ) := by
      intro i j; rw [t1, t2]; push_cast; ring
    have k : ∑ i, ∑ j, 2 * (n : ℝ) * (c i * c j) = 2 * n := by
      have : ∀ i, ∑ j, 2 * (n : ℝ) * (c i * c j) = 2 * n * ∑ j, c i * c j := fun i => by rw [mul_sum]
      simp only [this]; rw [← mul_sum, W, mul_one]
    have k2 : ∑ i, ∑ j, 4 * (c i * c j * ((∑ a, γ i j a) ^ 2 + ∑ a, γ i j a ^ 2)) = 4 * Y := by
      rw [hY, mul_sum]; exact sum_congr rfl fun i _ => by rw [mul_sum]
    simp_rw [e, ← Complex.ofReal_sum, Complex.ofReal_re, Finset.sum_sub_distrib]
    rw [k, k2]
  rw [x1] at m1; rw [x2] at m2
  have hs : ∑ i, ∑ j, c i * c j * floor (γ i j) = (X / n + Y / (n * (n + 1))) / 2 := by
    rw [hX, hY]; simp only [sum_div, ← sum_add_distrib]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    unfold floor; ring
  have hle : ∑ i, ∑ j, c i * c j * floor (γ i j) ≤ ∑ i, ∑ j, c i * c j * F i j :=
    sum_le_sum fun i _ => sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hF i j) (mul_nonneg (hc i) (hc j))
  refine le_trans ?_ hle
  rw [hs]
  have hYl : n * (n + 1) / (2 * n + 1) ≤ Y := by
    have : (2 * (n : ℝ)) / (2 * n + 1) + 2 * n = 4 * (n * (n + 1) / (2 * n + 1)) := by field_simp; ring
    linarith
  have h3 : 1 / (2 * (n : ℝ) + 1) ≤ Y / (n * (n + 1)) := by
    rw [le_div_iff₀ (by positivity)]; have : 1 / (2 * (n : ℝ) + 1) * (n * (n + 1)) = n * (n + 1) / (2 * n + 1) := by ring
    rw [this]; exact hYl
  have h4 : 0 ≤ X / n := div_nonneg (by linarith) n0.le
  have h5 : 1 / (2 * (2 * (n : ℝ) + 1)) = 1 / (2 * n + 1) / 2 := by field_simp; ring
  rw [h5]; linarith

/-- The count: 1 if some cosine is positive (the pair is "with", timelike), else 0. -/
noncomputable def withCount (c : Fin n → ℝ) : ℝ := by classical exact if ∃ a, 0 < c a then 1 else 0

/-- No positive cosine: the floor is not above 0. And it is 0 only if all cosines are 0 or all are -1. -/
theorem floor_apart (hn : 0 < n) (c : Fin n → ℝ) (h1 : ∀ a, -1 ≤ c a) (h0 : ∀ a, c a ≤ 0) :
    floor c ≤ 0 ∧ (floor c = 0 → (∀ a, c a = 0) ∨ ∀ a, c a = -1) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  set S := ∑ a, c a with hS
  have s0 : S ≤ 0 := sum_nonpos fun a _ => h0 a
  have s1 : -(n : ℝ) ≤ S := by
    have := sum_le_sum fun a (_ : a ∈ (univ : Finset (Fin n))) => h1 a
    simpa using this
  have sq1 : ∀ a, c a ^ 2 ≤ -c a := fun a => by nlinarith [h1 a, h0 a]
  have q1 : ∑ a, c a ^ 2 ≤ -S := by rw [hS, ← sum_neg_distrib]; exact sum_le_sum fun a _ => sq1 a
  have q2 : S ^ 2 ≤ n * -S := by nlinarith
  have e : floor c = (n * S + S + S ^ 2 + ∑ a, c a ^ 2) / (2 * (n * (n + 1))) := by
    unfold floor; rw [← hS]; field_simp; ring
  have p : 0 < 2 * ((n : ℝ) * (n + 1)) := by positivity
  constructor
  · rw [e]; apply div_nonpos_of_nonpos_of_nonneg _ p.le; nlinarith
  · intro hz; rw [e, div_eq_zero_iff] at hz
    have hz : n * S + S + S ^ 2 + ∑ a, c a ^ 2 = 0 := by rcases hz with h | h; exact h; linarith
    have hS2 : S * (n + S) = 0 := by nlinarith
    rcases mul_eq_zero.1 hS2 with h | h
    · left; intro a; have := (sum_eq_zero_iff_of_nonpos fun a _ => h0 a).1 (hS ▸ h); exact this a (mem_univ a)
    · right
      have h6 : ∑ a, (c a + 1) = 0 := by rw [sum_add_distrib, ← hS]; simp; linarith
      intro a; have := (sum_eq_zero_iff_of_nonneg fun a _ => by linarith [h1 a]).1 h6 a (mem_univ a); linarith

theorem floor_le_one (hn : 0 < n) (c : Fin n → ℝ) (h1 : ∀ a, -1 ≤ c a) (h2 : ∀ a, c a ≤ 1) :
    floor c ≤ 1 ∧ (floor c = 1 → ∀ a, c a = 1) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  set S := ∑ a, c a with hS
  have s1 : S ≤ n := by have := sum_le_sum fun a (_ : a ∈ (univ : Finset (Fin n))) => h2 a; simpa using this
  have s2 : -(n : ℝ) ≤ S := by have := sum_le_sum fun a (_ : a ∈ (univ : Finset (Fin n))) => h1 a; simpa using this
  have q1 : ∑ a, c a ^ 2 ≤ n := by
    have := sum_le_sum fun a (_ : a ∈ (univ : Finset (Fin n))) => (by nlinarith [h1 a, h2 a] : c a ^ 2 ≤ 1); simpa using this
  have q2 : S ^ 2 ≤ n ^ 2 := by nlinarith
  have e : floor c = (n * S + S + S ^ 2 + ∑ a, c a ^ 2) / (2 * (n * (n + 1))) := by
    unfold floor; rw [← hS]; field_simp; ring
  have p : 0 < 2 * ((n : ℝ) * (n + 1)) := by positivity
  constructor
  · rw [e, div_le_one p]; nlinarith
  · intro hz; rw [e, div_eq_one_iff_eq p.ne'] at hz
    have h3 : S = n := by nlinarith
    have h6 : ∑ a, (1 - c a) = 0 := by rw [sum_sub_distrib, ← hS, h3]; simp
    intro a; have := (sum_eq_zero_iff_of_nonneg fun a _ => by linarith [h2 a]).1 h6 a (mem_univ a); linarith

theorem count_above (hn : 0 < n) (c : Fin n → ℝ) (h1 : ∀ a, -1 ≤ c a) (h2 : ∀ a, c a ≤ 1) : floor c ≤ withCount c := by
  classical
  unfold withCount; by_cases h : ∃ a, 0 < c a
  · rw [if_pos h]; exact (floor_le_one hn c h1 h2).1
  · rw [if_neg h]; push_neg at h; exact (floor_apart hn c h1 h).1

/-- **The count alone.** The share of pairs that are "with" each other is at least `1 / (4n + 2)`: one in ten for two cells. -/
theorem count_law (hn : 0 < n) (hd : Fintype.card d = 2 * n) (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i) (h1 : ∑ i, c i = 1)
    (U : ι → Matrix d d ℂ) (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (γ : ι → ι → Fin n → ℝ) (g1 : ∀ i j a, -1 ≤ γ i j a) (g2 : ∀ i j a, γ i j a ≤ 1)
    (t1 : ∀ i j, (U i * U j).trace = ((2 * ∑ a, γ i j a : ℝ) : ℂ))
    (t2 : ∀ i j, (U i * U j * (U i * U j)).trace = ((4 * ∑ a, γ i j a ^ 2 - 2 * n : ℝ) : ℂ)) :
    1 / (2 * (2 * n + 1)) ≤ ∑ i, ∑ j, c i * c j * withCount (γ i j) :=
  any_law hn hd c hc h1 U hH hU h0 γ t1 t2 _ fun i j => count_above hn _ (g1 i j) (g2 i j)

/-- **Only words.** If the count is least, each two points are the same, opposite, or other (all cosines 1, all -1, all 0). -/
theorem count_only_words (hn : 0 < n) (hd : Fintype.card d = 2 * n) (c : ι → ℝ) (hc : ∀ i, 0 < c i) (h1 : ∑ i, c i = 1)
    (U : ι → Matrix d d ℂ) (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (γ : ι → ι → Fin n → ℝ) (g1 : ∀ i j a, -1 ≤ γ i j a) (g2 : ∀ i j a, γ i j a ≤ 1)
    (t1 : ∀ i j, (U i * U j).trace = ((2 * ∑ a, γ i j a : ℝ) : ℂ))
    (t2 : ∀ i j, (U i * U j * (U i * U j)).trace = ((4 * ∑ a, γ i j a ^ 2 - 2 * n : ℝ) : ℂ))
    (he : ∑ i, ∑ j, c i * c j * withCount (γ i j) = 1 / (2 * (2 * n + 1))) (i j : ι) :
    (∀ a, γ i j a = 1) ∨ (∀ a, γ i j a = -1) ∨ ∀ a, γ i j a = 0 := by
  classical
  have l := any_law hn hd c (fun i => (hc i).le) h1 U hH hU h0 γ t1 t2 (fun i j => floor (γ i j)) fun _ _ => le_rfl
  rw [← he] at l
  have z : ∑ i, ∑ j, c i * c j * (withCount (γ i j) - floor (γ i j)) = 0 := by
    apply le_antisymm
    · simp only [mul_sub, sum_sub_distrib]; linarith
    · exact sum_nonneg fun i _ => sum_nonneg fun j _ => mul_nonneg (mul_nonneg (hc i).le (hc j).le)
        (sub_nonneg.2 (count_above hn _ (g1 i j) (g2 i j)))
  have z1 := (sum_eq_zero_iff_of_nonneg fun i _ => sum_nonneg fun j _ => mul_nonneg (mul_nonneg (hc i).le (hc j).le)
        (sub_nonneg.2 (count_above hn _ (g1 i j) (g2 i j)))).1 z i (mem_univ i)
  have z2 := (sum_eq_zero_iff_of_nonneg fun j _ => mul_nonneg (mul_nonneg (hc i).le (hc j).le)
        (sub_nonneg.2 (count_above hn _ (g1 i j) (g2 i j)))).1 z1 j (mem_univ j)
  have z3 : floor (γ i j) = withCount (γ i j) := by
    rcases mul_eq_zero.1 z2 with h | h
    · exact absurd h (mul_pos (hc i) (hc j)).ne'
    · linarith
  unfold withCount at z3; by_cases h : ∃ a, 0 < γ i j a
  · rw [if_pos h] at z3; exact Or.inl ((floor_le_one hn _ (g1 i j) (g2 i j)).2 z3)
  · rw [if_neg h] at z3; push_neg at h
    rcases (floor_apart hn _ (g1 i j) h).2 z3 with h | h
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
end Law

section Finster
variable {n : ℕ}
/-- **Finster's law is one of them:** his action of a pair, divided by that of a point with itself (`16 n`), is above the floor. -/
theorem finster_above (hn : 0 < n) (c : Fin n → ℝ) (hc : ∀ a, -1 ≤ c a) : floor c ≤ Lag 0 c / (16 * n) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have h := lag_ge hn 0 le_rfl (by rw [zero_mul]; positivity) c hc
  rw [le_div_iff₀ (by positivity)]
  refine le_trans (le_of_eq ?_) h
  unfold floor; field_simp; ring

/-- **"With" is timelike:** his action of a pair is 0 just when no cosine is positive, and it is never below 0. -/
theorem with_iff (hn : 0 < n) (c : Fin n → ℝ) : 0 ≤ Lag 0 c ∧ (Lag 0 c = 0 ↔ ∀ a, c a ≤ 0) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have q : (∑ a, u c a) ^ 2 ≤ n * ∑ a, u c a ^ 2 := by
    have := sq_sum_le_card_mul_sum_sq (s := (univ : Finset (Fin n))) (f := u c); simpa using this
  have u1 : ∀ a, 1 ≤ u c a := fun a => by unfold u; linarith [le_max_right (c a) 0]
  have l : 2 * ∑ a, (u c a ^ 2 - 1) ≤ Lag 0 c := by
    unfold Lag; rw [sum_sub_distrib]; simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one, zero_mul, add_zero]
    have : 2 / (n : ℝ) * (∑ a, u c a) ^ 2 ≤ 2 * ∑ a, u c a ^ 2 := by
      calc _ ≤ 2 / (n : ℝ) * (n * ∑ a, u c a ^ 2) := mul_le_mul_of_nonneg_left q (by positivity)
        _ = _ := by field_simp; ring
    linarith
  have p : ∀ a, 0 ≤ u c a ^ 2 - 1 := fun a => by nlinarith [u1 a]
  have s : 0 ≤ ∑ a, (u c a ^ 2 - 1) := sum_nonneg fun a _ => p a
  refine ⟨by linarith, fun h a => ?_, fun h => ?_⟩
  · have z : ∑ a, (u c a ^ 2 - 1) = 0 := by linarith
    have := (sum_eq_zero_iff_of_nonneg fun a _ => p a).1 z a (mem_univ a)
    have e : u c a = 1 := by nlinarith [u1 a]
    unfold u at e; have : max (c a) 0 = 0 := by linarith
    exact max_eq_right_iff.1 this
  · have e : ∀ a, u c a = 1 := fun a => by unfold u; rw [max_eq_right (h a)]; ring
    unfold Lag; simp only [e]; simp; field_simp; ring
end Finster

section OneTime
variable {D : ℕ}
/-- The square of a step, from a table `g` of the ways. -/
def size (g : Fin D → Fin D → ℝ) (x y : Fin D → ℝ) : ℝ := ∑ i, ∑ j, g i j * x i * y j

/-- **One table.** If no way is singled out and each single way is lightlike, the table is one number, off the diagonal. -/
theorem one_table (g : Fin D → Fin D → ℝ) (hp : ∀ (s : Equiv.Perm (Fin D)) i j, g (s i) (s j) = g i j)
    (h0 : ∀ i, g i i = 0) : ∃ a, ∀ x y, size g x y = a * ((∑ i, x i) * (∑ i, y i) - ∑ i, x i * y i) := by
  by_cases hD : ∃ p q : Fin D, p ≠ q
  · obtain ⟨p, q, hpq⟩ := hD
    have h : ∀ i j, g i j = if i = j then 0 else g p q := by
      intro i j; by_cases hij : i = j
      · subst hij; rw [if_pos rfl, h0]
      · rw [if_neg hij]
        have : ∃ s : Equiv.Perm (Fin D), s p = i ∧ s q = j := by
          refine ⟨(Equiv.swap p i).trans (Equiv.swap ((Equiv.swap p i) q) j), ?_, ?_⟩
          · simp only [Equiv.trans_apply, Equiv.swap_apply_left]
            apply Equiv.swap_apply_of_ne_of_ne
            · intro hc; have := congrArg (Equiv.swap p i) hc; simp at this; exact hpq this
            · exact hij
          · simp
        obtain ⟨s, rfl, rfl⟩ := this; exact hp s p q
    refine ⟨g p q, fun x y => ?_⟩
    unfold size; rw [sum_mul_sum, mul_sub, mul_sum, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    have : ∀ j, g i j * x i * y j = g p q * (x i * y j) - if i = j then g p q * (x i * y j) else 0 := by
      intro j; rw [h]; split_ifs <;> ring
    simp only [this, sum_sub_distrib, sum_ite_eq, mem_univ, if_true]
  · push_neg at hD
    refine ⟨0, fun x y => ?_⟩
    unfold size; rw [zero_mul]
    exact sum_eq_zero fun i _ => sum_eq_zero fun j _ => by rw [← hD i j, h0]; ring

/-- **One time, the rest space.** The step along all ways at once is of one kind, and all that is square to it is of the other. -/
theorem one_time (hD : 2 ≤ D) (a : ℝ) (ha : 0 < a) (g : Fin D → Fin D → ℝ)
    (h : ∀ x y, size g x y = a * ((∑ i, x i) * (∑ i, y i) - ∑ i, x i * y i)) :
    0 < size g (fun _ => 1) (fun _ => 1) ∧
      ∀ y, size g (fun _ => 1) y = 0 → y ≠ 0 → size g y y < 0 := by
  have hD' : (2 : ℝ) ≤ D := by exact_mod_cast hD
  constructor
  · rw [h]; simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
    apply mul_pos ha; nlinarith
  · intro y hy hne
    rw [h] at hy; simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one, one_mul] at hy
    have hs : ∑ i, y i = 0 := by
      have : a * ((D - 1) * ∑ i, y i) = 0 := by rw [← hy]; ring
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · rcases mul_eq_zero.1 h with h | h
        · linarith
        · exact h
    rw [h, hs]
    have : 0 < ∑ i, y i * y i := by
      obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
      exact sum_pos' (fun i _ => mul_self_nonneg _) ⟨i, mem_univ i, mul_self_pos.2 hi⟩
    nlinarith

/-- If the table must stay the same when one way is turned round, no table is left. (First read as "it needs a before and an after". That was too strong:
let the table turn along, and no order is needed. See `NoArrow.lean`.) -/
theorem no_order_no_table (g : Fin D → Fin D → ℝ) (h0 : ∀ i, g i i = 0)
    (ht : ∀ (s : Fin D → ℝ), (∀ i, s i = 1 ∨ s i = -1) → ∀ i j, g i j = s i * s j * g i j) (i j : Fin D) : g i j = 0 := by
  by_cases hij : i = j
  · rw [hij, h0]
  · have := ht (fun k => if k = i then -1 else 1) (fun k => by by_cases h : k = i <;> simp [h]) i j
    simp only [if_true, if_neg (Ne.symm hij)] at this; linarith
end OneTime

#print axioms any_law
#print axioms count_law
#print axioms count_only_words
#print axioms one_table
#print axioms one_time
#print axioms no_order_no_table
#print axioms finster_above
#print axioms with_iff
