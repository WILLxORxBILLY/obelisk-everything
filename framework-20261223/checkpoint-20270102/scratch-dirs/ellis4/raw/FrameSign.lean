import Mathlib
/-! # The sign of time. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026.
One place = one pair of witnesses. L k acts for its first witness, R k for its second (as in Gravity.lean).
A record held by two places is read as a map F from the four directions here to the four directions there:
"word P here and word Q there have joint value s" is the equation Q · F · Pᵀ = s · F. For an act Pᵀ = -P, for a readable word Pᵀ = P. -/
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
/-- the joint quarter turns of the two witnesses that leave the held translation alone; T k = (1 + L k)(1 - R k)/2 -/
def T0 : M := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,1,0]
def T1 : M := !![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,-1,0,0]
def T2 : M := !![1,0,0,0; 0,0,-1,0; 0,1,0,0; 0,0,0,1]
/-- the two readable words used below: L0·R0 and L1·R1 -/
def P0 : M := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
def P1 : M := !![-1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,1]
/-- the held translation, as a direction: L k u = R k u for every k -/
def u : V := ![1,0,0,0]

/-! ## The sign of time, and where the i comes from -/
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
    refine &lt;ht, ?_&gt;
    set r := Real.sqrt (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) with hr
    have r2 : r ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := Real.sq_sqrt (by positivity)
    by_cases r0 : r = 0
    · rw [← r2, r0]; simpa using sq_nonneg t
    · have rp : 0 &lt; r := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm r0)
      have a := h ![-(x 0) / r, -(x 1) / r, -(x 2) / r] (by simp; field_simp; linarith)
      simp at a
      have : -(x 0) / r * x 0 + -(x 1) / r * x 1 + -(x 2) / r * x 2 = -r := by
        have e : -(x 0) / r * x 0 + -(x 1) / r * x 1 + -(x 2) / r * x 2 = -(x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) / r := by ring
        rw [e, ← r2]; field_simp; ring
      have rt : r ≤ t := by linarith
      rw [← r2]; nlinarith
  · rintro &lt;ht, h&gt; n hn
    have cs : (n 0 * x 0 + n 1 * x 1 + n 2 * x 2) ^ 2 ≤ t ^ 2 := by
      nlinarith [sq_nonneg (n 0 * x 1 - n 1 * x 0), sq_nonneg (n 0 * x 2 - n 2 * x 0), sq_nonneg (n 1 * x 2 - n 2 * x 1)]
    have := abs_le_of_sq_le_sq' cs ht
    linarith [this.1]
theorem l_sq0 : L0 * L0 = -1 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L0, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_sq1 : L1 * L1 = -1 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L1, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_sq2 : L2 * L2 = -1 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem l_01 : L0 * L1 = -(L1 * L0) := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L0, L1, Matrix.mul_apply, Fin.sum_univ_four]
theorem l_02 : L0 * L2 = -(L2 * L0) := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L0, L2, Matrix.mul_apply, Fin.sum_univ_four]
theorem l_12 : L1 * L2 = -(L2 * L1) := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [L1, L2, Matrix.mul_apply, Fin.sum_univ_four]
theorem r_sq : R0 * R0 = -1 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [R0, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
theorem rl0 : R0 * L0 = L0 * R0 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [R0, L0, Matrix.mul_apply, Fin.sum_univ_four]
theorem rl1 : R0 * L1 = L1 * R0 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [R0, L1, Matrix.mul_apply, Fin.sum_univ_four]
theorem rl2 : R0 * L2 = L2 * R0 := by ext i j; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [R0, L2, Matrix.mul_apply, Fin.sum_univ_four]
/-- the three acts of the first witness -/
def act : Fin 3 → M := ![L0, L1, L2]
theorem act_sq : ∀ k, act k * act k = -1 := by
  intro k; fin_cases k
  · exact l_sq0
  · exact l_sq1
  · exact l_sq2
theorem act_other : ∀ j k, j ≠ k → act j * act k = -(act k * act j) := by
  intro j k h
  fin_cases j &lt;;&gt; fin_cases k &lt;;&gt; first
    | exact absurd rfl h
    | exact l_01
    | exact l_02
    | exact l_12
    | exact (neg_eq_iff_eq_neg.2 l_01).symm
    | exact (neg_eq_iff_eq_neg.2 l_02).symm
    | exact (neg_eq_iff_eq_neg.2 l_12).symm
theorem kept_is_silent : ∀ k, R0 * act k = act k * R0 := by
  intro k; fin_cases k
  · exact rl0
  · exact rl1
  · exact rl2
theorem with_kept (j k : Fin 3) : (act j * R0) * (act k * R0) = -(act j * act k) := by
  calc _ = act j * (R0 * act k) * R0 := by simp only [Matrix.mul_assoc]
    _ = (act j * act k) * (R0 * R0) := by rw [kept_is_silent]; simp only [Matrix.mul_assoc]
    _ = _ := by rw [r_sq, Matrix.mul_neg, Matrix.mul_one]
/-- **the place supplies the i:** keep one act of the second witness, R0. Then the first witness's three meanings, each done with it,
square to 1 and are other to each other. (R0 is silent to all of them: `kept_is_silent`.) -/
theorem place_supplies_the_i : (∀ k, (act k * R0) * (act k * R0) = 1) ∧
    (∀ j k, j ≠ k → (act j * R0) * (act k * R0) = -((act k * R0) * (act j * R0))) :=
  &lt;fun k =&gt; by rw [with_kept, act_sq, neg_neg], fun j k h =&gt; by rw [with_kept, with_kept, act_other j k h]&gt;
/-- **the i or the time, not both:** the kept act R0 leaves the fact P0 alone and undoes the fact P1 of the held translation -/
theorem i_or_time : R0 * P0 = P0 * R0 ∧ R0 * P1 = -(P1 * R0) := by
  constructor &lt;;&gt; ext i j &lt;;&gt; fin_cases i &lt;;&gt; fin_cases j &lt;;&gt; simp [R0, P0, P1, Matrix.mul_apply, Fin.sum_univ_four]
/-- **both measures live on one place:** acts add four squares, readings give the light cone -/
theorem two_measures (t : ℝ) (x : Fin 3 → ℝ) :
    (t • (1 : M) + ∑ k, x k • act k) * (t • (1 : M) - ∑ k, x k • act k) = (t ^ 2 + ∑ k, x k ^ 2) • (1 : M) ∧
    (t • (1 : M) + ∑ k, x k • (act k * R0)) * (t • (1 : M) - ∑ k, x k • (act k * R0)) = (t ^ 2 - ∑ k, x k ^ 2) • (1 : M) := by
  constructor
  · rw [sign_is_the_square act (-1) t x (fun k =&gt; by rw [act_sq, neg_one_smul]) act_other]; congr 1; ring
  · rw [sign_is_the_square (fun k =&gt; act k * R0) 1 t x (fun k =&gt; by rw [one_smul]; exact place_supplies_the_i.1 k) place_supplies_the_i.2]; congr 1; ring
end Frame
#print axioms Frame.sign_is_the_square
#print axioms Frame.shares_make_the_cone
#print axioms Frame.place_supplies_the_i
#print axioms Frame.i_or_time
#print axioms Frame.two_measures
