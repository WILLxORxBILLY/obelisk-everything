import Mathlib
/-! The limit on the second symmetric function: `e₂(xy) ≤ |∧²x|·|∧²y|` for Hermitian `x, y`.
`2 e₂(M) = (tr M)² - tr M²` and `|∧²x|² = e₂(x²)`. -/
open Matrix Finset
namespace FinsterWedge
variable {n : ℕ}

/-- the 2×2 minors of `A` and the matching minors of `B` -/
def minor (A : Matrix (Fin n) (Fin n) ℂ) (i j k l : Fin n) : ℂ := A i k * A j l - A i l * A j k

/-- Cauchy–Binet for 2×2 minors, written with traces -/
theorem sum_minors (A B : Matrix (Fin n) (Fin n) ℂ) :
    ∑ i, ∑ j, ∑ k, ∑ l, minor A i j k l * minor B k l i j = 2*((A*B).trace^2 - (A*B*(A*B)).trace) := by
  have h1 : (A*B).trace^2 = ∑ i, ∑ j, ∑ k, ∑ l, (A i k * B k i) * (A j l * B l j) := by
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, sq, Finset.sum_mul_sum]
  have h2 : (A*B*(A*B)).trace = ∑ i, ∑ j, ∑ k, ∑ l, (A i k * B k j) * (A j l * B l i) := by
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply (M := A*B), Matrix.mul_apply (M := A), Finset.sum_mul_sum]
  have h3 : (A*B).trace^2 = ∑ i, ∑ j, ∑ k, ∑ l, (A i l * B l i) * (A j k * B k j) := by
    rw [h1]; refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => Finset.sum_comm
  have h4 : (A*B*(A*B)).trace = ∑ i, ∑ j, ∑ k, ∑ l, (A i l * B l j) * (A j k * B k i) := by
    rw [h2]; refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => Finset.sum_comm
  have : 2*((A*B).trace^2 - (A*B*(A*B)).trace) = (A*B).trace^2 - (A*B*(A*B)).trace + ((A*B).trace^2 - (A*B*(A*B)).trace) := by ring
  rw [this]; nth_rewrite 1 [h1, h2]; rw [h3, h4]
  simp only [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib, minor]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  ring

/-- twice `e₂` of the product, as a real number -/
noncomputable def twoE (A B : Matrix (Fin n) (Fin n) ℂ) : ℝ := ((A*B).trace^2 - (A*B*(A*B)).trace).re

theorem minor_conj {A : Matrix (Fin n) (Fin n) ℂ} (h : A.IsHermitian) (i j k l : Fin n) : (starRingEnd ℂ) (minor A i j k l) = minor A k l i j := by
  have e : ∀ a b, (starRingEnd ℂ) (A a b) = A b a := fun a b => h.apply b a
  simp only [minor, map_sub, _root_.map_mul, e]; ring

theorem sum_sq {A : Matrix (Fin n) (Fin n) ℂ} (h : A.IsHermitian) : ∑ q : Fin n × Fin n × Fin n × Fin n, ‖minor A q.1 q.2.1 q.2.2.1 q.2.2.2‖^2 = 2*twoE A A := by
  have k : ((∑ q : Fin n × Fin n × Fin n × Fin n, ‖minor A q.1 q.2.1 q.2.2.1 q.2.2.2‖^2 : ℝ) : ℂ) = 2*((A*A).trace^2 - (A*A*(A*A)).trace) := by
    rw [← sum_minors A A]; simp only [Fintype.sum_prod_type]; push_cast
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    rw [← minor_conj h i j k l, Complex.mul_conj, Complex.normSq_eq_abs]; push_cast; rfl
  have := congrArg Complex.re k
  rw [Complex.ofReal_re] at this; rw [this]; simp [twoE]

/-- **the limit**: `2e₂(xy) ≤ √(2e₂(x²)) √(2e₂(y²))` -/
theorem wedge_two {A B : Matrix (Fin n) (Fin n) ℂ} (hA : A.IsHermitian) (hB : B.IsHermitian) : twoE A B ≤ √(twoE A A) * √(twoE B B) := by
  have s : 2*twoE A B ≤ √(2*twoE A A) * √(2*twoE B B) := by
    have e : 2*twoE A B = (∑ q : Fin n × Fin n × Fin n × Fin n, minor A q.1 q.2.1 q.2.2.1 q.2.2.2 * minor B q.2.2.1 q.2.2.2 q.1 q.2.1).re := by
      simp only [Fintype.sum_prod_type]; rw [sum_minors]; simp [twoE]
    have b : ∑ q : Fin n × Fin n × Fin n × Fin n, ‖minor B q.2.2.1 q.2.2.2 q.1 q.2.1‖^2 = 2*twoE B B := by
      rw [← sum_sq hB]; refine Finset.sum_congr rfl fun q _ => ?_
      rw [← minor_conj hB, RCLike.norm_conj]
    rw [e, ← sum_sq hA, ← b]
    have a1 := Complex.re_le_abs (∑ q : Fin n × Fin n × Fin n × Fin n, minor A q.1 q.2.1 q.2.2.1 q.2.2.2 * minor B q.2.2.1 q.2.2.2 q.1 q.2.1)
    rw [← Complex.norm_eq_abs] at a1
    refine a1.trans ((norm_sum_le _ _).trans ?_)
    simp only [norm_mul]; exact Real.sum_mul_le_sqrt_mul_sqrt _ _ _
  have t : √(2*twoE A A) * √(2*twoE B B) = 2*(√(twoE A A) * √(twoE B B)) := by
    rw [Real.sqrt_mul (by norm_num), Real.sqrt_mul (by norm_num)]
    have := Real.mul_self_sqrt (show (0:ℝ) ≤ 2 by norm_num)
    linear_combination (√(twoE A A) * √(twoE B B)) * this
  linarith

/-- the same on `∧¹`: `|tr XY| ≤ √(tr X²) √(tr Y²)`.  For traceless parts of size 1 the trace `t = tr(xy)` stays within 1 of `ww'`. -/
theorem trace_range {A B : Matrix (Fin n) (Fin n) ℂ} (hA : A.IsHermitian) (hB : B.IsHermitian) : |(A*B).trace.re| ≤ √((A*A).trace.re) * √((B*B).trace.re) := by
  have q : ∀ {M : Matrix (Fin n) (Fin n) ℂ}, M.IsHermitian → ∑ p : Fin n × Fin n, ‖M p.1 p.2‖^2 = (M*M).trace.re := by
    intro M h
    have k : ((∑ p : Fin n × Fin n, ‖M p.1 p.2‖^2 : ℝ) : ℂ) = (M*M).trace := by
      simp only [Fintype.sum_prod_type, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]; push_cast
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      have e : M j i = (starRingEnd ℂ) (M i j) := (h.apply j i).symm
      rw [e, Complex.mul_conj, Complex.normSq_eq_abs]; push_cast; rfl
    have := congrArg Complex.re k; rwa [Complex.ofReal_re] at this
  have e : (A*B).trace = ∑ p : Fin n × Fin n, A p.1 p.2 * B p.2 p.1 := by
    simp only [Fintype.sum_prod_type, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  have b : ∑ p : Fin n × Fin n, ‖B p.2 p.1‖^2 = (B*B).trace.re := by
    rw [← q hB]; exact (Equiv.prodComm (Fin n) (Fin n)).sum_comp (fun p => ‖B p.1 p.2‖^2)
  rw [e, ← q hA, ← b]
  have a1 := Complex.abs_re_le_abs (∑ p : Fin n × Fin n, A p.1 p.2 * B p.2 p.1)
  rw [← Complex.norm_eq_abs] at a1
  refine a1.trans ((norm_sum_le _ _).trans ?_)
  simp only [norm_mul]; exact Real.sum_mul_le_sqrt_mul_sqrt _ _ _

/-- with a constant weight, as the checker uses it -/
theorem weighted {e p q l : ℝ} (hl : 0 < l) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : e ≤ √p * √q) : e ≤ (l*p + q/l)/2 := by
  have a := Real.mul_self_sqrt hp; have b := Real.mul_self_sqrt hq
  have k : √p*√q ≤ (l*p + q/l)/2 := by
    have c : 0 ≤ (l*√p - √q)^2/l := div_nonneg (sq_nonneg _) hl.le
    have d : ∀ x y : ℝ, (l*x - y)^2/l = l*(x*x) - 2*(x*y) + (y*y)/l := fun x y => by field_simp; ring
    rw [d, a, b] at c; linarith
  exact h.trans k

/-- between the poles: sizes `r` and signed values.  `2E = S² - Σ|λ|²` (sizes), `2e = t² - Σλ²` (signed), `Σλ² ≤ Σ|λ|²`.  So `e ≤ Q` gives `E ≤ Q + (S² - t²)/2` -/
theorem sizes {E e S t a b Q : ℝ} (h1 : 2*E = S^2 - a) (h2 : 2*e = t^2 - b) (h3 : b ≤ a) (h : e ≤ Q) : E ≤ Q + (S^2 - t^2)/2 := by linarith
end FinsterWedge
#print axioms FinsterWedge.wedge_two
#print axioms FinsterWedge.trace_range
#print axioms FinsterWedge.weighted
#print axioms FinsterWedge.sizes
