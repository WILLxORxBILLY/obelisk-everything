import FrameBase
open Matrix
namespace Frame
/-! ## C. Which way? -/
/-- a turn by an act of one witness leaves no direction alone, not even up to a number -/
theorem no_direction_without_a_tie (v : V) (c : ℝ) (h : L0 *ᵥ v = c • v) : v = 0 := by
  have p := fun i => congrFun h i
  have p0 := p 0; have p1 := p 1; have p2 := p 2; have p3 := p 3
  simp [L0, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p0 p1 p2 p3
  have k : 0 < c ^ 2 + 1 := by positivity
  have a0 : v 0 = 0 := by have : (c ^ 2 + 1) * v 0 = 0 := by linear_combination -c * p0 + p1
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a2 : v 2 = 0 := by have : (c ^ 2 + 1) * v 2 = 0 := by linear_combination -c * p2 + p3
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a1 : v 1 = 0 := by rw [a0] at p0; linarith
  have a3 : v 3 = 0 := by rw [a2] at p2; linarith
  ext i; fin_cases i <;> simp [a0, a1, a2, a3]
/-- **with the place's own tie held, exactly one direction is left alone by the turns: u** -/
theorem only_time_is_pointed (v : V) (c d : ℝ) (h0 : T0 *ᵥ v = c • v) (h1 : T1 *ᵥ v = d • v) : v = v 0 • u := by
  have p := fun i => congrFun h0 i
  have q := fun i => congrFun h1 i
  have p2 := p 2; have p3 := p 3; have q1 := q 1; have q3 := q 3
  simp [T0, T1, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p2 p3 q1 q3
  have k : 0 < c ^ 2 + 1 := by positivity
  have k' : 0 < d ^ 2 + 1 := by positivity
  have a2 : v 2 = 0 := by have : (c ^ 2 + 1) * v 2 = 0 := by linear_combination -c * p2 + p3
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a3 : v 3 = 0 := by rw [a2] at p2; linarith
  have a1 : v 1 = 0 := by have : (d ^ 2 + 1) * v 1 = 0 := by linear_combination -q3 - d * q1
                          exact (mul_eq_zero.1 this).resolve_left k'.ne'
  ext i; fin_cases i <;> simp [u, a1, a2, a3]
/-- **one held fact names a plane:** L0·R0 = -1 leaves the plane of u and L0 u, time and one axis -/
theorem one_fact_names_a_plane (v : V) : P0 *ᵥ v = -v ↔ v = v 0 • u + v 1 • (L0 *ᵥ u) := by
  constructor
  · intro h
    have p2 := congrFun h 2; have p3 := congrFun h 3
    simp [P0, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p2 p3
    have a2 : v 2 = 0 := by linarith
    have a3 : v 3 = 0 := by linarith
    ext i; fin_cases i <;> simp [u, L0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, a2, a3]
  · intro h
    have e : L0 *ᵥ u = ![0,1,0,0] := by ext i; fin_cases i <;> simp [L0, u, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have h2 := congrFun h 2; have h3 := congrFun h 3
    rw [e] at h2 h3
    simp [u] at h2 h3
    ext i; fin_cases i <;> simp [P0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, h2, h3]
end Frame
