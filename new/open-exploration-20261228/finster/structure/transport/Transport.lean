import Mathlib

/- Scalar conclusions of the transport and correlation argument. -/
namespace Transport

theorem transfer (c r u M t : ℝ) (hr : 0 < r) (hc : 3*r ≤ c)
    (hu : 0 < u) (hM : 0 ≤ M) (ht : 0 ≤ t)
    (h : 0 ≤ 2*u + 3 + t*(2*M-1)) :
    0 ≤ (u+t*M)*(c-r)+c-t*r ∧
    ((u+t*M)*(c-r)+c-t*r = 0 ↔ c = 3*r ∧ 2*u + 3 + t*(2*M-1) = 0) := by
  have hpos : 0 < u+t*M+1 := by positivity
  have h1 := mul_nonneg (sub_nonneg.mpr hc) hpos.le
  have h2 := mul_nonneg hr.le h
  constructor
  · linarith
  constructor
  · intro e
    have he : (c-3*r)*(u+t*M+1) = 0 := by linarith
    have hf : r*(2*u + 3 + t*(2*M-1)) = 0 := by linarith
    exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right hpos.ne'),
      (mul_eq_zero.mp hf).resolve_left hr.ne'⟩
  · rintro ⟨e,f⟩
    rw [e]
    linear_combination r*f

noncomputable def G (x y u v : ℝ) (n : ℕ) := x*(1-u^n)-y*(1-v^n)

theorem twoModes (x y u v : ℝ) (hy : 0 ≤ y) (hv : 0 ≤ v) (hvu : v < u) (hu : u < 1)
    (h : y*(1-v)^2 < x*(1-u)^2) (n : ℕ) :
    G x y u v n < G x y u v (n+1) ∧
    G x y u v (n+2) + G x y u v n < 2 * G x y u v (n+1) := by
  have up : 0 < u := lt_of_le_of_lt hv hvu
  have ua : 0 < 1-u := by linarith
  have va : 0 < 1-v := by linarith
  have sn : v^n ≤ u^n := pow_le_pow_left₀ hv hvu.le n
  have strict : v^n * (y*(1-v)^2) < u^n * (x*(1-u)^2) :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_right sn (by positivity))
      (mul_lt_mul_of_pos_left h (by positivity))
  have bound : v^n*(y*(1-v))*(1-u) ≤ v^n*(y*(1-v)^2) := by
    have := mul_le_mul_of_nonneg_left (show 1-u ≤ 1-v by linarith)
        (show 0 ≤ v^n*(y*(1-v)) by positivity)
    linarith
  have strong : v^n*(y*(1-v)) < u^n*(x*(1-u)) := by
    apply lt_of_mul_lt_mul_right _ ua.le
    linarith
  unfold G
  simp only [pow_succ]
  constructor <;> linarith

theorem curvature (D k U M : ℝ) (hD : 4 ≤ D) (hk : 5 ≤ k) (hU : 2 ≤ U)
    (hM : 3 ≤ M) :
    0 < D^2*(U*(k-4) + 2) + 2*U*(k-1)-6*k+10 ∧
    0 < D^2*(M*(k-4) - 2) + 2*M*(k-1)+6*k-10 := by
  have q1 := mul_nonneg (show 0 ≤ D^2 by positivity)
    (mul_nonneg (sub_nonneg.mpr hU) (show 0 ≤ k-4 by linarith))
  have q2 := mul_nonneg (sub_nonneg.mpr hU) (show 0 ≤ k-1 by linarith)
  have q3 := mul_pos (show 0 < D^2-1 by nlinarith) (show 0 < k-3 by linarith)
  have q4 := mul_nonneg (show 0 ≤ D^2 by positivity)
    (show 0 ≤ M*(k-4)-2 by nlinarith)
  have q5 := mul_pos (show 0 < M by linarith) (show 0 < k-1 by linarith)
  constructor <;> linarith

#print axioms transfer
#print axioms twoModes
#print axioms curvature
end Transport
