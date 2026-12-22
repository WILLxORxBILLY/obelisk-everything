import Slice
import Mathlib.Analysis.InnerProductSpace.Rayleigh
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

lemma signedBound (b : Edge D → ℂ) (hb : ∀ e, ‖b e‖ = 1) (u : Ket D) :
    ‖⟪u,H b u⟫_ℂ‖ ≤ energy u := by
  rw [H,LinearMap.sum_apply,inner_sum]
  refine (norm_sum_le _ _).trans (le_of_eq (sum_congr rfl fun i _ => ?_))
  change ‖⟪u,b i • P (l i) (P (r i) u)⟫_ℂ‖ = _
  rw [inner_smul_right,norm_mul,hb,one_mul,← moveP]; rfl

def peak (n : ℕ) (x : Ket (Dim n)) :=
  ‖x‖ = 1 ∧ payoff (edges (Dim n)) x = uniform n

theorem attained (n : ℕ) : ∃ x, peak n x := by
  obtain ⟨u,_,hu,_⟩ := axes (D := Dim n)
  have ne : (Metric.sphere (0 : Ket (Dim n)) 1).Nonempty := ⟨u,by simpa⟩
  obtain ⟨x,hx,maxi⟩ := (isCompact_sphere _ _).exists_isMaxOn ne
    (contPay (edges (Dim n))).continuousOn
  have h : ‖x‖ = 1 := by simpa using hx
  refine ⟨x,h,le_antisymm (valueBound _ _ h) ?_⟩
  refine csSup_le ⟨_,x,h,rfl⟩ ?_
  rintro _ ⟨y,hy,rfl⟩
  exact maxi (by simpa)

theorem peakEigen (n : ℕ) (x : Ket (Dim n)) (hx : peak n x) :
    ∃ b : Edge (Dim n) → ℂ, (∀ e, ‖b e‖ = 1) ∧ (∀ e, conj (b e) = -b e) ∧
      ∃ z : ℂ, ‖z‖ = energy x ∧ H b x = z • x := by
  obtain ⟨b,hb,h,c⟩ := align x
  let T := LinearMap.toContinuousLinearMap (H b)
  have sa : IsSelfAdjoint T := ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mpr (herm b h)
  have eq (u : Ket (Dim n)) : |T.reApplyInnerSelf u| = ‖⟪u,H b u⟫_ℂ‖ := by
    have a : conj ⟪u,H b u⟫_ℂ = ⟪u,H b u⟫_ℂ := by rw [inner_conj_symm,herm b h]
    have t : T.reApplyInnerSelf u = (⟪u,H b u⟫_ℂ).re := by
      rw [ContinuousLinearMap.reApplyInnerSelf_apply]
      change (⟪H b u,u⟫_ℂ).re = _
      rw [herm b h]
    rw [t,← Real.norm_eq_abs,← Complex.norm_real,Complex.conj_eq_iff_re.mp a]
  have m (u : Ket (Dim n)) (hu : u ∈ Metric.sphere 0 ‖x‖) :
      |T.reApplyInnerSelf u| ≤ |T.reApplyInnerSelf x| := by
    rw [eq,eq,c]
    refine (signedBound b hb u).trans ?_
    rw [total,total,hx.2]
    apply mul_le_mul_of_nonneg_left _ (by unfold count; positivity)
    exact valueBound _ _ (by simpa [hx.1] using hu)
  have ex : IsLocalExtrOn T.reApplyInnerSelf (Metric.sphere 0 ‖x‖) x := by
    rcases le_total (T.reApplyInnerSelf x) 0 with p|p
    · left
      apply IsMinOn.isLocalMinOn
      intro u hu
      have y := m u hu
      rw [abs_of_nonpos p] at y
      exact neg_le_neg_iff.mp ((neg_le_abs _).trans y)
    · right
      apply IsMaxOn.isLocalMaxOn
      intro u hu
      have y := m u hu
      rw [abs_of_nonneg p] at y
      exact (le_abs_self _).trans y
  refine ⟨b,hb,h,_,?_,sa.eq_smul_self_of_isLocalExtrOn ex⟩
  rw [RCLike.norm_ofReal,ContinuousLinearMap.rayleighQuotient,hx.1,one_pow,
    div_one,eq,c]

theorem peakOverlap (n : ℕ) (x : Ket (Dim n)) (hx : peak n x)
    (s : ℝ) (hs : 0 < s) (size : 2*scale n ≤ s^2)
    (gain : productValue n+3*s ≤ root n * uniform n)
    (u : Ket (Dim n)) (hu : branch u) :
    ‖⟪x,u⟫_ℂ‖ ≤ Real.exp (-(threshold s / scale n)) := by
  obtain ⟨b,hb,h,z,hz,e⟩ := peakEigen _ _ hx
  have eig (k : ℕ) : (H b ^ k) x = z^k • x := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ',mul_apply_eq_comp,ih,map_smul,e,smul_smul,pow_succ]
  obtain ⟨p,c,d⟩ := round n s size
  let k := 2^p
  have hr : 0 < root n := by unfold root; positivity
  have hm : 0 < volume n := by unfold volume; positivity
  have hp : 0 ≤ productValue n := by unfold productValue; positivity
  let a := volume n*root n*(productValue n+2*s)
  have ha : 0 < a := by unfold a; positivity
  have v : ratio s * a ≤ energy x := by
    have q : ratio s ≤ (productValue n+3*s)/(productValue n+2*s) := by
      unfold ratio
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_right (pBound n) hs.le]
    rw [total,factor,hx.2]
    apply (mul_le_mul_of_nonneg_right q ha.le).trans
    refine le_trans (le_of_eq ?_) (le_trans (mul_le_mul_of_nonneg_left gain
      (show 0 ≤ volume n*root n by positivity)) (le_of_eq (by ring)))
    unfold a
    field_simp
  have nn : 0 ≤ price n k (s/root n) := by unfold price count; positivity
  have rs : 1 < ratio s := by unfold ratio; rw [lt_div_iff₀ (by positivity)]; linarith
  have w : ratio s ^ k * ‖⟪x,u⟫_ℂ‖ ≤ 1 := by
    have y := norm_inner_le_norm (𝕜 := ℂ) x ((H b ^ k) u)
    rw [← (herm b h).pow k,eig,inner_smul_left,norm_mul,Complex.norm_conj,norm_pow,hz,
        hx.1,one_mul] at y
    apply le_of_mul_le_mul_left _ (pow_pos ha k)
    rw [mul_one,← mul_assoc,← mul_pow,mul_comm a]
    exact (mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (mul_nonneg (by linarith) ha.le) v k) (norm_nonneg _)).trans
      (y.trans ((branchBound n _ hu _ hb h k _ (by positivity)).trans
        (pow_le_pow_left₀ nn (control n k s hs c) k)))
  have lo : threshold s / scale n ≤ Real.log (ratio s ^ k) := by
    rw [div_le_iff₀ (scalePos n),Real.log_pow,threshold,mul_comm _ (scale n)]
    have l := mul_le_mul_of_nonneg_right d (Real.log_pos rs).le
    unfold k
    linarith only [l]
  refine le_trans ?_ (Real.exp_le_exp.mpr (neg_le_neg lo))
  rw [Real.exp_neg,Real.exp_log (pow_pos (by linarith) _),← one_div,le_div_iff₀ (pow_pos (by linarith) _),mul_comm]
  exact w
end Cube.Both
