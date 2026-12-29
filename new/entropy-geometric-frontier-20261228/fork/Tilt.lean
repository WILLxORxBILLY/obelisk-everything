import Sharp
import Mathlib.Tactic.LinearCombination
/-!
The extra third-moment equation from compressing the comparison itself
makes the defect-weighted signs have the original signed mean.
This yields the exact tilted entropy bound with attainment.
-/
set_option autoImplicit false
noncomputable section
open Real Set
namespace ForkGeometry.Tilt
open EntropyFrontier

def F (t : ℝ) := -log t / (1-t)
def slopeF (t : ℝ) := (1-1/t-log t) / (1-t)^2
def N (t : ℝ) := 1/t^2 - 4/t + 3 - 2*log t
def K (x : ℝ) := G x / (1-x^2)
def slopeK (x : ℝ) := (slopeF ((1+x)/2) - slopeF (1-(1+x)/2))/8

theorem dF {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) : HasDerivAt F (slopeF t) t := by
  have hp := ht.1.ne'
  have hm := sub_ne_zero.mpr ht.2.ne'
  have dd : HasDerivAt (fun t : ℝ => 1-t) (-1) t := by
    simpa using (hasDerivAt_id t).const_sub 1
  refine ((hasDerivAt_log hp).neg.div dd hm).congr_deriv ?_
  dsimp [slopeF]
  field_simp
  ring

theorem dN {t : ℝ} (ht : 0 < t) : HasDerivAt N (-2*(t-1)^2/t^3) t := by
  have hp := ht.ne'
  have d := hasDerivAt_id' t
  refine (((((hasDerivAt_const t (1 : ℝ)).div (d.pow 2) (pow_ne_zero 2 hp)).sub
    ((hasDerivAt_const t (4 : ℝ)).div d hp)).add_const 3).sub ((hasDerivAt_log hp).const_mul 2)).congr_deriv ?_
  dsimp
  field_simp
  ring

theorem dSlope {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    HasDerivAt slopeF (N t / (1-t)^3) t := by
  have hp := ht.1.ne'
  have hm := sub_ne_zero.mpr ht.2.ne'
  have dd : HasDerivAt (fun t : ℝ => 1-t) (-1) t := by
    simpa using (hasDerivAt_id t).const_sub 1
  refine (((((hasDerivAt_const t (1 : ℝ)).div (hasDerivAt_id' t) hp).const_sub 1).sub
    (hasDerivAt_log hp)).div (dd.pow 2) (pow_ne_zero 2 hm)).congr_deriv ?_
  dsimp [N]
  field_simp
  ring

theorem N_pos {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) : 0 < N t := by
  have hn : StrictAntiOn N (Ioc 0 1) := by
    apply strictAntiOn_of_deriv_neg (convex_Ioc 0 1)
      (fun _ hx => (dN hx.1).continuousAt.continuousWithinAt)
    intro x hx'
    rw [interior_Ioc] at hx'
    rw [(dN hx'.1).deriv]
    exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num)
      (sq_pos_of_ne_zero (sub_ne_zero.mpr hx'.2.ne))) (pow_pos hx'.1 3)
  have h := hn ⟨ht.1,ht.2.le⟩ ⟨zero_lt_one,le_rfl⟩ ht.2
  have gone : N 1 = 0 := by norm_num [N]
  rwa [gone] at h

theorem increasing : StrictMonoOn slopeF (Ioo 0 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Ioo 0 1)
    (fun _ hx => (dSlope hx).continuousAt.continuousWithinAt)
  intro x hx'
  have hx : x ∈ Ioo (0 : ℝ) 1 := interior_subset hx'
  rw [(dSlope hx).deriv]
  exact div_pos (N_pos hx) (pow_pos (sub_pos.mpr hx.2) 3)

theorem bracket {u v : ℝ} (hu : u ∈ Ioo (0 : ℝ) 1) (hv : v ∈ Ioo (0 : ℝ) 1)
    (huv : u < v) :
    slopeF u * (v-u) < F v - F u ∧ F v - F u < slopeF v * (v-u) := by
  have hd : ∀ t ∈ Icc u v, HasDerivAt F (slopeF t) t :=
    fun _ ht => dF ⟨hu.1.trans_le ht.1, ht.2.trans_lt hv.2⟩
  obtain ⟨c,hc,he⟩ := exists_hasDerivAt_eq_slope F slopeF huv
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => hd t (Ioo_subset_Icc_self ht))
  have hc' : c ∈ Ioo (0 : ℝ) 1 := ⟨hu.1.trans hc.1,hc.2.trans hv.2⟩
  rw [← lt_div_iff₀ (sub_pos.mpr huv), ← div_lt_iff₀ (sub_pos.mpr huv), ← he]
  exact ⟨increasing hu hc' hc.1,increasing hc' hv hc.2⟩

theorem below {x y : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) (hy : y ∈ Ioo (0 : ℝ) 1)
    (hne : x ≠ y) : F y + slopeF y * (x-y) < F x := by
  rcases lt_or_gt_of_ne hne with h | h
  · linarith [(bracket hx hy h).2]
  · linarith [(bracket hy hx h).1]

theorem ratio {x : ℝ} (hx : x ∈ Ioo (-1 : ℝ) 1) :
    K x = (F ((1+x)/2) + F (1-(1+x)/2))/4 := by
  have aux (p : ℝ) (hp : 0 < p) (hm : 0 < 1-p) :
      binEntropy p / (4*p*(1-p)) = (F p + F (1-p))/4 := by
    simp only [F,binEntropy,log_inv,sub_sub_cancel]
    field_simp
  rw [K,G,show 1-x^2 = 4*((1+x)/2)*(1-(1+x)/2) by ring]
  exact aux _ (by linarith [hx.1]) (by linarith [hx.2])

theorem ratio_tangent {x y : ℝ} (hx : x ∈ Ioo (-1 : ℝ) 1) (hy : y ∈ Ioo (-1 : ℝ) 1)
    (hne : x ≠ y) : K y + slopeK y * (x-y) < K x := by
  have hp {t : ℝ} (ht : t ∈ Ioo (-1 : ℝ) 1) : (1+t)/2 ∈ Ioo (0 : ℝ) 1 :=
    ⟨by linarith [ht.1],by linarith [ht.2]⟩
  have hm {t : ℝ} (ht : t ∈ Ioo (-1 : ℝ) 1) : 1-(1+t)/2 ∈ Ioo (0 : ℝ) 1 :=
    ⟨by linarith [ht.2],by linarith [ht.1]⟩
  have a := below (hp hx) (hp hy) (by intro h;apply hne;linarith)
  have b := below (hm hx) (hm hy) (by intro h;apply hne;linarith)
  rw [ratio hx, ratio hy, slopeK]
  linarith

def minor (y x : ℝ) := (1-x^2) * (K y + slopeK y * (x-y))

theorem supports {x y : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) (hy : y ∈ Ioo (-1 : ℝ) 1) :
    minor y x ≤ G x ∧ (minor y x = G x ↔ x = -1 ∨ x = 1 ∨ x = y) := by
  by_cases h : x = -1 ∨ x = 1 ∨ x = y
  · refine ⟨?_,iff_of_true ?_ h⟩ <;> rcases h with h|h|h
    all_goals rw [h]
    all_goals simp [minor,G_even,K,mul_div_cancel₀ _
      (show (1-y^2) ≠ 0 by nlinarith [mul_pos (sub_pos.mpr hy.2) (sub_pos.mpr hy.1)])]
  have r : x ∈ Ioo (-1 : ℝ) 1 :=
    ⟨lt_of_le_of_ne hx.1 (fun e => h (.inl e.symm)),
    lt_of_le_of_ne hx.2 (fun e => h (.inr (.inl e)))⟩
  have a := ratio_tangent r hy (fun e => h (.inr (.inr e)))
  have b : 0 < 1-x^2 := by nlinarith [mul_pos (sub_pos.mpr r.2) (sub_pos.mpr r.1)]
  rw [show K x = G x/(1-x^2) from rfl,lt_div_iff₀ b,mul_comm] at a
  exact ⟨a.le,iff_of_false a.ne h⟩

variable {ι : Type*} [Fintype ι] {w b : ι → ℝ} {d q : ℝ}

theorem tilted_sum (p : Law w b d q) (third : ∑ i, w i * b i ^ 3 = d*q) :
    (∑ i, w i * minor d (b i)) = (1-q) * K d := by
  calc
    _ = ∑ i, ((w i - w i * b i ^ 2) * K d +
        (w i * b i - w i * b i ^ 3 - (w i - w i * b i ^ 2) * d) * slopeK d) := by
      apply Finset.sum_congr rfl
      intro i _
      unfold minor
      ring
    _ = _ := by
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
          Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
          ← Finset.sum_mul, Finset.sum_sub_distrib, p.first,p.second,p.mass,third]
      ring

theorem sharp (p : Law w b d q) (hd : d ∈ Ioo (-1 : ℝ) 1)
    (third : ∑ i, w i * b i ^ 3 = d*q) :
    (1-q) * K d / log 2 ≤ bits w b ∧
    ((1-q) * K d / log 2 = bits w b ↔ ∀ i, b i = -1 ∨ b i = 1 ∨ b i = d) := by
  have hl : 0 < log 2 := log_pos (by norm_num)
  have hw : ∀ i ∈ Finset.univ, w i * minor d (b i) ≤ w i * G (b i) :=
    fun i _ => mul_le_mul_of_nonneg_left (supports (p.range i) hd).1 (p.pos i).le
  rw [bits,div_le_div_iff_of_pos_right hl,div_left_inj₀ hl.ne',
      ← tilted_sum p third,Finset.sum_eq_sum_iff_of_le hw]
  refine ⟨Finset.sum_le_sum hw, ?_⟩
  simp only [Finset.mem_univ,forall_true_left]
  exact forall_congr' fun i =>
    (mul_right_inj' (p.pos i).ne').trans (supports (p.range i) hd).2

#print axioms dF
#print axioms dN
#print axioms dSlope
#print axioms N_pos
#print axioms increasing
#print axioms bracket
#print axioms below
#print axioms ratio
#print axioms ratio_tangent
#print axioms supports
#print axioms tilted_sum
#print axioms sharp
end ForkGeometry.Tilt
