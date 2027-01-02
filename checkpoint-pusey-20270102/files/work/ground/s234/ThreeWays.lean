import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
/-! # A crowd in more directions: how fast its waves go. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 234)
A crowd with N ways to go, all steps of length 1, in n directions, each seat taken alike. For long waves the square of the speed is c / N, where c is the sum over the ways of the square of the step in the direction looked in (on paper, step 226).
1. `speed_is_forced`: if that sum is the same number c in every direction, then c n = N. So the speed is 1 / root n, whatever the ways are. 2. `twelve_second`: the twelve ways of a row of three items are alike all round in the second power. `twelve_not_fourth`: not in the fourth.
3. `in_twos`: if every meaning that is turned is there twice, as v and -v, the turn keeps the sum of all there is; no sign has to be read for that. 4. `no_push`: an amount that turns over with v has no part in the push. So, if it has no flow either, small waves of the count and the direction do not touch it. -/
open Finset
namespace ThreeWays
theorem speed_is_forced {n N : ℕ} (v : Fin N → Fin n → ℝ) (c : ℝ) (one : ∀ i, ∑ a, v i a ^ 2 = 1) (alike : ∀ u : Fin n → ℝ, ∑ i, (∑ a, v i a * u a) ^ 2 = c * ∑ a, u a ^ 2) : c * n = N := by
  have h : ∀ a : Fin n, ∑ i, v i a ^ 2 = c := fun a => by
    have := alike fun b => if b = a then 1 else 0
    simpa using this
  calc c * n = ∑ _a : Fin n, c := by simp [mul_comm]
    _ = ∑ a, ∑ i, v i a ^ 2 := sum_congr rfl fun a _ => (h a).symm
    _ = ∑ i, ∑ a, v i a ^ 2 := sum_comm
    _ = N := by simp [one]
/-- so the square of the speed is 1 / n -/
theorem speed {n N : ℕ} (n0 : 0 < n) (N0 : 0 < N) (c : ℝ) (h : c * n = N) : c / N = 1 / n := by
  have a : (n : ℝ) ≠ 0 := by positivity
  have b : (N : ℝ) ≠ 0 := by positivity
  field_simp; linarith
/-- the twelve ways, up to one length: two of the three counts change by one, each up or down -/
theorem twelve_second (p q r : ℝ) : 2 * ((p + q) ^ 2 + (p - q) ^ 2 + (p + r) ^ 2 + (p - r) ^ 2 + (q + r) ^ 2 + (q - r) ^ 2) = 8 * (p ^ 2 + q ^ 2 + r ^ 2) := by ring
theorem twelve_not_fourth : ¬ ∃ c : ℝ, ∀ p q r : ℝ, 2 * ((p + q) ^ 4 + (p - q) ^ 4 + (p + r) ^ 4 + (p - r) ^ 4 + (q + r) ^ 4 + (q - r) ^ 4) = c * (p ^ 2 + q ^ 2 + r ^ 2) ^ 2 := by
  rintro ⟨c, h⟩
  have a := h 1 0 0
  have b := h 1 1 0
  norm_num at a b
  linarith
variable {V : Type*} [AddCommGroup V]
theorem in_twos {K : Type*} (s : Finset K) (v w : K → V) : ∑ k ∈ s, (v k + -v k) = ∑ k ∈ s, (w k + -w k) := by simp
theorem no_push [DecidableEq V] (s : Finset V) (both : ∀ v ∈ s, -v ∈ s) (e a b : V → ℝ) (he : ∀ v, e (-v) = -e v) (ha : ∀ v, a (-v) = -a v) (hb : ∀ v, b (-v) = -b v) : ∑ v ∈ s, e v * a v * b v = 0 := by
  have h : ∑ v ∈ s, e v * a v * b v = ∑ v ∈ s, e (-v) * a (-v) * b (-v) :=
    sum_nbij' (fun v => -v) (fun v => -v) both both (fun v _ => neg_neg v) (fun v _ => neg_neg v) (fun v _ => by rw [neg_neg])
  have k : ∑ v ∈ s, e (-v) * a (-v) * b (-v) = -∑ v ∈ s, e v * a v * b v := by
    rw [← sum_neg_distrib]; exact sum_congr rfl fun v _ => by rw [he, ha, hb]; ring
  linarith
end ThreeWays
#print axioms ThreeWays.speed_is_forced
#print axioms ThreeWays.speed
#print axioms ThreeWays.twelve_second
#print axioms ThreeWays.twelve_not_fourth
#print axioms ThreeWays.in_twos
#print axioms ThreeWays.no_push
