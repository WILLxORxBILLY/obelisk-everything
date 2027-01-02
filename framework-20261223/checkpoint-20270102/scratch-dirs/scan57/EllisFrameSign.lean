import Mathlib
/-! # Four squares or the cone. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations rewritten Dec 27. L k is a charged word of the first plane, R k of the second (as in EllisGravity.lean).
A silent set on two pairs of planes is read as a map F from the four directions of one pair to the four of the other: "word P here and word Q
there are matched with sign s" is the equation Q · F · Pᵀ = s · F. For a charged word Pᵀ = -P, for an uncharged one Pᵀ = P. -/
open Matrix
namespace Frame
abbrev M := Matrix (Fin 4) (Fin 4) ℝ
abbrev V := Fin 4 → ℝ
def L0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
def L1 : M := !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def L2 : M := !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]
def R0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]
def R1 : M := !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]
def R2 : M := !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]
/-- the joint quarter turns of the two planes that leave the full silent set alone; T k = (1 + L k)(1 - R k)/2 -/
def T0 : M := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,1,0]
def T1 : M := !![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,-1,0,0]
def T2 : M := !![1,0,0,0; 0,0,-1,0; 0,1,0,0; 0,0,0,1]
/-- the two uncharged words used below: L0·R0 and L1·R1 -/
def P0 : M := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
def P1 : M := !![-1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,1]
/-- the direction that the full silent set leaves alone: L k u = R k u for every k -/
def u : V := ![1,0,0,0]

/-! ## The sign is the charge, and where the kept item comes from -/
/-- **the sign is the sign of the squares.** Three words, other to each other, each with square e. e = -1 (charged) gives a sum of four squares.
e = 1 (uncharged) gives step 27's form. -/
theorem sign_is_the_square {A : Type*} [Ring A] [Algebra ℝ A] (w : Fin 3 → A) (e t : ℝ) (x : Fin 3 → ℝ)
    (sq : ∀ k, w k * w k = e • (1 : A)) (an : ∀ j k, j ≠ k → w j * w k = -(w k * w j)) :
    (t • (1 : A) + ∑ k, x k • w k) * (t • (1 : A) - ∑ k, x k • w k) = (t ^ 2 - e * ∑ k, x k ^ 2) • (1 : A) := by
  simp only [Fin.sum_univ_three, mul_sub, add_mul, mul_add, smul_mul_smul_comm, mul_one, one_mul, sq,
    an 1 0 (by decide), an 2 0 (by decide), an 2 1 (by decide)]
  module
/-- **the cone, by directions:** t + n·x is at least 0 for every unit n exactly when t ≥ 0 and |x|² ≤ t². (Step 78 counts a pool against a port, and
that count is never below 0.) -/
theorem never_negative_is_the_cone (t : ℝ) (x : Fin 3 → ℝ) :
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
theorem l_sq0 : L0 * L0 = -1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [L0, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_sq1 : L1 * L1 = -1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [L1, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_sq2 : L2 * L2 = -1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [L2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_01 : L0 * L1 = -(L1 * L0) := by ext i j; fin_cases i <;> fin_cases j <;> simp [L0, L1, Matrix.mul_apply, Fin.sum_univ_four]
theorem l_02 : L0 * L2 = -(L2 * L0) := by ext i j; fin_cases i <;> fin_cases j <;> simp [L0, L2, Matrix.mul_apply, Fin.sum_univ_four]
theorem l_12 : L1 * L2 = -(L2 * L1) := by ext i j; fin_cases i <;> fin_cases j <;> simp [L1, L2, Matrix.mul_apply, Fin.sum_univ_four]
theorem r_sq : R0 * R0 = -1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [R0, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem rl0 : R0 * L0 = L0 * R0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [R0, L0, Matrix.mul_apply, Fin.sum_univ_four]
theorem rl1 : R0 * L1 = L1 * R0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [R0, L1, Matrix.mul_apply, Fin.sum_univ_four]
theorem rl2 : R0 * L2 = L2 * R0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [R0, L2, Matrix.mul_apply, Fin.sum_univ_four]
/-- the three charged words of the first plane -/
def chg : Fin 3 → M := ![L0, L1, L2]
theorem chg_sq : ∀ k, chg k * chg k = -1 := by
  intro k; fin_cases k
  · exact l_sq0
  · exact l_sq1
  · exact l_sq2
theorem chg_other : ∀ j k, j ≠ k → chg j * chg k = -(chg k * chg j) := by
  intro j k h
  fin_cases j <;> fin_cases k <;> first
    | exact absurd rfl h
    | exact l_01
    | exact l_02
    | exact l_12
    | exact (neg_eq_iff_eq_neg.2 l_01).symm
    | exact (neg_eq_iff_eq_neg.2 l_02).symm
    | exact (neg_eq_iff_eq_neg.2 l_12).symm
theorem kept_is_silent : ∀ k, R0 * chg k = chg k * R0 := by
  intro k; fin_cases k
  · exact rl0
  · exact rl1
  · exact rl2
theorem with_kept (j k : Fin 3) : (chg j * R0) * (chg k * R0) = -(chg j * chg k) := by
  calc _ = chg j * (R0 * chg k) * R0 := by simp only [Matrix.mul_assoc]
    _ = (chg j * chg k) * (R0 * R0) := by rw [kept_is_silent]; simp only [Matrix.mul_assoc]
    _ = _ := by rw [r_sq, Matrix.mul_neg, Matrix.mul_one]
/-- **the second plane supplies the kept item:** keep one of its charges, R0. Then the first plane's three charges, each with it, square to 1 and are
other to each other (step 62). (R0 is silent to all of them: `kept_is_silent`.) -/
theorem second_plane_supplies_the_i : (∀ k, (chg k * R0) * (chg k * R0) = 1) ∧
    (∀ j k, j ≠ k → (chg j * R0) * (chg k * R0) = -((chg k * R0) * (chg j * R0))) :=
  ⟨fun k => by rw [with_kept, chg_sq, neg_neg], fun j k h => by rw [with_kept, with_kept, chg_other j k h]⟩
/-- **the kept item or the full silent set, not both:** R0 is silent to the member P0 and other to the member P1 -/
theorem i_or_full_set : R0 * P0 = P0 * R0 ∧ R0 * P1 = -(P1 * R0) := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [R0, P0, P1, Matrix.mul_apply, Fin.sum_univ_four]
/-- **both forms on one pair of planes:** charged words give four squares, uncharged ones step 27's form -/
theorem two_measures (t : ℝ) (x : Fin 3 → ℝ) :
    (t • (1 : M) + ∑ k, x k • chg k) * (t • (1 : M) - ∑ k, x k • chg k) = (t ^ 2 + ∑ k, x k ^ 2) • (1 : M) ∧
    (t • (1 : M) + ∑ k, x k • (chg k * R0)) * (t • (1 : M) - ∑ k, x k • (chg k * R0)) = (t ^ 2 - ∑ k, x k ^ 2) • (1 : M) := by
  constructor
  · rw [sign_is_the_square chg (-1) t x (fun k => by rw [chg_sq, neg_one_smul]) chg_other]; congr 1; ring
  · rw [sign_is_the_square (fun k => chg k * R0) 1 t x (fun k => by rw [one_smul]; exact second_plane_supplies_the_i.1 k) second_plane_supplies_the_i.2]; congr 1; ring
end Frame
#print axioms Frame.sign_is_the_square
#print axioms Frame.never_negative_is_the_cone
#print axioms Frame.second_plane_supplies_the_i
#print axioms Frame.i_or_full_set
#print axioms Frame.two_measures
