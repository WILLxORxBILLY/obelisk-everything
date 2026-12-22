import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! The scalar Schur obstruction for the four block ranks (4,2,2,1), and a
rational quadratic form of the canonical two-copy optimizer's partial transpose.
The matrix-optimizer classification that supplies these block sizes and weights
is in the accompanying proof, not assumed to have been formalized here. -/
set_option autoImplicit false
namespace TwoCopyWitness

private theorem obstruction_aux {A B L : ℝ} (ha : 0 < A) (hb : 1 < B^2)
    (hc : A < B^2) (hL : L^2 = A^2+B^2+2) : A*L < A^2+B^2 := by
  by_contra! h
  have h0 : 0 ≤ A^2+B^2 := by positivity
  have hm := mul_self_le_mul_self h0 h
  have hx : 0 < A^2 * (B^2 - 1) := mul_pos (sq_pos_of_pos ha) (sub_pos.mpr hb)
  have hy : 0 < (B^2 - A) * (B^2 + A) := mul_pos (sub_pos.mpr hc) (by positivity)
  have hz := congrArg (fun x : ℝ => A^2*x) hL
  nlinarith

/-- For all t=r-1>0 the required PPT block inequality is strictly false. -/
theorem strict_schur (t : ℝ) (ht : 0 < t) :
    (4:ℝ)^t * Real.sqrt (((4:ℝ)^t)^2 + ((3:ℝ)^t)^2 + 2) <
      ((4:ℝ)^t)^2 + ((3:ℝ)^t)^2 := by
  have hb : ((3:ℝ)^t)^2 = (9:ℝ)^t := by
    rw [sq, ← Real.mul_rpow (by norm_num : (0:ℝ) ≤ 3) (by norm_num : (0:ℝ) ≤ 3)]
    norm_num
  apply obstruction_aux (Real.rpow_pos_of_pos (by norm_num) _)
  · rw [hb]; exact Real.one_lt_rpow (by norm_num) ht
  · rw [hb]; exact Real.rpow_lt_rpow (by norm_num) (by norm_num) ht
  · exact Real.sq_sqrt (by positivity)

/-- Level of a computational basis vector among aligned two-copy blocks. -/
def level (i j : Fin 3) : Nat :=
  if i = 2 then (if j = 2 then 0 else j.val) else if j = 2 then i.val else 2*i.val+j.val

def height (l : Nat) : ℚ := if l = 0 then 4 else if l = 1 then 3 else 1

def refEntry (i j k l : Fin 3) : ℚ :=
  if level i j = level k l then height (level i j)/27 else 0

def w (i : Fin 3) : ℚ := if i = 0 then 16 else if i = 1 then 12 else -25

/-- The test vector is supported on |ii>, so the partial transpose reads S_{ij,ji}. -/
theorem canonical_test :
    (∑ i : Fin 3, ∑ j : Fin 3, w i * refEntry i j j i * w j) / (∑ i : Fin 3, (w i)^2) = -148/3075 := by
  norm_num [Fin.sum_univ_three, w, refEntry, level, height]

/-- Certified trace-power witness for one copy vs two copies at order 1/3. -/
theorem gain : (3/16 : ℚ) - (5/12 : ℚ)^2 = 1/72 ∧ (3/16 : ℚ)/(5/12 : ℚ)^2 = 27/25 := by norm_num

#print axioms strict_schur
#print axioms canonical_test
#print axioms gain

/-- The canonical two-copy optimizer's partial transpose has negative expectation on the
normalized test vector supported on the `|ii>` subspace (since the vector is supported there,
the partial transpose reads the entries `S_{ij,ji}`, which is the quotient computed by
`canonical_test`). That quotient is negative, so `S^Gamma` is not positive semidefinite and
the canonical optimizer is not PPT (it is NPT). -/
theorem canonical_optimizer_not_ppt :
    (∑ i : Fin 3, ∑ j : Fin 3, w i * refEntry i j j i * w j) / (∑ i : Fin 3, (w i)^2) < 0 := by
  rw [canonical_test]
  norm_num

#print axioms canonical_optimizer_not_ppt

end TwoCopyWitness
