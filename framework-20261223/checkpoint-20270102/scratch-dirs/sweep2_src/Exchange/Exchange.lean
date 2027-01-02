import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Charge exchange at two radii

At one advanced time, `w = q q'`, `L` is the common luminosity parameter and
`m'` is the mass derivative. The shell conservation and geometric matching
equations are hypotheses. This file checks their consequences, including the
different matching equation when the electric coupling varies with time.
-/

namespace Exchange

noncomputable section

def Flux (r ρ L w : ℝ) : Prop := r ^ 2 * ρ = L - w / r

def Match (r ρ m' w kd ke : ℝ) : Prop :=
  2 * m' = kd * (r ^ 2 * ρ) + ke * (w / r)

/-- Eliminating the density isolates the coefficient of the reciprocal radius. -/
theorem shell_iff {r ρ L w m' kd ke : ℝ} (h : Flux r ρ L w) :
    Match r ρ m' w kd ke ↔ 2 * m' = kd * L + (ke - kd) * (w / r) := by
  unfold Match
  rw [show r ^ 2 * ρ = L - w / r from h]
  ring_nf

/-- A common coupling and the corresponding mass law work at every shell. -/
theorem common_matches {r ρ L w m' k : ℝ}
    (h : Flux r ρ L w) (hm : 2 * m' = k * L) :
    Match r ρ m' w k k := by
  rw [shell_iff h]
  simpa using hm

/-- Nonzero exchange at two distinct nonzero radii forces the two coefficients
in the constant-coupling matching equations to coincide. -/
theorem two_shells_iff {r R ρ σ L w m' kd ke : ℝ}
    (hr : r ≠ 0) (hR : R ≠ 0) (hne : r ≠ R) (hw : w ≠ 0)
    (hρ : Flux r ρ L w) (hσ : Flux R σ L w) :
    (Match r ρ m' w kd ke ∧ Match R σ m' w kd ke) ↔
      (kd = ke ∧ 2 * m' = kd * L) := by
  constructor
  · rintro ⟨h₁,h₂⟩
    rw [shell_iff hρ] at h₁
    rw [shell_iff hσ] at h₂
    have sep : w / r ≠ w / R := by
      intro h
      have e : w * R = w * r := (div_eq_div_iff hr hR).mp h
      exact hne (mul_left_cancel₀ hw e.symm)
    have zero : (ke - kd) * (w / r - w / R) = 0 := by
      rw [mul_sub]
      exact sub_eq_zero.mpr (add_left_cancel (h₁.symm.trans h₂))
    have eq : ke = kd := sub_eq_zero.mp
      ((mul_eq_zero.mp zero).resolve_right (sub_ne_zero.mpr sep))
    exact ⟨eq.symm, by simpa [eq] using h₁⟩
  · rintro ⟨rfl,hm⟩
    exact ⟨common_matches hρ hm, common_matches hσ hm⟩

/-- With zero exchange the matching data have no dependence on `ke`. -/
theorem no_exchange {r ρ L m' kd ke : ℝ} (h : Flux r ρ L 0) :
    Match r ρ m' 0 kd ke ↔ 2 * m' = kd * L := by
  simp [shell_iff h]

def electric (k a q : ℝ) : ℝ := k + a * q ^ 2

def dust (k a q : ℝ) : ℝ := k + 2 * a * q ^ 2

def chargeTerm (k a : ℝ) (q : ℝ → ℝ) (v : ℝ) : ℝ :=
  electric k a (q v) * q v ^ 2

/-- Product rule for the electric coefficient multiplying the squared charge. -/
theorem charge_derivative (k a : ℝ) {q : ℝ → ℝ} {v q' : ℝ}
    (hq : HasDerivAt q q' v) :
    HasDerivAt (chargeTerm k a q) (2 * dust k a (q v) * (q v * q')) v := by
  have hs := hq.pow 2
  convert (((hs.const_mul a).const_add k).mul hs) using 1
  · rfl
  · unfold dust
    simp only [Pi.pow_apply]
    ring

/-- When the electric coefficient varies, the electric term is the derivative
of its product with the squared charge, divided by twice the radius. -/
def VariableMatch (r ρ m' k a : ℝ) (q : ℝ → ℝ) (v : ℝ) : Prop :=
  2 * m' = dust k a (q v) * (r ^ 2 * ρ) + deriv (chargeTerm k a q) v / (2 * r)

theorem variable_shell {k a r ρ L m' v q' : ℝ} {q : ℝ → ℝ}
    (hr : r ≠ 0) (hq : HasDerivAt q q' v) (hf : Flux r ρ L (q v * q'))
    (hm : 2 * m' = dust k a (q v) * L) :
    VariableMatch r ρ m' k a q v := by
  unfold VariableMatch
  rw [hm, (charge_derivative k a hq).deriv, show r ^ 2 * ρ = L - q v * q' / r from hf]
  field_simp
  ring

theorem variable_unequal {k a q : ℝ} (ha : a ≠ 0) (hq : q ≠ 0) :
    dust k a q ≠ electric k a q := by
  have h : dust k a q - electric k a q = a * q ^ 2 := by
    unfold dust electric
    ring
  exact sub_ne_zero.mp (h.symm ▸ mul_ne_zero ha (pow_ne_zero 2 hq))

/-- At v = 1 with q(v) = v the exchange is one. Positive densities at radii one
and two fit the same luminosity and mass derivative with distinct couplings. -/
theorem variable_example :
    Flux 1 1 2 1 ∧ Flux 2 (3/8) 2 1 ∧
    VariableMatch 1 1 3 1 1 (fun t => t) 1 ∧
    VariableMatch 2 (3/8) 3 1 1 (fun t => t) 1 ∧
    dust 1 1 1 = 3 ∧ electric 1 1 1 = 2 ∧ dust 1 1 1 ≠ electric 1 1 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num [Flux]
  · norm_num [Flux]
  · apply variable_shell (L := 2) (by norm_num) (hasDerivAt_id' (1 : ℝ))
    · norm_num [Flux]
    · norm_num [dust]
  · apply variable_shell (L := 2) (by norm_num) (hasDerivAt_id' (1 : ℝ))
    · norm_num [Flux]
    · norm_num [dust]
  · norm_num [dust]
  · norm_num [electric]
  · norm_num [dust, electric]

#print axioms shell_iff
#print axioms common_matches
#print axioms two_shells_iff
#print axioms no_exchange
#print axioms charge_derivative
#print axioms variable_shell
#print axioms variable_unequal
#print axioms variable_example

end

end Exchange
