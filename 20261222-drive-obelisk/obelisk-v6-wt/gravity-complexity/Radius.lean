import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Minimax prediction of one localized increment

A deterministic predictor x is scored by the sum of squared coordinate
errors. An adversary chooses any one location i and any amplitude k in
[0,K]. The finite average over locations is a lower-bound argument and
requires no probabilistic hypothesis on the adversary.
-/

set_option autoImplicit false
noncomputable section
namespace GravityRadius

variable {n : ℕ} {K : ℝ}

def loss (x : Fin n → ℝ) (k : ℝ) (i : Fin n) : ℝ :=
  ∑ j, (x j - if j = i then k else 0)^2

def center (n : ℕ) (K : ℝ) : Fin n → ℝ := fun _ => K / n

def optimum (n : ℕ) (K : ℝ) : ℝ := K^2 - K^2 / n

def deviation (x : Fin n → ℝ) (K : ℝ) : ℝ :=
  ∑ j, (x j - center n K j)^2

theorem expand_loss (x : Fin n → ℝ) (k : ℝ) (i : Fin n) :
    loss x k i = (∑ j, x j^2) - 2*k*x i + k^2 := by
  have h (j : Fin n) : (x j - if j = i then k else 0)^2 =
      x j^2 + if j = i then k^2 - 2*k*x i else 0 := by
    by_cases hj : j = i
    · subst j
      rw [ite_eq_left rfl, ite_eq_left rfl]
      ring
    · simp [hj]
  simp only [loss, h, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  ring

theorem center_gap (hn : 2 ≤ n) (K k : ℝ) (i : Fin n) :
    optimum n K - loss (center n K) k i = (K-k)*(K+k-2*K/n) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  rw [expand_loss]
  simp only [optimum, center, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  field_simp
  ring

theorem upper (hn : 2 ≤ n) (hK : 0 ≤ K) (k : ℝ) (hk : 0 ≤ k) (hkK : k ≤ K)
    (i : Fin n) : loss (center n K) k i ≤ optimum n K := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h : 2*K/n ≤ K :=
    (div_le_iff₀ (by linarith : (0 : ℝ) < n)).mpr (by
      rw [mul_comm K]
      exact mul_le_mul_of_nonneg_right hn' hK)
  rw [← sub_nonneg, center_gap hn]
  exact mul_nonneg (sub_nonneg.mpr hkK) (by linarith)

theorem attained (hn : 2 ≤ n) (K : ℝ) (i : Fin n) :
    loss (center n K) K i = optimum n K := by
  have h := center_gap hn K K i
  rw [sub_self K, zero_mul] at h
  exact (sub_eq_zero.mp h).symm

/-- At amplitude K the mean loss is the squared radius plus the
squared distance from the common prediction. -/
theorem sum_identity (hn : 2 ≤ n) (x : Fin n → ℝ) (K : ℝ) :
    (∑ i, loss x K i) = (n : ℝ) * (optimum n K + deviation x K) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have h (j : Fin n) : (x j - center n K j)^2 =
      x j^2 - (2*K/n)*x j + (K/n)^2 := by
    unfold center
    ring
  simp only [expand_loss, deviation, h, optimum, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  field_simp
  ring

/-- Every common upper bound on the K-amplitude losses includes the
full penalty for deviating from the center. -/
theorem lower (hn : 2 ≤ n) (x : Fin n → ℝ) (K B : ℝ)
    (h : ∀ i, loss x K i ≤ B) : optimum n K + deviation x K ≤ B := by
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr (by omega)
  have hh : ∑ i, loss x K i ≤ ∑ _i : Fin n, B := Finset.sum_le_sum fun i _ => h i
  rw [sum_identity hn] at hh
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hh
  exact (mul_le_mul_iff_right₀ hn').mp hh

theorem unique (hn : 2 ≤ n) (x : Fin n → ℝ) (K : ℝ)
    (h : ∀ i, loss x K i ≤ optimum n K) : x = center n K := by
  have hdev : deviation x K ≤ 0 := by
    linarith [lower hn x K (optimum n K) h]
  funext j
  have hj : (x j - center n K j)^2 ≤ deviation x K :=
    Finset.single_le_sum (f := fun i => (x i - center n K i)^2)
      (fun i _ => sq_nonneg _) (Finset.mem_univ j)
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp (le_antisymm (hj.trans hdev) (sq_nonneg _)))

/-- Precisely the bounds achievable against all admissible amplitudes. -/
theorem minimax (hn : 2 ≤ n) (hK : 0 ≤ K) (B : ℝ) :
    (∃ x : Fin n → ℝ, ∀ k : ℝ, 0 ≤ k → k ≤ K → ∀ i, loss x k i ≤ B) ↔
      optimum n K ≤ B := by
  constructor
  · rintro ⟨x,h⟩
    have hd : 0 ≤ deviation x K := Finset.sum_nonneg fun _ _ => sq_nonneg _
    exact (le_add_of_nonneg_right hd).trans (lower hn x K B (h K hK le_rfl))
  · intro h
    exact ⟨center n K, fun k hk hkK i => (upper hn hK k hk hkK i).trans h⟩

#print axioms expand_loss
#print axioms center_gap
#print axioms upper
#print axioms attained
#print axioms sum_identity
#print axioms lower
#print axioms unique
#print axioms minimax

end GravityRadius
