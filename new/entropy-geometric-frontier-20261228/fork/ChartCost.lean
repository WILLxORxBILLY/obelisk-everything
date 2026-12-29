import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The area complement, the counted shell, and the price of retaining flags.
All quantities are in the real Archimedes reading. No schedule is assumed.
-/
set_option autoImplicit false
namespace ChartCost

/-- Reversing squared-radius bands exchanges visible and hidden variance. -/
def dual (d t : ℝ) := 1 + d^2 - t

theorem dual_involution (d t : ℝ) : dual d (dual d t) = t := by
  unfold dual; ring

theorem dual_band (d a b : ℝ) : dual d a - dual d b = b - a := by
  unfold dual; ring

theorem unique_dual (d t y : ℝ) (h : 1 - y = t - d^2) :
    y = dual d t := by
  unfold dual; linarith

theorem fixed_iff (d t : ℝ) : dual d t = t ↔ t - d^2 = 1 - t := by
  unfold dual; constructor <;> intro h <;> linarith

/-- A nonnegative volume density J relative to dd dφ dθ, with J²=UV,
reaches its upper bound exactly at the entropy balance geometry. -/
theorem density_bound (d t J : ℝ) (lo : d^2 ≤ t) (hi : t ≤ 1)
    (nonneg : 0 ≤ J) (density : J^2 = (t-d^2)*(1-t)) :
    2*J ≤ 1-d^2 ∧ (2*J = 1-d^2 ↔ dual d t = t) := by
  have gap : (1-d^2)^2 - (2*J)^2 = ((t-d^2) - (1-t))^2 := by
    nlinarith [density]
  have lower : 0 ≤ 1-d^2 := by linarith
  constructor
  · by_contra! h
    nlinarith [sq_nonneg (t-d^2 - (1-t)), mul_pos (sub_pos.mpr h) (show 0 < 2*J+(1-d^2) by linarith)]
  · rw [fixed_iff]
    constructor
    · intro h
      rw [h, sub_self] at gap
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp gap.symm)
    · intro h
      rw [h, sub_self] at gap
      nlinarith [sq_nonneg (2*J - (1-d^2)), mul_nonneg nonneg lower]

/-- On the counted shell 64 U = 3 t², where t is the squared radius. -/
theorem shell_fixed (d t : ℝ) (ht : 0 ≤ t) (shell : 64*(t-d^2) = 3*t^2) :
    dual d t = t ↔ t = 8*(Real.sqrt 19-4)/3 := by
  have q := Real.sq_sqrt (show (0:ℝ) ≤ 19 by norm_num)
  rw [fixed_iff]
  constructor
  · intro h
    have e : (3*t+32)^2 = (8*Real.sqrt 19)^2 := by nlinarith
    have a := Real.sqrt_nonneg 19
    have e' : 3*t+32 = 8*Real.sqrt 19 := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp e with eq | eq
      · exact eq
      · linarith
    linarith
  · intro h
    rw [h] at shell ⊢
    nlinarith

#print axioms dual_involution
#print axioms dual_band
#print axioms unique_dual
#print axioms fixed_iff
#print axioms density_bound
#print axioms shell_fixed
end ChartCost

namespace ChartCost

/-- Units are the transverse radius multiplied by the number of contexts.
A lost-flag pool has total M and axial excess j-k.
Every preserved mixed flag contributes at most one unit.
All other preserved flags have zero transverse capacity. -/
def CanPool (N C j k z : ℕ) (target : ℝ) : Prop :=
  ∃ p q : ℝ, 0 ≤ p ∧ 0 ≤ q ∧ q + z ≤ C ∧
    p^2 ≤ ((j:ℝ) + k + z)^2 - ((j:ℝ) - k)^2 ∧ target = p + q ∧
    target^2 = (N:ℝ) * C

theorem erasure_lower {j k z : ℕ} {t : ℝ} (hk : k ≤ 17)
    (h : CanPool 294 8 j k z t) : 42 ≤ j+k+z := by
  obtain ⟨p,q,hp,hq,cap,bound,ht,sq⟩ := h
  norm_num at cap sq
  have ht0 : 0 ≤ t := by linarith
  have lo : 48 < t := by nlinarith
  have hi : t < 49 := by nlinarith
  by_contra! h
  have small : j + k + z ≤ 41 := by omega
  have hM : (j:ℝ) + k + z ≤ 41 := by exact_mod_cast small
  by_cases noMixed : z = 0
  · subst z
    norm_num at cap bound hM
    have k17 : (k:ℝ) ≤ 17 := by exact_mod_cast hk
    have k0 : 0 ≤ (k:ℝ) := by exact_mod_cast Nat.zero_le k
    have jk : (j:ℝ)*k ≤ 408 := by
      nlinarith [mul_le_mul_of_nonneg_right hM k0, sq_nonneg (17-(k:ℝ))]
    have upper : p^2 ≤ 1632 := by nlinarith
    have lower : 1632 < (t-8)^2 := by nlinarith
    nlinarith [mul_nonneg (show 0 ≤ p-(t-8) by linarith) (show 0 ≤ p+(t-8) by linarith)]
  · have one : (1:ℝ) ≤ z := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr noMixed
    have rect : 0 ≤ (j:ℝ) + k + z := by positivity
    have upper : p^2 ≤ 41^2 := by
      nlinarith [sq_nonneg ((j:ℝ)-k), mul_nonneg
        (show 0 ≤ 41-((j:ℝ)+k+z) by linarith) (show 0 ≤ 41+((j:ℝ)+k+z) by linarith)]
    nlinarith

theorem erasure_attained : CanPool 294 8 25 17 0 (28 * Real.sqrt 3) := by
  have q := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  have h0 : 0 ≤ Real.sqrt 3 := Real.sqrt_nonneg _
  have lo : 48 < 28*Real.sqrt 3 := by nlinarith
  refine ⟨28*Real.sqrt 3 - 8, 8, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num <;> nlinarith

/-- On the fair hidden bit sector intensity U is also the mean local
transverse radius. The resulting maximum local square misses the chart. -/
theorem pivotal_gap {U : ℝ} (h : 0 < U) (h' : U < 1) :
    U^2 < U ∧ 0 < U*(1-U) := by
  constructor <;> nlinarith

#print axioms erasure_lower
#print axioms erasure_attained
#print axioms pivotal_gap
end ChartCost
