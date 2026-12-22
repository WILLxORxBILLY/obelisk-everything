import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
The Sign Reliability Theorem.
An input total variation bound on two symmetric binary product laws
forces a lower bound on the number of independent observations.
-/
set_option autoImplicit false
namespace Reliability
open Finset

noncomputable def affinity {T : Type*} [Fintype T] (p q : T → ℝ) :=
  ∑ t, Real.sqrt (p t * q t)
noncomputable def tv {T : Type*} [Fintype T] (p q : T → ℝ) :=
  (∑ t, |p t - q t|) / 2

theorem affinity_tv {T : Type*} [Fintype T] (p q : T → ℝ)
    (pn : ∀ t, 0 ≤ p t) (qn : ∀ t, 0 ≤ q t)
    (ps : ∑ t, p t = 1) (qs : ∑ t, q t = 1) :
    tv p q ^ 2 + affinity p q ^ 2 ≤ 1 := by
  let f := fun t => p t + q t + 2 * Real.sqrt (p t * q t)
  let g := fun t => p t + q t - 2 * Real.sqrt (p t * q t)
  have hf : ∀ t, 0 ≤ f t := by
    intro t
    unfold f
    exact add_nonneg (add_nonneg (pn t) (qn t)) (by positivity)
  have hg : ∀ t, 0 ≤ g t := by
    intro t
    unfold g
    rw [Real.sqrt_mul (pn t)]
    nlinarith [Real.sq_sqrt (pn t), Real.sq_sqrt (qn t),
       sq_nonneg (Real.sqrt (p t) - Real.sqrt (q t))]
  have ht : ∀ t, |p t - q t| ^ 2 ≤ f t * g t := by
    intro t
    unfold f g
    rw [sq_abs]
    nlinarith [Real.sq_sqrt (mul_nonneg (pn t) (qn t))]
  have bound := sum_sq_le_sum_mul_sum_of_sq_le_mul univ (r := fun t => |p t - q t|)
      (f := f) (g := g) (fun t _ => hf t) (fun t _ => hg t) (fun t _ => ht t)
  simp only [f, g, sum_add_distrib, sum_sub_distrib, ← mul_sum, ps, qs] at bound
  unfold tv affinity
  nlinarith [bound]

theorem trial_bound {R : ℕ} {H : ℝ} (hh : 2 ≤ H)
    (e : (1 - 1 / H^2)^R ≤ (19:ℝ)/100) :
    (3:ℝ)/2 * (H^2 - 1) < (R : ℝ) := by
  have x : 0 < H^2 - 1 := by nlinarith
  have hpos : 0 < H := by linarith
  let u : ℝ := 1 / (H^2 - 1) + 1
  have up : 0 < u := by unfold u; positivity
  have inv : (1 - 1 / H^2) * u = 1 := by
    unfold u
    field_simp
    ring
  have bot : 1 ≤ (19:ℝ)/100 * u^R := by
    have m := mul_le_mul_of_nonneg_right e (pow_nonneg up.le R)
    rwa [← mul_pow, inv, one_pow] at m
  have c : Real.exp ((3:ℝ)/2) < 100 / 19 := by
    have a : Real.exp ((3:ℝ)/2)^2 < 3^3 := by
      rw [← Real.exp_nat_mul, show (2:ℕ) * ((3:ℝ)/2) = (3:ℕ) * (1:ℝ) by norm_num,
         Real.exp_nat_mul]
      exact pow_lt_pow_left₀ Real.exp_one_lt_three (Real.exp_pos 1).le (by decide)
    nlinarith [a]
  by_contra! hn
  have cap : (R:ℝ) * (1 / (H^2-1)) ≤ 3 / 2 := by
    rw [← mul_div_assoc, mul_one, div_le_iff₀ x]
    exact hn
  have top : u^R < 100 / 19 := by
    apply lt_of_le_of_lt _ c
    calc
      u^R ≤ Real.exp (1 / (H^2-1)) ^ R :=
        pow_le_pow_left₀ up.le (Real.add_one_le_exp _) R
      _ ≤ _ := by rw [← Real.exp_nat_mul]; exact Real.exp_le_exp.mpr cap
  linarith

noncomputable def wt (H : ℝ) (z y : Bool) : ℝ :=
  if y = z then (1 + 1 / H)/2 else (1 - 1 / H)/2

noncomputable def law (H : ℝ) (R : ℕ) (z : Bool) (x : Fin R → Bool) : ℝ :=
  ∏ i, wt H z (x i)

theorem wp {H : ℝ} (hh : 2 ≤ H) (z y : Bool) : 0 ≤ wt H z y := by
  have hpos : 0 < H := by linarith
  have b : 1 / H ≤ 1 := (div_le_iff₀ hpos).mpr (by linarith)
  unfold wt
  split
  · positivity
  · linarith

theorem mass (H : ℝ) (R : ℕ) (z : Bool) : ∑ x, law H R z x = 1 := by
  have s : ∑ y, wt H z y = 1 := by
    cases z <;> simp [wt] <;> ring
  unfold law
  rw [← Fintype.prod_sum (κ := fun _ : Fin R => Bool) (fun _ y => wt H z y)]
  simp only [s, prod_const_one]

theorem power {H : ℝ} (R : ℕ) (hh : 2 ≤ H) :
    affinity (law H R true) (law H R false) ^ 2 = (1 - 1 / H^2)^R := by
  have single (y : Bool) : wt H true y * wt H false y = (1 - 1 / H^2)/4 := by
    cases y <;> simp [wt] <;> ring
  have base : 0 ≤ (1 - 1 / H^2)/4 := by
    rw [← single true]
    exact mul_nonneg (wp hh _ _) (wp hh _ _)
  have flat (x : Fin R → Bool) :
      law H R true x * law H R false x = ((1 - 1 / H^2)/4)^R := by
    unfold law
    rw [← Finset.prod_mul_distrib]
    simp [single, div_pow]
  unfold affinity
  simp only [flat, Finset.sum_const, card_univ, Fintype.card_fun, Fintype.card_fin,
    Fintype.card_bool, nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
  rw [mul_pow, Real.sq_sqrt (pow_nonneg base _), ← pow_mul, Nat.mul_comm,
    pow_mul, ← mul_pow]
  congr 1
  ring

theorem reliability {R : ℕ} {H : ℝ} (hh : 2 ≤ H)
    (separated : (9:ℝ)/10 ≤ tv (law H R true) (law H R false)) :
    (3:ℝ)/2 * (H^2-1) < (R : ℝ) := by
  have bound := affinity_tv (law H R true) (law H R false)
    (fun _ => prod_nonneg (fun _ _ => wp hh _ _))
    (fun _ => prod_nonneg (fun _ _ => wp hh _ _)) (mass H R true) (mass H R false)
  rw [power R hh] at bound
  apply trial_bound hh
  nlinarith

end Reliability
#print axioms Reliability.affinity_tv
#print axioms Reliability.trial_bound
#print axioms Reliability.power
#print axioms Reliability.reliability

namespace Reliability
open Finset

/-- A possibly randomized decision accepting the positive sign with
    probability f x on transcript x. -/
theorem ninety_five {R : ℕ} {H : ℝ} (hh : 2 ≤ H)
    (f : (Fin R → Bool) → ℝ) (valid : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    (hit : 19/20 ≤ ∑ x, law H R true x * f x)
    (falseAlarm : ∑ x, law H R false x * f x ≤ 1/20) :
    (3:ℝ)/2 * (H^2-1) < (R : ℝ) := by
  apply reliability hh
  have piece (x : Fin R → Bool) :
      2*(law H R true x * f x) - 2*(law H R false x * f x)
        - (law H R true x - law H R false x) ≤ |law H R true x - law H R false x| := by
    obtain ⟨l,u⟩ := valid x
    rcases le_total (law H R true x) (law H R false x) with w|w
    · rw [abs_of_nonpos (sub_nonpos.mpr w)]
      nlinarith [mul_le_mul_of_nonneg_right w l]
    · rw [abs_of_nonneg (sub_nonneg.mpr w)]
      nlinarith [mul_le_mul_of_nonneg_left u (sub_nonneg.mpr w)]
  have h := sum_le_sum (s := univ) (fun x _ => piece x)
  simp only [sum_sub_distrib, ← mul_sum, mass] at h
  unfold tv
  linarith

end Reliability
#print axioms Reliability.ninety_five
