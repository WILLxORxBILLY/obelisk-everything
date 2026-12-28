import Conditioning
open Finset
noncomputable section
namespace Prefix

theorem tangent (x c : ℝ) (hx : 0 ≤ x) (hc : 0 ≤ c) (k : ℕ) :
    (k+1:ℝ)*c*x^k ≤ k*x^(k+1)+c^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    push_cast
    have z : 0 ≤ (k+1:ℝ)*x^k*(x-c)^2 := by positivity
    have y := mul_le_mul_of_nonneg_left ih hc
    simp only [pow_succ] at y ⊢
    nlinarith only [z,y]

theorem cutoff (r M : ℕ) (hr : 1 ≤ r) :
    (2:ℝ)^M*(1-1/(r:ℝ))^(M*r) ≤ 1 := by
  have h : 1 ≤ (r:ℝ) := by exact_mod_cast hr
  have q : 0 < (r:ℝ) := by linarith
  have t : 0 ≤ 1-1/(r:ℝ) := sub_nonneg.mpr ((div_le_iff₀ q).mpr (by linarith))
  have a : (2:ℝ) ≤ (1+1/(r:ℝ))^r := by
    have s := one_add_mul_le_pow (show (-2:ℝ) ≤ 1/(r:ℝ) by
      linarith [one_div_pos.mpr q]) r
    rw [mul_one_div,div_self q.ne'] at s
    linarith
  have e : (1+1/(r:ℝ))*(1-1/(r:ℝ)) ≤ 1 := by nlinarith [sq_nonneg (1/(r:ℝ))]
  have b : 2*(1-1/(r:ℝ))^r ≤ 1 := by
    apply (mul_le_mul_of_nonneg_right a (pow_nonneg t r)).trans
    rw [← mul_pow]
    exact pow_le_one₀ (by positivity) e
  rw [Nat.mul_comm M r,pow_mul,← mul_pow]
  exact pow_le_one₀ (by positivity) b

theorem lower {J : Type} [Fintype J] (x : J → ℝ) (M r : ℕ) (hr : 1 ≤ r)
    (hm : 1 ≤ M) (dim : Fintype.card J = 2^M)
    (pos : ∀ j, 0 ≤ x j) (attain : ∃ j, x j = 1) :
    (1-1/(r:ℝ))*(∑ j, x j^(M*r)) ≤ ∑ j, x j^(M*r+1) := by
  let c := 1-1/(r:ℝ)
  have h : 1 ≤ (r:ℝ) := by exact_mod_cast hr
  have q : 0 < (r:ℝ) := by linarith
  have t : 0 ≤ c := sub_nonneg.mpr ((div_le_iff₀ q).mpr (by linarith))
  obtain ⟨j,hj⟩ := attain
  have big : 1 ≤ ∑ i, x i^(M*r) := by
    have s := single_le_sum (f := fun i => x i^(M*r))
      (fun i _ => pow_nonneg (pos i) (M*r)) (mem_univ j)
    simpa [hj] using s
  have hsum := sum_le_sum (s := univ) (fun i _ => tangent (x i) c (pos i) t (M*r))
  rw [sum_add_distrib,← mul_sum,← mul_sum,sum_const,card_univ,dim,nsmul_eq_mul,
    Nat.cast_pow,Nat.cast_ofNat,pow_succ c,← mul_assoc] at hsum
  have cut : (2:ℝ)^M*c^(M*r) ≤ ∑ i, x i^(M*r) := (cutoff r M hr).trans big
  change c * _ ≤ _
  apply le_of_mul_le_mul_left _ (show 0 < ((M*r:ℕ):ℝ) by positivity)
  linarith only [hsum,mul_le_mul_of_nonneg_right cut t]

theorem varianceSplit {J : Type} [Fintype J] (w x : J → ℝ) (L : ℝ)
    (hw : ∀ j, 0 ≤ w j)
    (hx : ∀ j, 0 ≤ x j) (cap : ∀ j, x j ≤ L) :
    (∑ j, w j * x j^2) - (∑ j, w j * x j)^2 ≤ L^2 - ∑ j, w j * x j^2 := by
  have h : ∑ j, w j * x j^2 ≤ L * ∑ j, w j * x j := by
    rw [mul_sum]
    exact sum_le_sum fun i _ => by
      have p := mul_le_mul_of_nonneg_left (cap i) (mul_nonneg (hw i) (hx i))
      linarith only [p]
  nlinarith only [h,sq_nonneg (L - ∑ j, w j * x j)]

end Prefix
