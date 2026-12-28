import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Signed row experiment

A slot with value u contributes the real coordinates of a congruence by
the upper triangular matrix with diagonal 1 and off-diagonal u. The fourth
coordinate is the imaginary component. The moment identities hold even for
arbitrary real slot values. For ternary slots the second sum counts hits.
-/

set_option autoImplicit false
noncomputable section
namespace GravityMoments

open Finset
variable {n : ℕ}

def q (t : Fin n → ℝ) := ∑ i, t i
def k (t : Fin n → ℝ) := ∑ i, (t i)^2
def m (t : Fin n → ℝ) := q t / n
def z (t : Fin n → ℝ) := k t / n
def variance (t : Fin n → ℝ) := z t - (m t)^2

theorem count_hits (t : Fin n → ℝ) (ht : ∀ i, t i = -1 ∨ t i = 0 ∨ t i = 1) :
    k t = ((univ.filter (fun i => t i ≠ 0)).card : ℝ) := by
  rw [card_filter, Nat.cast_sum]
  apply sum_congr rfl
  intro i _
  rcases ht i with h | h | h <;> simp [h]

/-- The four slotwise averages, including both off-diagonal coordinates. -/
theorem averaged (hn : 0 < n) (t : Fin n → ℝ) (a b p y : ℝ) :
    ((∑ i, (a + 2*t i*p + (t i)^2*b)) / (n : ℝ), (∑ _ : Fin n, b) / (n : ℝ),
      (∑ i, (p + t i*b)) / (n : ℝ), (∑ _ : Fin n, y) / (n : ℝ)) =
    (a + 2*m t*p + z t*b, b, p + m t*b, y) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  simp only [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul,
    ← sum_mul, ← mul_sum, Prod.mk.injEq, m, z, q, k]
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

def det (a b p y : ℝ) := a*b - p^2 - y^2

def excess (t : Fin n → ℝ) (a b p y : ℝ) :=
  det (a + 2*m t*p + z t*b) b (p + m t*b) y - det a b p y

theorem determinant_excess (t : Fin n → ℝ) (a b p y : ℝ) :
    excess t a b p y = b^2 * variance t := by
  unfold excess det variance
  ring

theorem reversal (t : Fin n → ℝ) :
    m (-t) = -m t ∧ z (-t) = z t ∧ variance (-t) = variance t := by
  simp [variance, m, z, k, q, sum_neg_distrib, neg_div]

theorem reversal_excess (t : Fin n → ℝ) (a b p y : ℝ) :
    excess (-t) a b p y = excess t a b p y := by
  rw [determinant_excess, determinant_excess, (reversal t).2.2]

theorem variance_nonnegative (hn : 0 < n) (t : Fin n → ℝ) :
    0 ≤ variance t := by
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  have cs : (q t)^2 ≤ n * k t := by
    simpa [q, k] using sum_mul_sq_le_sq_mul_sq univ (fun _ : Fin n => (1 : ℝ)) t
  unfold variance z m
  apply sub_nonneg.mpr
  field_simp
  linarith

theorem static_substitution (hn : 0 < n) (t : Fin n → ℝ)
    {h r M Q : ℝ} (hh : 0 < h) (hr : r = h*n) (hM : 2*M = h*k t) (hQ : Q = h*q t) :
    variance t = 2*M/r - Q^2/r^2 := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  unfold variance z m
  rw [hM, hQ, hr]
  field_simp

/-- Single occupancy limits the static substitution to r ≥ 2M. -/
theorem occupancy (t : Fin n → ℝ) (ht : ∀ i, t i = -1 ∨ t i = 0 ∨ t i = 1)
    {h r M : ℝ} (hh : 0 < h) (hr : r = h*n) (hM : 2*M = h*k t) :
    2*M ≤ r := by
  rw [hr, hM, count_hits t ht]
  apply mul_le_mul_of_nonneg_left _ hh.le
  exact Nat.cast_le.mpr (by simpa using card_filter_le (univ : Finset (Fin n)) (fun i => t i ≠ 0))

#print axioms occupancy
#print axioms count_hits
#print axioms averaged
#print axioms determinant_excess
#print axioms reversal
#print axioms reversal_excess
#print axioms variance_nonnegative
#print axioms static_substitution

end GravityMoments
