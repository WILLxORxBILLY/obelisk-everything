import Inverse

/-! Binary exchange and conditional sign, then the algebraic reversal of a test. -/
namespace BinarySign
open Balance Forcing.Quantum Matrix
noncomputable section

section
variable {R : Type*} [Ring R] (A B : R)

theorem signed_square (ha : A * A = 1) (hb : B * B = 1) (cross : A * B = -(B * A)) :
    (A * B) * (A * B) = -1 := by
  calc
    _ = -(B * A) * (A * B) := by rw [cross]
    _ = -1 := by rw [neg_mul, mul_assoc B, ← mul_assoc A, ha, one_mul, hb]

theorem flip_iff (ha : A * A = 1) :
    A * B = -(B * A) ↔ A * B * A = -B := by
  constructor
  · intro h
    rw [h,neg_mul,mul_assoc,ha,mul_one]
  · intro h
    have k := congrArg (fun x => x * A) h
    simpa only [mul_assoc,ha,mul_one,neg_mul] using k

/-- Any direct response respecting this conjugation and answer reversal. -/
theorem tie (ha : A * A = 1) (cross : A * B = -(B * A)) (p : R → ℝ)
    (hb : B * B = 1)
    (invariant : ∀ C, C*C = 1 → p (A*C*A) = p C)
    (complement : ∀ C, C*C = 1 → p (-C) = 1 - p C) :
    p B = 1/2 := by
  have h := invariant B hb
  rw [(flip_iff A B ha).mp cross,complement B hb] at h
  linarith
end

theorem generators : X*X = 1 ∧ Z*Z = 1 ∧ X*Z = -(Z*X) ∧ Y = Complex.I • (X*Z) := by
  refine ⟨?_,?_,?_,?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [X,Y,Z,Matrix.mul_apply,Fin.sum_univ_two]

theorem quarter : (X*Z)*(X*Z) = -1 :=
  signed_square X Z generators.1 generators.2.1 generators.2.2.1

def axis (v : Raw) : M := (v.x : ℂ) • X + (v.y : ℂ) • Y + (v.z : ℂ) • Z

set_option maxHeartbeats 800000 in
theorem product (v w : Raw) :
    axis v * axis w + axis w * axis v = ((2 * dot v w : ℝ) : ℂ) • (1 : M) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [axis,X,Y,Z,dot] <;>
    ring_nf <;> simp [Complex.I_sq]

theorem involution {v : Raw} (hv : dot v v = 1) : axis v * axis v = 1 := by
  have k := product v v
  rw [hv] at k
  norm_num at k
  have h : (2:ℂ) • (axis v * axis v) = (2:ℂ) • (1:M) := by
    simpa [two_smul] using k
  exact (smul_right_injective M (by norm_num : (2:ℂ) ≠ 0)) h

theorem balanced (v w : Raw) : Reverse.read v w = 1 ↔ axis v * axis w = -(axis w * axis v) := by
  rw [Reverse.full,← add_eq_zero_iff_eq_neg,product]
  simp

theorem crossed_tie (p : M → ℝ)
    (inv : ∀ C, C*C = 1 → p (axis Tie.s*C*axis Tie.s) = p C)
    (rev : ∀ C, C*C = 1 → p (-C) = 1 - p C) :
    p (axis Tie.n) = 1/2 := by
  apply tie _ _ (involution Tie.crossed.1) _ p (involution Tie.crossed.2.1) inv rev
  rw [← balanced,Reverse.full]
  norm_num [Tie.s,Tie.n,dot]

end
end BinarySign
#print axioms BinarySign.quarter
#print axioms BinarySign.balanced
#print axioms BinarySign.crossed_tie
