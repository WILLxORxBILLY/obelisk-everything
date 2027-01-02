import Atlas
namespace Response
open Real Finset
noncomputable section
set_option maxHeartbeats 1200000

theorem externalEdge (t w m : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1)
    (hm : 0 ≤ m) (hn : 0 ≤ w + m) :
    -2*0.056931672*t*w ≤ -0.046560674*w+0.013498905*w^2+R t
      + 0.067302670*m := by
  rcases le_total 0 w with h|h
  · linarith [edge t w ht hu h]
  have p := edge t 0 ht hu le_rfl
  linarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hu) h, sq_nonneg w]

theorem integration {I J : Type} [Fintype I] [Fintype J]
    (s x : I → ℝ) (t w fee : J → ℝ)
    (m : I → ℝ) (n : J → ℝ) (β z δ ε ζ V : ℝ)
    (hm : ∀ i, 0 ≤ m i) (hn : ∀ j, 0 ≤ n j)
    (hs : ∀ i, 0 ≤ s i) (ht : ∀ j, 0 ≤ t j) (hu : ∀ j, t j ≤ 1)
    (hf : ∀ j, 0 ≤ fee j) (hw : ∀ j, 0 ≤ w j + fee j)
    (m1 : (∑ i, m i * |x i|) ≤ 1 - δ/2)
    (m2 : (∑ i, m i * x i^2) ≤ exp 1 - ζ - ε)
    (n2 : (∑ j, n j * w j^2) ≤ exp 1 - ζ)
    (bs : (∑ i, m i * (s i*x i)) = β)
    (be : (∑ j, n j * w j) = β)
    (zs : (∑ i, m i * ((s i^3-3*s i)*x i)) = z)
    (ze : -2*(∑ j, n j * (t j*w j)) = z)
    (face : (∑ i, m i * P (s i)) + (∑ j, n j * R (t j)) + V ≤ 0.38612) :
    β + 0.40206001 * δ + 0.128532635 * ε + 0.14203154 * ζ + V ≤ 1.576322 + 0.067302670 * (∑ j, n j * fee j) := by
  have e1 : ∀ i, (1-0.046560674) * (m i * (s i*x i)) ≤
      0.80412002 * (m i * |x i|) + 0.128532635 * (m i * x i^2) +
      0.056931672 * (m i * ((s i^3-3*s i)*x i)) + m i * P (s i) := by
    intro i
    linarith only [mul_le_mul_of_nonneg_left (spectral (s i) (x i) (hs i)) (hm i)]
  have e2 : ∀ j, (-2*0.056931672) * (n j * (t j*w j)) ≤
      -0.046560674 * (n j * w j) + 0.013498905 * (n j * w j^2) + n j * R (t j) + 0.067302670 * (n j * fee j) := by
    intro j
    linarith only [mul_le_mul_of_nonneg_left (externalEdge (t j) (w j) (fee j) (ht j) (hu j) (hf j) (hw j)) (hn j)]
  have f := sum_le_sum (s := univ) (fun i _ => e1 i)
  have g' := sum_le_sum (s := univ) (fun j _ => e2 j)
  simp only [sum_add_distrib, ← mul_sum] at f g'
  rw [bs,zs] at f
  rw [be] at g'
  linarith only [f,g',ze,m1,m2,n2,face,Real.exp_one_lt_d9]

-- The two-point matrix has squared singular values (|u| ± a)^2.
-- b and d are the signed real coordinates in one real block.
theorem pairLoss (u v a b d : ℝ) (ha : a^2 = 1+v^2) (hp : 0 ≤ a) :
    (|u|-a)^2*(b^2+d^2) ≤ ((v+u)*b-d)^2 + (b+(v-u)*d)^2 := by
  have h : (v*(b^2-d^2)-2*b*d)^2 ≤ (a*(b^2+d^2))^2 := by
    rw [mul_pow a,ha]
    linarith only [sq_nonneg (b^2-d^2+2*v*b*d)]
  have j : |v*(b^2-d^2)-2*b*d| ≤ a*(b^2+d^2) := by
    rw [← sq_le_sq₀ (abs_nonneg _) (by positivity),sq_abs]
    exact h
  have k := mul_le_mul_of_nonneg_left j (abs_nonneg u)
  rw [← abs_mul] at k
  have l := (abs_le.mp k).1
  have w := congrArg (fun q : ℝ => q*(b^2+d^2)) ha
  have y := congrArg (fun q : ℝ => q*(b^2+d^2)) (sq_abs u)
  linarith only [l,w,y]

end
end Response
#print axioms Response.integration
#print axioms Response.pairLoss

namespace Response
open Finset
theorem samePower {I : Type} [Fintype I] (m x g : I → ℝ)
    (pos : ∀ i, 0 ≤ m i) (one : ∑ i, m i = 1)
    (bond : ∀ i, |x i| + g i ≤ 1.576322) :
    (∑ i, m i * (x i)^2) + (∑ i, m i * (2*1.576322*g i - (g i)^2))
      ≤ 2.484791047684 := by
  rw [← sum_add_distrib]
  calc
    _ ≤ ∑ i, m i * 2.484791047684 := by
      apply sum_le_sum
      intro i _
      rw [← mul_add]
      apply mul_le_mul_of_nonneg_left _ (pos i)
      have h : |x i| ≤ 1.576322 - g i := by linarith [bond i]
      have e := pow_le_pow_left₀ (abs_nonneg _) h 2
      rw [sq_abs] at e
      linarith
    _ = _ := by rw [← sum_mul,one,one_mul]
end Response
#print axioms Response.samePower

namespace Response
theorem variancePrice (r p h j : ℝ) (hr : r ≠ 0)
    (count : r*(r-1)*p^2 = 2*p+4*(r-2)*h+(r-2)*(r-3)*j) :
    (r-1)*(p+(r-2)*h) - ((r-1)*p)^2 =
      (r-1)*(r-2)*((r-3)*(h-j)+(p-h))/r := by
  apply (eq_div_iff hr).mpr
  linarith only [congrArg (fun x : ℝ => (r-1)*x) count]
end Response
#print axioms Response.variancePrice

namespace Response
theorem keepSigning (A m G U V : ℝ)
    (aligned : A + 2*m + G + U ≤ 1.576322)
    (sampled : A + G + V ≤ 1.576322 + 0.067302670*m) :
    A + G + (0.067302670*U+2*V)/2.067302670 ≤ 1.576322 := by
  rw [add_comm, ← le_sub_iff_add_le, div_le_iff₀ (by norm_num : (0:ℝ) < 2.067302670)]
  linarith
end Response
#print axioms Response.externalEdge
#print axioms Response.keepSigning
