import Mathlib
/- Two-pair F18. Pointwise dual certificates on every nonnegative count. -/
namespace Stars

noncomputable def h (n : ℕ) : ℝ := (5/8:ℝ)^n - (3*(3/8:ℝ)^n - (-1/8:ℝ)^n)/2
noncomputable def g (n : ℕ) : ℝ := 1 - (9*(3/8:ℝ)^n - 5*(-1/8:ℝ)^n)/4

theorem strictAfter (n : ℕ) (hn : 2 ≤ n) :
    0 < h n ∧ h (n+1) < h n ∧ g n < g (n+1) := by
  have hb : |(-1/8:ℝ)^n| ≤ (3/8:ℝ)^n / 9 := by
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [abs_pow, pow_add, pow_add]
    have := pow_le_pow_left₀ (abs_nonneg (-1/8:ℝ)) (by norm_num : |(-1/8:ℝ)| ≤ 3/8) m
    norm_num at this ⊢
    linarith
  have hc : 25*(3/8:ℝ)^n ≤ 9*(5/8:ℝ)^n := by
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [pow_add, pow_add]
    have := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 3/8) (by norm_num : (3/8:ℝ) ≤ 5/8) m
    linarith
  have hd : (0:ℝ) < (3/8:ℝ)^n := by positivity
  obtain ⟨he,hf⟩ := abs_le.mp hb
  unfold h g
  simp only [pow_succ]
  constructor
  · linarith
  constructor <;> linarith

theorem upper (n : ℕ) :
    (5/8:ℝ)^n ≤ 28/195 + 243/130*(3/8:ℝ)^n - 79/78*(-1/8:ℝ)^n := by
  by_cases small : n ≤ 4
  · interval_cases n <;> norm_num
  have big : 5 ≤ n := by omega
  have hy : (-1/8:ℝ)^n ≤ (1/8:ℝ)^5 := by
    apply le_trans (le_abs_self _)
    rw [abs_pow]
    apply le_trans (pow_le_pow_left₀ (abs_nonneg _) (by norm_num : |(-1/8:ℝ)| ≤ 1/8) n)
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) big
  have hz : (5/8:ℝ)^n ≤ (5/8:ℝ)^5 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) big
  have hx : (0:ℝ) < (3/8:ℝ)^n := by positivity
  linarith

theorem lower (N n : ℕ) (hn : n ≤ N) :
    h N * g n ≤ h n * g N := by
  by_cases k : n < 2
  · interval_cases n <;> norm_num [g,h]
  have h2 : 2 ≤ n := by omega
  have pos : 0 < g n := by
    clear hn k
    induction n, h2 using Nat.le_induction with
    | base => norm_num [g]
    | succ j hj ih => exact ih.trans (strictAfter j hj).2.2
  have a : h N ≤ h n ∧ g n ≤ g N := by

    induction N, hn using Nat.le_induction with
    | base => exact ⟨le_rfl, le_rfl⟩
    | succ j hj ih =>
      have t := strictAfter j (h2.trans hj)
      exact ⟨t.2.1.le.trans ih.1, ih.2.trans t.2.2.le⟩
  exact mul_le_mul a.1 a.2 pos.le (strictAfter n h2).1.le

theorem original (p : Fin 5 → ℝ) (p0 : ∀ i, 0 ≤ p i) (p1 : ∑ i, p i = 1)
    (x : ∑ i, p i * (3/8:ℝ)^i.val = 3/28)
    (y : ∑ i, p i * (-1/8:ℝ)^i.val = 1/28) :
    50/203 ≤ ∑ i, p i * (5/8:ℝ)^i.val ∧ ∑ i, p i * (5/8:ℝ)^i.val ≤ 4/13 := by
  have a : ∀ i : Fin 5, h 4 * g i.val ≤ h i.val * g 4 :=
    fun i => lower _ _ (by omega)
  have b := Finset.sum_le_sum (s := Finset.univ) (fun i _ => mul_le_mul_of_nonneg_left (a i) (p0 i))
  have c := Finset.sum_le_sum (s := Finset.univ) (fun i _ => mul_le_mul_of_nonneg_left (upper i.val) (p0 i))
  norm_num [Fin.sum_univ_succ,h,g] at b c x y p1 ⊢
  constructor <;> linarith

#print axioms strictAfter
#print axioms upper
#print axioms lower
#print axioms original
end Stars
