import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Tactic
/-! # What a link counts is its length, and then things fall. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 518)
1. `weights`   steps that are each two other, each with a number g of its own: the square of their sum is the sum of g² times their squares. So a link that counts g is 1 / g long: Pythagoras with lengths.
2. `energy_falls`, `speed`  E(x, p, q) = N(x) √(p² + q² + m²): all that is at x counts N(x). p is the turn along the slope, q the one square to it. How E changes with x, and with p.
3. `all_alike`   so what goes square to the slope, or not at all, is pulled along it by N N', whatever its mass is and however fast it goes, if only one of the two is not 0. All masses fall alike, and light as they do.
4. `twice`       if the links count N² and the mass N, light is pulled by twice that, and a mass at rest by once, where N is 1. -/
open Finset
namespace Fall
theorem weights {R ι : Type*} [Ring R] [Algebra ℝ R] [DecidableEq ι] (s : Finset ι) (D : ι → R) (g : ι → ℝ) (other : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → D i * D j + D j * D i = 0) :
    (∑ i ∈ s, g i • D i) * (∑ i ∈ s, g i • D i) = ∑ i ∈ s, (g i ^ 2) • (D i * D i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert ha ih =>
    rename_i a s
    rw [sum_insert ha, sum_insert ha, ← ih fun i hi j hj => other i (mem_insert_of_mem hi) j (mem_insert_of_mem hj)]
    have x : (g a • D a) * (∑ i ∈ s, g i • D i) + (∑ i ∈ s, g i • D i) * (g a • D a) = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]
      refine sum_eq_zero fun i hi => ?_
      have := other a (mem_insert_self a s) i (mem_insert_of_mem hi) fun e => ha (e ▸ hi)
      rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm (g i), ← smul_add, this, smul_zero]
    have e : ∀ u v : R, (u + v) * (u + v) = u * u + v * v + (u * v + v * u) := fun u v => by noncomm_ring
    rw [e, x, add_zero, smul_mul_smul_comm, pow_two]
/-- what is at x counts N x: links and mass alike -/
noncomputable def E (N : ℝ → ℝ) (m x p q : ℝ) : ℝ := N x * √(p ^ 2 + q ^ 2 + m ^ 2)
theorem energy_falls (N : ℝ → ℝ) {N' m x p q : ℝ} (h : HasDerivAt N N' x) : HasDerivAt (fun x => E N m x p q) (N' * √(p ^ 2 + q ^ 2 + m ^ 2)) x := h.mul_const _
theorem speed (N : ℝ → ℝ) {m x p q : ℝ} (h : p ^ 2 + q ^ 2 + m ^ 2 ≠ 0) : HasDerivAt (fun p => E N m x p q) (N x * (p / √(p ^ 2 + q ^ 2 + m ^ 2))) p := by
  have a : HasDerivAt (fun p : ℝ => p ^ 2 + q ^ 2 + m ^ 2) (2 * p) p := by
    have := ((hasDerivAt_pow 2 p).add_const (q ^ 2)).add_const (m ^ 2); simpa using this
  have b := (a.sqrt h).const_mul (N x)
  refine b.congr_deriv ?_
  rw [mul_div_mul_left _ _ two_ne_zero]
/-- let p change as E asks, by minus the change of E with x. At p = 0 the speed along the slope then changes by - N N', for each m and q -/
theorem all_alike (N : ℝ → ℝ) {N' m x q : ℝ} (h : 0 < q ^ 2 + m ^ 2) (P : ℝ → ℝ) (P0 : P 0 = 0) (law : HasDerivAt P (-(N' * √(0 ^ 2 + q ^ 2 + m ^ 2))) 0) :
    HasDerivAt (fun t => N x * (P t / √(P t ^ 2 + q ^ 2 + m ^ 2))) (-(N x * N')) 0 := by
  have h0 : (0 : ℝ) < 0 ^ 2 + q ^ 2 + m ^ 2 := by simpa using h
  have hP : P 0 ^ 2 + q ^ 2 + m ^ 2 ≠ 0 := by rw [P0]; exact h0.ne'
  have a : HasDerivAt (fun t => P t ^ 2 + q ^ 2 + m ^ 2) (2 * P 0 * -(N' * √(0 ^ 2 + q ^ 2 + m ^ 2))) 0 := by
    have := ((law.pow 2).add_const (q ^ 2)).add_const (m ^ 2); simpa using this
  have b := (law.div (a.sqrt hP) (Real.sqrt_ne_zero'.2 (by rw [P0]; exact h0))).const_mul (N x)
  refine b.congr_deriv ?_
  rw [P0]
  have s : √(0 ^ 2 + q ^ 2 + m ^ 2) ≠ 0 := Real.sqrt_ne_zero'.2 h0
  have z : √(q ^ 2 + m ^ 2) ^ 2 = q ^ 2 + m ^ 2 := Real.sq_sqrt h.le
  field_simp
  linear_combination (N x * N') * z
/-- at p = 0: the speed along the slope is c² p / E, and p changes by - E'. For light E = c q with c = N², for a mass at rest E = N m with the same c -/
theorem twice (N N' q m : ℝ) (hN : N ≠ 0) (hq : q ≠ 0) (hm : m ≠ 0) :
    (N ^ 2) ^ 2 / (N ^ 2 * q) * -(2 * N * N' * q) = -(2 * N ^ 3 * N') ∧ (N ^ 2) ^ 2 / (N * m) * -(N' * m) = -(N ^ 3 * N') := by
  constructor <;> field_simp <;> ring
end Fall
#print axioms Fall.weights
#print axioms Fall.energy_falls
#print axioms Fall.speed
#print axioms Fall.all_alike
#print axioms Fall.twice
