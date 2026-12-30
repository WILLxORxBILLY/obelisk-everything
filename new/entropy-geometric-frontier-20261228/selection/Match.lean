import Regroup

/-! Global normalization of the equal-record filter, and two incompatible
record cuts. The population is any finite full-support probability law. -/
set_option autoImplicit false
noncomputable section
namespace Match
open Regroup Finset

variable {ι : Type*} [Fintype ι] [Nonempty ι]
def coeff (p : ι → ℝ) (i : ι) := 2*p i/mass p 2 - 1
def energy (p : ι → ℝ) := ∑ i, p i * (coeff p i)^2
variable {p : ι → ℝ}

theorem energy_gap (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1) :
    energy p = 1 + 4 * (mass p 3 - mass p 2 ^ 2) / mass p 2 ^ 2 := by
  have h : 0 < mass p 2 := mass_pos hp _
  calc
    energy p = ∑ i, (p i ^ 3 * (4 / mass p 2 ^ 2) -
         p i ^ 2 * (4 / mass p 2) + p i) := by
      apply sum_congr rfl
      intro i _
      unfold coeff
      field_simp
      ring
    _ = _ := by
      rw [sum_add_distrib,sum_sub_distrib, ← sum_mul, ← sum_mul, one]
      change mass p 3 * _ - mass p 2 * _ + 1 = _
      field_simp
      ring

theorem reflection (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1) :
    1 ≤ energy p ∧ (energy p ≤ 1 ↔ ∀ i j, p i = p j) := by
  have h : 0 < mass p 2 := mass_pos hp _
  have g := slack hp 1
  rw [show mass p 1 = 1 by simpa [mass] using one, one_mul] at g
  have le : 0 ≤ mass p 3 - mass p 2 ^ 2 := sub_nonneg.mpr g.1
  have iff' : mass p 2 ^ 2 = mass p 3 ↔ ∀ i j, p i = p j := g.2
  rw [energy_gap hp one, ← iff']
  refine ⟨le_add_of_nonneg_right (by positivity), ?_⟩
  constructor
  · intro h0
    have h1 : 4 * (mass p 3 - mass p 2 ^ 2) / mass p 2 ^ 2 ≤ 0 := by linarith
    rw [div_le_iff₀ (sq_pos_of_pos h)] at h1
    linarith
  · intro eq
    rw [eq, sub_self]
    simp

theorem blind_filter (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1) :
    (∀ i, p i * p i / mass p 2 = p i) ↔ (∀ i j, p i = p j) := by
  have h := mass_pos hp 2
  constructor
  · intro eq
    have s (i : ι) : p i = mass p 2 := by
      apply mul_left_cancel₀ (hp i).ne'
      exact (div_eq_iff h.ne').mp (eq i)
    intro i j
    rw [s i,s j]
  · intro eq i
    have s : mass p 2 = p i := by
      calc
        _ = ∑ j, p j * p i := by
          apply sum_congr rfl
          intro j _
          rw [eq j i, sq]
        _ = _ := by rw [← sum_mul, one, one_mul]
    rw [s]
    exact mul_div_cancel_right₀ _ (hp i).ne'

theorem universal_failure {a b c : ℝ} (ha : 0 < a)
    (fine : a=b ∧ b=c) (coarse : a+b=c) : False := by linarith

theorem two_not_three :
    (2:ℕ)^2+6^2=5*(2+6) ∧ (2:ℕ)^3+6^3 ≠ 5^2*(2+6) := by decide

#print axioms energy_gap
#print axioms reflection
#print axioms blind_filter
#print axioms universal_failure
#print axioms two_not_three
end Match
