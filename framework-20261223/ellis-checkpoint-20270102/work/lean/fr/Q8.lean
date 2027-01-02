import FrameD
open Matrix
namespace Frame
/-! ## D. The two numbers, and the sign of time -/
/-- **2. The frame inside a place, and any way to measure it, is forced up to two numbers:** one for neither, one for the other three -/
theorem two_numbers (S : M) (h0 : T0ᵀ * S * T0 = S) (h1 : T1ᵀ * S * T1 = S) :
    S = !![S 0 0,0,0,0; 0,S 1 1,0,0; 0,0,S 1 1,0; 0,0,0,S 1 1] := by
  have a0 : T0 * T0ᵀ = 1 := by ext i j; fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [T0, Matrix.one_apply])
  have a1 : T1 * T1ᵀ = 1 := by ext i j; fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [T1, Matrix.one_apply])
  refine kept_by_turns S ?_ ?_
  · calc S * T0 = (T0 * T0ᵀ) * S * T0 := by rw [a0, Matrix.one_mul]
      _ = T0 * (T0ᵀ * S * T0) := by simp only [Matrix.mul_assoc]
      _ = T0 * S := by rw [h0]
  · calc S * T1 = (T1 * T1ᵀ) * S * T1 := by rw [a1, Matrix.one_mul]
      _ = T1 * (T1ᵀ * S * T1) := by simp only [Matrix.mul_assoc]
      _ = T1 * S := by rw [h1]
/-- **3. If the acts keep the measure too, the two numbers are equal:** then there is no light cone -/
theorem acts_make_them_equal (S : M) (h : L0ᵀ * S * L0 = S) : S 0 0 = S 1 1 := by
  have p := congrFun (congrFun h 0) 0
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply] at p
  simp [L0] at p
  linarith
/-- **the sign of time is the sign of the squares.** Three words, other to each other, each with square e.
e = -1 (words that act) gives a sum of four squares. e = 1 (words that read) gives the light cone. -/
theorem sign_is_the_square {A : Type*} [Ring A] [Algebra ℝ A] (w : Fin 3 → A) (e t : ℝ) (x : Fin 3 → ℝ)
    (sq : ∀ k, w k * w k = e • (1 : A)) (an : ∀ j k, j ≠ k → w j * w k = -(w k * w j)) :
    (t • (1 : A) + ∑ k, x k • w k) * (t • (1 : A) - ∑ k, x k • w k) = (t ^ 2 - e * ∑ k, x k ^ 2) • (1 : A) := by
  simp only [Fin.sum_univ_three, mul_sub, add_mul, mul_add, smul_mul_smul_comm, mul_one, one_mul, sq,
    an 1 0 (by decide), an 2 0 (by decide), an 2 1 (by decide)]
  module
/-- **the cone is where every share is a share:** t + n·x is at least 0 for every sharp question n exactly inside the future cone -/
theorem shares_make_the_cone (t : ℝ) (x : Fin 3 → ℝ) :
    (∀ n : Fin 3 → ℝ, n 0 ^ 2 + n 1 ^ 2 + n 2 ^ 2 = 1 → 0 ≤ t + (n 0 * x 0 + n 1 * x 1 + n 2 * x 2)) ↔
      0 ≤ t ∧ x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 ≤ t ^ 2 := by
  constructor
  · intro h
    have ht : 0 ≤ t := by
      have a := h ![1,0,0] (by simp); have b := h ![-1,0,0] (by simp)
      simp at a b; linarith
    refine ⟨ht, ?_⟩
    set r := Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) with hr
    have r2 : r ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := Real.sq_sqrt (by positivity)
    by_cases r0 : r = 0
    · rw [← r2, r0]; simpa using sq_nonneg t
    · have rp : 0 < r := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm r0)
      have a := h ![-(x 0) / r, -(x 1) / r, -(x 2) / r] (by simp; field_simp; linarith)
      simp at a
      have : -(x 0) / r * x 0 + -(x 1) / r * x 1 + -(x 2) / r * x 2 = -r := by
        have e : -(x 0) / r * x 0 + -(x 1) / r * x 1 + -(x 2) / r * x 2 = -(x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) / r := by ring
        rw [e, ← r2]; field_simp; ring
      have rt : r ≤ t := by linarith
      rw [← r2]; nlinarith
  · rintro ⟨ht, h⟩ n hn
    have cs : (n 0 * x 0 + n 1 * x 1 + n 2 * x 2) ^ 2 ≤ t ^ 2 := by
      nlinarith [sq_nonneg (n 0 * x 1 - n 1 * x 0), sq_nonneg (n 0 * x 2 - n 2 * x 0), sq_nonneg (n 1 * x 2 - n 2 * x 1)]
    have := abs_le_of_sq_le_sq' cs ht
    linarith [this.1]
/-- **ask across and the rest follows:** hold a·b here, hold b'·a' there, ask b·b'. Then a·a' is their product. -/
theorem asking_across {A : Type*} [Ring A] (a b b' a' : A) (hb : b * b = -1) (hb' : b' * b' = -1) :
    (a * b) * (b * b') * (b' * a') = a * a' := by
  calc (a * b) * (b * b') * (b' * a') = a * (b * b) * (b' * b') * a' := by noncomm_ring
    _ = a * a' := by rw [hb, hb']; noncomm_ring
/-- a quarter turn by an act makes a frame: it keeps that act and sends any act k other to it to a·k -/
theorem a_turn_is_a_frame {A : Type*} [Ring A] (a k : A) (ha : a * a = -1) (h : a * k = -(k * a)) :
    (1 + a) * a = a * (1 + a) ∧ (1 + a) * k = (a * k) * (1 + a) := by
  refine ⟨by noncomm_ring, ?_⟩
  have : a * k * a = k := by rw [h, neg_mul, mul_assoc, ha]; noncomm_ring
  rw [add_mul, one_mul, mul_add, mul_one, this, add_comm]
end Frame
