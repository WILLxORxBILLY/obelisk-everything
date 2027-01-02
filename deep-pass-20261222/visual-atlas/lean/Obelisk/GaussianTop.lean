/-
  Theorem 3 (a) of GAUSSIAN.md, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  Γ is the covariance of two parties: a real antisymmetric matrix on m ⊕ n, where m belongs to A and n to B, with 1 - ΓᵀΓ positive semidefinite. O = (1 + Γ)(1 - Γ)⁻¹.
  `gaussian_top` bounds the product of the minors on A and on B. With Theorem 1 it says GM₂ ≤ k/2 · log (125/81): m has 2k elements if A has k modes.
  Here A is the first party. That each of the three parties may be the first one is not proved here: it is the symmetry in Definition 2 of the note.
  `sector_top` is the same for a complex Hermitian h with 1 - h and 1 + h positive semidefinite; h = -iΓ gives the real statement.
  The proof is that of the note, with these changes. The inequality of the arithmetic and the geometric mean takes the place of Hadamard's inequality.
  The quadratic form of the estimate is written as a sum of squares. And η = 1 is not a limit: there the condition (10) is used with 9/10 in place of η.
  M.PosSemidef says that M is Hermitian (symmetric, if it is real) and that v·Mv is at least 0 for every vector v. star a ⬝ᵥ b is the inner product ⟨a, b⟩, linear in b.
  The statements have squares on both sides. That the determinants are positive is not proved here.
  Not in this file: fermionic states, Theorem 1, and when the bound is reached (Theorem 3 (b)).
-/
import Mathlib

open Matrix Complex
open scoped ComplexOrder

namespace Obelisk.GaussianTop

-- Part A. Real numbers: the estimate (11), from (9) and (10).
-- P = ‖p‖², M = ‖m‖², z1 + i z2 = ⟨p, m⟩, a1 + i a2 = ⟨x, p⟩, b1 + i b2 = ⟨x, m⟩, and e is η. The form q of the note is multiplied by (1 - e)(1 + 3e):
-- then its coefficients are polynomials in e.

/-- the parts p' and m' orthogonal to x: there q is not negative. N = ‖p'‖², M = ‖m'‖², and h3 says that ‖m' - k(1 - i)p'‖² is not negative. -/
theorem scalar_orth {e N M y : ℝ} (e0 : 0 ≤ e) (e1 : e < 1) (h3 : ∀ k : ℝ, 0 ≤ M - 2 * k * y + 2 * k ^ 2 * N) (h4 : 0 ≤ N) :
    0 ≤ (1 - e) * (2 / 3 * (1 + 3 * e) - 2 * e) * N + 5 / 3 * ((1 - e) * (1 + 3 * e)) * M - 2 * e * (1 - e) * y := by
  have t0 : 0 < 1 + 3 * e := by linarith
  have d0 : 0 < 1 - e := by linarith
  obtain ⟨k, hk⟩ : ∃ k : ℝ, k * (1 + 3 * e) = 3 / 5 * e := ⟨3 / 5 * e / (1 + 3 * e), div_mul_cancel₀ _ t0.ne'⟩
  have k1 : k ≤ 3 / 20 := by
    by_contra hn
    have : 3 / 20 * (1 + 3 * e) < k * (1 + 3 * e) := mul_lt_mul_of_pos_right (not_le.1 hn) t0
    linarith
  have j1 := mul_nonneg (mul_pos d0 t0).le (h3 k)
  have j0 : e * k ≤ e * (3 / 20) := mul_le_mul_of_nonneg_left k1 e0
  have j2 : 0 ≤ (1 - e) * (2 / 3 * (1 + 3 * e) - 2 * e - 2 * (e * k)) * N := mul_nonneg (mul_nonneg d0.le (by linarith)) h4
  have j3 : (1 - e) * (1 + 3 * e) * (M - 2 * k * y + 2 * k ^ 2 * N)
      = (1 - e) * (1 + 3 * e) * M - 2 * (1 - e) * (k * (1 + 3 * e)) * y + 2 * (1 - e) * (k * (1 + 3 * e)) * k * N := by ring
  rw [j3, hk] at j1
  linarith

/-- the parts along x: X is 5/3 Re ⟨x, p + m⟩ - q there, times (1 - e)(1 + 3e). The bound is its largest value; the difference is a sum of squares. -/
theorem scalar_along {e a1 a2 b1 b2 X : ℝ} (e0 : 0 ≤ e) (e1 : e < 1)
    (hX : X = 5 / 3 * ((1 - e) * (1 + 3 * e)) * (a1 + b1)
      - ((1 - e) * (2 / 3 * (1 + 3 * e) - 2 * e) * (a1 ^ 2 + a2 ^ 2)
        + 5 / 3 * ((1 - e) * (1 + 3 * e)) * (b1 ^ 2 + b2 ^ 2)
        - 2 * e * (1 - e) * ((a1 * b1 + a2 * b2) - (a1 * b2 - a2 * b1))
        + 2 * e * ((a1 - b2) ^ 2 + (a2 + b1) ^ 2))) :
    (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * X ≤ ((1 - e) * (1 + 3 * e)) * (25 / 24 * ((1 + 3 * e) * (7 + 26 * e - 21 * e ^ 2))) := by
  have d0 : 0 < 1 - e := by linarith
  have c0 : 0 < 5 / 3 + 16 / 3 * e - 5 * e ^ 2 := by
    have : 5 / 3 + 16 / 3 * e - 5 * e ^ 2 = 5 / 3 + 5 * (e * (1 - e)) + e / 3 := by ring
    rw [this]; positivity
  have sos : (5 / 3 + 16 / 3 * e - 5 * e ^ 2) * (2 / 9 * (1 - e)) * (((1 - e) * (1 + 3 * e)) *
        (25 / 24 * ((1 + 3 * e) * (7 + 26 * e - 21 * e ^ 2))) - (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * X)
      = 2 / 9 * (1 - e) * (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3)
          * (((5 / 3 + 16 / 3 * e - 5 * e ^ 2) * b1 - (e * (1 - e) * a1 - e * (1 + e) * a2) - 5 / 6 * ((1 - e) * (1 + 3 * e))) ^ 2
            + ((5 / 3 + 16 / 3 * e - 5 * e ^ 2) * b2 - (e * (1 - e) * a2 + e * (1 + e) * a1)) ^ 2)
        + (2 / 9 * (1 - e) * (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * a1
            - 5 / 6 * ((1 - e) * (1 + 3 * e)) * ((5 / 3 + 16 / 3 * e - 5 * e ^ 2) + e * (1 - e))) ^ 2
        + (2 / 9 * (1 - e) * (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * a2 + 5 / 6 * ((1 - e) * (1 + 3 * e)) * (e * (1 + e))) ^ 2 := by
    rw [hX]; ring
  have g0 : 0 < (5 / 3 + 16 / 3 * e - 5 * e ^ 2) * (2 / 9 * (1 - e)) := mul_pos c0 (by linarith)
  have n : 0 ≤ (5 / 3 + 16 / 3 * e - 5 * e ^ 2) * (2 / 9 * (1 - e)) * (((1 - e) * (1 + 3 * e)) *
        (25 / 24 * ((1 + 3 * e) * (7 + 26 * e - 21 * e ^ 2))) - (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * X) := by
    rw [sos]; positivity
  exact sub_nonneg.1 (nonneg_of_mul_nonneg_right n g0)

/-- **the estimate (11)**, for `0 ≤ e < 1`. h1 is (9) and h2 is (10); h3 and h4 say that the parts orthogonal to x have squares that are not negative. -/
theorem scalar_bound {e P M z1 z2 a1 a2 b1 b2 : ℝ} (e0 : 0 ≤ e) (e1 : e < 1)
    (h1 : P + M = a1 + b1)
    (h2 : (a1 - b2) ^ 2 + (a2 + b1) ^ 2 ≤ (1 - e) * (P + z1 - z2))
    (h3 : ∀ k : ℝ, 0 ≤ (M - (b1 ^ 2 + b2 ^ 2))
      - 2 * k * ((z1 - z2) - ((a1 * b1 + a2 * b2) - (a1 * b2 - a2 * b1))) + 2 * k ^ 2 * (P - (a1 ^ 2 + a2 ^ 2)))
    (h4 : a1 ^ 2 + a2 ^ 2 ≤ P) :
    (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * P ≤ 25 / 24 * ((1 + 3 * e) * (7 + 26 * e - 21 * e ^ 2)) := by
  have w0 : 0 < (1 - e) * (1 + 3 * e) := mul_pos (by linarith) (by linarith)
  have q0 : 0 < 5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3 := by positivity
  have i1 := scalar_orth e0 e1 h3 (by linarith)
  have i2 := scalar_along (a1 := a1) (a2 := a2) (b1 := b1) (b2 := b2) e0 e1 rfl
  have j4 := mul_le_mul_of_nonneg_left h2 (by linarith : 0 ≤ 2 * e)
  have h1' : (1 - e) * (1 + 3 * e) * (P + M) = (1 - e) * (1 + 3 * e) * (a1 + b1) := by rw [h1]
  have j5 : (1 - e) * (1 + 3 * e) * P ≤ 5 / 3 * ((1 - e) * (1 + 3 * e)) * (a1 + b1)
      - ((1 - e) * (2 / 3 * (1 + 3 * e) - 2 * e) * (a1 ^ 2 + a2 ^ 2)
        + 5 / 3 * ((1 - e) * (1 + 3 * e)) * (b1 ^ 2 + b2 ^ 2)
        - 2 * e * (1 - e) * ((a1 * b1 + a2 * b2) - (a1 * b2 - a2 * b1))
        + 2 * e * ((a1 - b2) ^ 2 + (a2 + b1) ^ 2)) := by linarith
  have j7 := (mul_le_mul_of_nonneg_left j5 q0.le).trans i2
  refine le_of_mul_le_mul_left (le_trans (le_of_eq ?_) j7) w0
  ring

/-- **inequality (8)** for the numbers: `(1 + e²) P ≤ 125/81` -/
theorem scalar_core {e P M z1 z2 a1 a2 b1 b2 : ℝ} (e0 : 0 ≤ e) (e1 : e ≤ 1)
    (h1 : P + M = a1 + b1)
    (hB : 0 ≤ P + z1 - z2)
    (h2 : (a1 - b2) ^ 2 + (a2 + b1) ^ 2 ≤ (1 - e) * (P + z1 - z2))
    (h3 : ∀ k : ℝ, 0 ≤ (M - (b1 ^ 2 + b2 ^ 2))
      - 2 * k * ((z1 - z2) - ((a1 * b1 + a2 * b2) - (a1 * b2 - a2 * b1))) + 2 * k ^ 2 * (P - (a1 ^ 2 + a2 ^ 2)))
    (h4 : a1 ^ 2 + a2 ^ 2 ≤ P) : (1 + e ^ 2) * P ≤ 125 / 81 := by
  rcases e1.lt_or_eq with l | rfl
  · have b := scalar_bound e0 l h1 h2 h3 h4
    have q0 : 0 < 5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3 := by positivity
    have c0 : 0 ≤ 189 * e ^ 3 - 45 * e ^ 2 + 37 * e + 11 := by
      have : 189 * e ^ 3 - 45 * e ^ 2 + 37 * e + 11 = e * (189 * (e - 5 / 42) ^ 2 + 961 / 28) + 11 := by ring
      rw [this]; positivity
    have i : (5 + 31 * e + 39 * e ^ 2 + 9 * e ^ 3) * (125 / 81) - (1 + e ^ 2) * (25 / 24 * ((1 + 3 * e) * (7 + 26 * e - 21 * e ^ 2)))
        = 25 / 648 * ((3 * e - 1) ^ 2 * (189 * e ^ 3 - 45 * e ^ 2 + 37 * e + 11)) := by ring
    have n : 0 ≤ 25 / 648 * ((3 * e - 1) ^ 2 * (189 * e ^ 3 - 45 * e ^ 2 + 37 * e + 11)) := by positivity
    have b' := mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ 1 + e ^ 2)
    refine le_of_mul_le_mul_left ?_ q0
    linarith
  · -- e = 1: (10) holds with 9/10 in place of 1 too, and (11) leaves enough room there
    have h2' : (a1 - b2) ^ 2 + (a2 + b1) ^ 2 ≤ (1 - 9 / 10) * (P + z1 - z2) := h2.trans (by linarith)
    have b := scalar_bound (e := 9 / 10) (by norm_num) (by norm_num) h1 h2' h3 h4
    norm_num at b ⊢
    linarith

-- Part B. One vector: (8), (9) and (10).

section
variable {ι : Type*} [Fintype ι]

/-- ⟨v, v⟩ is a real number -/
theorem self_im (v : ι → ℂ) : (star v ⬝ᵥ v).im = 0 := ((Complex.le_def.1 (dotProduct_star_self_nonneg v)).2).symm

/-- and it is not negative -/
theorem self_re (v : ι → ℂ) : 0 ≤ (star v ⬝ᵥ v).re := (Complex.le_def.1 (dotProduct_star_self_nonneg v)).1

/-- the square of the norm of m - c p -/
theorem self_sub_smul (p m : ι → ℂ) (c : ℂ) : (star (m - c • p) ⬝ᵥ (m - c • p)).re
    = (star m ⬝ᵥ m).re - 2 * (c.re * (star p ⬝ᵥ m).re + c.im * (star p ⬝ᵥ m).im) + normSq c * (star p ⬝ᵥ p).re := by
  have s : star m ⬝ᵥ p = star (star p ⬝ᵥ m) := star_dotProduct _ _
  have i := self_im p
  simp only [star_sub, star_smul, sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, s, smul_eq_mul]
  simp only [sub_re, mul_re, mul_im, sub_im, star_def, conj_re, conj_im, i, normSq_apply]
  ring

/-- the inequality of Cauchy and Schwarz -/
theorem cauchy (a b : ι → ℂ) : normSq (star a ⬝ᵥ b) ≤ (star a ⬝ᵥ a).re * (star b ⬝ᵥ b).re := by
  by_cases h : a = 0
  · simp [h]
  have ne : star a ⬝ᵥ a ≠ 0 := fun e => h (dotProduct_star_self_eq_zero.1 e)
  have i := self_im a
  have p : 0 < (star a ⬝ᵥ a).re := lt_of_le_of_ne (self_re a) fun e => ne (Complex.ext (by simpa using e.symm) (by simpa using i))
  have k := self_sub_smul a b (star a ⬝ᵥ b / (star a ⬝ᵥ a))
  have q := self_re (b - (star a ⬝ᵥ b / (star a ⬝ᵥ a)) • a)
  have r : star a ⬝ᵥ a = ((star a ⬝ᵥ a).re : ℂ) := Complex.ext (by simp) (by simpa using i)
  rw [k, r, normSq_div, div_ofReal_re, div_ofReal_im, normSq_ofReal, ofReal_re] at q
  have e : (star b ⬝ᵥ b).re - 2 * ((star a ⬝ᵥ b).re / (star a ⬝ᵥ a).re * (star a ⬝ᵥ b).re
      + (star a ⬝ᵥ b).im / (star a ⬝ᵥ a).re * (star a ⬝ᵥ b).im)
      + normSq (star a ⬝ᵥ b) / ((star a ⬝ᵥ a).re * (star a ⬝ᵥ a).re) * (star a ⬝ᵥ a).re
      = ((star a ⬝ᵥ a).re * (star b ⬝ᵥ b).re - normSq (star a ⬝ᵥ b)) / (star a ⬝ᵥ a).re := by
    rw [normSq_apply]; field_simp; ring
  rw [e] at q
  have := (div_nonneg_iff.1 q).resolve_right (by rintro ⟨-, l⟩; linarith)
  linarith [this.1]

/-- the same for a unit vector x -/
theorem bessel (x q : ι → ℂ) (hx : star x ⬝ᵥ x = 1) : normSq (star x ⬝ᵥ q) ≤ (star q ⬝ᵥ q).re := by
  have := cauchy x q
  rwa [hx, one_re, one_mul] at this

/-- and for a positive semidefinite form -/
theorem cauchy_form {A : Matrix ι ι ℂ} (hA : A.PosSemidef) (w u : ι → ℂ) :
    normSq (star w ⬝ᵥ A *ᵥ u) ≤ (star w ⬝ᵥ A *ᵥ w).re * (star u ⬝ᵥ A *ᵥ u).re := by
  obtain ⟨B, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  have k : ∀ a b : ι → ℂ, star a ⬝ᵥ (Bᴴ * B) *ᵥ b = star (B *ᵥ a) ⬝ᵥ (B *ᵥ b) := by
    intro a b
    rw [← mulVec_mulVec, dotProduct_mulVec, star_mulVec]
  rw [k, k, k]
  exact cauchy _ _

/-- inequality (8) from (9) and (10). The sign σ is 1 or -1, and σ η is not negative. -/
theorem vector_core (x p m : ι → ℂ) (σ η : ℝ) (hσ : σ ^ 2 = 1) (h0 : 0 ≤ σ * η) (h1 : σ * η ≤ 1)
    (hx : star x ⬝ᵥ x = 1)
    (c1 : (star p ⬝ᵥ p).re + (star m ⬝ᵥ m).re = (star x ⬝ᵥ p).re + (star x ⬝ᵥ m).re)
    (hB : 0 ≤ (star p ⬝ᵥ p).re + (star p ⬝ᵥ m).re - σ * (star p ⬝ᵥ m).im)
    (c2 : normSq (star x ⬝ᵥ p + σ * I * (star x ⬝ᵥ m)) ≤
      (1 - σ * η) * ((star p ⬝ᵥ p).re + (star p ⬝ᵥ m).re - σ * (star p ⬝ᵥ m).im)) :
    (1 + η ^ 2) * (star p ⬝ᵥ p).re ≤ 125 / 81 := by
  have e : η ^ 2 = (σ * η) ^ 2 := by rw [mul_pow, hσ, one_mul]
  rw [e]
  refine scalar_core (M := (star m ⬝ᵥ m).re) (z1 := (star p ⬝ᵥ m).re) (z2 := σ * (star p ⬝ᵥ m).im)
    (a1 := (star x ⬝ᵥ p).re) (a2 := σ * (star x ⬝ᵥ p).im) (b1 := (star x ⬝ᵥ m).re) (b2 := σ * (star x ⬝ᵥ m).im)
    h0 h1 c1 hB (le_trans (le_of_eq ?_) c2) (fun k => ?_) ?_
  · simp only [normSq_apply, add_re, add_im, mul_re, mul_im, ofReal_re, ofReal_im, I_re, I_im]
    linear_combination ((star x ⬝ᵥ p).im ^ 2 - (star x ⬝ᵥ m).re ^ 2) * hσ
  · have b := bessel x (m - ((k : ℂ) * (1 - σ * I)) • p) hx
    rw [self_sub_smul, dotProduct_sub, dotProduct_smul, smul_eq_mul] at b
    simp only [normSq_apply, sub_re, sub_im, mul_re, mul_im, ofReal_re, ofReal_im, I_re, I_im, one_re, one_im] at b
    refine (sub_nonneg.2 b).trans (le_of_eq ?_)
    linear_combination ((star x ⬝ᵥ m).im ^ 2 - 2 * k * (star x ⬝ᵥ p).im * (star x ⬝ᵥ m).im
      + k ^ 2 * ((star p ⬝ᵥ p).re - (star x ⬝ᵥ p).re ^ 2 + (star x ⬝ᵥ p).im ^ 2)) * hσ
  · refine le_trans (le_of_eq ?_) (bessel x p hx)
    rw [normSq_apply]
    linear_combination (star x ⬝ᵥ p).im ^ 2 * hσ

end

section
variable {m n : Type*} [Fintype m] [Fintype n]

/-- a vector of A is a vector of A and B with zeros on B -/
theorem elim_dot (a : m → ℂ) (v : m ⊕ n → ℂ) : star (Sum.elim a (0 : n → ℂ)) ⬝ᵥ v = star a ⬝ᵥ (v ∘ Sum.inl) := by
  simp [dotProduct, Fintype.sum_sum_type]

theorem dot_elim (a : m → ℂ) (v : m ⊕ n → ℂ) : star v ⬝ᵥ Sum.elim a (0 : n → ℂ) = star (v ∘ Sum.inl) ⬝ᵥ a := by
  simp [dotProduct, Fintype.sum_sum_type]

theorem mulVec_elim (M : Matrix (m ⊕ n) (m ⊕ n) ℂ) (a : m → ℂ) : (M *ᵥ Sum.elim a (0 : n → ℂ)) ∘ Sum.inl = M.toBlocks₁₁ *ᵥ a := by
  ext i
  simp [mulVec, dotProduct, Fintype.sum_sum_type, toBlocks₁₁]

variable [DecidableEq m] [DecidableEq n]

/-- **(8), (9) and (10) for one sign**. V is the inverse of 1 - i h, 1 + T = 2 V_A, and g = (1 + T Tᴴ)⁻¹ x. Here p = g + Tᴴ g, and q is the m of the note. -/
theorem one_vector_sign {h V : Matrix (m ⊕ n) (m ⊕ n) ℂ} (hh : h.IsHermitian) (hV : V * (1 - I • h) = 1)
    {T : Matrix m m ℂ} (hT : 1 + T = (2 : ℂ) • V.toBlocks₁₁) {x g : m → ℂ} (hx : star x ⬝ᵥ x = 1) (hg : g + T *ᵥ (Tᴴ *ᵥ g) = x)
    (σ : ℝ) (hσ : σ ^ 2 = 1) (hA : (1 - (σ : ℂ) • h).PosSemidef) (h0 : 0 ≤ σ * (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re) :
    (1 + (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re ^ 2) * (star (g + Tᴴ *ᵥ g) ⬝ᵥ (g + Tᴴ *ᵥ g)).re ≤ 125 / 81 := by
  obtain ⟨f, hf⟩ : ∃ f, f = Tᴴ *ᵥ g := ⟨_, rfl⟩
  rw [← hf] at hg ⊢
  obtain ⟨p, hp⟩ : ∃ p, p = g + f := ⟨_, rfl⟩
  obtain ⟨q, hq⟩ : ∃ q, q = g - f := ⟨_, rfl⟩
  rw [← hp]
  -- the vector u = 2 (1 + i h)⁻¹ g: its part in A is p, and h u = i (u - 2 g)
  obtain ⟨u, hu⟩ : ∃ u, u = (2 : ℂ) • (Vᴴ *ᵥ Sum.elim g (0 : n → ℂ)) := ⟨_, rfl⟩
  have uA : u ∘ Sum.inl = p := by
    have t : Vᴴ.toBlocks₁₁ = V.toBlocks₁₁ᴴ := rfl
    have t2 : 1 + Tᴴ = (2 : ℂ) • V.toBlocks₁₁ᴴ := by
      have := congrArg conjTranspose hT
      rw [conjTranspose_add, conjTranspose_one, conjTranspose_smul] at this
      simpa using this
    have t3 : u ∘ Sum.inl = (2 : ℂ) • ((Vᴴ *ᵥ Sum.elim g (0 : n → ℂ)) ∘ Sum.inl) := by rw [hu]; rfl
    rw [t3, mulVec_elim, t, ← smul_mulVec_assoc, ← t2, add_mulVec, one_mulVec, ← hf, hp]
  have uh : ∀ v : m ⊕ n → ℂ, star v ⬝ᵥ h *ᵥ u = I * (star v ⬝ᵥ u - 2 * (star v ⬝ᵥ Sum.elim g (0 : n → ℂ))) := by
    have t : (1 + I • h) * Vᴴ = 1 := by
      have := congrArg conjTranspose hV
      rw [conjTranspose_mul, conjTranspose_sub, conjTranspose_one, conjTranspose_smul, hh.eq] at this
      simpa [sub_neg_eq_add] using this
    have t2 : u + I • (h *ᵥ u) = (2 : ℂ) • Sum.elim g (0 : n → ℂ) := by
      have : (1 + I • h) *ᵥ u = (2 : ℂ) • Sum.elim g (0 : n → ℂ) := by rw [hu, mulVec_smul, mulVec_mulVec, t, one_mulVec]
      rwa [add_mulVec, one_mulVec, smul_mulVec_assoc] at this
    intro v
    have t3 := congrArg (fun z => star v ⬝ᵥ z) t2
    simp only [dotProduct_add, dotProduct_smul, smul_eq_mul] at t3
    have : I * I = -1 := I_mul_I
    linear_combination (-I) * t3 + (star v ⬝ᵥ h *ᵥ u) * this
  have gp : (2 : ℂ) • g = p + q := by rw [hp, hq, two_smul]; abel
  -- the products with u
  have e1 : star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ u = star x ⬝ᵥ p := by rw [elim_dot, uA]
  have e2 : star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ h *ᵥ u = -I * (star x ⬝ᵥ q) := by
    have : 2 * (star x ⬝ᵥ g) = star x ⬝ᵥ p + star x ⬝ᵥ q := by rw [← dotProduct_add, ← gp, dotProduct_smul, smul_eq_mul]
    rw [uh, e1, elim_dot, Sum.elim_comp_inl, this]
    ring
  have e3 : star u ⬝ᵥ h *ᵥ u = I * (star u ⬝ᵥ u - (star p ⬝ᵥ p + star p ⬝ᵥ q)) := by
    have : 2 * (star p ⬝ᵥ g) = star p ⬝ᵥ p + star p ⬝ᵥ q := by rw [← dotProduct_add, ← gp, dotProduct_smul, smul_eq_mul]
    rw [uh, dot_elim, uA, this]
  have e4 : star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ h *ᵥ Sum.elim x (0 : n → ℂ) = star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x := by rw [elim_dot, mulVec_elim]
  have e5 : star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ Sum.elim x (0 : n → ℂ) = 1 := by rw [elim_dot, Sum.elim_comp_inl, hx]
  -- ⟨u, h u⟩ is real
  have r1 : (star u ⬝ᵥ h *ᵥ u).im = 0 := by
    have k : star u ⬝ᵥ h *ᵥ u = star (star u ⬝ᵥ h *ᵥ u) := by
      conv_rhs => rw [← star_dotProduct_star, star_star, star_mulVec, hh.eq, ← dotProduct_mulVec]
    have := congrArg Complex.im k
    rw [star_def, conj_im] at this
    linarith
  have r2 := self_im u
  have r3 := self_im p
  have r4 : (star u ⬝ᵥ u).re = (star p ⬝ᵥ p).re + (star p ⬝ᵥ q).re := by
    rw [e3] at r1
    simp only [mul_im, I_re, I_im, sub_re, sub_im, add_re, add_im] at r1
    linarith
  have r5 : (star u ⬝ᵥ h *ᵥ u).re = (star p ⬝ᵥ q).im := by
    rw [e3]
    simp only [mul_re, I_re, I_im, sub_re, sub_im, add_re, add_im, r2, r3]
    ring
  -- the form 1 - σ h
  have ex : ∀ v z : m ⊕ n → ℂ, star v ⬝ᵥ (1 - (σ : ℂ) • h) *ᵥ z = star v ⬝ᵥ z - σ * (star v ⬝ᵥ h *ᵥ z) := by
    intro v z
    rw [sub_mulVec, one_mulVec, smul_mulVec_assoc, dotProduct_sub, dotProduct_smul, smul_eq_mul]
  have f1 : (star u ⬝ᵥ (1 - (σ : ℂ) • h) *ᵥ u).re = (star p ⬝ᵥ p).re + (star p ⬝ᵥ q).re - σ * (star p ⬝ᵥ q).im := by
    rw [ex, sub_re, re_ofReal_mul, r4, r5]
  have f2 : (star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ (1 - (σ : ℂ) • h) *ᵥ Sum.elim x (0 : n → ℂ)).re
      = 1 - σ * (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re := by
    rw [ex, sub_re, re_ofReal_mul, e4, e5, one_re]
  have f3 : star (Sum.elim x (0 : n → ℂ)) ⬝ᵥ (1 - (σ : ℂ) • h) *ᵥ u = star x ⬝ᵥ p + σ * I * (star x ⬝ᵥ q) := by
    rw [ex, e1, e2]; ring
  have n1 := hA.re_dotProduct_nonneg u
  have n2 := hA.re_dotProduct_nonneg (Sum.elim x (0 : n → ℂ))
  rw [RCLike.re_eq_complex_re] at n1 n2
  rw [f1] at n1
  rw [f2] at n2
  -- condition (10)
  have c2 := cauchy_form hA (Sum.elim x (0 : n → ℂ)) u
  rw [f1, f2, f3] at c2
  -- condition (9)
  have c1 : star p ⬝ᵥ p + star q ⬝ᵥ q = star x ⬝ᵥ p + star x ⬝ᵥ q := by
    have k1 : star x ⬝ᵥ g = star g ⬝ᵥ g + star f ⬝ᵥ f := by rw [← hg, star_add, add_dotProduct, star_mulVec, ← dotProduct_mulVec, ← hf]
    rw [← dotProduct_add, ← gp, dotProduct_smul, smul_eq_mul, k1, hp, hq]
    simp only [star_add, star_sub, add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub]
    ring
  have c1' := congrArg Complex.re c1
  rw [add_re, add_re] at c1'
  exact vector_core x p q σ _ hσ h0 (by linarith) hx c1' n1 c2

/-- **inequality (8)**: `(1 + η²) ‖(1 + T)ᴴ D⁻¹ x‖² ≤ 125/81` with `η = ⟨x, h x⟩`, for every unit vector x of A; here g is D⁻¹ x -/
theorem one_vector {h V : Matrix (m ⊕ n) (m ⊕ n) ℂ} (h1 : (1 - h).PosSemidef) (h2 : (1 + h).PosSemidef) (hV : V * (1 - I • h) = 1)
    {T : Matrix m m ℂ} (hT : 1 + T = (2 : ℂ) • V.toBlocks₁₁) {x g : m → ℂ} (hx : star x ⬝ᵥ x = 1) (hg : g + T *ᵥ (Tᴴ *ᵥ g) = x) :
    (1 + (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re ^ 2) * (star (g + Tᴴ *ᵥ g) ⬝ᵥ (g + Tᴴ *ᵥ g)).re ≤ 125 / 81 := by
  have hh : h.IsHermitian := by
    have := h2.1.sub isHermitian_one
    rwa [add_sub_cancel_left] at this
  rcases le_total 0 (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re with s | s
  · exact one_vector_sign hh hV hT hx hg 1 (by norm_num) (by simpa using h1) (by simpa using s)
  · exact one_vector_sign hh hV hT hx hg (-1) (by norm_num) (by simpa [sub_neg_eq_add] using h2) (by linarith)

end

-- Part C. From the vectors to the determinant.

section
variable {m : Type*} [Fintype m]

/-- the arithmetic and the geometric mean: d numbers that are not negative and have a sum of c d at most have a product of c ^ d at most -/
theorem prod_le_of_sum (v : m → ℝ) (hv : ∀ i, 0 ≤ v i) {c : ℝ} (hc : 0 < c) (hs : ∑ i, v i ≤ c * Fintype.card m) :
    ∏ i, v i ≤ c ^ Fintype.card m := by
  have k : ∏ i, v i ≤ ∏ i : m, (c * Real.exp (v i / c - 1)) := by
    refine Finset.prod_le_prod (fun i _ => hv i) fun i _ => ?_
    have := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (v i / c - 1)) hc.le
    rwa [sub_add_cancel, mul_div_cancel₀ _ hc.ne'] at this
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, ← Real.exp_sum] at k
  have e : ∑ i, (v i / c - 1) ≤ 0 := by
    rw [Finset.sum_sub_distrib, ← Finset.sum_div, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, sub_nonpos, div_le_iff₀ hc, mul_comm]
    exact hs
  exact k.trans (mul_le_of_le_one_right (by positivity) (Real.exp_le_one_iff.2 e))

variable [DecidableEq m]

/-- the trace is the sum of the eigenvalues -/
theorem trace_eq {M : Matrix m m ℂ} (hM : M.IsHermitian) : M.trace = ((∑ i, hM.eigenvalues i : ℝ) : ℂ) := by
  have u : star (hM.eigenvectorUnitary : Matrix m m ℂ) * (hM.eigenvectorUnitary : Matrix m m ℂ) = 1 :=
    (Matrix.mem_unitaryGroup_iff').1 hM.eigenvectorUnitary.2
  conv_lhs => rw [hM.spectral_theorem, trace_mul_cycle, u, one_mul, trace_diagonal]
  simp

/-- so a positive semidefinite matrix of size d with a trace of c d at most has a determinant of c ^ d at most -/
theorem det_le_of_trace {M : Matrix m m ℂ} (hM : M.PosSemidef) {c : ℝ} (hc : 0 < c) (ht : M.trace.re ≤ c * Fintype.card m) :
    M.det.re ≤ c ^ Fintype.card m := by
  rw [trace_eq hM.1, ofReal_re] at ht
  have e : M.det = ((∏ i, hM.1.eigenvalues i : ℝ) : ℂ) := by rw [hM.1.det_eq_prod_eigenvalues]; push_cast; rfl
  rw [e, ofReal_re]
  exact prod_le_of_sum _ hM.eigenvalues_nonneg hc ht

/-- if ‖Sᴴ x‖² ≤ c for every column x of a unitary matrix, then |det S|² ≤ c ^ d -/
theorem det_sq_le {S U : Matrix m m ℂ} (hU : Uᴴ * U = 1) {c : ℝ} (hc : 0 < c)
    (h : ∀ l, (star (Sᴴ *ᵥ fun i => U i l) ⬝ᵥ (Sᴴ *ᵥ fun i => U i l)).re ≤ c) : normSq (det S) ≤ c ^ Fintype.card m := by
  have p : ((Sᴴ * U)ᴴ * (Sᴴ * U)).PosSemidef := posSemidef_conjTranspose_mul_self _
  have t : ((Sᴴ * U)ᴴ * (Sᴴ * U)).trace.re ≤ c * Fintype.card m := by
    rw [trace, re_sum]
    refine (Finset.sum_le_sum fun l _ => h l).trans ?_
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_comm]
  have d := det_le_of_trace p hc t
  have e : ((Sᴴ * U)ᴴ * (Sᴴ * U)).det = (normSq (det S) : ℂ) := by
    have u : star U.det * U.det = 1 := by rw [← det_conjTranspose, ← det_mul, hU, det_one]
    rw [det_mul, det_conjTranspose, det_mul, det_conjTranspose, star_mul', star_star, normSq_eq_conj_mul_self]
    rw [star_def] at *
    linear_combination (det S * (starRingEnd ℂ) (det S)) * u
  rwa [e, ofReal_re] at d

end

section
variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- **the complex bound**, with the inverse V of 1 - i h and with 1 + T = 2 V_A. The square (7) is |det S|² with S = (1 - i h_A) D⁻¹ (1 + T). -/
theorem sector_bound {h V : Matrix (m ⊕ n) (m ⊕ n) ℂ} (h1 : (1 - h).PosSemidef) (h2 : (1 + h).PosSemidef) (hV : V * (1 - I • h) = 1)
    {T : Matrix m m ℂ} (hT : 1 + T = (2 : ℂ) • V.toBlocks₁₁) :
    normSq (det (1 - I • h.toBlocks₁₁) * det (1 + T)) ≤ (125 / 81) ^ Fintype.card m * normSq (det (1 + T * Tᴴ)) := by
  have hh : h.IsHermitian := by
    have := h2.1.sub isHermitian_one
    rwa [add_sub_cancel_left] at this
  have hH : h.toBlocks₁₁.IsHermitian := hh.submatrix Sum.inl
  -- D = 1 + T Tᴴ is invertible
  obtain ⟨D, hD⟩ : ∃ D, D = 1 + T * Tᴴ := ⟨_, rfl⟩
  rw [← hD]
  have pD : D.PosDef := by rw [hD]; exact PosDef.one.add_posSemidef (posSemidef_self_mul_conjTranspose T)
  have uD : IsUnit D.det := isUnit_iff_ne_zero.2 pD.det_pos.ne'
  have iD : D * D⁻¹ = 1 := mul_nonsing_inv _ uD
  have tD : D⁻¹ᴴ = D⁻¹ := pD.1.inv
  -- the columns of U are the eigenvectors of h_A
  obtain ⟨U, hU⟩ : ∃ U : Matrix m m ℂ, U = (hH.eigenvectorUnitary : Matrix m m ℂ) := ⟨_, rfl⟩
  have uU : Uᴴ * U = 1 := by rw [hU]; exact (Matrix.mem_unitaryGroup_iff').1 hH.eigenvectorUnitary.2
  have HU : ∀ l, h.toBlocks₁₁ *ᵥ (fun i => U i l) = ((hH.eigenvalues l : ℝ) : ℂ) • fun i => U i l := by
    intro l
    have := hH.mulVec_eigenvectorBasis l
    rw [hU]
    exact this
  have UU : ∀ l, star (fun i => U i l) ⬝ᵥ (fun i => U i l) = 1 := by
    intro l
    have := congrFun (congrFun uU l) l
    rw [one_apply_eq] at this
    exact this
  -- each of them obeys (8)
  have b := det_sq_le (S := (1 - I • h.toBlocks₁₁) * D⁻¹ * (1 + T)) uU (c := 125 / 81) (by norm_num) (by
    intro l
    obtain ⟨x, hx⟩ : ∃ x : m → ℂ, x = fun i => U i l := ⟨_, rfl⟩
    have ux := UU l
    have hxl := HU l
    rw [← hx] at ux hxl ⊢
    have hg : D⁻¹ *ᵥ x + T *ᵥ (Tᴴ *ᵥ (D⁻¹ *ᵥ x)) = x := by
      have : D *ᵥ (D⁻¹ *ᵥ x) = x := by rw [mulVec_mulVec, iD, one_mulVec]
      rw [hD, add_mulVec, one_mulVec, ← mulVec_mulVec, ← hD] at this
      exact this
    have k := one_vector h1 h2 hV hT ux hg
    have e : (star x ⬝ᵥ h.toBlocks₁₁ *ᵥ x).re = hH.eigenvalues l := by rw [hxl, dotProduct_smul, ux, smul_eq_mul, mul_one, ofReal_re]
    have s : ((1 - I • h.toBlocks₁₁) * D⁻¹ * (1 + T))ᴴ *ᵥ x = (1 + I * (hH.eigenvalues l : ℝ) : ℂ) • (D⁻¹ *ᵥ x + Tᴴ *ᵥ (D⁻¹ *ᵥ x)) := by
      have a1 : ((1 - I • h.toBlocks₁₁) * D⁻¹ * (1 + T))ᴴ = (1 + Tᴴ) * (D⁻¹ * (1 + I • h.toBlocks₁₁)) := by
        rw [conjTranspose_mul, conjTranspose_mul, tD, conjTranspose_sub, conjTranspose_add, conjTranspose_one, conjTranspose_smul, hH.eq]
        simp [sub_neg_eq_add]
      have a2 : (1 + I • h.toBlocks₁₁) *ᵥ x = (1 + I * (hH.eigenvalues l : ℝ) : ℂ) • x := by
        rw [add_mulVec, one_mulVec, smul_mulVec_assoc, hxl, smul_smul, add_smul, one_smul]
      rw [a1, ← mulVec_mulVec, ← mulVec_mulVec, a2, mulVec_smul, mulVec_smul, add_mulVec, one_mulVec]
    rw [e] at k
    rw [s, star_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc]
    have c : star (1 + I * (hH.eigenvalues l : ℝ) : ℂ) * (1 + I * (hH.eigenvalues l : ℝ) : ℂ) = ((1 + hH.eigenvalues l ^ 2 : ℝ) : ℂ) := by
      rw [star_def, ← normSq_eq_conj_mul_self, normSq_apply]
      simp [pow_two]
    rw [c, re_ofReal_mul]
    exact k)
  have d : det ((1 - I • h.toBlocks₁₁) * D⁻¹ * (1 + T)) * det D = det (1 - I • h.toBlocks₁₁) * det (1 + T) := by
    have : det D⁻¹ * det D = 1 := by rw [← det_mul, nonsing_inv_mul _ uD, det_one]
    rw [det_mul, det_mul]
    linear_combination (det (1 - I • h.toBlocks₁₁) * det (1 + T)) * this
  rw [← d, normSq_mul]
  exact mul_le_mul_of_nonneg_right b (normSq_nonneg _)

/-- Jacobi's formula for a minor of the inverse: det y · det (y⁻¹)_A = det y_B -/
theorem jacobi {R : Type*} [CommRing R] {y V : Matrix (m ⊕ n) (m ⊕ n) R} (h : y * V = 1) : det y * det V.toBlocks₁₁ = det y.toBlocks₂₂ := by
  have k : y * fromBlocks V.toBlocks₁₁ 0 V.toBlocks₂₁ 1 = fromBlocks 1 y.toBlocks₁₂ 0 y.toBlocks₂₂ := by
    rw [← fromBlocks_toBlocks y, ← fromBlocks_toBlocks V, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_inj] at h
    obtain ⟨e1, -, e3, -⟩ := h
    conv_lhs => rw [← fromBlocks_toBlocks y, fromBlocks_multiply]
    simp [e1, e3]
  have := congrArg det k
  rwa [det_mul, det_fromBlocks_zero₁₂, det_fromBlocks_zero₂₁, det_one, det_one, mul_one, one_mul] at this

end

-- Part D. Real matrices as complex ones.

section
variable {k : Type*} [Fintype k] [DecidableEq k]

/-- if h is Hermitian and 1 - h² is positive semidefinite, then 1 - h is too: 2 (1 - h) = (1 - h)² + (1 - h²) -/
theorem one_sub_posSemidef {h : Matrix k k ℂ} (hh : hᴴ = h) (hs : (1 - h * h).PosSemidef) : (1 - h).PosSemidef := by
  have e : 1 - h = (1 / 2 : ℂ) • ((1 - h)ᴴ * (1 - h) + (1 - h * h)) := by
    have : (1 - h)ᴴ * (1 - h) + (1 - h * h) = (2 : ℂ) • (1 - h) := by
      rw [conjTranspose_sub, conjTranspose_one, hh, two_smul]; noncomm_ring
    rw [this, smul_smul]; norm_num
  have p := (posSemidef_conjTranspose_mul_self (1 - h)).add hs
  rw [e]
  refine ⟨?_, fun v => ?_⟩
  · have := p.1
    unfold IsHermitian at *
    rw [conjTranspose_smul, this]
    simp
  · rw [smul_mulVec_assoc, dotProduct_smul, smul_eq_mul]
    exact mul_nonneg (by rw [Complex.le_def]; norm_num) (p.2 v)

/-- a real matrix as a complex one -/
noncomputable def toC : Matrix k k ℝ →+* Matrix k k ℂ := ofRealHom.mapMatrix

theorem toC_conj (A : Matrix k k ℝ) : (toC A)ᴴ = toC Aᵀ := by ext i j; simp [toC]

theorem toC_det (A : Matrix k k ℝ) : det (toC A) = ((det A : ℝ) : ℂ) := (RingHom.map_det ofRealHom A).symm

theorem toC_smul (r : ℝ) (A : Matrix k k ℝ) : toC (r • A) = (r : ℂ) • toC A := by ext i j; simp [toC]

theorem toC_posSemidef {A : Matrix k k ℝ} (hA : A.PosSemidef) : (toC A).PosSemidef := by
  obtain ⟨B, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  rw [_root_.map_mul, conjTranspose_eq_transpose_of_trivial, ← toC_conj]
  exact posSemidef_conjTranspose_mul_self _

theorem toC_block {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n] (A : Matrix (m ⊕ n) (m ⊕ n) ℝ) :
    (toC A).toBlocks₁₁ = toC A.toBlocks₁₁ := rfl

end

end Obelisk.GaussianTop

namespace Obelisk

open GaussianTop

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- **Theorem 3 (a), complex form.** h is Hermitian with 1 - h and 1 + h positive semidefinite, y = 1 - i h, T = (2 y⁻¹ - 1)_A and D = 1 + T Tᴴ.
Then |det y_A · det (y⁻¹)_A|² is at most (125/81)^d · |det ½D|², where d is the size of A. -/
theorem sector_top (h : Matrix (m ⊕ n) (m ⊕ n) ℂ) (h1 : (1 - h).PosSemidef) (h2 : (1 + h).PosSemidef)
    (y : Matrix (m ⊕ n) (m ⊕ n) ℂ) (hy : y = 1 - I • h) (T : Matrix m m ℂ) (hT : T = ((2 : ℂ) • y⁻¹ - 1).toBlocks₁₁)
    (D : Matrix m m ℂ) (hD : D = 1 + T * Tᴴ) :
    ‖det y.toBlocks₁₁ * det y⁻¹.toBlocks₁₁‖ ^ 2 * 81 ^ Fintype.card m ≤ 125 ^ Fintype.card m * ‖det ((1 / 2 : ℂ) • D)‖ ^ 2 := by
  have hh : hᴴ = h := by
    have := h2.1.sub isHermitian_one
    rwa [add_sub_cancel_left] at this
  -- y is invertible, for y yᴴ = 1 + h hᴴ
  have uy : IsUnit y.det := by
    have p : (1 + h * hᴴ).PosDef := PosDef.one.add_posSemidef (posSemidef_self_mul_conjTranspose h)
    have e : 1 + h * hᴴ = y * yᴴ := by
      rw [hy, conjTranspose_sub, conjTranspose_smul, conjTranspose_one, hh, star_def, conj_I, neg_smul, sub_neg_eq_add, sub_mul, mul_add,
        mul_add, one_mul, mul_one, one_mul, smul_mul_assoc, mul_smul_comm, smul_smul, I_mul_I, neg_smul, one_smul]
      abel
    have d := p.det_pos.ne'
    rw [e, det_mul] at d
    exact isUnit_iff_ne_zero.2 (left_ne_zero_of_mul d)
  have hV : y⁻¹ * (1 - I • h) = 1 := by rw [← hy]; exact nonsing_inv_mul _ uy
  have hT' : 1 + T = (2 : ℂ) • y⁻¹.toBlocks₁₁ := by rw [hT]; ext i j; simp [toBlocks₁₁, one_apply]
  have b := sector_bound h1 h2 hV hT'
  have yA : y.toBlocks₁₁ = 1 - I • h.toBlocks₁₁ := by rw [hy]; ext i j; simp [toBlocks₁₁, one_apply]
  -- the powers of 2 cancel
  have n2 : normSq (2 : ℂ) = 4 := by rw [normSq_apply]; norm_num
  have n3 : normSq (1 / 2 : ℂ) = 1 / 4 := by rw [normSq_div, n2, normSq_one]
  rw [← hD, hT', det_smul, normSq_mul, normSq_mul, map_pow, n2] at b
  rw [yA, det_smul, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_mul, normSq_mul, map_pow, n3]
  have e1 : (125 / 81 : ℝ) ^ Fintype.card m * 81 ^ Fintype.card m = 125 ^ Fintype.card m := by rw [← mul_pow]; norm_num
  have e2 : (4 : ℝ) ^ Fintype.card m * (1 / 4) ^ Fintype.card m = 1 := by rw [← mul_pow]; norm_num
  have b' := mul_le_mul_of_nonneg_right b (by positivity : (0 : ℝ) ≤ 81 ^ Fintype.card m * (1 / 4) ^ Fintype.card m)
  refine le_trans (le_of_eq ?_) (b'.trans (le_of_eq ?_))
  · linear_combination (-(normSq (det (1 - I • h.toBlocks₁₁)) * normSq (det y⁻¹.toBlocks₁₁) * 81 ^ Fintype.card m)) * e2
  · linear_combination ((1 / 4) ^ Fintype.card m * normSq (det D)) * e1

/-- **Theorem 3 (a).** Γ is real and antisymmetric with ΓᵀΓ ≤ 1, and O = (1 + Γ)(1 - Γ)⁻¹. Then (det (1 - Γ_A) · det (1 - Γ_B))² is at most
(125/81)^d · (det (1 - Γ) · det ½(1 + O_A O_Aᵀ))², where d is the size of A: 2k for k modes. -/
theorem gaussian_top (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    (81 : ℝ) ^ Fintype.card m * (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ 2
      ≤ (125 : ℝ) ^ Fintype.card m * (det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))) ^ 2 := by
  -- 1 - Γ is invertible
  have u : IsUnit (1 - Γ).det := by
    have p : (1 + Γ * Γᴴ).PosDef := PosDef.one.add_posSemidef (posSemidef_self_mul_conjTranspose Γ)
    have e : 1 + Γ * Γᴴ = (1 - Γ) * (1 - Γ)ᵀ := by
      rw [conjTranspose_eq_transpose_of_trivial, transpose_sub, transpose_one, hΓ]; noncomm_ring
    have d := p.det_pos.ne'
    rw [e, det_mul] at d
    exact isUnit_iff_ne_zero.2 (left_ne_zero_of_mul d)
  have j := jacobi (mul_nonsing_inv (1 - Γ) u)
  have bA : (1 - Γ).toBlocks₁₁ = 1 - Γ.toBlocks₁₁ := by ext i j; simp [toBlocks₁₁, one_apply]
  have bB : (1 - Γ).toBlocks₂₂ = 1 - Γ.toBlocks₂₂ := by ext i j; simp [toBlocks₂₂, one_apply]
  have hO' : O = (2 : ℝ) • (1 - Γ)⁻¹ - 1 := by
    have h : 1 + Γ = (2 : ℝ) • (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ) - (1 - Γ) := by rw [two_smul]; abel
    rw [hO, h, sub_mul, mul_nonsing_inv _ u, smul_mul_assoc, one_mul]
  -- the Hermitian matrix h = -i Γ
  have cΓ : (toC Γ)ᴴ = -toC Γ := by rw [toC_conj, hΓ, map_neg]
  have hh : (-I • toC Γ)ᴴ = -I • toC Γ := by rw [conjTranspose_smul, cΓ]; simp
  have hs : (1 - (-I • toC Γ) * (-I • toC Γ)).PosSemidef := by
    have := toC_posSemidef hc
    rw [map_sub, _root_.map_one, _root_.map_mul, hΓ, map_neg] at this
    have e : (-I • toC Γ) * (-I • toC Γ) = -toC Γ * toC Γ := by
      rw [smul_mul_assoc, mul_smul_comm, smul_smul, neg_mul_neg, I_mul_I, neg_smul, one_smul, neg_mul]
    rwa [e]
  have p1 := one_sub_posSemidef hh hs
  have p2 : (1 + -I • toC Γ).PosSemidef := by
    have := one_sub_posSemidef (h := -(-I • toC Γ)) (by rw [conjTranspose_neg, hh]) (by rwa [neg_mul_neg])
    rwa [sub_neg_eq_add] at this
  have hy : toC (1 - Γ) = 1 - I • (-I • toC Γ) := by rw [smul_smul, map_sub, _root_.map_one]; simp
  have hV : (toC (1 - Γ))⁻¹ = toC (1 - Γ)⁻¹ := by
    apply inv_eq_left_inv
    rw [← _root_.map_mul, nonsing_inv_mul _ u, _root_.map_one]
  have hT : toC O.toBlocks₁₁ = ((2 : ℂ) • (toC (1 - Γ))⁻¹ - 1).toBlocks₁₁ := by
    rw [hV, ← toC_block, hO', map_sub, _root_.map_one, toC_smul]; simp
  have hD : toC (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ) = 1 + toC O.toBlocks₁₁ * (toC O.toBlocks₁₁)ᴴ := by
    rw [map_add, _root_.map_one, _root_.map_mul, toC_conj]
  -- the complex form, back in real numbers, and then Jacobi's formula
  have b := sector_top _ p1 p2 _ hy _ hT _ hD
  have hH : (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) := by norm_num
  rw [hV, toC_block, toC_block, hH, ← toC_smul, toC_det, toC_det, toC_det, ← ofReal_mul, norm_real, norm_real, Real.norm_eq_abs,
    Real.norm_eq_abs, _root_.sq_abs, _root_.sq_abs, bA] at b
  rw [← bB, ← j]
  have b' := mul_le_mul_of_nonneg_right b (sq_nonneg (det (1 - Γ)))
  linarith

end Obelisk

#print axioms Obelisk.sector_top
#print axioms Obelisk.gaussian_top
