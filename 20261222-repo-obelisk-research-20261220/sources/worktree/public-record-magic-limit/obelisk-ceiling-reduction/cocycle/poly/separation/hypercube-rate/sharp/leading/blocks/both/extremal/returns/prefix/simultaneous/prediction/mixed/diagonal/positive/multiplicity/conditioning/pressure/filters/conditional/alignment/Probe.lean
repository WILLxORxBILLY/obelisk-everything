import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Convex.Mul
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
open Finset
noncomputable section
namespace Alignment
open Real
variable {I : Type} [Fintype I]

theorem young (w z : ℝ) (hw : 0 ≤ w) :
    w * z - (exp z - 1) + (w - 1) ≤ w * log w := by
  rcases hw.eq_or_lt with e|h
  · subst w
    linarith [exp_pos z]
  have a := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (div_pos (exp_pos z) h)) hw
  rw [log_div (exp_pos z).ne' h.ne',log_exp,mul_sub w (exp z / w),mul_div_cancel₀ _ h.ne'] at a
  linarith

theorem dual (v w z : I → ℝ) (pv : ∀ i, 0 ≤ v i) (pw : ∀ i, 0 ≤ w i)
    (norm : ∑ i, v i * (w i - 1) = 0) :
    (∑ i, v i * (w i * z i)) - (∑ i, v i * (exp (z i) - 1)) ≤
    ∑ i, v i * (w i * log (w i)) := by
  have a := sum_le_sum (s:=univ) fun i _ =>
    mul_le_mul_of_nonneg_left (young (w i) (z i) (pw i)) (pv i)
  simp only [mul_add, mul_sub, sum_add_distrib, sum_sub_distrib] at a norm ⊢
  linarith

theorem logSweep (v w b : I → ℝ) (pv : ∀ i, 0 ≤ v i) (pw : ∀ i, 0 ≤ w i)
    (pb : ∀ i, 0 < b i)
    (norm : ∑ i, v i * w i = 1)
    (sweep : ∑ i, v i * w i * b i ≤ 1) :
    ∑ i, v i * w i * log (b i) ≤ 0 := by
  have a := sum_le_sum (s:=univ) fun i _ =>
    mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (pb i)) (mul_nonneg (pv i) (pw i))
  simp only [mul_sub,mul_one,sum_sub_distrib] at a
  linarith

theorem adaptive (v w b cost : I → ℝ) (μ : ℝ)
    (pv : ∀ i, 0 ≤ v i) (pw : ∀ i, 0 ≤ w i) (pb : ∀ i, 0 < b i)
    (norm : ∑ i, v i * w i = 1) (sweep : ∑ i, v i * w i * b i ≤ 1)
    (h : ∀ i, 2 * log μ + log (w i) - cost i ≤ 2 * log (b i)) :
    2 * log μ + (∑ i, v i * (w i * log (w i))) ≤ ∑ i, v i * w i * cost i := by
  have a := sum_le_sum (s:=univ) fun i _ =>
    show (2*log μ)*(v i*w i) + v i*(w i*log (w i)) - v i*w i*cost i ≤
      2*(v i*w i*log (b i)) by
        linarith [mul_le_mul_of_nonneg_left (h i) (mul_nonneg (pv i) (pw i))]
  rw [sum_sub_distrib,sum_add_distrib,← mul_sum,← mul_sum,norm] at a
  linarith [logSweep v w b pv pw pb norm sweep]

theorem projection (a : I → ℝ) (b : I → ℝ)
    (norm : ∑ i, a i = 1)
    (s : ∑ i, a i * b i ^ 2 ≤ 1) (m : ℝ) (avg : ∑ i, a i*b i = m) :
    ∑ i, a i * (m - b i)^2 ≤ 1-m^2 := by
  have h (i : I) : a i * (m-b i)^2 =
      m^2*a i - (2*m)*(a i*b i) + a i*b i^2 := by ring
  simp_rw [h,sum_add_distrib,sum_sub_distrib,← mul_sum,norm,avg]
  linarith

theorem polynomial (m d f a b c : ℝ)
    (h4 : a = 3-2*d-2*f)
    (h6 : 15-30*d+16*d^2-30*f ≤ b)
    (h12 : c ≤ 10395)
    (test : 1.043 - 0.198*a + 0.0132*b - 0.00000116*c ≤ m) :
    0.6349 ≤ m := by
  nlinarith [sq_nonneg d]

theorem ceiling (μ m D : ℝ) (p : 0 < μ) (hm : 0.6349 ≤ m)
    (sweep : 2*log μ+D ≤ exp 1/μ^2)
    (tilt : 0.044*(m-1/μ) - 0.53*0.044^2*(1-m^2) ≤ D)
    (e : exp 1 ≤ 2.718282) :
    μ < 1.64847 := by
  by_contra! h
  have l := log_le_sub_one_of_pos (div_pos (exp_pos 1) (pow_pos p 2))
  rw [log_div (exp_pos 1).ne' (pow_pos p 2).ne',log_exp,log_pow] at l
  norm_num at l
  have b : exp 1/μ^2 ≤ 1.000305 := by
    apply (div_le_iff₀ (pow_pos p 2)).mpr
    nlinarith
  have c : 1/μ ≤ 0.60663 := by
    apply (div_le_iff₀ p).mpr
    linarith
  nlinarith

theorem split [DecidableEq I] (p q b : I → ℝ) (s : Finset I)
    (eq : ∑ i, p i * q i = ∑ i, b i ^ 2) :
    (∑ i ∈ s, p i*q i) - (∑ i ∈ s, b i^2) =
      (∑ i ∈ sᶜ, b i^2) - (∑ i ∈ sᶜ, p i*q i) := by
  classical
  linarith [sum_add_sum_compl s (fun i => p i*q i),
    sum_add_sum_compl s (fun i => b i^2)]

omit [Fintype I] in
theorem alignmentCost (p q : I → ℝ) (s : Finset I) :
    (∑ i ∈ s, |p i*q i|) - (∑ i ∈ s, p i*q i) =
       2*∑ i ∈ s, max 0 (-(p i*q i)) := by
  rw [← sum_sub_distrib,mul_sum]
  apply sum_congr rfl
  intro i _
  rcases le_total 0 (p i*q i) with h|h
  · rw [abs_of_nonneg h,max_eq_left (neg_nonpos.mpr h)];ring
  rw [abs_of_nonpos h,max_eq_right (neg_nonneg.mpr h)];ring

theorem collision {X Y Z : Type} (read : X → Y) (target : X → Z) {x y : X}
    (e : read x = read y) (h : target x ≠ target y) :
    ¬ ∃ f : {z // ∃ a, read a = z} → Z, ∀ a, f ⟨read a,a,rfl⟩ = target a := by
  intro d
  exact h ((Obelisk.recovery_iff_constant_on_fibres read target).mp d x y e)
end Alignment
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Alignment.young
#print axioms Alignment.dual
#print axioms Alignment.logSweep
#print axioms Alignment.adaptive
#print axioms Alignment.projection
#print axioms Alignment.polynomial
#print axioms Alignment.ceiling
#print axioms Alignment.split
#print axioms Alignment.alignmentCost
#print axioms Alignment.collision

namespace Alignment
open Real
variable {I : Type} [Fintype I]

theorem tiltBudget (x : ℝ) (h : |x| ≤ 0.12) :
    exp x - 1 ≤ x + 0.53*x^2 := by
  have b := (abs_le.mp (Real.exp_bound (show |x| ≤ 1 by linarith) (by decide : 0 < 3))).2
  norm_num [Finset.sum_range_succ,Nat.factorial] at b
  rw [pow_succ |x| 2,sq_abs] at b
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg x),sq_nonneg x]

theorem finiteBound (v w y b cost : I → ℝ) (μ m : ℝ)
    (p : 0 < μ) (pv : ∀ i, 0 ≤ v i) (pw : ∀ i, 0 ≤ w i) (pb : ∀ i, 0 < b i)
    (base : ∑ i, v i = 1) (norm : ∑ i, v i * w i = 1)
    (sweep : ∑ i, v i * w i * b i ≤ 1)
    (h : ∀ i, 2 * log μ + log (w i) - cost i ≤ 2 * log (b i))
    (endpoints : ∑ i, v i * w i * cost i ≤ exp 1/μ^2)
    (hm : 0.6349 ≤ m)
    (avg : ∑ i, v i*y i = m) (second : ∑ i, v i*y i^2 ≤ 1)
    (test : ∑ i, v i*w i*y i ≤ 1/μ)
    (rangeY : ∀ i, |y i| ≤ 1.7) : μ < 1.64847 := by
  have e : exp 1 ≤ 2.718282 := by linarith [Real.exp_one_lt_d9]
  have var := projection v y base second m avg
  have ns : 0 ≤ ∑ i, v i * (m-y i)^2 :=
    sum_nonneg fun i _ => mul_nonneg (pv i) (sq_nonneg _)
  have hm' : m ≤ 1 := by nlinarith
  have taylor (i : I) : exp (0.044*(m-y i)) - 1 ≤
       0.044*(m-y i) + 0.53*0.044^2*(m-y i)^2 := by
    have bound := abs_le.mp (rangeY i)
    have l : |0.044*(m-y i)| ≤ 0.12 := by
      rw [abs_le]
      constructor <;> linarith [bound.1,bound.2]
    linarith [tiltBudget _ l]
  apply ceiling μ m (∑ i, v i*(w i*log (w i))) p hm
    ((adaptive v w b cost μ pv pw pb norm sweep h).trans endpoints) _ e
  have centered : ∑ i, v i*(w i-1) = 0 := by
    simp_rw [mul_sub,mul_one,sum_sub_distrib,norm,base,sub_self]
  have k := dual v w (fun i => 0.044*(m-y i)) pv pw centered
  have s := projection v y base second m avg
  have a := sum_le_sum (s:=univ) fun i _ =>
    show v i*(exp (0.044*(m-y i))-1) ≤
       (0.044*m)*v i-0.044*(v i*y i)+(0.53*0.044^2)*(v i*(m-y i)^2) by
       linarith [mul_le_mul_of_nonneg_left (taylor i) (pv i)]
  have l (i : I) : v i*(w i*(0.044*(m-y i))) =
      (0.044*m)*(v i*w i)-0.044*(v i*w i*y i) := by ring
  simp only [sum_add_distrib,sum_sub_distrib,← mul_sum,base,avg] at a
  simp only [l,sum_sub_distrib,← mul_sum,norm] at k
  linarith

theorem discard (a b total lo hi err : ℝ) (totalA : a + lo = total)
    (totalB : b + hi = total) (x : |lo| ≤ err) (y : |hi| ≤ err) :
    |a-b| ≤ 2*err := by
  obtain ⟨u,v⟩ := abs_le.mp x
  obtain ⟨p,q⟩ := abs_le.mp y
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem retained (q : I → I → ℝ) (a : I → ℝ) (E : ℝ)
    (nn : ∀ i j, 0 ≤ q i j)
    (budget : ∀ i, ∑ j, q i j ≤ E*a i) :
    ∑ i, ∑ j, q i j ≤ E*(∑ i, a i) ∧ (∀ i, 0 ≤ ∑ j, q i j) := by
  rw [mul_sum]
  exact ⟨sum_le_sum fun i _ => budget i, fun i => sum_nonneg fun j _ => nn i j⟩

theorem comparePowers (x : I → ℝ) (A : ℝ) (m n : ℕ)
    (hx : ∀ i, 0 ≤ x i) (cap : ∀ i, x i ≤ A) :
    ∑ i, x i^(m+n) ≤ A^n * ∑ i, x i^m := by
  rw [mul_sum]
  apply sum_le_sum
  intro i _
  rw [pow_add,mul_comm]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hx i) (cap i) n)
    (pow_nonneg (hx i) m)

theorem flatCollision : (14809316101532872648276574208 : ℤ) ≠
    -4250508090270927286626680832 := by decide
end Alignment
#print axioms Alignment.tiltBudget
#print axioms Alignment.finiteBound
#print axioms Alignment.discard
#print axioms Alignment.retained
#print axioms Alignment.comparePowers
#print axioms Alignment.flatCollision

namespace Alignment
open Real

theorem anchor {z c x : ℝ} (hz : 0 < z) (ratio : c = z*x^2) :
    Real.sqrt (c/z) = |x| := by
  rw [ratio,mul_div_cancel_left₀ _ hz.ne',Real.sqrt_sq_eq_abs]

theorem sparseRead {I : Type} [Fintype I] (z : ℝ) (c x : I → ℝ)
    (pos : 0 < z) (ratio : ∀ i, c i = z*(x i)^2)
    (B scale miss shift slack : ℝ) (s : 0 ≤ scale)
    (signed : B - miss - shift ≤ scale * ∑ i, x i)
    (upper : scale * ∑ i, |x i| ≤ B + slack) :
    B - miss - shift ≤ scale * ∑ i, Real.sqrt (c i/z) ∧
    scale * ∑ i, Real.sqrt (c i/z) ≤ B + slack := by
  have eq : (∑ i, Real.sqrt (c i/z)) = ∑ i, |x i| :=
    sum_congr rfl fun i _ => anchor pos (ratio i)
  rw [eq]
  exact ⟨signed.trans (mul_le_mul_of_nonneg_left
    (sum_le_sum fun i _ => le_abs_self (x i)) s), upper⟩

theorem gramBarrier {r : ℝ} (hr : 0 < r) :
    Real.sqrt r * (1 / Real.sqrt r) = 1 := by
  rw [mul_one_div,div_self (Real.sqrt_pos.mpr hr).ne']
end Alignment
#print axioms Alignment.anchor
#print axioms Alignment.sparseRead
#print axioms Alignment.gramBarrier

namespace Alignment
variable {I : Type} [Fintype I]

theorem wrongSigns (x : I → ℝ) (B scale miss shift slack : ℝ)
    (signed : B - miss - shift ≤ scale * ∑ i, x i)
    (upper : scale * ∑ i, |x i| ≤ B + slack) :
    2 * scale * ∑ i, max (-x i) 0 ≤ miss + shift + slack := by
  have h : 2 * ∑ i, max (-x i) 0 = (∑ i, |x i|) - ∑ i, x i := by
    rw [mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rcases le_total (x i) 0 with hx | hx
    · rw [abs_of_nonpos hx, max_eq_left (neg_nonneg.mpr hx)]
      ring
    · rw [abs_of_nonneg hx, max_eq_right (neg_nonpos.mpr hx)]
      ring
  rw [mul_comm 2 scale, mul_assoc, h, mul_sub]
  linarith

theorem localToRetained (x : I → ℝ) (z : ℝ) (c : I → ℝ)
    (pos : 0 < z) (ratio : ∀ i, c i = z*(x i)^2)
    (B scale miss shift slack root loss drift : ℝ) (s : 0 ≤ scale)
    (signed : B - miss - shift ≤ scale * ∑ i, x i)
    (upper : scale * ∑ i, |x i| ≤ B + slack)
    (lo : B - loss ≤ root) (hi : root ≤ B + drift) :
    |root - scale * ∑ i, Real.sqrt (c i/z)| ≤ max (miss + shift + drift) (loss + slack) := by
  obtain ⟨a,b⟩ := sparseRead z c x pos ratio B scale miss shift slack s signed upper
  apply abs_le.mpr
  constructor
  · linarith [le_max_right (miss + shift + drift) (loss + slack)]
  · linarith [le_max_left (miss + shift + drift) (loss + slack)]
end Alignment
#print axioms Alignment.wrongSigns
#print axioms Alignment.localToRetained
